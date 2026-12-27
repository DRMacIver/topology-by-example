---
name: "Second countability at infinity in KC spaces"
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.kc-space, ~arg1.second-countable, ~arg1.hemicompact, result.second-countable]
  - [~arg1.kc-space, ~result.second-countable, arg1.hemicompact]
status: lean
lean: TopologyByExample.Cardinals.onePoint_secondCountable
lean_proof: "⟨fun _ h k ↦ TopologyByExample.Cardinals.onePoint_secondCountable.mpr ⟨h, k⟩, fun _ h ↦ (TopologyByExample.Cardinals.onePoint_secondCountable.mp h).2⟩"
---
## Statement

For a [KC](../properties/kc-space.md) space $X$, the
[one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [second countable](../properties/second-countable.md)
if and only if $X$ is second countable and [hemicompact](../properties/hemicompact.md).

## Proof

A countable base restricts to one on $X$ and gives a countable
neighbourhood base at infinity. The complements of these neighbourhoods
form a cofinal family of compact sets, since each compact subset of $X$
is closed and its complement in $X^*$ is a neighbourhood of infinity.

Conversely the complements in $X^*$ of the members of a countable
cofinal family of compact sets give an open local base at infinity.
Together with a countable base of the open subspace $X$, this suffices. $\blacksquare$
