---
name: Strong local homogeneity in disjoint sums
kind: transfer
operator: sum
property: strongly-locally-homogeneous
rule: iff-all
status: lean
lean: TopologyByExample.HomeoGroups.sum_slh_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
if and only if both $X$ and $Y$ are strongly locally homogeneous.

## Proof

Suppose first that the sum is strongly locally homogeneous. Let $x\in X$
and let $W$ be an open neighbourhood of $x$ in $X$. Since $X$ is open in
the sum, so is $W$. Choose an open neighbourhood $U\subseteq W$ of $x$
such that any point of $U$ can be carried to any other by a homeomorphism
of the sum fixing every point outside $U$. Each such homeomorphism fixes
$Y$ pointwise and therefore maps $X$ onto itself. Its restriction to $X$
still fixes $X\setminus U$ pointwise. This proves strong local homogeneity
of $X$, and the same argument applies to $Y$.

Conversely, suppose both summands are strongly locally homogeneous.
Intersect an open neighbourhood of any point with its summand and choose
a smaller open neighbourhood $U$ there with the required property.
The homeomorphisms of that summand fixing its complement of $U$ extend
by the identity on the other summand, since both summands are open.
The extensions fix every point of the sum outside $U$. $\blacksquare$
