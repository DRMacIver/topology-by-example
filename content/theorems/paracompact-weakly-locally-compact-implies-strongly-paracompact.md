---
name: Paracompact weakly locally compact spaces are strongly paracompact
kind: implication
hypotheses: [paracompact, weakly-locally-compact]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.strong_of_paracompact
---
## Statement

Paracompact weakly locally compact spaces are strongly paracompact.

## Proof

Intersect the given open cover with the cover by interiors of compact neighbourhoods and take a locally finite open refinement. Each member of the refinement lies in a compact set. That compact set meets only finitely many members, since we can cover it by finitely many neighbourhoods each meeting only finitely many members. $\blacksquare$
