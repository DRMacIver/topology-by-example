---
name: 'Countable sets have Lindelöf closure when the one-point compactification is a W-space'
kind: general
concerns:
  properties: [locally-relatively-compact, w-space, countable, lindelof]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.WSpace.lindelof_closure
---
## Statement

Suppose $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
and its [one-point compactification](../operators/one-point-compactification.md)
is a [$W$-space](../properties/w-space.md). The closure of any
[countable](../properties/countable.md) subset of $X$ is
[Lindelöf](../properties/lindelof.md).

## Proof

For a countable $A\subseteq X$ there are only countably many finite
histories in $A$. The
[compact sets excluded after those histories](one-point-w-space-compact-moves.md)
cover $\overline A$ by applying the result to singletons. Thus
$\overline A$ is a closed subset of a countable union of compact
sets. $\blacksquare$
