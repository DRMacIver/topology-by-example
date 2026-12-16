---
name: "One-point compactification of the Arens–Fort space"
aliases: []
cross_ids:
  pi-base: S000165
construction:
  operator: one-point-compactification
  args: [arens-fort-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "OnePoint TopologyByExample.ArensFort"
  module: TopologyByExample.Spaces.RealAndMetric.Bundle05
forms:
  subject: the one-point compactification of the Arens–Fort space
---
## Definition

Let $X$ be the [Arens–Fort space](../arens-fort-space/index.md): the set
$\mathbb{N} \times \mathbb{N}$ with the point $p = (0, 0)$ and the columns
$C_m = \{m\} \times \mathbb{N}$, in which a set is open if it does not contain $p$, or
if it contains $p$ and all but finitely many points of all but finitely many columns.
The space is its [one-point compactification](../../operators/one-point-compactification.md)
$X^* = X \cup \{\infty\}$: a set $W \subseteq X^*$ is open when $W \cap X$ is open in
$X$ and, in case $\infty \in W$, the set $X \setminus W$ is compact.

[Every compact subset of $X$ is finite](results/compact-sets-finite.md), so the open
sets containing $\infty$ are the sets $\{\infty\} \cup (X \setminus F)$ with
$F \subseteq X$ finite.

## Description

The space $X^*$ is [compact](../../theorems/one-point-compactification-compact.md) and
[countable](../../theorems/one-point-compactification-countable.md), and it is
[T₁](../../theorems/one-point-compactification-t1.md), since $X$ is. It is not
Hausdorff, since
[a one-point compactification is Hausdorff exactly when the space is Hausdorff and weakly locally compact](../../theorems/one-point-compactification-t2.md),
and $p$ has no compact neighbourhood in $X$, since its neighbourhoods are infinite and
[every compact subset of $X$ is finite](results/compact-sets-finite.md). Concretely, $p$ and $\infty$ have no
disjoint neighbourhoods: a neighbourhood of $\infty$ omits only finitely many points of
$X$, while a neighbourhood of $p$ is infinite.

Since [regular open sets containing $\infty$ contain $p$](results/regular-open-sets-contain-p.md),
the space is [not semiregular](semiregular.md). Being countable and compact, it is
sequentially compact, by the theorem that
[compact countable spaces are sequentially compact](../../theorems/compact-countable-implies-sequentially-compact.md),
although it is not Hausdorff.
