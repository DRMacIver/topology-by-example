---
name: Descending circles with cofinite fibres
construction: base
lean:
  type: TopologyByExample.CofiniteDescendingCircles.Space
  module: TopologyByExample.Spaces.CofiniteDescendingCircles
forms:
  subject: the space of descending circles with cofinite fibres
---
## Definition

Let $D$ be the [descending circles](../descending-circles/index.md) and
$L=(\mathbb N\times D\times [0,1])^{\mathbb N}$ a set of labels.
On $X=D\times L$ take as a basis the sets $q^{-1}(V)\setminus F$,
where $q$ projects onto $D$, the set $V$ is open in $D$ and $F$ is a
finite subset of $X$.

## Description

Deleting individual points makes the space [$T_1$](t1.md).
There are enough labels to lift paths with prescribed endpoints and
to lift contractions of small neighbourhoods. This preserves the distinction between
[contracting small neighbourhoods inside larger ones](lc.md) and
[having a basis of contractible open sets](locally-contractible.md).
