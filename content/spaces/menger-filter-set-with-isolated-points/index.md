---
name: A Menger filter in Cantor space with isolated points added
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SpikedFilter.Isolated
  module: TopologyByExample.Spaces.SpikedHurewiczSet
forms:
  subject: a Menger filter in Cantor space with isolated points added
---
## Definition

Fix a [filter $\mathcal F$ on $\mathbb N$ with prescribed gaps and finite selections](../../theorems/gap-filter-finite-selections.md).
Identify subsets of $\mathbb N$ with points of the Cantor space $2^{\mathbb N}$, and let $A\subseteq 2^{\mathbb N}$ be the
set of members of $\mathcal F$. Let $(d_i)_{i\in\mathbb N}$ be a sequence whose terms form a dense subset of $2^{\mathbb N}$. The space is the subspace
$$
X=(A\times\{0\})\cup\Bigl\{\bigl(d_i,\tfrac1{n+1}\bigr):i\le n\Bigr\}
$$
of $2^{\mathbb N}\times\mathbb R$.

## Description

There are finitely many added points at each height $\frac1{n+1}$, so they are
[isolated](has-isolated-point.md), and they accumulate at every point of $A\times\{0\}$. They make the space
[Baire](baire.md). The copy of $A$ is closed. The space is [ω-Menger](omega-menger.md), but it has an open
$\omega$-cover [without a groupable ω-subcover](omega-choose-groupable.md).
