---
name: Sequence attached to the free ultrafilter topology
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeAt.nontrivial_of_left}
lean:
  type: TopologyByExample.SequenceWedge.Free
  module: TopologyByExample.Spaces.SequenceWedgeExamples
forms:
  subject: the sequence attached to the free ultrafilter topology
---
## Definition

Give $Y=\mathbb N$ the [free ultrafilter topology](../free-ultrafilter-topology/index.md)
and take a disjoint set $D=\{d_0,d_1,\ldots\}$. Identify $0\in Y$
with the limit of a convergent sequence with isolated terms $d_n$.
Thus $U\subseteq Y\cup D$ is open if $U\cap Y$ is open in $Y$ and
$D\setminus U$ is finite whenever $0\in U$.

## Description

This [countable](countable.md) [$T_1$](t1.md) space is
[submaximal](submaximal.md). As in the
[cofinite example](../sequence-wedge-cofinite/index.md),
the cozero set $D$ has [no cozero complement](cozero-complemented.md).
