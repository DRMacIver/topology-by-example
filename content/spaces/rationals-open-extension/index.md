---
name: Rationals with a focal point
aliases: [open extension of the rationals, rationals extended by a focal point]
forms:
  subject: the open extension of the rationals
cross_ids:
  pi-base: S000050
construction:
  operator: open-extension
  args: [rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.OpenExtension ℚ"
  module: TopologyByExample.Operators.SparseTwin001
---
## Definition

Let $\mathbb{Q}$ carry its usual topology, and let $p$ be a point not in $\mathbb{Q}$. The space
is the [open extension](../../operators/open-extension.md) $\mathbb{Q}^{\triangledown}$ of the
[rationals](../rationals/index.md): the set $\mathbb{Q} \cup \{p\}$ whose open sets are the
open sets of $\mathbb{Q}$ together with the whole space. So $\mathbb{Q}$ is an open subspace
with its usual topology, and the only neighbourhood of the *focal point* $p$ is the whole space.

## Description

Everything happens at the focal point. Every sequence converges to $p$, since its only
neighbourhood is the whole space, and every open cover contains the whole space. So the space is
[compact](../../theorems/open-extension-compact.md) and
[sequentially compact](../../theorems/open-extension-sequentially-compact.md). The point $p$ is
closed and lies in the closure of every nonempty set, so any two nonempty closed sets meet at $p$:
the space is [ultraconnected](../../theorems/open-extension-ultraconnected.md), and
[normal](../../theorems/open-extension-normal.md) for that reason, but
[not regular](../../theorems/open-extension-not-regular.md), since $p$ and a rational $q$ have no
disjoint neighbourhoods. It keeps the countability of $\mathbb{Q}$: it is
[second countable](../../theorems/open-extension-second-countable.md).

Away from $p$ the space is the totally disconnected $\mathbb{Q}$, yet the whole space is
[path connected](../../theorems/open-extension-path-connected.md) through $p$. It is
[semiregular](../../theorems/open-extension-semiregular.md): a regular open subset of $\mathbb{Q}$
that is not dense stays regular open in $\mathbb{Q}^{\triangledown}$, and these sets, together
with the whole space, form a base. The open extension of the
[two-point indiscrete space](../indiscrete-pair-open-extension/index.md) is not semiregular, so
the open extension of a semiregular space need not be semiregular; for $\mathbb{Q}$, which is
regular and not hyperconnected, it is.
