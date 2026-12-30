---
name: Lines with labelled origins
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Alpha.LabelledOrigins.Point
  module: TopologyByExample.Spaces.AlphaSymmetricOriginsExample
references:
  - {source: van-douwen-1993-anti-hausdorff, locator: 'Lemmas 7.2–7.5, pp. 153–155', note: 'The countable labelling of the family.'}
forms:
  subject: the space of lines with labelled origins
---
## Definition

Fix an infinite maximal almost-disjoint family $\mathcal M$ of
infinite subsets of $\mathbb N$. Thus distinct members meet in
finite sets and every infinite subset of $\mathbb N$ meets some
member infinitely. Choose the family with a
[labelling](../../theorems/countable-slicing-of-mad-family.md)
by natural numbers such that every set meeting infinitely many
members in infinite sets does so for infinitely many members of
each label.

Write $\mathcal A$ and $\mathcal B$ for the members labelled
$0$ and $1$, respectively, and put
$$
\mathcal I=\{S\subseteq\mathbb N: S\cap A\text{ is finite for all }A\in\mathcal A\}.
$$
Every member of $\mathcal B$ belongs to $\mathcal I$. The members
of $\mathcal I$ are precisely the sets
[converging to zero](../labelled-almost-disjoint-space/results/convergence.md)
in the space of the labelled family.

Take $\mathbb N\times\mathbb R$. For each $U$ write
$U_b=\{t:(b,t)\in U\}$. A set $U$ is open if every $U_b$ is
open in the usual real topology and, whenever $U$ is nonempty,
for each $S\in\mathcal I$ there is an open interval $V$ about
zero such that
$$
V\subseteq U_b\quad\text{for all but finitely many }b\in S.
$$
For a nonempty intersection of two open sets, intersect their
intervals and take the union of the finite exceptional sets.
For a nonempty union use the intervals of one nonempty member.
This defines a topology.

## Description

The common intervals make the space
[Fréchet–Urysohn](frechet-urysohn.md) even at the origins.
It is [symmetrizable](symmetrizable.md), [coherent](coherent.md)
and [hyperconnected](hyperconnected.md), with a
[countable network](countable-network.md). It satisfies
[$\alpha_4$](alpha-4.md) and [fails $\alpha_3$](alpha-3.md).
Every countable deletion leaves a
[nontrivial hyperconnected subspace](has-countable-dispersion-set.md).
