---
name: Contractibility after removing an unstable point by property C
kind: general
concerns:
  properties: [contractible, metrizable, countable-dimensional, paracompact, normal]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.contractible_of_proper_compl
---
## Statement

Let $X$ be a contractible metric space with a
[homotopically unstable point](unstable-point-localization.md) $a$.
Suppose $P=X\setminus\{a\}$ is nonempty and admits a continuous
closed map with compact fibres to a normal paracompact space with
[Haver's property $C$](haver-compatible-indices.md). Then $P$ is
contractible.

## Proof

Every map $P\times I\to X$ admits a
[deformation missing $a$ at all positive times](unstable-point-proper-cylinder.md).
Consequently [every self-map of $P$ is nullhomotopic](puncturing-nullhomotopy.md).
Take the identity. $\blacksquare$
