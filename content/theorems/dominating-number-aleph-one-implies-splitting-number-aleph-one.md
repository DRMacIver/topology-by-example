---
name: '$\mathfrak{d} = \aleph_1$ implies $\mathfrak{s} = \aleph_1$'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.dominatingNumber_eq_aleph_one_implies_splittingNumber_eq_aleph_one
axiom_implication:
  hypothesis: dominating-number-aleph-one
  conclusion: splitting-number-aleph-one
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen), Theorem 3.3, p. 116
- source: blass-2003-combinatorial-cardinal
  locator: §3, Theorem 3.3
---
## Statement

[$\mathfrak{d} = \aleph_1$](../axioms/dominating-number-aleph-one.md) implies [$\mathfrak{s} = \aleph_1$](../axioms/splitting-number-aleph-one.md).

## Proof

Given a dominating family $\mathcal{D} \subseteq \mathbb{N}^{\mathbb{N}}$, each $f \in \mathcal{D}$ defines a strictly increasing sequence $(n_k)_{k \in \mathbb{N}}$ by $n_0 = 0$ and $n_{k+1} = \max(n_k + 1, f(n_k) + 1)$. Putting $S_f = \bigcup_{k \in \mathbb{N}} [n_{2k}, n_{2k+1})$ produces a splitting family $\{S_f : f \in \mathcal{D}\}$ of cardinality at most $|\mathcal{D}|$: for any infinite set $A \subseteq \mathbb{N}$, the next-element function $h_A(n) = \min\{a \in A : a > n\}$ is eventually dominated by some $f \in \mathcal{D}$, so for all sufficiently large $k$ we have $n_k < h_A(n_k) \le f(n_k) < n_{k+1}$, ensuring that $A$ meets $[n_k, n_{k+1})$ for all sufficiently large $k$ and therefore meets both $S_f$ and $\mathbb{N} \setminus S_f$ infinitely often. Hence $\mathfrak{s} \le \mathfrak{d}$. Together with $\mathfrak{d} = \aleph_1$ and [$\aleph_1 \le \mathfrak{s}$](bounding-dominating-splitting-numbers.md), this gives $\mathfrak{s} = \aleph_1$. $\blacksquare$
