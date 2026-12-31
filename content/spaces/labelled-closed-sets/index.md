---
name: Labelled closed sets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LabelledClosed.Point
  module: TopologyByExample.Spaces.AlphaProductsNoethClosed
forms:
  subject: the space of labelled closed sets
---
## Definition

Choose an infinite maximal almost-disjoint family $\mathcal M$ of
infinite subsets of $\mathbb N$. Distinct members intersect in finite sets,
and every infinite subset of $\mathbb N$ meets some member in an infinite set.
Call $S\subseteq\mathbb N$ *positive* if it meets infinitely many members
of $\mathcal M$ in infinite sets.

Take $\mathcal M$ with a [labelling](../../theorems/countable-slicing-of-mad-family.md)
by natural numbers such that for each label, infinitely many members with
that label meet any given positive set in infinite sets.
Write $\mathcal A$ and $\mathcal B$ for the families with labels $0$ and $1$.

Give $\mathbb N$ the topology with basic open sets
$$
\mathbb N\setminus\left(E\cup
\bigcup_{A\in F}(A\setminus\{0\})\right),
$$
where $E\subseteq\mathbb N$ and $F\subseteq\mathcal A$ are finite.
These sets include $\mathbb N$ and are closed under finite intersections.

## Description

This [$T_1$](t1.md) space is [hyperconnected](hyperconnected.md).
Every discrete subspace is [finite](no-infinite-discrete-subspace.md).
The space is [strongly Fréchet–Urysohn](strongly-frechet-urysohn.md)
but [fails $\alpha_3$](alpha-3.md) at $0$.
