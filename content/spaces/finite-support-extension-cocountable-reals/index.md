---
name: "Finite support extension of the cocountable reals"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.FiniteSupportExtension.CocountableReals"
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle08
forms:
  subject: "the finite support extension of the cocountable reals"
---
## Definition

Let $Y$ be a topological space. The finite support extension of $Y$ consists of the points of $Y$
together with a vertex $v_F$ for every finite set $F \subseteq Y$, including the empty set. Write
$\operatorname{supp}(y) = \{y\}$ and $\operatorname{supp}(v_F) = F$. A set $U$ is open when
$U \cap Y$ is open in $Y$ and, whenever $v_F \in U$, every point $p$ with
$\operatorname{supp}(p) \subseteq F$ lies in $U$.

Here $Y$ is the [real line with the cocountable topology](../cocountable-reals/index.md).

## Description

The space $Y$ embeds as an open subspace, and any two points have a common specialisation, the
vertex on the union of their supports; so the space is [ultraconnected](ultraconnected.md).

The conditions defining open sets are preserved by countable intersections, so the space is a
[P-space](p-space.md); its compact subsets are [finite](anticompact.md). It does not have
[countable tightness](countable-tightness.md).
