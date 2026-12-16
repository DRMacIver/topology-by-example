---
name: "Finite support extension of the single ultrafilter space"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "⟨⟨TopologyByExample.FiniteSupportExtension.vertex ∅, TopologyByExample.FiniteSupportExtension.vertex {TopologyByExample.SingleUltrafilter.point (Filter.hyperfilter ℕ)}, by simp⟩⟩"}
lean:
  type: "TopologyByExample.FiniteSupportExtension.SingleFilter"
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
forms:
  subject: "the finite support extension of the single ultrafilter space"
---
## Definition

Let $Y$ be a topological space. The finite support extension of $Y$ consists of the points of $Y$
together with a vertex $v_F$ for every finite set $F \subseteq Y$, including the empty set. Write
$\operatorname{supp}(y) = \{y\}$ and $\operatorname{supp}(v_F) = F$. A set $U$ is open when
$U \cap Y$ is open in $Y$ and, whenever $v_F \in U$, every point $p$ with
$\operatorname{supp}(p) \subseteq F$ lies in $U$.

Here $Y$ is the [single ultrafilter space](../single-ultrafilter/index.md) on the natural numbers.

## Description

The space $Y$ embeds as an open subspace, and any two points have a common specialisation, the
vertex on the union of their supports; so the space is [ultraconnected](ultraconnected.md).

The space is [countable](countable.md) and [scattered](scattered.md), its compact subsets are
[finite](anticompact.md), but it is
[not locally connected](locally-connected.md).
