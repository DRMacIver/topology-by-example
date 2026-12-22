---
name: Interval with uncountably many isolated points attached to each point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨.leaf ⟨0, by norm_num⟩ 0⟩"}
  - {condition: nontrivial, status: lean, lean: "⟨⟨.leaf ⟨0, by norm_num⟩ 0, .leaf ⟨0, by norm_num⟩ 1, fun h ↦ zero_ne_one (TopologyByExample.IntervalLeaves.leaf.inj h).2⟩⟩"}
lean:
  type: TopologyByExample.IntervalLeaves
  module: TopologyByExample.Spaces.IntervalLeaves
forms:
  subject: the interval with uncountably many isolated points attached to each point
---
## Definition

Let $J=[0,5]$. For each $y\in J$ let $L_y=\{\ell_{y,a}:a\in\mathbb R\}$ be an uncountable set of further points, and let
$X=J\cup\bigcup_{y\in J}L_y$. Define $\pi\colon X\to J$ by $\pi(y)=y$ and $\pi(\ell_{y,a})=y$.

A set $W\subseteq X$ is open if for each $y\in W\cap J$ the following hold.

- The set $L_y\setminus W$ is countable.
- There are a Euclidean open neighbourhood $V$ of $y$ in $J$ and a countable $C\subseteq J$ with
  $\pi^{-1}(V\setminus C)\subseteq W$.

These sets are closed under finite intersections and arbitrary unions. The points $\ell_{y,a}$ are isolated. The map $\pi$
is continuous for the Euclidean topology of $J$.

## Description

The space is [Hausdorff](t2.md) and [semiregular](semiregular.md). Its
[countable subsets are closed](countable-sets-closed.md), so its
[compact subsets are finite](../../theorems/countable-sets-closed-implies-anticompact.md). It is
[strongly Choquet](strongly-choquet.md) and [strategically $k$-Menger](strategically-k-menger.md), but it is
[not Rothberger](rothberger.md).
