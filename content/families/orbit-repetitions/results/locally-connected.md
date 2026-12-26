---
name: 'Local connectedness'
status: lean
lean: TopologyByExample.OrbitRepetition.locallyConnected_iff
order: 14
---
## Statement

The space $R(X)$ is locally connected if and only if $X$ is connected
and locally connected.

## Proof

*From the factor.* Refine each of the finitely many restrictions in
a basic neighbourhood to a connected open neighbourhood in $X$.
All unrestricted factors are connected too. The resulting neighbourhood
is connected by the [box argument](connected.md).

*To the factor.* Some nonempty connected open neighbourhood exists
in $R(X)$. It projects onto all of $X$ in
[an unrestricted coordinate](free-coordinate.md), so $X$ is connected.
For local connectedness pull a neighbourhood of $a\in X$ back under
$p_0$, choose a connected open neighbourhood inside it at a preimage
of $a$, and project. The projection is [open](projections.md) and
continuous, as required. $\blacksquare$
