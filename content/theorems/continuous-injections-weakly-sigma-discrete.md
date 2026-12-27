---
name: "Continuous injections into weakly σ-discrete spaces"
kind: general
concerns: {properties: [weakly-sigma-discrete]}
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.of_injective
---
## Statement

If $f:X\to Y$ is a continuous injection and $Y$ is [weakly σ-discrete](../properties/weakly-sigma-discrete.md),
then $X$ is weakly σ-discrete. In particular every subspace
of a weakly σ-discrete space is weakly σ-discrete.

## Proof

Take inverse images of the discrete layers. They cover $X$, and
their initial segments are the inverse images of closed sets.
An open set isolating $f(x)$ in a layer pulls back to an open
set isolating $x$ in its inverse image by injectivity. $\blacksquare$
