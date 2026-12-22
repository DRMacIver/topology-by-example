---
name: Countable dimension and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countable-dimensional
status: lean
lean: TopologyByExample.KolmogorovQuotient.countableDimensional_iff
---
## Statement

A space is [countable-dimensional](../properties/countable-dimensional.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is countable-dimensional.

## Proof

Suppose $f:X\to Y$ induces the topology on $X$. For each
zero-dimensional subspace $A$ of $Y$, the map $f^{-1}(A)\to A$
again induces the topology. Pulling back a clopen base of $A$ gives
a clopen base of $f^{-1}(A)$. Thus the inverse images of a countable
cover by zero-dimensional subspaces form such a cover of $X$.

The quotient map induces the topology on its domain because every
open set is a union of fibres and has open image. A section of this
map is an embedding. Apply the preceding argument first to the
quotient map and then to a section. $\blacksquare$
