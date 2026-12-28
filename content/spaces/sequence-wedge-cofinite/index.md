---
name: Sequence attached to the cofinite natural numbers
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeAt.nontrivial_of_left}
lean:
  type: TopologyByExample.SequenceWedge.FiniteComplement
  module: TopologyByExample.Spaces.SequenceWedgeExamples
forms:
  subject: the sequence attached to the cofinite natural numbers
---
## Definition

Let $Y$ be the [cofinite natural numbers](../cofinite-naturals/index.md)
and let $D=\{d_0,d_1,\ldots\}$ be a disjoint set. In $Y\cup D$ a
set $U$ is open if its trace on $Y$ is open in $Y$ and, whenever
$0\in U$, the set $D\setminus U$ is finite. This is the wedge
identifying $0\in Y$ with the limit of a convergent sequence whose
isolated terms are the points of $D$.

## Description

The space is [compact](compact.md), [countable](countable.md) and
[$T_1$](t1.md). The isolated terms form a cozero set with
[no cozero complement](cozero-complemented.md).
