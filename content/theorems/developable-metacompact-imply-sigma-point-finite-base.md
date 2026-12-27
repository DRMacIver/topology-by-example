---
name: 'Point-finite refinements of a development'
kind: implication
hypotheses: [developable, metacompact]
conclusion: sigma-point-finite-base
status: lean
lean: TopologyByExample.HasSigmaPointFiniteBase.of_developable
---
## Statement

A [developable](../properties/developable.md)
[metacompact space](../properties/metacompact.md) has a
[σ-point-finite base](../properties/sigma-point-finite-base.md).

## Proof

Choose a point-finite open refinement covering the space for each
cover of a development. Their union is a base. Indeed, for any
point $x$ and open neighbourhood $U$ there is a stage at which
every original member containing $x$ lies inside $U$. Any member
of that stage's refinement containing $x$ then lies inside $U$. $\blacksquare$
