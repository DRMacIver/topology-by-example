---
name: "One-point compactification of the rationals"
aliases: ['$\mathbb{Q}^*$']
cross_ids:
  steen-seebach: [35]
  pi-base: S000029
construction:
  operator: one-point-compactification
  args: [rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.OpcRationals.nontrivial}
lean:
  type: OnePoint ℚ
  module: TopologyByExample.Spaces.RealAndMetric.Bundle09
forms:
  subject: the one-point compactification of the rationals
---
## Definition

Let $\mathbb{Q}$ carry its usual topology, the subspace topology of the
Euclidean line, and let $\infty$ be a point not in $\mathbb{Q}$. The space is
the [one-point compactification](../../operators/one-point-compactification.md)
$X^* = \mathbb{Q} \cup \{\infty\}$ of $\mathbb{Q}$: a set $W \subseteq X^*$ is
open when $W \cap \mathbb{Q}$ is open in $\mathbb{Q}$ and, in case
$\infty \in W$, the set $\mathbb{Q} \setminus W$ is compact. Compact subsets of
$\mathbb{Q}$ are closed, since $\mathbb{Q}$ is Hausdorff, so the open sets
containing $\infty$ are exactly the sets $\{\infty\} \cup (\mathbb{Q} \setminus K)$
with $K \subseteq \mathbb{Q}$ compact. The set $\mathbb{Q}$ is open in $X^*$
and carries its usual topology as a subspace.

## Description

Compact subsets of $\mathbb{Q}$ are thin:
[every one has empty interior](../rationals/results/compact-sets-have-empty-interior.md).
So an open set containing $\infty$ omits only a thin part of $\mathbb{Q}$, and
[every neighbourhood of $\infty$ is dense](results/neighbourhoods-of-infinity-dense.md).

The space is [compact](../../theorems/one-point-compactification-compact.md) and
[T₁](../../theorems/one-point-compactification-t1.md), but it is not Hausdorff, since
$\mathbb{Q}$ is [not weakly locally compact](../rationals/weakly-locally-compact.md) and
[a one-point compactification is Hausdorff exactly when the space is Hausdorff and weakly locally compact](../../theorems/one-point-compactification-t2.md):
no rational can be separated from $\infty$ by disjoint open sets. In fact
[every continuous map from $X^*$ to a Hausdorff space is constant](results/continuous-maps-constant.md),
so the space is [strongly connected](strongly-connected.md), although it has disjoint
nonempty open sets and so is not hyperconnected. Removing the single point $\infty$
leaves the totally disconnected space $\mathbb{Q}$:
[$\infty$ is a dispersion point](results/dispersion-point.md). An open set containing
$\infty$ is dense, so the interior of its closure is the whole space: the only regular
open set containing $\infty$ is the whole space, and $X^*$ is
[not semiregular](semiregular.md).

At $\infty$ the space is [not first countable](first-countable.md), yet it is sequentially
compact, since
[the one-point compactification of a first countable space is sequentially compact](../../theorems/one-point-compactification-first-countable-sequentially-compact.md).
It is [countable](countable.md) with [no isolated point](has-isolated-point.md), so it is
not of second category, by the theorem that
[a countable T₁ space of second category has an isolated point](../../theorems/countable-t1-second-category-implies-isolated-point.md).
