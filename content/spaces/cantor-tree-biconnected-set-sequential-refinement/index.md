---
name: "Sequential refinement of the Cantor tree biconnected set"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamRefined.SequentialRefinement.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamRefined.SequentialRefinement.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamRefined.SequentialRefinement.nontrivial}
lean:
  type: TopologyByExample.LiphamRefined.SequentialRefinement
  module: TopologyByExample.Spaces.LiphamRefinedWitnesses
forms:
  subject: "the sequential refinement of the Cantor tree biconnected set"
---
## Definition

Let $M$ be the [Cantor tree biconnected set](../cantor-tree-biconnected-set/index.md), let $D$ be its
countable dense core, and fix a point $p \in M \setminus D$. Take a sequence of distinct points of
$M \setminus \{p\}$ converging to $p$, and let $S$ be its set of terms.

The space $X$ has the same points as $M$. A set $U \subseteq X$ is open if it is a neighbourhood in $M$
of each of its points other than $p$, and, when $p \in U$, there is a neighbourhood $V$ of $p$ in $M$
with $V \setminus S \subseteq U$. These sets form a topology: neighbourhoods of points $x \ne p$ are as
in $M$, and the sets $V \setminus S$ form a neighbourhood base at $p$. The topology is finer than that of
$M$, and $S$ is closed in $X$. The subspaces $X \setminus \{p\}$ and $X \setminus S$ are open and carry
their topologies from $M$.

## Description

The space is [Hausdorff](t2.md) and [second countable](second-countable.md), hence
[separable](separable.md) and [Lindelöf](lindelof.md), but it is [not regular](regular.md), and so
neither [normal](normal.md), [perfectly normal](perfectly-normal.md) nor
[paracompact](paracompact.md). It has the same connected subsets as $M$, so it is
[biconnected](biconnected.md), with [no dispersion point](has-dispersion-point.md) but a
[countable dispersion set](has-countable-dispersion-set.md). It is neither
[σ-compact](sigma-compact.md), [locally connected](locally-connected.md),
[homogeneous](homogeneous.md) nor [countable dense homogeneous](countable-dense-homogeneous.md).
