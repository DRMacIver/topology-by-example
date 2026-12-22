---
name: 'Door spaces with an abelian homeomorphism group'
kind: general
concerns: {properties: [door, abelian-homeomorphism-group]}
status: lean
lean: TopologyByExample.DoorSpace.abelian_kinds
---
## Statement

Say that two points $x$ and $y$ of a space are of the same *kind* if $\{x\}$ is open exactly when $\{y\}$ is open, and
$\{x\}$ is closed exactly when $\{y\}$ is closed. If a space has at most two points of each kind, it has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md). Conversely, a [door space](../properties/door.md) with an abelian homeomorphism group has at most two points of each kind.

## Proof

*At most two points of each kind.* A homeomorphism maps each point to a point of the same kind. So the homeomorphism
group embeds in a product of symmetric groups on at most two points, which is abelian.

*Conversely.* Suppose that a door space has three distinct points $x$, $y$, $z$ of the same kind. The
[transposition of two points of the same kind is a homeomorphism](door-transpositions.md). The transpositions of $x, y$ and of $y, z$ do not commute, since the composites in the two orders
map $x$ to different points. $\blacksquare$
