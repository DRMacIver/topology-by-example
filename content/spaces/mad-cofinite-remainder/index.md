---
name: Maximal almost disjoint family with cofinite neighbourhoods
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨TopologyByExample.MadCofinite.nat 0⟩"}
lean:
  type: TopologyByExample.MadCofinite.Space
  module: TopologyByExample.Spaces.MadCofinite
forms:
  subject: the space of a maximal almost disjoint family with cofinite neighbourhoods
---
## Definition

Let $\mathcal A$ be an uncountable [maximal almost disjoint
family](../../glossary/almost-disjoint-family-and-tower.md) of infinite subsets of $\mathbb N$, so distinct members of
$\mathcal A$ have finite intersection and every infinite subset of $\mathbb N$ meets some member of $\mathcal A$ in an
infinite set. Such a family is obtained by extending an uncountable almost disjoint family to a maximal one.

The underlying set is $X=\mathbb N\cup\{p_A:A\in\mathcal A\}$, with one point $p_A\notin\mathbb N$ for each
$A\in\mathcal A$. A set $U\subseteq X$ is open if, for every $A\in\mathcal A$ with $p_A\in U$,

- $p_B\in U$ for all but finitely many $B\in\mathcal A$, and
- $n\in U$ for all but finitely many $n\in A$.

These sets are closed under finite intersections and arbitrary unions. The points of $\mathbb N$ are isolated. Write
$P=\{p_A:A\in\mathcal A\}$. This is a closed set, and its subspace topology is the cofinite topology.

For an open set $U$ put
$$
U^\circ=U\setminus\bigcup\{B\in\mathcal A:p_B\notin U\}.
$$
If $U$ contains a point of $P$, then only finitely many $B$ are removed, and each of them meets every $A$ with
$p_A\in U$ in a finite set. So $U^\circ$ is open, and it contains the same points of $P$ as $U$. If $U\cap P$ is empty,
then $U^\circ\subseteq\mathbb N$ is open as well.

## Description

The space is [compact](compact.md), [coherent](coherent.md), [locally compact](locally-compact.md),
[semiregular](semiregular.md), [sequential](sequential.md) and [strongly Choquet](strongly-choquet.md). The closed set
$P$ makes it [not well-filtered](well-filtered.md). It is also [not KC](kc-space.md), and it
[has a retract that is not closed](closed-retracts.md).
