---
name: Acyclicity from partial lifts and trivial first homology
kind: general
concerns:
  properties: [aspherical, path-connected, trivial-first-homology, acyclic]
status: lean
lean: TopologyByExample.LiftedGroups.acyclic
---
## Statement

Suppose $X$ is nonempty, [path connected](../properties/path-connected.md)
and [aspherical](../properties/aspherical.md), with
[trivial first homology](../properties/trivial-first-homology.md).
If its fundamental groups admit [partial lifts through a free group](order-two-partial-lifts.md),
then $X$ is [acyclic](../properties/acyclic.md).

## Proof

All [integral homology above degree one vanishes](partial-lifts-higher-homology.md).
First homology vanishes by hypothesis and reduced zeroth homology
vanishes by path connectedness. $\blacksquare$
