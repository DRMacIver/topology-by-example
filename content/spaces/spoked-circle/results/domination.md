---
name: No locally connected space dominates the spoked circle up to homotopy
status: lean
lean: TopologyByExample.SpokedCircle.not_dominated
order: 10
---
## Statement

For every [locally connected](../../../properties/locally-connected.md)
space $Y$ and all continuous maps $f\colon X\to Y$ and $g\colon Y\to X$,
the composite $g\circ f$ is not
[homotopic](../../../glossary/homotopy-and-retract.md) to the identity
on $X$.

## Proof

Since $Y$ is locally connected, $g$ can be
[deformed into the core](homotopy-into-core.md). Composing with $f$
gives a deformation of $g\circ f$ into the core. If $g\circ f$ were
homotopic to the identity, this would also deform the identity into
the core. Restricting to the tips and the root contradicts the
[obstruction on this subspace](tips.md). $\blacksquare$

In particular $X$ is not homotopy equivalent to the circle. The circle
is locally connected since it has a basis of open arcs.
