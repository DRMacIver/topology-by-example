---
name: A free ultrafilter in Cantor space
aliases: [Free ultrafilter as a family of sets]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ReznichenkoUltrafilter.nontrivial, lean_proof: '(TopologyByExample.ReznichenkoUltrafilter.nontrivial Filter.hyperfilter_le_cofinite).to_nonempty'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ReznichenkoUltrafilter.nontrivial, lean_proof: 'TopologyByExample.ReznichenkoUltrafilter.nontrivial Filter.hyperfilter_le_cofinite'}
lean:
  type: TopologyByExample.ReznichenkoUltrafilter.Space (Filter.hyperfilter ℕ)
  module: TopologyByExample.Theorems.ReznichenkoUltrafilter
forms:
  subject: the free ultrafilter in Cantor space
---
## Definition

Fix a free ultrafilter $p$ on $\mathbb N$. Thus $p$ is a family of
infinite subsets of $\mathbb N$ closed under supersets and finite
intersections, containing exactly one of $D$ and $\mathbb N\setminus D$
for every $D\subseteq\mathbb N$.

Take $X=p$ as a space of sets, identifying each member with its
characteristic function in $\{0,1\}^{\mathbb N}$ and using the subspace
topology. A basic neighbourhood of $x$ fixes membership and nonmembership
of finitely many indices in agreement with $x$.

## Description

The space is [second countable](second-countable.md) and
[metrizable](metrizable.md). The [coordinate cover](omega-choose-groupable.md)
catches each finite subset of $X$ in one of its members, but no
subfamily is a groupable $\omega$-cover. In particular $X$ cannot be
[σ-compact](../../theorems/sigma-compact-implies-omega-choose-groupable.md).

The same coordinate tests give [two-valued functions](../../theorems/ultrafilter-pointwise-reznichenko.md)
that obstruct the Reznichenko property of
[$C_p(X)$](../cp-free-ultrafilter-in-cantor-space/index.md).
