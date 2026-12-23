---
name: Countable Boolean group with a free ultrafilter topology
aliases: []
cross_ids: {}
construction: base
lean:
  type: TopologyByExample.CountableUltrafilterGroup
  module: TopologyByExample.Spaces.TinyBundle005
forms:
  subject: the countable Boolean group with a free ultrafilter topology
---
## Definition

An *ultrafilter* on $\mathbb{N}$ is a family $\mathcal{U}$ of nonempty subsets of $\mathbb{N}$ that is closed
under supersets and finite intersections and contains $A$ or $\mathbb{N} \setminus A$ for every
$A \subseteq \mathbb{N}$. It is *free* if it contains every cofinite set. Fix a free ultrafilter $\mathcal{U}$.

Let $G$ be the group of finitely supported functions $\mathbb{N} \to \mathbb{Z}/2\mathbb{Z}$ under pointwise
addition, and for $x \in G$ let $\operatorname{supp}(x) = \{n : x(n) \ne 0\}$. For $A \in \mathcal{U}$ put
$$H_A = \{x \in G : \operatorname{supp}(x) \subseteq A\}.$$
Each $H_A$ is a subgroup, and $H_A \cap H_B = H_{A \cap B}$. As $G$ is abelian, these subgroups form a
neighbourhood base at $0$ for a unique group topology on $G$, in which the cosets $x + H_A$ are the basic open
sets.

## Description

The space is [countable](countable.md) and [Hausdorff](t2.md) and
[admits a topological group structure](admits-topological-group-structure.md). It is
[not discrete](discrete.md), but it has
[no nontrivial convergent sequence](has-nontrivial-convergent-sequence.md), because a free ultrafilter on
$\mathbb{N}$ has no countable base.
