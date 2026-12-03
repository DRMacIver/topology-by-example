---
name: Biconnected spaces that are not T₀ are finite
kind: implication
hypotheses: [biconnected, ~t0]
conclusion: finite
status: lean
lean: TopologyByExample.BiconnectedSpace.finite_of_not_t0
references:
  - {source: clontz-biconnected-t0, locator: "answer of 25 November 2023"}
---
## Statement

Every [biconnected](../properties/biconnected.md) space that is not [T₀](../properties/t0.md) is [finite](../properties/finite.md).

## Proof

Every biconnected space that is not T₀ has [at most three points](biconnected-not-t0-three-point-bound.md), and is therefore finite. $\blacksquare$
