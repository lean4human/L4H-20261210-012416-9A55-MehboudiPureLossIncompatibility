# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mehboudi–Rezaeinia–Rahimi-Keshari Result 3 conjecture on measurement incompatibility under pure loss

## Original statement

    For every integer $n\ge 1$, does there exist a family of $n+1$ binary positive operator-valued measures (POVMs) on the single-mode Fock space $\mathcal H=\ell^2(\mathbb N;\mathbb C)$ that remains jointly incompatible after a pure-loss channel of transmissivity $\tau=1/n$? The channel acts on each effect via its Heisenberg dual $\mathcal E_\tau^*$.

## Source or original work

    Measurement incompatibility under loss, arXiv:2411.05920v3, p. 3, Result 3.

## Definitions and assumptions

    Each binary POVM has bounded positive effects $M_{j,0},M_{j,1}$ with $M_{j,0}+M_{j,1}=I$. The pure-loss channel mixes the input with vacuum on a beam splitter $U_\tau$ of transmissivity $\tau$ and traces out the second output mode.
    $$
    \mathcal E_\tau(\rho)=\operatorname{tr}_2\!\left[U_\tau\bigl(\rho\otimes|0\rangle\langle 0|\bigr)U_\tau^\dagger\right].
    $$
    The image $N=\mathcal E_\tau^*(M)$ of an effect $M$ is characterized by the following identity for every $\psi\in\mathcal H$.
    $$
    \operatorname{tr}\!\left[M\,\mathcal E_\tau(|\psi\rangle\langle\psi|)\right]=\langle\psi,N\psi\rangle.
    $$
    The trace on the left is the convergent sum of diagonal entries in the Fock basis. The question asks for a family whose effect images exist and admit no parent POVM. A parent would consist of bounded positive operators $G_{\mathbf a}$ indexed by all strings $\mathbf a\in\{0,1\}^{n+1}$, with normalization and exact marginals given by
    $$
    \sum_{\mathbf a}G_{\mathbf a}=I,\qquad \sum_{\mathbf a:\,a_j=b}G_{\mathbf a}=N_{j,b}\quad\text{for all }j,b.
    $$
