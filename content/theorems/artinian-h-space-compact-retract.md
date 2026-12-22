---
name: Compact retracts of path connected Artinian H-spaces are contractible
kind: general
concerns: {properties: [artinian, path-connected, h-space, compact, contractible]}
status: lean
lean: TopologyByExample.ArtinianSpace.contractible_compact_retract
---
## Statement

Every [compact](../properties/compact.md) retract of a
[path connected](../properties/path-connected.md)
[Artinian](../properties/artinian.md) [H-space](../properties/h-space.md)
is [contractible](../properties/contractible.md).

## Proof

Let $r:X\to Y$ be the retraction and $i:Y\to X$ its section.
Take a [finite open cover by ultraconnected subspaces](artinian-ultraconnected-cover.md)
of $X$. Some member $U$ [dominates $X$ up to homotopy](h-space-ultraconnected-cover-domination.md).
Thus for the inclusion $j:U\to X$ there is a map $g:X\to U$ with
$j\circ g$ homotopic to the identity.

The compact image of $g\circ i$ lies in a principal open subset of
$U$. Indeed these sets cover $U$ and any two are contained in a
third by ultraconnectedness. A principal open contracts to its
defining point, so $g\circ i$ is nullhomotopic. Consequently
$r\circ j\circ g\circ i$ is nullhomotopic and homotopic to the
identity of $Y$.
$\blacksquare$
