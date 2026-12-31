---
name: A line attached to the space of separable corkscrew sequences
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CorkscrewWithLine.Space
  module: TopologyByExample.Spaces.CorkscrewWithLine
forms:
  subject: the space of separable corkscrew sequences with an attached line
---
## Definition

Let $C$ be the space of
[separable corkscrew sequences](../separable-corkscrew-sequences/index.md).
Write $a$ and $b$ for the upper and lower ends of the Jones chain
used to construct $C$, and let $p=(a,a,\ldots)\in C$. Attach a
[real line](../real-line/index.md) at $p$ by taking the subspace
$$
X=(C\times\{0\})\cup(\{p\}\times\mathbb R)
\quad\text{of } C\times\mathbb R.
$$

## Description

The space is [first countable](first-countable.md),
[regular](regular.md) and [separable](separable.md). It satisfies
the [countable chain condition](countable-chain-condition.md),
yet the punctured line is a
[cozero set with no cozero complement](cozero-complemented.md).
Thus the [cozero complementation theorem for completely regular spaces](../../theorems/completely-regular-countable-chain-condition-implies-cozero-complemented.md)
can fail if complete regularity is weakened to regularity.
