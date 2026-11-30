---
name: A countable power is hyperconnected iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: hyperconnected
status: lean
lean: TopologyByExample.preirreducibleSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [hyperconnected](../properties/hyperconnected.md) if and only if $X$ is hyperconnected.

## Proof

*If $X$ is hyperconnected.* Let $W$ and $W'$ be nonempty open subsets of $X^{\mathbb{N}}$. They contain nonempty basic open sets $\prod_n U_n$ and $\prod_n V_n$, with each $U_n$ and $V_n$ open in $X$. These products are nonempty, so every $U_n$ and every $V_n$ is nonempty, and since $X$ is hyperconnected we may choose $z_n \in U_n \cap V_n$ for each $n$. Then $(z_n)$ lies in $W$ and in $W'$.

*If $X^{\mathbb{N}}$ is hyperconnected.* Let $U$ and $V$ be nonempty open subsets of $X$, and let $\pi_0 : X^{\mathbb{N}} \to X$ be the first projection. The sets $\pi_0^{-1}(U)$ and $\pi_0^{-1}(V)$ are open, and nonempty, since they contain constant sequences. So they meet, and hence $U$ and $V$ meet. $\blacksquare$
