---
name: 'Cremer parameters on each component boundary'
status: lean
lean: TopologyByExample.MandelbrotInterior.residual_cremer_frontier_component
order: 11
---
## Statement

For every component $V$ of $U$ the parameters with a
[Cremer cycle](../../../families/quadratic-julia-sets/index.md) form a residual
subset of $\partial V$.

## Proof

Use the [boundary multiplier coordinate](multipliers.md).
The [category argument on the multiplier circle](../../../families/quadratic-julia-sets/results/cremer.md)
gives a residual set there. The homeomorphism onto $\partial V$ preserves
residual sets. $\blacksquare$
