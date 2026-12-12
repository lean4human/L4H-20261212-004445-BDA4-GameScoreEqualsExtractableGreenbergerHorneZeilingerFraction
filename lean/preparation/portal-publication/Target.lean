import Mathlib

open scoped BigOperators ComplexOrder

def wishpool_target_prop : Prop := by
  classical
  exact ∀ (n d : ℕ) (hn : 0 < n) (hd : 0 < d),
    letI : NeZero n := NeZero.of_pos hn
    letI : NeZero d := NeZero.of_pos hd
    let JointIndex := Fin n → ZMod d
    let JointMatrix := Matrix JointIndex JointIndex ℂ
    let LocalMatrix := Matrix (ZMod d) (ZMod d) ℂ
    let KrausFamily := Fin (d * d) → LocalMatrix
    let LocalChannels := Fin n → KrausFamily
    let Encodings := Fin n → ZMod d → ZMod d → KrausFamily
    let Measurement := JointIndex → JointMatrix

    let isTracePreserving (kraus : KrausFamily) : Prop :=
      (∑ r : Fin (d * d), Matrix.conjTranspose (kraus r) * kraus r) =
        (1 : LocalMatrix)
    let isPOVM (effects : Measurement) : Prop :=
      (∀ b : JointIndex, Matrix.PosSemidef (effects b)) ∧
        (∑ b : JointIndex, effects b) = (1 : JointMatrix)

    let applyChannels (channels : LocalChannels) (rho : JointMatrix) : JointMatrix :=
      fun a b => ∑ i : JointIndex, ∑ j : JointIndex,
        rho i j * (∏ k : Fin n, ∑ r : Fin (d * d),
          channels k r (a k) (i k) * star (channels k r (b k) (j k)))
    let winningOutput (x y : JointIndex) : JointIndex :=
      fun k => if k = 0 then (∑ i : Fin n, x i) else y k - y 0
    let ghzProjector : JointMatrix :=
      fun a b =>
        if (∀ k : Fin n, a k = a 0) ∧ (∀ k : Fin n, b k = b 0)
        then (d : ℂ)⁻¹ else 0

    let gameScore (rho : JointMatrix) (encodings : Encodings)
        (effects : Measurement) : ℝ :=
      ((d : ℝ) ^ (2 * n))⁻¹ * ∑ x : JointIndex, ∑ y : JointIndex,
        (Matrix.trace (applyChannels (fun k => encodings k (x k) (y k)) rho *
          effects (winningOutput x y))).re
    let ghzOverlap (rho : JointMatrix) (channels : LocalChannels) : ℝ :=
      (Matrix.trace (applyChannels channels rho * ghzProjector)).re

    ∀ rho : JointMatrix, Matrix.PosSemidef rho → Matrix.trace rho = 1 →
      ∃ value : ℝ,
        (∃ (encodings : Encodings) (effects : Measurement),
          (∀ k x y, isTracePreserving (encodings k x y)) ∧ isPOVM effects ∧
            gameScore rho encodings effects = value) ∧
        (∀ (encodings : Encodings) (effects : Measurement),
          (∀ k x y, isTracePreserving (encodings k x y)) → isPOVM effects →
            gameScore rho encodings effects ≤ value) ∧
        (∃ channels : LocalChannels,
          (∀ k, isTracePreserving (channels k)) ∧ ghzOverlap rho channels = value) ∧
        (∀ channels : LocalChannels,
          (∀ k, isTracePreserving (channels k)) → ghzOverlap rho channels ≤ value)
