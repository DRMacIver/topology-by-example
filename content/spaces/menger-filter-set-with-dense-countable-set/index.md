---
name: A Menger filter in Cantor space with a dense countable set added
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SpikedFilter.Dense
  module: TopologyByExample.Spaces.SpikedHurewiczSet
forms:
  subject: a Menger filter in Cantor space with a dense countable set added
---
## Definition

Fix a [filter $\mathcal F$ on $\mathbb N$ with prescribed gaps and finite selections](../../theorems/gap-filter-finite-selections.md).
Identify subsets of $\mathbb N$ with points of the Cantor space $2^{\mathbb N}$, and let $A\subseteq 2^{\mathbb N}$ be the
set of members of $\mathcal F$. Let $Q$ be a countable dense subset of $2^{\mathbb N}$ and let $R$ be a countable dense subset of $(0,\infty)$. The space is the
subspace
$$
X=(A\times\{0\})\cup(Q\times R)
$$
of $2^{\mathbb N}\times\mathbb R$.

## Description

The added points are dense and none of them is isolated. The space is
[nowhere locally compact](nowhere-locally-compact.md) and [not Baire](baire.md). The copy of $A$ is closed. The space is [ω-Menger](omega-menger.md), but it has an open
$\omega$-cover [without a groupable ω-subcover](omega-choose-groupable.md).
