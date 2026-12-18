---
name: "The asymmetric suspension of a nonempty space does not have open homeomorphism orbits"
kind: transfer
operator: asymmetric-suspension
clauses:
  - [~result.open-orbits]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.DecoratedSuspension.not_openOrbitsSpace
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) of a nonempty space does not have
[open homeomorphism orbits](../properties/open-orbits.md).

## Proof

The point $p$ is fixed by every self-homeomorphism of $S_{\mathrm{asym}}(X)$, so its orbit is $\{p\}$.
Because $X$ is nonempty, every open set containing $p$ contains all of $X$, so $\{p\}$
is not open. $\blacksquare$
