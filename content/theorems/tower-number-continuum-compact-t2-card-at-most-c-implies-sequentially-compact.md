---
name: 'Under $\mathfrak{t} = \mathfrak{c}$, compact Hausdorff spaces of cardinality at most continuum are sequentially compact'
kind: general
status: lean
axioms: [tower-number-continuum]
lean: TopologyByExample.CompactHausdorff.towerNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
concerns:
  properties: [compact, t2, cardinality-at-most-c, sequentially-compact]
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 3 (van Douwen), §3 and §6
  - source: blass-2003-combinatorial-cardinal
    locator: §6
---
## Statement

Assume that [$\mathfrak{t} = \mathfrak{c}$](../axioms/tower-number-continuum.md). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space of [cardinality at most continuum](../properties/cardinality-at-most-c.md) is [sequentially compact](../properties/sequentially-compact.md).

## Proof

In ZFC, if a compact Hausdorff space $X$ fails to be sequentially compact, then $|X| \ge 2^{\mathfrak{t}}$: starting from a sequence $(x_n)_{n \in \mathbb{N}}$ with no convergent subsequence, construct by transfinite recursion along ordinals $\alpha < \mathfrak{t}$ a binary tree $(A_s)_{s \in \{0,1\}^{<\mathfrak{t}}}$ of infinite subsets of $\mathbb{N}$ such that along each chain the sets decrease modulo finite sets, at each successor stage two distinct cluster points of $(x_n)_{n \in A_s}$ are separated by disjoint closed neighbourhoods yielding $A_{s\frown 0}$ and $A_{s\frown 1}$, and at every limit stage $\lambda < \mathfrak{t}$ the definition of the tower number $\mathfrak{t}$ supplies an infinite pseudo-intersection. Along each branch $f \in \{0,1\}^{\mathfrak{t}}$, the tail cluster sets have the finite intersection property in compact $X$, selecting pairwise distinct points $y_f \in X$ and establishing $2^{\mathfrak{t}} \le |X|$. When $\mathfrak{t} = \mathfrak{c}$, Cantor’s theorem gives $|X| \ge 2^{\mathfrak{c}} > \mathfrak{c}$, contradicting $|X| \le \mathfrak{c}$. $\blacksquare$
