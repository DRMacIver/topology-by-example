---
name: Invariant summands distinguished by infinite connected lines in the Kolmogorov quotient
kind: general
concerns: {properties: [connected, finitely-many-open-sets, homogeneous], operators: [sum, product, kolmogorov-quotient]}
status: lean
lean: TopologyByExample.HomeoGroups.sum_invariant_of_infinite_quotient_lines
---
## Statement

Let $X,Y$ be nonempty spaces. Suppose that the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$ is homeomorphic to a [product](../operators/product.md) $S\times R$
with $R$ infinite and [connected](../properties/connected.md), and that
$Y$ has [finitely many open sets](../properties/finitely-many-open-sets.md).
Every homeomorphism of the [sum](../operators/sum.md) $X\sqcup Y$ preserves
both summands. In particular the sum fails to be
[homogeneous](../properties/homogeneous.md).

## Proof

A homeomorphism induces a homeomorphism on the
[sum of the quotients](sum-kolmogorov-quotients.md). The quotient of
$Y$ is finite, since each class is determined by which of the finitely
many open sets contain it. Every line $\{s\}\times R$ is connected
and must therefore map into one summand. Its image is infinite,
so that summand must be $S\times R$. Applying the same argument to the
inverse gives equality, and taking inverse images under the quotient
map proves invariance. There are points in each summand and no
homeomorphism takes one into the other. $\blacksquare$
