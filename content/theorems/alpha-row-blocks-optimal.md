---
name: 'Optimal realisations with first ideal $\mathrm{ED}_{\mathrm{fin}}$ when $\mathfrak p=\mathfrak c$'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.occupancy_display
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $B$ be the [ideal $\mathrm{ED}_{\mathrm{fin}}$](alpha-row-blocks.md)
of sets with uniformly bounded intersections with the fixed blocks
of sizes $1,2,3,\ldots$. For every pair of ideals $H,T$ on
$\mathbb N$ with $B\subseteq H\subseteq T$, allowing full ideals,
there is a countable Hausdorff [almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space whose
nonisolated point is an [optimal realisation](alpha-triple-realization.md)
of $(B,H,T)$.

## Proof

All finite sets belong to $B$, hence to $H$ and $T$. The nesting
therefore gives all the hypotheses of the
[simultaneous realisation theorem](alpha-triple-realization.md).
It supplies the space and the disjoint array, with exactly the
$\alpha$-properties and [rules on tails and infinite intersections](alpha-triple-timing.md)
allowed by the triple. $\blacksquare$

In particular taking $H=T=B$ gives one array displaying $B$ in
all three coordinates. Under the [Cohen trace hypothesis](../axioms/cohen-row-traces.md)
even [the first coordinate is impossible](alpha-row-blocks-cohen.md).
