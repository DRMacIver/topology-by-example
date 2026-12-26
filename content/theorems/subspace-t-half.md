---
name: Continuous injections into a $T_{1/2}$ space have $T_{1/2}$ domain
kind: general
concerns:
  properties: [t-half]
status: lean
lean: TopologyByExample.THalfSpace.of_injective
---
## Statement

If $f\colon X\to Y$ is a continuous injection and $Y$ is
[$T_{1/2}$](../properties/t-half.md), then $X$ is $T_{1/2}$.

## Proof

Each singleton $\{x\}$ is the inverse image of $\{f(x)\}$, which is
open or closed. $\blacksquare$
