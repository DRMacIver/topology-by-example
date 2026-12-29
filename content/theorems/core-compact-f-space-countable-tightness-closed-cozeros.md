---
name: Closed cozero sets in core-compact F-spaces of countable tightness
kind: general
concerns:
  properties: [core-compact, f-space, countable-tightness]
status: lean
lean: TopologyByExample.FSpace.closed_of_coreCompact_tight
---
## Statement

Every cozero set in a [core-compact](../properties/core-compact.md)
[F-space](../properties/f-space.md) of
[countable tightness](../properties/countable-tightness.md) is closed.

## Proof

Suppose $C$ is a cozero set and $x\in\overline C\setminus C$.
By core compactness choose an open neighbourhood $V$ of $x$
with $V\ll X$. The
[local surjection](core-compact-f-space-cozero-neighbourhood-surjection.md)
gives a closed set $S$ and a continuous map from $S$ to
[$\beta\mathbb N$](../spaces/stone-cech-naturals/index.md) taking
every value already on $S\cap V$.

Now $V\ll X$, so the [image theorem](way-below-countably-tight-image.md)
would give $\beta\mathbb N$ countable tightness, a
[contradiction](contains-beta-nat-implies-not-countable-tightness.md).
$\blacksquare$
