---
name: One-point compactifications preserve finite dimensionality
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.t2, ~arg1.weakly-locally-compact, ~arg1.finite-dimensional, result.finite-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.onePoint_finiteDimensional
lean_proof: "fun ht2 hlc hfd ↦ by let := ht2; let := hlc; let := hfd; exact TopologyByExample.PolishSpaces.onePoint_finiteDimensional"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of a [Hausdorff](../properties/t2.md), [weakly locally compact](../properties/weakly-locally-compact.md), [finite-dimensional](../properties/finite-dimensional.md) space is finite-dimensional.

## Proof

Adding a single point to a locally compact Hausdorff space preserves any finite upper bound on covering dimension. $\blacksquare$
