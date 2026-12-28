---
name: The rationals refined by the intersection of two maximal codense ideals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwoIdealRationals.Space
  module: TopologyByExample.Spaces.TwoIdealRationals
forms:
  subject: the rationals refined by the intersection of two maximal codense ideals
---
## Definition

Choose [disjoint dense sets](../../theorems/omega-resolvable-countable-pi-character-test.md)
$D_0,D_1$ in the ordinary [rationals](../rationals/index.md). For each
$i\in\{0,1\}$, [extend](../../theorems/maximal-codense-ideals.md)
the ideal of subsets of $\mathbb Q\setminus D_i$ to a
[maximal codense ideal](../../glossary/maximal-codense-ideal.md)
$\mathcal M_i$.

Give $\mathbb Q$ the topology with basis all $U\setminus E$ where $U$
is ordinarily open and $E\in\mathcal M_0\cap\mathcal M_1$. These sets
include $\mathbb Q$ and are closed under finite intersections since
both ideals are closed under finite unions.

## Description

The resulting [countable](countable.md) [submetrizable](submetrizable.md)
space admits [two disjoint dense sets](resolvable.md)
but [no three](omega-resolvable.md).
