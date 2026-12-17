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

Let $B = \mathbb{R} \sqcup \mathbb{R}$ and $\Lambda = \mathbb{N}^B$. For each function $\lambda \in \Lambda$, the uncountable set $B$ is the union of the countably many fibres $\lambda^{-1}(n)$ ($n \in \mathbb{N}$), so at least one fibre is uncountable; choose $g(\lambda) \in \mathbb{N}$ such that
$$A_\lambda = \{b \in B : \lambda(b) = g(\lambda)\}$$
is uncountable.

The underlying set is $X = B \sqcup P$, where $P = \{p_\lambda : \lambda \in \Lambda\}$ is a disjoint copy of $\Lambda$. We call the elements of $B$ the *lower points* and the elements of $P$ the *upper points*. Every lower point $b \in B$ is isolated. At each upper point $p_\lambda$, a neighbourhood base consists of the sets
$$\{p_\lambda\} \cup (A_\lambda \setminus C), \qquad C \subseteq B \text{ countable}.$$
These sets together with the singletons $\{b\}$ ($b \in B$) form a base for a topology on $X$: the intersection of two basic neighbourhoods at a fixed upper point $p_\lambda$ has the same form (taking the union of the two countable sets removed), while any point shared by basic neighbourhoods of two distinct upper points lies in $B$ and is therefore isolated.

## Description

The space is [T₁](t1.md) and [scattered](scattered.md), but
[not countably metacompact](countably-metacompact.md).
It is [not Hausdorff](t2.md), and its [compact subsets are finite](anticompact.md).
Its [cardinality is $2^{\mathfrak c}$](cardinality-at-most-2-to-c.md).
