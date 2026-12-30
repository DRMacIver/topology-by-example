---
name: Countable power of the successor-tail ordinal
construction:
  operator: countable-power
  args: [successor-tail-omega-one]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "ℕ → TopologyByExample.OmegaOneEventualSuccessors.Space"
  module: TopologyByExample.Spaces.SuccessorTails.Tests
forms:
  subject: the countable power of the successor-tail ordinal
---
## Definition

Let $X$ be the [successor-tail topology on the first uncountable ordinal](../successor-tail-omega-one/index.md).
This is the space $X^{\mathbb N}$ of sequences of countable ordinals with the
[product topology](../../operators/countable-power.md).

## Description

The power has cardinality $\mathfrak c$ in ZFC. Binary sequences embed in it,
and $\aleph_1\leq\mathfrak c$ gives the reverse bound
$|X|^{\aleph_0}\leq\mathfrak c^{\aleph_0}=\mathfrak c$.

The power inherits [ω-boundedness](../../theorems/countable-power-omega-bounded.md),
[hyperconnectedness](../../theorems/countable-power-hyperconnected.md),
[punctiformity](../../theorems/countable-power-punctiform.md)
and [a KC square](../../theorems/countable-power-kc-square.md).
In particular every nonempty open set is dense, so the space is extremally
disconnected. The factor is
[nowhere locally compact](../successor-tail-omega-one/nowhere-locally-compact.md)
and nonempty, hence noncompact. Its power is therefore
[nowhere locally compact](../../theorems/countable-power-polish-clauses.md).

Maps from compactly generated spaces into the power
[cannot distinguish](results/compact-tests.md) this topology from the
[ordinary ordinal product](../omega-one-power/index.md).
