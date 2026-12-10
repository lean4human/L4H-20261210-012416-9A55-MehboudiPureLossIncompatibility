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

## Source attribution

Authors: Mohammad Mehboudi, Fatemeh Rezaeinia, Saleh Rahimi-Keshari

Location: arXiv:2411.05920v3, printed and PDF p. 3, Result 3, the preceding existence question, and Eq. (4) for the proposed measurements. Eq. (1) on p. 1 gives the parent condition. Eq. (2) and Result 2 on p. 2 specify the channel and its dual.

The authors propose equally spaced displaced on-off photodetection and report numerical support for finite ranges. Result 3 explicitly names 2 ≤ n ≤ 13. TrureTuring proves the existence claim for every n ≥ 1 using the proposed family with a radius chosen for each n. The proof is D5.S3.Quantum.Measurement.PureLossIncompatibility.result at 127a4c4469f9961df7d842b65d95551a569210a7.

Previous manuscript commit: `2236cb0152d9f5fdbd050db189399af79afe8e32`

## 中文题面

对每个整数 $n\ge 1$，单模 Fock 空间 $\mathcal H=\ell^2(\mathbb N;\mathbb C)$ 上是否存在一族由 $n+1$ 个二元正算子值测度（POVM）组成的测量，使它们经过透射率为 $\tau=1/n$ 的纯损耗信道后仍然不相容？信道通过海森堡对偶 $\mathcal E_\tau^*$ 作用于每个效应。

## Mathematical value

At transmissivity $1/n$, Result 2 shows that any $n$ measurements become compatible. Result 3 conjectures that $n+1$ binary measurements can retain incompatibility for every $n\ge 1$ and reports numerical support for $2\le n\le 13$. The fixed TrureTuring proof establishes the conjecture, making the count sharp.

## 中文价值说明

在透射率 $1/n$ 下，论文结果 2 说明任意 $n$ 个测量都变得相容。结果 3 猜想对每个 $n\ge 1$ 都有 $n+1$ 个二元测量保持不相容，并报告了 $2\le n\le 13$ 的数值证据。固定的 TrureTuring 证明证实了该猜想，从而确定这一透射率下所需的最少测量数。
