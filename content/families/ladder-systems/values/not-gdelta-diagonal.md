---
property: gdelta-diagonal
when: [paired, ungraded]
value: false
status: lean
lean: TopologyByExample.LadderSystems.Data.not_gdeltaDiagonal
lean_proof: 'TopologyByExample.LadderSystems.Data.not_gdeltaDiagonal A h_paired h_ungraded'
references:
- source: gruenhage-small-diagonal
  locator: Lemma 5.1, p. 13
---
Extend the pairing of the nodes to an involution $\sigma$ of
the space fixing every tip. At each tip the pairing permutes
the nodes on its ladder, so the inverse image of any tail
contains a tail. This makes $\sigma$ continuous.

If the diagonal were $G_\delta$, its inverse image under
$x\mapsto(\sigma(x),x)$ would be $G_\delta$ as well. This
inverse image is exactly the set of tips, which would give a
[grading](../results/development.md). $\blacksquare$
