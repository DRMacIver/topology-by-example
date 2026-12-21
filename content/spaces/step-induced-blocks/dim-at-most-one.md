---
value: true
status: lean
lean: TopologyByExample.InducedBlocks.dimension
---
Retain a member of a finite open cover containing $p$. Its complement
$F$ is countable. In the [metrizable](../step-induced-labels/metrizable.md)
space $X$, shrink the traces of the cover to a closed cover. For each
index choose a continuous function equal to zero on the closed piece
and one outside the corresponding trace. Choose a level in $(0,1)$
omitted on $F$. The strict sublevel sets cover $X$ and their boundaries
miss $F$.

Remove from each sublevel set the closures in $X$ of all earlier ones.
The disjoint open sets left still cover $F$. Restore the retained
member of the original cover at its index. The resulting open refinement
has multiplicity at most two. $\blacksquare$
