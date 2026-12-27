---
name: "Disjoint sums with countably many open sets"
kind: transfer
operator: sum
rule: iff-all
property: countably-many-open-sets
status: lean
lean: TopologyByExample.CountablyManyOpenSets.sum_iff
---
## Statement

The sum $X\sqcup Y$ has [countably many open sets](../properties/countably-many-open-sets.md)
if and only if both summands have the property.

## Proof

Restriction to the two summands identifies an open set of the sum
with a pair of open sets. Every such pair occurs, and the product of two
countable sets is countable. $\blacksquare$
