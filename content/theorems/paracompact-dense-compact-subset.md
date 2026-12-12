---
name: Paracompact spaces with dense compact subsets are compact
kind: general
concerns:
  properties: [compact, paracompact]
status: lean
lean: TopologyByExample.compactSpace_of_dense_compact
---
## Statement

A [paracompact](../properties/paracompact.md) space containing a dense
[compact](../properties/compact.md) subset is compact.

## Proof

Take a locally finite open refinement of an open cover. Cover the dense
compact subset by finitely many neighbourhoods, each meeting just
finitely many members of the refinement. Every nonempty member meets
the dense subset, so only finitely many members are nonempty. Choosing
an original cover member for each gives a finite subcover. $\blacksquare$
