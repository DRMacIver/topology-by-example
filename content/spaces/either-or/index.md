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
  module: TopologyByExample.Spaces.General.Bundle14
forms:
  subject: the either–or topology
---
## Definition

Let $E = \mathbb{R} \cup \{p\}$ carry the
[excluded point topology](../excluded-point-uncountable/index.md) with excluded point $p$: its
open sets are the whole space and the subsets of $\mathbb{R}$. Let $D = \{-1, 1\}$ be the
[two-point discrete space](../finite-discrete/index.md). The **either–or topology** is the
[disjoint sum](../../operators/sum.md) $E \sqcup D$.

The topology is classically described on the interval $[-1, 1]$: a set is open when it either
does not contain $0$ or contains the open interval $(-1, 1)$. This is
[the same space](results/interval-description.md). In the interval, the sets $(-1, 1)$,
$\{-1\}$ and $\{1\}$ are open and partition the space; the point $0$ plays the part of the
excluded point, and the other points of $(-1, 1)$, continuum many, the part of the real
numbers.

## Description

Every point other than the excluded point is isolated, so the space has continuum many isolated
points and is [not separable](../../theorems/sum-separable.md); it does not even satisfy the
[countable chain condition](../../theorems/sum-countable-chain-condition.md). Yet every open set
containing the excluded point $p$ contains all of $E$, so any open cover has a member containing
$E$, and finitely many further members cover the two points of $D$: the space is
[compact](../../theorems/sum-compact.md). Removing $p$ leaves an open subspace, $\mathbb{R} \sqcup D$,
that is discrete and uncountable, and it is not Lindelöf, since its cover by singletons has no
countable subcover. A compact space can therefore have an open subspace that is not Lindelöf.

The space is [T₀](../../theorems/sum-t0.md) but [not T₁](../../theorems/sum-t1.md), since the
closure of an isolated point $x$ of $E$ is $\{x, p\}$. It is
[normal](../../theorems/sum-normal.md), since every nonempty closed subset of $E$ contains $p$,
so that two disjoint closed sets cannot both meet $E$, and it is even
[completely normal](../../theorems/sum-completely-normal.md). Yet it is
[not regular](../../theorems/sum-regular.md), as the closed set $\{p\}$ and a point of
$\mathbb{R}$ have no disjoint neighbourhoods, and it is
[not perfectly normal](../../theorems/sum-perfectly-normal.md). It is
[semiregular](../../theorems/sum-semiregular.md): every proper subset of $\mathbb{R}$ is a
regular open set of $E$, and so is $E$ itself, so the singletons of $\mathbb{R}$ and the set $E$
form a base of regular open sets there. It is
[not extremally disconnected](../../theorems/sum-extremally-disconnected.md), since the closure
of a nonempty proper open subset of $\mathbb{R}$ contains $p$ and is not open. It is
[first countable](../../theorems/sum-first-countable.md),
[sequentially compact](../../theorems/sum-sequentially-compact.md) and
[scattered](../../theorems/sum-scattered.md).
