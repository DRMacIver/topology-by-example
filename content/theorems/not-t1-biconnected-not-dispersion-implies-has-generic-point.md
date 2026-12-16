---
name: Non-T₁ biconnected spaces without a dispersion point have a generic point
kind: implication
hypotheses: [~t1, biconnected, ~has-dispersion-point]
conclusion: has-generic-point
status: lean
lean: TopologyByExample.BiconnectedSpace.generic_of_not_t1_of_not_dispersion
---
## Statement

A [biconnected](../properties/biconnected.md) space that fails
[$T_1$](../properties/t1.md) and has no
[dispersion point](../properties/has-dispersion-point.md) has a
[generic point](../properties/has-generic-point.md).

## Proof

Such a space $X$ has [exactly three points](not-t1-biconnected-not-dispersion-implies-finite.md).
Each pair is connected, since otherwise its two points would form a
discrete space and the remaining point would be a dispersion point.
Thus two nonempty open sets must meet, since disjoint ones would
separate a pair obtained by picking one point in each. The intersection
of all nonempty open sets is nonempty by finiteness and induction.
Any point of this intersection is generic. $\blacksquare$
