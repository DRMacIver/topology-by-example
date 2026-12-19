---
name: Countable spread bounds tightness in locally Hausdorff pseudoradial spaces
kind: implication
hypotheses: [countable-spread, pseudoradial, locally-hausdorff]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.RadialSpread.tight_local
lean_proof: "@TopologyByExample.RadialSpread.tight_local X t h1 h2 h3"
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md)
[pseudoradial](../properties/pseudoradial.md) space of
[countable spread](../properties/countable-spread.md) has
[countable tightness](../properties/countable-tightness.md).

## Proof

In the [proof for $R_1$ spaces](pseudoradial-spread-r1-tightness.md)
take an open Hausdorff neighbourhood of the proposed limit $x$ and
discard the initial segment of the net before it stays in this
neighbourhood. Each remaining term can be separated from $x$ by
disjoint open sets there, which are open in the whole space.
The same covering argument now applies to the range of this tail.
$\blacksquare$
