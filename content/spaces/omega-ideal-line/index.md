---
name: The real line refined by an intersection of maximal codense ideals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OmegaIdealLine.Space
  module: TopologyByExample.Spaces.OmegaIdealLine
forms:
  subject: the real line refined by an intersection of maximal codense ideals
---
## Definition

Let $X$ be the ordinary [real line](../real-line/index.md).
Choose pairwise disjoint dense sets $D_0,D_1,\ldots$ in $X$.
They exist by the
[test for ω-resolvability](../../theorems/omega-resolvable-countable-pi-character-test.md),
since every real point has a countable neighbourhood base and every
nonempty open set is infinite.

For each $n$, [extend](../../theorems/maximal-codense-ideals.md)
the ideal of subsets of $X\setminus D_n$ to a
[maximal codense ideal](../../glossary/maximal-codense-ideal.md)
$\mathcal M_n$. Put $\mathcal I=\bigcap_n\mathcal M_n$
and give $X$ the topology with basis all $U\setminus E$ for $U$
open in the original topology and $E\in\mathcal I$.

## Description

The refinement is a [submetrizable](submetrizable.md)
[cut-point space](cut-point-space.md) which is both [nodec](nodec.md)
and [ω-resolvable](omega-resolvable.md).
