---
name: Existence of an NSV ccc tower
abbreviation: '$\mathsf{NSV}$'
negation: No NSV ccc tower exists
consistency: 'Consistent together with $\mathsf{MA}(\aleph_1)$ and $\mathfrak{c} = 2^{\aleph_1} = \aleph_2$ via a three-step ccc forcing over $L$ (Nyikos–Soukup–Veličković 1995, Theorem 0.6); its negation follows from $\mathsf{OCA} + \mathsf{MA}(\aleph_1)$ (Theorem 1.1).'
lean: TopologyByExample.OrdinalCombinatorics.ExistsNSVTower
references:
- source: nyikos-soukup-velickovic-1995
  locator: Theorem 0.6 and Section 2, pp. 14–16
  note: consistency together with $\mathsf{MA}(\aleph_1)$ via a three-step ccc forcing
- source: nyikos-soukup-velickovic-1995
  locator: Theorem 1.1, p. 13
  note: refuted by $\mathsf{OCA} + \mathsf{MA}(\aleph_1)$
---
## Statement

An *increasing $\omega_1$-tower* on $\mathbb{N}$ is a family $(A_\alpha)_{\alpha < \omega_1}$ of infinite subsets of $\mathbb{N}$ such that $A_\alpha \setminus A_\beta$ is finite and $A_\beta \setminus A_\alpha$ is infinite whenever $\alpha < \beta < \omega_1$. For each closed unbounded set $C \subseteq \omega_1$, let $P(A, C)$ be the partial order of pairs $(F_0, F_1)$ of finite sets of triples $(\xi, \alpha, k)$ with $\xi < \alpha$ in $C \cup \{\bot\}$ and $k \in \mathbb{N}$ whose associated basic sets $A_\alpha \setminus (A_\xi \cup \{0,\dots,k-1\})$ are pairwise disjoint between $F_0$ and $F_1$, ordered by coordinatewise inclusion.

The **NSV ccc tower principle** asserts that there exists an increasing $\omega_1$-tower $(A_\alpha)_{\alpha < \omega_1}$ on $\mathbb{N}$ such that the partial order $P(A, C)$ satisfies the countable chain condition for every closed unbounded subset $C \subseteq \omega_1$.
