---
name: 'The induced topology on a copy'
order: 9
status: lean
lean: TopologyByExample.RankedTrace.closed_embedding
when: [continuous]
---
## Statement

If $r$ is continuous, each $j_g$ embeds $X$ as a closed subspace
of $L(r)$.

## Proof

The map is an injection, continuous into the ordinary line. For a
deletion $j_h[F]$ with $h=g$ its inverse image is $F$. If $h\ne g$,
the inverse image is [finite](intersections.md). It is closed since
the continuous injection $r$ into the Hausdorff space $B$ makes $X$
Hausdorff. Thus $j_g$ is continuous into the extension. It is a closed
map by the definition of the allowed deletions, including $F=X$. $\blacksquare$
