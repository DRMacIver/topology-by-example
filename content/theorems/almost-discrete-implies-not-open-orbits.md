---
name: Almost discrete spaces do not have open homeomorphism orbits
kind: implication
hypotheses:
- almost-discrete
conclusion: ~open-orbits
status: lean
lean: TopologyByExample.almostDiscrete_not_openOrbits
---
## Statement

No [almost discrete](../properties/almost-discrete.md) space has [open homeomorphism orbits](../properties/open-orbits.md).

## Proof

Let $p$ be the unique non-isolated point of $X$. Every autohomeomorphism of $X$ preserves isolated points and therefore fixes $p$. Hence the homeomorphism orbit of $p$ is the singleton $\{p\}$, which is not open. $\blacksquare$
