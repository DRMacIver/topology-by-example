---
name: A Hurewicz set of reals with isolated points added
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SpikedHurewiczSet.Isolated
  module: TopologyByExample.Spaces.SpikedHurewiczSet
forms:
  subject: a Hurewicz set of reals with isolated points added
---
## Definition

Let $A\subseteq\mathbb R$ be a set which is not [$\sigma$-compact](../../properties/sigma-compact.md) and all of
whose finite powers are Hurewicz. Such [sets exist](../../theorems/hurewicz-finite-power-real-example.md). Let $(d_i)_{i\in\mathbb N}$ be a sequence whose terms form a dense subset of $\mathbb R$. The space is the subspace
$$
X=(A\times\{0\})\cup\Bigl\{\bigl(d_i,\tfrac1{n+1}\bigr):i\le n\Bigr\}
$$
of $\mathbb R\times\mathbb R$.

## Description

There are finitely many added points at each height $\frac1{n+1}$, so they are
[isolated](has-isolated-point.md), and they accumulate at every point of $A\times\{0\}$. They make the space
[Baire](baire.md). The copy of $A$ is closed. The space is [ω-Menger](omega-menger.md) and has [groupable
ω-subcovers](omega-choose-groupable.md), but it is [not $\sigma$-compact](sigma-compact.md).
