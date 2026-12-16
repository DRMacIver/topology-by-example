---
name: Power-set block tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle13
forms:
  subject: the power-set block tree
---
## Definition

Use the [tree of uncountable blocks](../../theorems/large-block-trees.md)
with alphabet $A=\mathcal P(\mathbb R)$. Its points are the reduced words in the
generators $a_i$ for $i\in A$ and their inverses. A set is open
when its trace on each star $\{g\}\cup\{ga_i:i\in A\}$ is open
in the [block topology](../../theorems/uncountable-hyperconnected-block.md),
with $g$ corresponding to $*$ and $ga_i$ to $i$.
Use ultrafilters with a [common member of size at most continuum](../../theorems/separation-common-support.md).

## Description

This [uniquely homogeneous](uniquely-homogeneous.md)
[cut-point space](cut-point-space.md) has cardinality
[$2^{\mathfrak c}$](cardinality-2-to-c.md).
Every [countable set is closed](countable-sets-closed.md).
The [density](density-at-most-c.md) exceeds the continuum and there
is a [closed discrete set](closed-discrete-continuum.md) of full size.
The space is [neither weakly Lindelöf](weakly-lindelof.md)
[nor meta-Lindelöf](meta-lindelof.md).
