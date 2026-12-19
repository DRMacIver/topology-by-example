---
name: Testing continuity on a sequential domain with countable closed sets
kind: general
concerns:
  properties: [countable, sequential, unique-sequential-limits]
status: lean
lean: TopologyByExample.continuous_iff_countable_closed_preimages
---
## Statement

Let $X,Y$ be [sequential](../properties/sequential.md), with
[unique sequential limits](../properties/unique-sequential-limits.md)
in $X$. A map $f\colon Y\to X$ is continuous if and only if the
inverse image of every countable closed set is closed.

## Proof

*Necessity.* Continuity gives the inverse image condition.

*Sufficiency.* The condition gives [sequential continuity](countable-closed-test-sequential-continuity.md).
Thus the inverse image of any closed set contains all limits of
sequences of its points. Sequentiality of $Y$ makes it closed. $\blacksquare$
