---
name: Gδ points in wedges of copies
kind: transfer
operator: wedge-of-copies
rule: iff-all
property: gdelta-points
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.gdeltaPoints_iff
---
## Statement

Let $X$ have at least two points and $L$ be nonempty. The [wedge of copies](../operators/wedge-of-copies.md) $X\bowtie L$ has [Gδ points](../properties/gdelta-points.md) if and only if both $X$ and $L$ do.

## Proof

Fix $l\in L$ and $x\ne x_0$. The maps $u\mapsto[u,l]$ and $v\mapsto[x,v]$ inject $X$ and $L$ continuously into the wedge. Each singleton in either factor is the inverse image of a singleton in the wedge.

Conversely, assume both factors have Gδ points. The vertex is Gδ as the inverse image of $\{x_0\}$ under the projection onto $X$. Since $X$ is T₁, the complement of the vertex is open in the wedge. Each point there is a countable intersection of open boxes, by using the two singleton representations in the factors. $\blacksquare$
