---
name: Contracting a punctured neighbourhood in a punctured radial space
kind: general
concerns:
  properties: [contractible]
status: lean
lean: TopologyByExample.UnstablePoint.Radial.instantPush_iff_deleted
---
## Statement

Suppose $X$ admits a [radial scaling](radial-instantaneous-avoidance.md)
with centre $a$. Let $U$ be any neighbourhood of $a$. The inclusion
$U\setminus\{a\}\to X\setminus\{a\}$ is nullhomotopic if and only if
some homotopy of the identity of $X$ misses $a$ at every positive time.

## Proof

Such a homotopy exists precisely when
[the punctured space contracts](radial-instantaneous-avoidance.md).
In that case the given inclusion is nullhomotopic.

Conversely, a nullhomotopy of the inclusion restricts to a
nullhomotopy on a sufficiently small punctured radial sublevel.
The inclusion of that sublevel is a
[homotopy equivalence](radial-punctured-sublevels.md). Precomposing
with a homotopy inverse gives a nullhomotopy of a map homotopic
to the identity of the punctured space. $\blacksquare$
