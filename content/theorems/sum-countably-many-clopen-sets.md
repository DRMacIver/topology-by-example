---
name: "Disjoint sums with countably many clopen sets"
kind: transfer
operator: sum
rule: iff-all
property: countably-many-clopen-sets
status: lean
lean: TopologyByExample.CountablyManyClopenSets.sum_iff
---
## Statement

The sum $X\sqcup Y$ has [countably many clopen sets](../properties/countably-many-clopen-sets.md)
if and only if both summands have the property.

## Proof

Both summands are clopen. A set is clopen in the sum precisely when
its intersections with the summands are clopen in them. Thus the clopen
algebra of the sum is the product of the two clopen algebras. Both
algebras are nonempty, so this product is countable precisely when both
algebras are countable. $\blacksquare$
