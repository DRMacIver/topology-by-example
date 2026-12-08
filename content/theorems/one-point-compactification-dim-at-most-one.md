---
name: One-point compactifications preserve covering dimension at most one
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.t2, ~arg1.weakly-locally-compact, ~arg1.dim-at-most-one, result.dim-at-most-one]
status: lean
lean: TopologyByExample.PolishSpaces.onePoint_dimAtMostOne
lean_proof: "fun ht2 hlc hdim ↦ by let := ht2; let := hlc; let := hdim; exact TopologyByExample.PolishSpaces.onePoint_dimAtMostOne"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of a [Hausdorff](../properties/t2.md), [weakly locally compact](../properties/weakly-locally-compact.md) space of [covering dimension at most one](../properties/dim-at-most-one.md) has covering dimension at most one.

## Proof

Separating the point at infinity by a compact complement leaves an open cover of $X$ whose order-one shrinking extends across infinity. $\blacksquare$
