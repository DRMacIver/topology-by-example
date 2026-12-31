---
name: Rigid graph with a dispersion point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SequenceApex.Space
  module: TopologyByExample.Spaces.SequenceApex
forms:
  subject: the rigid graph with a dispersion point
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be [Cantor space](../cantor-set/index.md)
and $Z$ the one-point compactification of $C\times\mathbb R$, with
apex $p$. A point $(q,t)$ has *label* $q$ and *height* $t$.
Choose a dense sequence $(q_n)$ in $C$ and put $D=\{q_n:n\in\mathbb N\}$.
Let $H$ be a countable dense subset of $\mathbb R$ containing $\mathbb N$.

Choose a partial graph in $C\times\mathbb R$ by the rule below.
Each *entry* consists of a point $x=(q,t)$ with $q\notin D$ and
two sequences $s_0,s_1$ in $D\times H$ converging to $x$ in $Z$.
An entry occupies label $q$ and may reserve one further label,
possibly $q$ itself.

A sequence $d=((a_n,b_n))$ of pairs in $Z$ *predicts* $y$ at an
entry if, for every open neighbourhood $V$ of $y$, some open
$O\subseteq Z$ contains tails of both sequences of the entry and
satisfies $a_n\in O\Rightarrow b_n\in V$ for all $n$.

Use the following three families of choices. A choice is required
only if it can be made with both labels outside any prescribed set
of fewer than $\mathfrak c$ labels.

1. For each pair of open sets $U,V\subseteq Z$, choose an entry
   with $s_1$ entirely in $U$ and $s_0$ entirely in $V$.
2. For each $G_\delta$ subset $G$ of the strip, choose an entry
   with point in $G$. Repeat this choice $\mathfrak c$ times.
3. For each sequence $d$ of pairs, choose an entry at which $d$
   predicts a point of the strip different from the entry's point.
   Reserve the predicted point's label.

Make the choices so that different entries [occupy different labels and none
occupies a label reserved by another](results/choices.md). The chosen points
form the *graph*, which has at most one point on each vertical line
$\{q\}\times\mathbb R$. Let $X$ consist of the graph and $p$.
The two external sequences for each chosen point are those of
its entry. At $p$ use twice the same sequence $(q_{k(n)},n)$,
where $k\colon\mathbb N\to\mathbb N$ takes each value infinitely often.
All these sequences lie in $D\times H$, which misses $X$ since the labels of
the chosen points are outside $D$. Give $X$ the
[refinement by these external sequences](../../theorems/external-sequences-closure.md).
Thus a basic neighbourhood of $x$ is $\{x\}\cup(O\cap X)$ for an
open $O\subseteq Z$ containing both assigned tails.

## Description

The graph is [dense in $Z$](results/large-projections.md). The space is connected, and
the apex is a [dispersion point](has-dispersion-point.md). Every [convergent sequence](sequentially-discrete.md)
is eventually constant, yet the space is [Baire](baire.md),
[completely regular](completely-regular.md) and
[Pytkeev](pytkeev.md). It has a [countable π-base](countable-pi-weight.md)
and every nonempty open set contains a
[closed discrete set of size continuum](closed-discrete-continuum.md).

There are [continuum many nonconstant continuous self-maps](results/how-many.md).
Each one [fixes some points and sends all others to the apex](results/maps.md).
Even on an open subspace a continuous injection into $X$ must be
[the inclusion](results/local-rigidity.md).
