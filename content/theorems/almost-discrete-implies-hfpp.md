---
name: Almost discrete spaces have the homeomorphism fixed-point property
kind: implication
hypotheses:
- almost-discrete
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.almostDiscrete_hfpp
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Let $p$ be the unique non-isolated point of $X$. Since autohomeomorphisms send isolated points to isolated points, every autohomeomorphism of $X$ fixes $p$. $\blacksquare$
