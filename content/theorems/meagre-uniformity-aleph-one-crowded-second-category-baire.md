---
name: 'Under $\mathrm{non}(\mathcal{M}) = \aleph_1$, Baire space has a crowded second-category subspace of cardinality $\aleph_1$'
kind: general
status: lean
axioms: [meagre-uniformity-aleph-one]
lean: TopologyByExample.CohenAndRandomTopology.meagreUniformityNumber_eq_aleph_one_exists_crowded_secondCategory_aleph_one
concerns:
  properties: [has-isolated-point, second-category, cardinality-aleph-one]
references:
- source: blass-2003-combinatorial-cardinal
  locator: §5
---
## Statement

Assume [$\mathrm{non}(\mathcal{M}) = \aleph_1$](../axioms/meagre-uniformity-aleph-one.md). There exists a subspace $S \subseteq \mathbb{N}^{\mathbb{N}}$ of cardinality $\aleph_1$ that has [no isolated points](../properties/has-isolated-point.md) and is [of second category](../properties/second-category.md) in itself.

## Proof

Since $\mathrm{non}(\mathcal{M}) = \aleph_1$, choose a non-meagre subset $A \subseteq \mathbb{N}^{\mathbb{N}}$ of cardinality $\aleph_1$. Let $\mathcal{B}$ be a countable base for $\mathbb{N}^{\mathbb{N}}$, let $\mathcal{B}_m = \{U \in \mathcal{B} : A \cap U \text{ is meagre in } \mathbb{N}^{\mathbb{N}}\}$, and put $W = \bigcup \mathcal{B}_m$. As a countable union of meagre sets, $A \cap W$ is meagre in $\mathbb{N}^{\mathbb{N}}$.

Define $S = A \setminus W$. Since $A \subseteq S \cup (A \cap W)$ and $A$ is non-meagre, $S$ is non-meagre in $\mathbb{N}^{\mathbb{N}}$; in particular $S$ is uncountable (as every countable subset of $\mathbb{N}^{\mathbb{N}}$ is meagre), so $|S| = \aleph_1$. Moreover, for every $U \in \mathcal{B}$ meeting $S$, the intersection $S \cap U$ is non-meagre in $\mathbb{N}^{\mathbb{N}}$ (otherwise $A \cap U \subseteq (S \cap U) \cup (A \cap W)$ would be meagre, forcing $U \subseteq W$ and contradicting $S \cap U \ne \emptyset$).

*No isolated points.* If $x \in S$ were isolated in $S$, there would be a basic open set $U \in \mathcal{B}$ with $S \cap U = \{x\}$, which is meagre in $\mathbb{N}^{\mathbb{N}}$, contradicting the local non-meagreness of $S$.

*Second category in itself.* Suppose for contradiction that $S = \bigcup_{n \in \mathbb{N}} F_n$ with each $F_n$ nowhere dense in $S$. Then each $F_n$ is also nowhere dense in $\mathbb{N}^{\mathbb{N}}$: if a nonempty basic open set $U \in \mathcal{B}$ lay inside $\overline{F_n}^{\mathbb{N}^{\mathbb{N}}}$, then $U$ would meet $F_n \subseteq S$, so $S \cap U$ would be a nonempty open subset of $S$ contained in $\overline{F_n}^S$, contradicting that $F_n$ is nowhere dense in $S$. Thus $S$ would be meagre in $\mathbb{N}^{\mathbb{N}}$, a contradiction. $\blacksquare$
