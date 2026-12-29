---
name: Open components in core-compact F-spaces of countable tightness
kind: implication
hypotheses: [f-space, core-compact, countable-tightness]
conclusion: open-components
status: lean
lean: TopologyByExample.FSpace.openComponents_of_coreCompact_tight
---
## Statement

A [core-compact](../properties/core-compact.md) [F-space](../properties/f-space.md)
of [countable tightness](../properties/countable-tightness.md) has
[open components](../properties/open-components.md).

## Proof

Under these hypotheses all
[cozero sets are closed](core-compact-f-space-countable-tightness-closed-cozeros.md).
Together with countable tightness this gives
[open components](closed-cozeros-countable-tightness-open-components.md).
$\blacksquare$

In particular, a [star-Lindelöf](../properties/star-lindelof.md) space
under these hypotheses is
[functionally countable](open-components-strongly-zero-dimensional-star-lindelof-imply-functionally-countable.md),
since it is [basically disconnected](core-compact-f-space-countable-tightness-imply-basically-disconnected.md)
and hence [strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).
