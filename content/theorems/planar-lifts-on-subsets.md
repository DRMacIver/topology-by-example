---
name: 'Real lifts on closed subsets of a nonseparating plane continuum with empty interior'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.lifts_on_subsets
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) dense complement.
For every closed $A\subseteq K$, each continuous map from $A$
to $\mathbb R/\mathbb Z$ has a continuous real lift.

## Proof

The empty case is immediate. Otherwise $A$ is compact and
$K^{\mathrm c}\subseteq A^{\mathrm c}\subseteq\overline{K^{\mathrm c}}$.
Thus $A^{\mathrm c}$ is connected. In the proof of the
[argument lifting theorem](planar-argument-lift.md) the only
connectedness used is that of the complement. In detail, each
argument about a point outside $A$ lifts on $A$ by moving the
point along a path in $A^{\mathrm c}$ from a sufficiently distant
point. The finite disc extension in that proof uses compactness
of $A$ and just these argument lifts. It therefore gives the
required lift on $A$. $\blacksquare$
