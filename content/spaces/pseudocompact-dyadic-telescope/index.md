---
name: Pseudocompact extension of the dyadic telescope
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PseudoTelescope.Space
  module: TopologyByExample.Spaces.PseudoTelescope
forms:
  subject: the pseudocompact extension of the dyadic telescope
---
## Definition

Let $T$ be the [dyadic mapping telescope](../dyadic-telescope/index.md)
and let $o$ be the south pole of the initial sphere. Adjoin a disjoint
set $D$ indexed by the real numbers. A subset $U$ of $X=T\cup D$ is
open if $U\cap T$ is open in $T$, every $U$ containing $o$ contains
$D$, and every $U$ meeting $T$ contains all but countably many points
of $D$. These conditions are preserved by arbitrary unions and finite
intersections.

## Description

Every continuous real function is [constant](strongly-connected.md),
so $X$ is pseudocompact. It is [simply connected](simply-connected.md)
with [vanishing Euler characteristic](euler-characteristic-zero.md),
although its integral homology is
[not finitely generated](finitely-generated-homology.md).
