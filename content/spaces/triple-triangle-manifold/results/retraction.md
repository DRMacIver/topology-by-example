---
name: A four-dimensional retract
order: 6
status: lean
lean: TopologyByExample.TriangleGroups.Trifold.retract_motion
---
## Statement

The map $p\colon E\to B$ sending $[u,v,w]$ to $[u,v]$ has
section $s([u,v])=[u,v,v]$. The base $B$ has a homeomorphism
without fixed points.

## Proof

The projection and diagonal inclusion are continuous and respect
the orbit relations for the homomorphisms
$T\to\Pi$ and $(a,b)\mapsto(a,b,b)$ respectively. They descend
to the stated maps with $ps=\mathrm{id}_B$. The
[reflection construction](../../reflected-power-bundle/results/motion.md)
gives the required homeomorphism of $B$. $\blacksquare$
