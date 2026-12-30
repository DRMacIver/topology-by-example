---
name: Line of limits of a labelled family
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Alpha.LabelledLine.Point
  module: TopologyByExample.Spaces.AlphaSymmetricExample
references:
  - {source: van-douwen-1993-anti-hausdorff, locator: 'Lemmas 7.2–7.5, pp. 153–155', note: 'The countable labelling of the family.'}
forms:
  subject: the line of limits of a labelled family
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

On the disjoint union $\mathbb N\sqcup\mathbb R$, declare $U$
open when $U\cap\mathbb R$ is open in the usual real topology
and, if this trace is nonempty, $S\setminus U$ is finite for
every $S\in\mathcal I$. This is a topology since finite unions of
finite exceptional sets are finite. Every natural number is
isolated, including the copy of $0$.

## Description

This [symmetrizable](symmetrizable.md)
[Fréchet–Urysohn](frechet-urysohn.md) space with a
[countable network](countable-network.md) has
[$\alpha_4$](alpha-4.md) and [fails $\alpha_3$](alpha-3.md).
It is [sober](sober.md) and has a
[countable dispersion set](has-countable-dispersion-set.md),
but [fails coherence](coherent.md).
