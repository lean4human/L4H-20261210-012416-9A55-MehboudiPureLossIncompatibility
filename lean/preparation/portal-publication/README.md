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

Location: In the third arXiv version, see printed and PDF page three for Result Three, the preceding existence question, and the measurements in Equation Four and Figure Two. Equation One on page one gives the parent condition. The vacuum beam splitter description adjoining Equation Two and the trace pairing in Result Two on page two specify the channel and its dual.

Mohammad Mehboudi, Fatemeh Rezaeinia and Saleh Rahimi-Keshari proposed the conjecture and the equally spaced displaced on-off measurements. Result Three reports numerical evidence for integers from two through thirteen. Trureturing later proved the existence claim for every positive integer using the proposed family with a displacement radius chosen for each integer.

Previous manuscript commit: `41d809838a62e07ef154f871733a238cad2fe301`

## 中文题面

对每个整数 $n\ge 1$，单模 Fock 空间 $\mathcal H=\ell^2(\mathbb N;\mathbb C)$ 上是否存在一族由 $n+1$ 个二元正算子值测度（POVM）组成的测量，使它们经过透射率为 $\tau=1/n$ 的纯损耗信道后仍然不相容？信道通过海森堡对偶 $\mathcal E_\tau^*$ 作用于每个效应。

## Mathematical value

At a transmissivity equal to the reciprocal of a positive integer, Result Two shows that any family of that many measurements becomes jointly measurable. Result Three conjectures that a family with one additional binary measurement can remain incompatible and reports numerical evidence for integers from two through thirteen. Trureturing’s later proof establishes the conjecture and thus the smallest possible size of an incompatible family at that transmissivity.

## 中文价值说明

当透射率等于一个正整数的倒数时，结果二表明，测量数等于该整数的任何测量族经信道作用后都可以联合测量。结果三猜想，多用一个二元测量就能保留不相容性，并报告了从二到十三的数值证据。Trureturing 随后的证明证实了这一猜想，从而确定了在该透射率下保留不相容性所需的最少测量数。
