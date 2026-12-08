---
name: One-point compactifications preserve weak infinite-dimensionality
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.t2, ~arg1.weakly-locally-compact, ~arg1.weakly-infinite-dimensional, result.weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.onePoint_weaklyInfiniteDimensional
lean_proof: "fun ht2 hlc hwid ↦ by let := ht2; let := hlc; let := hwid; exact TopologyByExample.PolishSpaces.onePoint_weaklyInfiniteDimensional"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of a [Hausdorff](../properties/t2.md), [weakly locally compact](../properties/weakly-locally-compact.md), [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md) space is weakly infinite-dimensional.

## Proof

Using the first pair to separate infinity by a compact complement transfers the remaining pairs to closed subsets of $X$. $\blacksquare$
