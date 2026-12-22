---
name: Under CH, compact Hausdorff spaces of cardinality at most continuum are sequentially
  compact
kind: implication
hypotheses:
- compact
- t2
- cardinality-at-most-c
conclusion: sequentially-compact
status: lean
axioms:
- ch
lean: TopologyByExample.CompactHausdorff.ch_compact_t2_cardAtMostContinuum_sequentiallyCompact
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen)
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space of [cardinality at most continuum](../properties/cardinality-at-most-c.md) is [sequentially compact](../properties/sequentially-compact.md).

## Proof

In ZFC, any compact Hausdorff space $X$ admitting a sequence $(x_n)_{n \in \mathbb{N}}$ with no convergent subsequence has cardinality at least $2^{\aleph_1}$: by transfinite recursion along countable ordinals $\alpha < \omega_1$, build a binary tree $(A_s)_{s \in \{0,1\}^{<\omega_1}}$ of infinite subsets of $\mathbb{N}$ such that at each successor stage two distinct cluster points of $(x_n)_{n \in A_s}$ are separated by disjoint closed neighbourhoods yielding $A_{s\frown 0}$ and $A_{s\frown 1}$, while at countable limit stages countable diagonalization provides an infinite pseudo-intersection. Along each branch $f \in \{0,1\}^{\omega_1}$, the tail cluster sets have the finite intersection property in compact $X$, selecting pairwise distinct points $y_f \in X$ and giving $2^{\aleph_1} \le |X|$. Under the continuum hypothesis $\mathfrak{c} = \aleph_1$, this forces $|X| \ge 2^{\mathfrak{c}} > \mathfrak{c}$, contradicting $|X| \le \mathfrak{c}$. $\blacksquare$
