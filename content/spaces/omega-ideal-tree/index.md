---
name: The rigid marked dispersion tree refined by an intersection of maximal codense ideals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OmegaIdealTree.Space
  module: TopologyByExample.Spaces.OmegaIdealTree
forms:
  subject: the rigid marked dispersion tree refined by an intersection of maximal codense ideals
---
## Definition

Let $X$ be the [rigid marked dispersion tree over the natural numbers](../marker-tree-nat-rigid/index.md).
It is [metrizable](../marker-tree-nat-rigid/completely-metrizable.md)
and [connected](../marker-tree-nat-rigid/has-dispersion-point.md)
with more than one point. Thus it has no isolated points, since
an isolated point would give a proper nonempty clopen singleton.
Every nonempty open set is therefore infinite, as $X$ is T₁.
By the [test for ω-resolvability](../../theorems/omega-resolvable-countable-pi-character-test.md),
we can choose pairwise disjoint dense sets $D_0,D_1,\ldots$ in $X$.

For each $n$, [extend](../../theorems/maximal-codense-ideals.md)
the ideal of subsets of $X\setminus D_n$ to a
[maximal codense ideal](../../glossary/maximal-codense-ideal.md)
$\mathcal M_n$. Put $\mathcal I=\bigcap_n\mathcal M_n$
and give $X$ the topology with basis all $U\setminus E$ for $U$
open in the original topology and $E\in\mathcal I$.

## Description

This [submetrizable](submetrizable.md) space is [nodec](nodec.md)
and [ω-resolvable](omega-resolvable.md). It retains
[a dispersion point](has-dispersion-point.md),
[rigidity](rigid.md) and the [fixed-point property](fixed-point-property.md).
