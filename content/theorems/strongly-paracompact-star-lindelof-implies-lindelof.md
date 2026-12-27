---
name: 'Strongly paracompact star-Lindelöf spaces are Lindelöf'
kind: implication
hypotheses: [strongly-paracompact, star-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.StarCover.StarLindelof.lindelof
---
## Statement

A [strongly paracompact](../properties/strongly-paracompact.md),
[star-Lindelöf](../properties/star-lindelof.md) space is
[Lindelöf](../properties/lindelof.md).

## Proof

An arbitrary open cover admits a star-finite open refinement covering
the space. Apply [the star-finite refinement criterion](family-star-finite-refinements.md)
to obtain a countable subcover. $\blacksquare$
