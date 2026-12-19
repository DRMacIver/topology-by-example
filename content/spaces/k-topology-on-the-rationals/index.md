---
name: K-topology on the rationals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RationalKSpace
  module: TopologyByExample.Spaces.LiphamRationalFibre
forms:
  subject: the K-topology on the rationals
---
## Definition

Let $K=\{1/n:n=1,2,\dots\}$ and for $r>0$ write $B(x,r)$ for the usual open ball
of radius $r$ about $x$ in $\mathbb{Q}$. In the **K-topology on the
rationals**, a set $U\subseteq\mathbb{Q}$ is open if each nonzero
$x\in U$ has a ball $B(x,r)\subseteq U$ and, whenever $0\in U$,
some $B(0,r)\setminus K$ lies in $U$. These conditions hold for
$\emptyset$ and $\mathbb{Q}$ and pass to arbitrary unions. For the
intersection of two open sets, take the smaller of the two radii at
each point.

## Description

The space is [countable](countable.md), [second countable](second-countable.md)
and [Hausdorff](t2.md). It is [totally disconnected](totally-disconnected.md)
and [functionally Hausdorff](functionally-hausdorff.md), yet
[$0$ and the closed set $K$ cannot be separated by disjoint open sets](regular.md).
The [rational K-topology on the real line](../rational-k-topology/index.md)
uses $\mathbb{R}$ as its underlying set and allows arbitrary sets of
rationals to be removed from Euclidean open sets.
