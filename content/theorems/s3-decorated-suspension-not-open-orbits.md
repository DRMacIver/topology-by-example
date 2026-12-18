---
name: "The $S_3$-decorated suspension of a nonempty space does not have open homeomorphism orbits"
kind: transfer
operator: s3-decorated-suspension
clauses:
  - [~result.open-orbits]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.DecoratedSuspension.not_openOrbitsSpace
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) of a nonempty space does not have
[open homeomorphism orbits](../properties/open-orbits.md).

## Proof

The point $p$ is fixed by every self-homeomorphism of $S_{S_3}(X)$, so its orbit is $\{p\}$.
Because $X$ is nonempty, every open set containing $p$ contains all of $X$, so $\{p\}$
is not open. $\blacksquare$
