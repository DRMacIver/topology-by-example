---
name: Existence of a $\sigma$-centred NSV tower
abbreviation: '$\mathsf{NSV}_{\sigma}$'
negation: No $\sigma$-centred NSV tower exists
consistency: 'Consistent together with a binary Souslin tree, $\mathsf{MA}(\sigma\text{-centred})$, $\neg\mathrm{CH}$, and $\mathfrak{c} = 2^{\aleph_1} = \aleph_2$ via a three-step forcing over $L$; its negation follows from $\mathsf{OCA} + \mathsf{MA}(\aleph_1)$. Both are consistent relative to ZFC.'
lean: TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower
references:
- source: nyikos-soukup-velickovic-1995
  locator: Theorem 0.6 and Lemma 2.1, pp. 14–16
  note: 'consistency: equivalence of sigma-centred and ccc NSV posets under MA and three-step forcing construction'
---
## Statement

An *increasing $\omega_1$-tower* on $\mathbb{N}$ is a family $(A_\alpha)_{\alpha < \omega_1}$ of infinite subsets of $\mathbb{N}$ such that $A_\alpha \setminus A_\beta$ is finite and $A_\beta \setminus A_\alpha$ is infinite whenever $\alpha < \beta < \omega_1$. For each closed unbounded set $C \subseteq \omega_1$, let $P(A, C)$ be the partial order of pairs $(F_0, F_1)$ of finite sets of triples $(\xi, \alpha, k)$ with $\xi < \alpha$ not separated by any element of $C$ and $k \in \mathbb{N}$ whose associated basic sets $(A_\alpha \setminus A_\xi) \setminus \{0, \dots, k-1\}$ are pairwise disjoint between $F_0$ and $F_1$, ordered by coordinatewise inclusion.

The **$\sigma$-centred NSV tower principle** asserts that there exists an increasing $\omega_1$-tower $(A_\alpha)_{\alpha < \omega_1}$ on $\mathbb{N}$ such that the partial order $P(A, C)$ is $\sigma$-centred for every closed unbounded subset $C \subseteq \omega_1$.
