---
name: 'Finite intersections of distinct copies'
order: 4
status: lean
lean: TopologyByExample.RankedTrace.Motion.intersection
---
## Statement

For distinct real analytic diffeomorphisms $g,h$, the intersection
$g[K]\cap h[K]$ is finite.

## Proof

Apply [isolation](isolation.md) to $h^{-1}g$.
The solution set of $g(e(a))=h(e(b))$ is closed in $B\times B$,
so it is compact and discrete. Its image under $(a,b)\mapsto g(e(a))$
is the required intersection. $\blacksquare$
