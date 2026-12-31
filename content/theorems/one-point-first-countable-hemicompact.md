---
name: 'First countability and hemicompactness at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.first-countable, ~arg1.locally-relatively-compact, arg1.hemicompact]
  - [~arg1.hemicompact, ~arg1.countably-paracompact, ~arg1.first-countable, result.first-countable]
status: lean
lean: TopologyByExample.OnePointTests.countable_infty_iff
lean_proof: >-
  ⟨fun h l ↦ @TopologyByExample.OnePointTests.first_relative X t h l,
  fun h c ↦ (@TopologyByExample.OnePointTests.base_paracompact X t h c).first⟩
---
## Statement

If $X$ is
[locally relatively compact](../properties/locally-relatively-compact.md)
and its [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [first countable](../properties/first-countable.md), then $X$ is
[hemicompact](../properties/hemicompact.md).

If $X$ is hemicompact, [countably paracompact](../properties/countably-paracompact.md)
and first countable, then $X^*$ is first countable.

## Proof

In both cases we use the
[countable base test](one-point-countable-base-compact-closure.md).
It suffices to show that compact subsets of $X$ have compact closure.
In a locally relatively compact space, cover the compact set by finitely
many open sets with compact closure. Its closure is a closed subset
of the resulting finite union of compact sets.

For the last assertion, hemicompactness makes $X$
[$\sigma$-compact](hemicompact-implies-sigma-compact.md) and hence
Lindelöf. The closure of a compact subset is
[countably compact](countably-paracompact-compact-closure-countably-compact.md)
and, being closed, Lindelöf, hence
[compact](lindelof-countably-compact-implies-compact.md). $\blacksquare$
