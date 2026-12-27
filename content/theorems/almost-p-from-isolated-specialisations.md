---
name: 'Isolated points specialising to every point suffice for the almost P property'
kind: general
concerns:
  properties: [has-isolated-point, almost-p-space]
status: lean
lean: TopologyByExample.AlmostPSpace.of_specializes
---
## Statement

Suppose that for every $x\in X$ there is an
[isolated point](../properties/has-isolated-point.md) $y$ with
$x\in\overline{\{y\}}$. Then $X$ is an
[almost P-space](../properties/almost-p-space.md).

## Proof

Every open set containing $x$ contains $y$. Thus any intersection
of open sets containing $x$ contains the open singleton $\{y\}$. $\blacksquare$
