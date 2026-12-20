---
name: A normal Fréchet–Urysohn space outside all countably tight Hausdorff groups
kind: general
concerns:
  properties: [normal, t1, frechet-urysohn, countable-tightness, t2, admits-topological-group-structure]
status: lean
lean: TopologyByExample.FrechetGap.no_countably_tight_group
---
## Statement

Some normal $T_1$ [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space admits no embedding into any Hausdorff topological group of
[countable tightness](../properties/countable-tightness.md).

## Proof

Take the [wedge of the coherent graphs](coherent-gap-example.md).
It has the required separation and convergence properties. The
[obstruction by differences](gap-wedge-group-obstruction.md) excludes
even ambient groups without a separation hypothesis. $\blacksquare$
