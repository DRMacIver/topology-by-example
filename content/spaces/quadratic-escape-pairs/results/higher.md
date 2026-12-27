---
name: 'Vanishing above degree two over fields'
status: lean
lean: TopologyByExample.QuadraticEscapePairs.higher_homology
order: 80
---
## Statement

For every field $F$ and every $m\ge3$, $H_m(\mathcal E;F)=0$.

## Proof

The complement in real dimension four is the
[connected filled Julia graph](../../filled-quadratic-julia-graph/connected.md).
It is unbounded since every polynomial $z^2+c$ has a fixed point
and hence the graph projects onto the whole parameter plane.
Apply the [unbounded component criterion](../../../theorems/open-sets-unbounded-complement.md). $\blacksquare$
