---
name: Finite generation of homology from partial lifts of finitely generated fundamental groups
kind: general
concerns:
  properties: [aspherical, path-connected, finitely-generated-fundamental-group, finitely-generated-homology]
status: lean
lean: TopologyByExample.LiftedGroups.fg
---
## Statement

Suppose $X$ is [path connected](../properties/path-connected.md) and
[aspherical](../properties/aspherical.md), with
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).
If these groups admit [partial lifts through a free group](order-two-partial-lifts.md),
then $X$ has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

All [integral homology above degree one vanishes](partial-lifts-higher-homology.md).
For the empty space every homology group vanishes. Otherwise
$H_0(X;\mathbb Z)\cong\mathbb Z$ by path connectedness and
$H_1(X;\mathbb Z)$ is the abelianisation of the fundamental group,
so is finitely generated. $\blacksquare$
