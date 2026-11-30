---
name: A countable power is Hausdorff iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: t2
status: lean
lean: TopologyByExample.t2Space_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is Hausdorff if and only if $X$ is Hausdorff.

## Proof

*If $X$ is Hausdorff.* Let $x \ne y$ in $X^{\mathbb{N}}$. Then $x_n \ne y_n$ for
some $n$. Choose disjoint open sets $U \ni x_n$ and $V \ni y_n$ in $X$. Then
$\pi_n^{-1}(U)$ and $\pi_n^{-1}(V)$ are disjoint open neighbourhoods of $x$ and
$y$.

*If $X^{\mathbb{N}}$ is Hausdorff.* The space $X$ is homeomorphic to the subspace
of constant sequences of $X^{\mathbb{N}}$, by the theorem that
[a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md).
So $X$ is Hausdorff, by the theorem that
[subspaces of Hausdorff spaces are Hausdorff](subspace-t2.md). $\blacksquare$
