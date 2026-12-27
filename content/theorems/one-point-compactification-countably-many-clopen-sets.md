---
name: "Clopen sets at infinity"
kind: transfer
operator: one-point-compactification
rule: all-implies
property: countably-many-clopen-sets
status: lean
lean: TopologyByExample.Cardinals.onePoint_countablyManyClopenSets
lean_proof: TopologyByExample.Cardinals.onePoint_countablyManyClopenSets inferInstance
---
## Statement

If $X$ has [countably many clopen sets](../properties/countably-many-clopen-sets.md),
then so does its [one-point compactification](../operators/one-point-compactification.md).

## Proof

The trace of a clopen set on the original space is clopen. At most
two sets have the same trace, since they can differ only at infinity. $\blacksquare$
