---
name: Cocountable fibre attachment
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.CocountableFibre.RealSpace
  module: TopologyByExample.Spaces.CocountableFibreProperties
forms:
  subject: the cocountable fibre attachment
---
## Definition

Let $B=\mathbb R\sqcup\mathbb R$ and $I=\mathbb N^B$.
For each $i\in I$, choose $g(i)\in\mathbb N$ such that
$A_i=\{b\in B:i(b)=g(i)\}$ is uncountable. Such a value exists because
$B$ is uncountable and is the union of the countably many fibres of $i$.
The underlying set is $X=B\sqcup\{p_i:i\in I\}$.
Every point of $B$ is isolated. A neighbourhood base at $p_i$ consists of
$$\{p_i\}\cup(A_i\setminus C),\qquad C\subseteq B\text{ countable}.$$
Finite intersections of these neighbourhoods at a fixed upper point have the
same form; intersections at distinct upper points lie in the discrete set $B$.
Thus they define a topology.

## Description

The space is [T₁](t1.md) and [scattered](scattered.md), but
[not countably metacompact](countably-metacompact.md).
It is [not Hausdorff](t2.md), and its [compact subsets are finite](anticompact.md).
Its [cardinality is $2^{\mathfrak c}$](cardinality-at-most-2-to-c.md).
