---
name: A countable power is separable iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: separable
status: lean
lean: TopologyByExample.separableSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [separable](../properties/separable.md) if and only if $X$ is
separable.

## Proof

If $X$ is empty, so is $X^{\mathbb{N}}$, and both are separable. Otherwise fix a
point $a \in X$.

*If $X$ is separable.* Let $D \subseteq X$ be countable and dense, and let $E$ be
the set of sequences $(d_0, \dots, d_m, a, a, \dots)$ with $m \in \mathbb{N}$ and
$d_0, \dots, d_m \in D$, all later terms being $a$. For each $m$ there are
countably many such sequences, so $E$ is countable. We show that $E$ is dense. A
nonempty open subset of $X^{\mathbb{N}}$ contains a nonempty basic open set
$\prod_n U_n$, with each $U_n$ open in $X$ and $U_n = X$ for $n > m$, say. Each
$U_n$ is nonempty, so for $n \le m$ it contains a point $d_n \in D$. The sequence
$(d_0, \dots, d_m, a, a, \dots)$ lies in $E \cap \prod_n U_n$.

*If $X^{\mathbb{N}}$ is separable.* The projection
$\pi_0 : X^{\mathbb{N}} \to X$ is continuous and surjective, since $x \in X$ is
the image of the constant sequence $(x, x, \dots)$. So $X$ is separable, by the
theorem that
[continuous images of separable spaces are separable](continuous-image-separable.md).
$\blacksquare$
