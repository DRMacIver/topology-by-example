---
name: A nowhere-separable Suslin line
aliases:
- Suslin line
- Souslin line
construction: base
requires:
- binary-souslin-tree
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
forms:
  subject: the selected Suslin line
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 6 (Todorčević), pp. 251–252 and 266–272
---
## Definition

Assume [that a normal binary Souslin tree exists](../../axioms/binary-souslin-tree.md). Order its nodes lexicographically, placing a terminating symbol between the two binary letters, take the Dedekind completion, and remove its two endpoints; the resulting conditionally complete dense linear order $L$ without endpoints is [nonseparable and satisfies the countable chain condition](../../theorems/binary-souslin-tree-line.md).

By Zorn's lemma, choose a maximal pairwise disjoint family $\mathcal{U}$ of nonempty separable open subsets of $L$. By the countable chain condition, $\mathcal{U}$ is countable. Choosing a countable dense subset of each member of $\mathcal{U}$ shows that $\bigcup \mathcal{U}$ is separable; since $L$ is nonseparable, $\bigcup \mathcal{U}$ cannot be dense in $L$. Therefore the open set $L \setminus \overline{\bigcup \mathcal{U}}$ is nonempty, and since $L$ is densely ordered without endpoints, we may choose $a < b$ in $L$ with
$$(a, b) \subseteq L \setminus \overline{\bigcup \mathcal{U}}.$$
The space $S = (a, b)$ carries the inherited linear order and its order topology (which coincides with the subspace topology from $L$, because $(a, b)$ is open in $L$).

Every nonempty open subinterval of $S$ is nonseparable: a separable one would be a nonempty separable open subset of $L$ disjoint from every member of $\mathcal{U}$, contradicting maximality. Since $S$ is a nonempty open interval in a conditionally complete dense linear order without endpoints, $S$ is itself densely ordered, has no least or greatest element, and is conditionally complete (every nonempty subset bounded above has a supremum in $S$, and every nonempty subset bounded below has an infimum in $S$).

## Description

The space $S$ is [linearly orderable](linearly-orderable.md), [connected](connected.md) and [locally connected](results/locally-connected.md), yet [totally path disconnected](totally-path-disconnected.md) and [not biconnected](results/biconnected.md). It [satisfies the countable chain condition](results/countable-chain-condition.md) and is [first countable](results/first-countable.md), [perfectly normal](perfectly-normal.md), [weakly locally compact](weakly-locally-compact.md) and [σ-compact](sigma-compact.md), with [cardinality $\mathfrak{c}$](cardinality-c.md). It is [not separable](separable.md), [not compact](compact.md) and has [no σ-locally finite base](results/sigma-locally-finite-base.md).
