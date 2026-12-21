---
name: 'Under $\mathfrak{d} = \aleph_1$, Baire space has a non-Menger subspace of cardinality $\aleph_1$'
kind: general
status: lean
axioms: [dominating-number-aleph-one]
lean: TopologyByExample.CohenAndRandomTopology.dominatingNumber_eq_aleph_one_exists_not_menger_baire_aleph_one
concerns:
  properties: [menger, cardinality-aleph-one]
references:
- source: just-miller-scheepers-szeptycki-1995
  locator: Theorem 4.4
- source: tsaban-2017-selection
  locator: §2
---
## Statement

Assume [$\mathfrak{d} = \aleph_1$](../axioms/dominating-number-aleph-one.md). There exists a subspace $S \subseteq \mathbb{N}^{\mathbb{N}}$ of cardinality $\aleph_1$ that is [not Menger](../properties/menger.md).

## Proof

Since $\mathfrak{d} = \aleph_1$, choose a dominating family $D \subseteq \mathbb{N}^{\mathbb{N}}$ of cardinality $\aleph_1$. For each $n \in \mathbb{N}$, put $\mathcal{U}_n = \{D \cap \{f \in \mathbb{N}^{\mathbb{N}} : f(n) \le k\} : k \in \mathbb{N}\}$, which is an open cover of $D$.

Suppose for contradiction that $D$ is Menger. Partition $\mathbb{N}$ into pairwise disjoint infinite subsets $(I_m)_{m \in \mathbb{N}}$. Applying the Menger property of $D$ to the subsequence $(\mathcal{U}_n)_{n \in I_m}$ for each $m \in \mathbb{N}$ produces finite subfamilies $\mathcal{F}_n \subseteq \mathcal{U}_n$ ($n \in I_m$) whose union covers $D$. For each $n \in \mathbb{N}$, pick $g(n) \in \mathbb{N}$ larger than every bound $k$ appearing in $\mathcal{F}_n$. Then for every $f \in D$ and every $m \in \mathbb{N}$, there exists $n \in I_m$ with $f(n) \le g(n)$. Since the sets $I_m$ are pairwise disjoint, every $f \in D$ satisfies $f(n) \le g(n)$ for infinitely many $n \in \mathbb{N}$, so no member of $D$ eventually dominates $g + 1$, contradicting that $D$ is dominating. $\blacksquare$
