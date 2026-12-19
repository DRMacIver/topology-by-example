---
name: Lines attached to the fan of lines with repeated origins
construction:
  operator: attached-lines
  args: [split-line-fan]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AttachedLines TopologyByExample.SplitLineFan.Space
  module: TopologyByExample.Spaces.SplitLineFan
forms:
  subject: the space of lines attached to the fan of lines with repeated origins
---
## Definition

Let $X$ be the [fan of lines with repeated origins](../split-line-fan/index.md).
[Attach a line](../../operators/attached-lines.md) at every point of $X$.
Thus a subset of $X\times\mathbb R$ is open precisely when its trace
on $X\times\{0\}$ is open in $X$ and its trace on each $\{x\}\times\mathbb R$
is open in the ordinary real line.

## Description

The fan is [$T_1$](../split-line-fan/t1.md),
[weakly first countable](../split-line-fan/weakly-first-countable.md)
and [locally path connected](../split-line-fan/locally-path-connected.md).
Attaching lines preserves
[$T_1$](../../theorems/attached-lines-t1.md),
[weak first countability](../../theorems/attached-lines-weakly-first-countable.md)
and [local path connectedness](../../theorems/attached-lines-locally-path-connected.md).
The resulting space is also
[semiregular](../../theorems/attached-lines-semiregular.md), hence
[semi-Hausdorff](../../theorems/t1-semiregular-implies-semi-hausdorff.md).
It fails $\alpha_4$ since that property
[would pass to the fan](../../theorems/attached-lines-alpha-4-reflects.md),
where it [fails at the apex](../split-line-fan/alpha-4.md).
