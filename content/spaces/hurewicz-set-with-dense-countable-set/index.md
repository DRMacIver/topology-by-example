---
name: A Hurewicz set of reals with a dense countable set added
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SpikedHurewiczSet.Dense
  module: TopologyByExample.Spaces.SpikedHurewiczSet
forms:
  subject: a Hurewicz set of reals with a dense countable set added
---
## Definition

Let $A\subseteq\mathbb R$ be a set which is not [$\sigma$-compact](../../properties/sigma-compact.md) and all of
whose finite powers are [Hurewicz](../../theorems/selection-principles.md). Such [sets exist](../../theorems/hurewicz-finite-power-real-example.md). Let $Q$ be a countable dense subset of $\mathbb R$ and let $R$ be a countable dense subset of $(0,\infty)$. The space is the
subspace
$$
X=(A\times\{0\})\cup(Q\times R)
$$
of $\mathbb R\times\mathbb R$.

## Description

The added points are dense and none of them is isolated. The space is
[nowhere locally compact](nowhere-locally-compact.md) and [not Baire](baire.md). The copy of $A$ is closed. The space is [ω-Menger](omega-menger.md) and has [groupable
ω-subcovers](omega-choose-groupable.md), but it is [not $\sigma$-compact](sigma-compact.md).
