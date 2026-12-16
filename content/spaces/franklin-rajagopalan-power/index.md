---
name: Countable power of the Franklin–Rajagopalan space
aliases: []
construction:
  operator: countable-power
  args: [franklin-rajagopalan-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → TopologyByExample.FranklinRajagopalan"
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
forms:
  subject: the countable power of the Franklin–Rajagopalan space
---
## Definition

The space is the [countable power](../../operators/countable-power.md)
$X^{\mathbb{N}}$ of the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md)
$X$: the set of sequences in $X$ with the product topology.

## Description

The space $X$ is [Hausdorff](../franklin-rajagopalan-space/t2.md),
[separable](../franklin-rajagopalan-space/separable.md) and
[sequentially compact](../franklin-rajagopalan-space/sequentially-compact.md), and
a countable power is [Hausdorff](../../theorems/countable-power-t2.md),
[separable](../../theorems/countable-power-separable.md) or
[sequentially compact](../../theorems/countable-power-sequentially-compact.md)
exactly when the space is. So $X^{\mathbb{N}}$ has these three properties, and it
is countably compact, since
[sequentially compact spaces are countably compact](../../theorems/sequentially-compact-implies-countably-compact.md).
Since $X$ is [not compact](../franklin-rajagopalan-space/compact.md), the power is
not compact, since [a countable power is compact exactly when the space is](../../theorems/countable-power-compact.md),
and not weakly locally compact, since
[a countable power is weakly locally compact exactly when the space is compact](../../theorems/countable-power-weakly-locally-compact.md).
Being countably compact and not compact, it is not Lindelöf, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).

Whether it is first countable is [independent of ZFC](first-countable.md), as
for $X$. If $\mathfrak{t} = \aleph_1$, in particular under the
[continuum hypothesis](../../axioms/ch.md), it is a separable, first countable,
countably compact Hausdorff space that is neither compact nor weakly locally
compact.

It is [normal](normal.md) but [not completely normal](completely-normal.md).
