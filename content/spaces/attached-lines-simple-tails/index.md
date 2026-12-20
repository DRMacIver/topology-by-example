---
name: Lines attached to the common endpoint space over sequences of infinite support
construction:
  operator: attached-lines
  args: [simple-tails]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AttachedLines TopologyByExample.SimpleTails.Space
  module: TopologyByExample.Spaces.SimpleTails
forms:
  subject: the space of lines attached to the common endpoint space over sequences of infinite support
---
## Definition

Let $X$ be the [space with a common endpoint over sequences of infinite support](../simple-tails/index.md).
[Attach a line](../../operators/attached-lines.md) at every point of $X$.
Thus a subset of $X\times\mathbb R$ is open precisely when its trace on
$X\times\{0\}$ is open in $X$ and its trace on each $\{x\}\times\mathbb R$
is open in the ordinary real line.

## Description

The base is [$k_2$-Hausdorff](../simple-tails/k2-hausdorff.md) and
[locally simply connected](../simple-tails/locally-simply-connected.md).
Attaching lines preserves the
[$k_2$-Hausdorff property](../../theorems/attached-lines-k2-hausdorff.md)
and [local simple connectedness](../../theorems/attached-lines-locally-simply-connected.md).
In particular the resulting space is
[$LC^1$](../../theorems/locally-simply-connected-implies-lc-one.md).

Both spaces have [unique sequential limits](../../theorems/k2-hausdorff-implies-unique-sequential-limits.md),
hence are [$T_1$](../../theorems/unique-sequential-limits-implies-t1.md).
The space with attached lines is [semiregular](../../theorems/attached-lines-semiregular.md),
hence [semi-Hausdorff](../../theorems/t1-semiregular-implies-semi-hausdorff.md).
Local arc connectedness would
[pass to the zero section](../../theorems/attached-lines-locally-arc-connected-reflection.md),
where it [fails at the common endpoint](../simple-tails/locally-arc-connected.md).
