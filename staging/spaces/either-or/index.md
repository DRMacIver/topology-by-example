---
name: "Either–or topology"
aliases: [either-or topology]
cross_ids:
  steen-seebach: [17]
  pi-base: S000014
construction:
  operator: sum
  args: [excluded-point-uncountable, finite-discrete]
lean:
  type: "TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool"
  module: TopologyByExample.Spaces.EitherOr
forms:
  subject: the either–or topology
---
## Definition

Let $E = \mathbb{R} \cup \{p\}$ carry the
[excluded point topology](../excluded-point-uncountable/index.md) with excluded point $p$: its
open sets are the whole space and the subsets of $\mathbb{R}$. Let $D = \{-1, 1\}$ be the
[two-point discrete space](../finite-discrete/index.md). The **either–or topology** is the
[disjoint sum](../../operators/sum.md) $E \sqcup D$.

Equivalently, it is the interval $[-1, 1]$ with the topology in which a set is open when either
it does not contain $0$ or it contains the open interval $(-1, 1)$. The two descriptions give
[the same space](results/interval-description.md): in the interval, $(-1, 1)$, $\{-1\}$ and
$\{1\}$ are open and partition the space, the point $0$ plays the part of the excluded point,
and the continuum many other points of $(-1, 1)$ play the part of the real numbers.

## Description

Each point other than the excluded point is isolated, so the space has continuum many isolated
points and is [not separable](../../theorems/sum-separable.md); it does not even satisfy the
[countable chain condition](../../theorems/sum-countable-chain-condition.md). Yet the only open
set containing the excluded point is the whole of $E$, so any open cover has a member containing
$E$ and the space is [compact](../../theorems/sum-compact.md). The subspace obtained by removing
the excluded point is discrete and uncountable, so it is not Lindelöf: a compact space can have
an open subspace that is not Lindelöf.

The space is [T₀](../../theorems/sum-t0.md) but [not T₁](../../theorems/sum-t1.md), since the
closure of an isolated point $x$ of $E$ is $\{x, p\}$. It is [normal](../../theorems/sum-normal.md), since every nonempty closed subset of $E$
contains $p$, so that two disjoint closed sets cannot both meet $E$, and it is even
[completely normal](../../theorems/sum-completely-normal.md). Yet it is [not regular](../../theorems/sum-regular.md), as the closed set
$\{p\}$ and a point of $\mathbb{R}$ have no disjoint neighbourhoods, and it is
[not perfectly normal](../../theorems/sum-perfectly-normal.md). It is
[semiregular](../../theorems/sum-semiregular.md): every proper subset of $\mathbb{R}$ is a
regular open set of $E$, and so is $E$ itself, so the singletons of $\mathbb{R}$ and the set $E$
form a base of regular open sets there. It is
[not extremally disconnected](../../theorems/sum-extremally-disconnected.md), since the closure
of a nonempty proper open subset of $\mathbb{R}$ contains $p$ and is not open. It is
[first countable](../../theorems/sum-first-countable.md),
[sequentially compact](../../theorems/sum-sequentially-compact.md) and
[scattered](../../theorems/sum-scattered.md).
