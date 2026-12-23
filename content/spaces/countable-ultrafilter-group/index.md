---
name: Countable Boolean group with a free ultrafilter topology
aliases: []
cross_ids: {}
construction: base
lean:
  type: TopologyByExample.CountableUltrafilterGroup
  module: TopologyByExample.Spaces.CountableUltrafilterGroup
forms:
  subject: the countable Boolean group with a free ultrafilter topology
---
## Definition

Fix a free ultrafilter $\mathcal{U}$ on $\mathbb{N}$. Let $G$ be the Boolean group of all finitely supported functions $\mathbb{N} \to \mathbb{Z}/2\mathbb{Z}$, written multiplicatively, and for $x \in G$ let $\operatorname{supp}(x) = \{n \in \mathbb{N} : x(n) \ne 0\}$ be its finite support. For each $A \in \mathcal{U}$, let
$$H_A = \{x \in G : \operatorname{supp}(x) \subseteq A\}.$$
Each $H_A$ is a subgroup of $G$ (since $\operatorname{supp}(xy) \subseteq \operatorname{supp}(x) \cup \operatorname{supp}(y)$ and $\operatorname{supp}(x^{-1}) = \operatorname{supp}(x)$), and $H_{A \cap B} \subseteq H_A \cap H_B$ for $A, B \in \mathcal{U}$. Because $G$ is abelian, the family $\{H_A : A \in \mathcal{U}\}$ forms a neighbourhood filter basis at the identity defining a group topology on $G$.

## Description

By construction, $G$ [admits a topological group structure](admits-topological-group-structure.md). It is [countable](countable.md) (being the set of finitely supported functions from $\mathbb{N}$ to a two-element group) and [Hausdorff](t2.md), yet [not discrete](discrete.md). It has [no nontrivial convergent sequence](has-nontrivial-convergent-sequence.md): any injective sequence converging to the identity would yield a countable basis for the free ultrafilter $\mathcal{U}$, which is impossible.
