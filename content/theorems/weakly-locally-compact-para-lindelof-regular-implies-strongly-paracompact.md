---
name: 'Star-finite refinements from compact neighbourhoods'
kind: implication
hypotheses: [weakly-locally-compact, para-lindelof, regular]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.CompactHausdorff.strong_of_para_regular
cross_ids:
  pi-base: [T000812]
---
## Statement

Every regular weakly locally compact para-Lindelöf space is strongly paracompact.

## Proof

Refine the cover by interiors of compact neighbourhoods to a locally
countable open cover. Each member has compact closure by regularity,
and its closure meets at most countably many members by compactness.
Discard empty members and group the rest into classes joined by finite chains of intersecting
members. Each class is countable. The unions of the classes partition
the space into clopen pieces, each covered by the compact closures
of its members. Thus each piece is regular and Lindelöf, hence
paracompact, and so is their disjoint union.

Given any open cover, first intersect its members with interiors
of compact neighbourhoods, then take a locally finite open refinement.
Each member lies in a compact set meeting only finitely many members,
so this refinement is star-finite.
$\blacksquare$
