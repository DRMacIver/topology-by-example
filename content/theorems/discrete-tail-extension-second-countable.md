---
name: 'Second countability of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.second-countable, arg1.countable]
  - [~result.second-countable, arg1.first-countable]
  - [~arg1.countable, ~arg1.first-countable, result.second-countable]
status: lean
lean: TopologyByExample.DiscreteTailExtension.secondCountable_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.DiscreteTailExtension.secondCountable_iff.mp h).1,
  fun h ↦ (TopologyByExample.DiscreteTailExtension.secondCountable_iff.mp h).2,
  fun h k ↦ TopologyByExample.DiscreteTailExtension.secondCountable_iff.mpr ⟨h, k⟩⟩
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [second countable](../properties/second-countable.md)
if and only if $X$ is [countable](../properties/countable.md) and
[first countable](../properties/first-countable.md).

## Proof

A countable base contains every open singleton, in particular each
singleton in the first row. Thus $X$ is countable. The traces on
the roots give a countable base of $X$, so it is also first countable.

Conversely, under the two stated assumptions the extension is
[countable](discrete-tail-extension-countable.md) and
[first countable](discrete-tail-extension-first-countable.md).
Combining countable open neighbourhood bases at all points gives a
countable base. $\blacksquare$
