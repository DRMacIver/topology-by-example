---
name: 'Inseparable sides from high crossings'
order: 27
status: lean
lean: TopologyByExample.MooreGraphs.Data.Crossings.sides
---
## Statement

If $\aleph_0\le\kappa<|V|$ and there are high crossings
above $\kappa$, there are two inseparable sides.

## Proof

Choose two disjoint copies of $V$ in $V$. If two sets meeting
the respective copies in more than $\kappa$ labels had disjoint
stars across them, the two unions of stars would be disjoint
open sets each containing more than $\kappa$ vertices.
This contradicts the [closure bound](large-closures.md). $\blacksquare$
