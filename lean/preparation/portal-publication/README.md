# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the optimal game score equal the extractable Greenberger–Horne–Zeilinger fraction?

## Original statement

    For every positive number of parties $n$, every positive common local dimension $d$, and every density operator $\rho$ on $(\mathbb C^d)^{\otimes n}$, is the maximum score in the game below equal to the extractable GHZ fraction of that same state? The conjectured identity is
    $$
    \max_{T,M} A_{n,d}(\rho,T,M)=\operatorname{EGF}_{n,d}(\rho).
    $$

## Source or original work

    Armin Tavakoli, Alastair A. Abbott, Marc-Olivier Renou, Nicolas Gisin, and Nicolas Brunner. Semi-device-independent characterisation of multipartite entangled states and measurements. First arXiv version, 2018. Page three, Conjecture One and Equation Nine.

## Definitions and assumptions

    Let $D=\{0,\ldots,d-1\}$. Every party $k$ independently receives a uniform pair $(x_k,y_k)\in D^2$ and applies a completely positive trace-preserving (CPTP) map $T^{(k)}_{x_k,y_k}$ from its local $d$-dimensional system to a $d$-dimensional system. It sends the output to a receiver. The receiver uses a single arbitrary joint positive operator-valued measure $M=\{M_b:b\in D^n\}$, where each $M_b\succeq 0$ and $\sum_{b\in D^n}M_b=I$.
    
    For $x,y\in D^n$, let $C(x,y)$ be the unique winning output. Its coordinates, computed modulo $d$, are
    $$
    C_1(x,y)=\sum_{k=1}^n x_k,\qquad
    C_k(x,y)=y_k-y_1\quad (2\le k\le n).
    $$
    The average winning probability is
    $$
    A_{n,d}(\rho,T,M)=\frac{1}{d^{2n}}\sum_{x,y\in D^n}
    \operatorname{tr}\!\left[
    \left(\bigotimes_{k=1}^n T^{(k)}_{x_k,y_k}\right)(\rho)\,M_{C(x,y)}
    \right].
    $$
    Write $|j\rangle$ for the computational basis vectors of $\mathbb C^d$. The generalized GHZ state and its projector are
    $$
    |\mathrm{GHZ}_{n,d}\rangle=\frac{1}{\sqrt d}\sum_{j=0}^{d-1}|j\rangle^{\otimes n},
    \qquad P_{\mathrm{GHZ}}=|\mathrm{GHZ}_{n,d}\rangle\langle\mathrm{GHZ}_{n,d}|.
    $$
    The extractable GHZ fraction is
    $$
    \operatorname{EGF}_{n,d}(\rho)=\max_{\Lambda_1,\ldots,\Lambda_n}
    \operatorname{tr}\!\left[\left(\bigotimes_{k=1}^n\Lambda_k\right)(\rho)\,P_{\mathrm{GHZ}}\right],
    $$
    where each $\Lambda_k$ is an arbitrary CPTP map between $d$-dimensional systems. The maps $\Lambda_k$ are chosen once for the fixed state. The game maximum independently ranges over every local input-dependent family $T$ and every joint measurement $M$ as defined above.
