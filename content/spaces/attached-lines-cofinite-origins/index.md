---
name: Lines attached to the half-line with a cofinite set of origins
construction:
  operator: attached-lines
  args: [cofinite-origins]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AttachedLines TopologyByExample.CofiniteOrigins.Space
  module: TopologyByExample.Spaces.CofiniteOrigins
forms:
  subject: the space of lines attached to the half-line with a cofinite set of origins
---
## Definition

Let $X$ be the [half-line with a cofinite set of origins](../cofinite-origins/index.md).
[Attach a line](../../operators/attached-lines.md) at every point of $X$.
Thus a subset of $X\times\mathbb R$ is open precisely when its trace on
$X\times\{0\}$ is open in $X$ and its trace on each $\{x\}\times\mathbb R$
is open in the ordinary real line.

## Description

The base is [$T_1$](../cofinite-origins/t1.md) and
[locally contractible](../cofinite-origins/locally-contractible.md).
Attaching lines preserves [$T_1$](../../theorems/attached-lines-t1.md)
and [local contractibility](../../theorems/attached-lines-locally-contractible.md).
The resulting space is [semiregular](../../theorems/attached-lines-semiregular.md),
hence [semi-Hausdorff](../../theorems/t1-semiregular-implies-semi-hausdorff.md).
Local contractibility makes it
[locally simply connected](../../theorems/locally-contractible-implies-locally-simply-connected.md),
hence [$LC^1$](../../theorems/locally-simply-connected-implies-lc-one.md).

Local injective path connectedness would
[pass to the zero section](../../theorems/attached-lines-locally-injectively-path-connected-reflection.md),
where it [fails at the origins](../cofinite-origins/locally-injectively-path-connected.md).
