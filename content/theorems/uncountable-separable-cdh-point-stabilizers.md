---
name: Point stabilizers in uncountable separable countable dense homogeneous spaces
kind: implication
hypotheses: [separable, countable-dense-homogeneous, ~countable]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.of_cdh
---
## Statement

Every [uncountable](../properties/countable.md)
[separable](../properties/separable.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

A trivial point stabilizer would be countable, which would force
[the space itself to be countable](cdh-countable-stabilizer.md).
$\blacksquare$
