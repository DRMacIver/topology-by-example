---
name: 'The dominating number is $\aleph_1$'
abbreviation: '$\mathfrak{d} = \aleph_1$'
negation: '$\mathfrak{d} > \aleph_1$'
consistency: '$\mathfrak{d} = \aleph_1$ follows from CH and holds in the random real model; its negation holds in the Cohen real model and under $\mathsf{MA}(\aleph_1)$. Both statements are consistent relative to ZFC.'
lean: TopologyByExample.CardinalCharacteristics.dominatingNumber = Cardinal.aleph 1
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen), §3, pp. 114–116
  note: the dominating number and its elementary bounds
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen), Theorem 5.1, p. 127
  note: 'consistency of $\mathfrak{d} = \aleph_1$, taking $\kappa = \lambda = \aleph_1$ (or under CH)'
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen), Theorem 5.1, p. 127
  note: 'consistency of the negation, taking $\lambda = \aleph_2$'
- source: blass-2003-combinatorial-cardinal
  locator: §2 and §11
  note: 'dominating number in Cichoń’s diagram and its separation across Cohen and random models'
---
## Statement

For functions $f, g : \mathbb{N} \to \mathbb{N}$, write $f \le^* g$, and say that $g$ *eventually dominates* $f$, if $f(n) \le g(n)$ for all but finitely many $n \in \mathbb{N}$. A family $\mathcal{D} \subseteq \mathbb{N}^{\mathbb{N}}$ is *dominating* if every function in $\mathbb{N}^{\mathbb{N}}$ is eventually dominated by some member of $\mathcal{D}$. The *dominating number* $\mathfrak{d}$ is the least cardinality of a dominating family in $\mathbb{N}^{\mathbb{N}}$.

The axiom **$\mathfrak{d} = \aleph_1$** states that $\mathfrak{d} = \aleph_1$. Since [$\aleph_1 \le \mathfrak{b} \le \mathfrak{d} \le \mathfrak{c}$](../theorems/bounding-dominating-splitting-numbers.md), it holds if and only if there is a dominating family of cardinality $\aleph_1$, and its negation is $\mathfrak{d} > \aleph_1$. It follows from the [continuum hypothesis](ch.md) via [$\mathrm{CH} \Rightarrow \mathfrak{d} = \aleph_1$](../theorems/ch-implies-dominating-number-aleph-one.md) and implies [$\mathfrak{b} = \aleph_1$](bounding-number-aleph-one.md), [$\mathfrak{s} = \aleph_1$](splitting-number-aleph-one.md), and [$\mathrm{cov}(\mathcal{M}) = \aleph_1$](meagre-covering-aleph-one.md).
