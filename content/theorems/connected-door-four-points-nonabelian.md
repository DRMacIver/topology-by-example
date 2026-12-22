---
name: 'Noncommuting homeomorphisms of connected door spaces'
kind: implication
hypotheses: [door, connected, at-least-four-points]
conclusion: ~abelian-homeomorphism-group
status: lean
lean: TopologyByExample.DoorSpace.nonabelian_connected
---
## Statement

A [connected](../properties/connected.md) [door space](../properties/door.md)
with [at least four points](../properties/at-least-four-points.md) has
a [nonabelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

Suppose the group were abelian. Then the space would be
[finite](door-abelian-homeo-implies-finite.md). Connectedness excludes
clopen singletons. In particular the space fails $T_1$, since a finite
$T_1$ space is discrete.

If there is a unique nonisolated point, choose three other points.
Their singletons are open and nonclosed. Otherwise the
[principal description](door-principal-presentation.md) gives a point $p$
such that all sets containing $p$ are open. Choose three points different
from $p$. Their singletons are closed and nonopen. In either case,
[exchanging](door-transpositions.md) the first point with the second
and the first with the third gives two homeomorphisms that do not commute.
$\blacksquare$
