---
name: "Ultrafilter refinement of the Cantor tree biconnected set"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamRefined.UltrafilterRefinement.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamRefined.UltrafilterRefinement.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamRefined.UltrafilterRefinement.nontrivial}
lean:
  type: TopologyByExample.LiphamRefined.UltrafilterRefinement
  module: TopologyByExample.Spaces.LiphamRefinedWitnesses
forms:
  subject: "the ultrafilter refinement of the Cantor tree biconnected set"
---
## Definition

Let $M$ be the
[Cantor tree biconnected set](../cantor-tree-biconnected-set/index.md), let
$D \subseteq M$ be its countable dense core, and fix a point
$p \in M \setminus D$. Choose a sequence in $M \setminus \{p\}$ converging to
$p$, and let $S$ be the set of its terms, a countably infinite set. A *free
ultrafilter on $S$* is a family $\mathcal{U}$ of infinite subsets of $S$, closed
under finite intersections and under supersets within $S$, which contains
exactly one of $A$ and $S \setminus A$ for every $A \subseteq S$. Fix such a
family.

The space $R$ has the same points as $M$. A set $W \subseteq R$ is open if it is
open in $M$ at each of its points other than $p$ (that is, $W \setminus \{p\}$
is contained in the interior of $W$ taken in $M$), and, in case $p \in W$, there
are an open neighbourhood $V$ of $p$ in $M$ and a set $A \in \mathcal{U}$ with
$$
V \setminus (S \setminus A) \subseteq W .
$$
These sets form a topology, because $\mathcal{U}$ is closed under finite
intersections and supersets.

The sets $V \setminus (S \setminus A)$, with $V$ an open neighbourhood of $p$ in
$M$ and $A \in \mathcal{U}$, are open: every point $y \ne p$ has a neighbourhood
in $M$ meeting $S$ in at most $y$. They form a base at $p$. Every open set of
$M$ is open in $R$, and the neighbourhoods of the points other than $p$ are the
same in both spaces.

## Description

Only one point of $M$ is changed: a neighbourhood of $p$ in $R$ need keep only
an ultrafilter-large part of the sequence. The space is still
[biconnected](biconnected.md) and [Lindelöf](lindelof.md) and is
[Hausdorff](t2.md) and [separable](separable.md), but it is
[not regular](regular.md) and [not first countable](first-countable.md) at $p$.
It has [no dispersion point](has-dispersion-point.md), although it
[has a countable dispersion set](has-countable-dispersion-set.md).
