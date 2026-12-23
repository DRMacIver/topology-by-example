---
name: 'Layered space of coded points for a set of cardinality greater than $\mathfrak c$ and at most $2^{\mathfrak c}$'
family: layered-coded-points
hypothesis: [medium]
order: 2
witness: {M: 'Set ℝ'}
witness_proofs:
  medium: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]; exact ⟨Cardinal.cantor _, le_rfl⟩'
example: '$\mathcal P(\mathbb R)$'
example_name: 'the layered space of coded points for the set $\mathcal P(\mathbb R)$'
construction: base
lean:
  module: TopologyByExample.Spaces.CodedPoints
forms:
  subject: 'the layered space of coded points for a set of cardinality greater than $\mathfrak c$ and at most $2^{\mathfrak c}$'
---
## Definition

Take the [layered space of coded points](../../families/layered-coded-points/index.md) for a set $M$ of cardinality greater than $\mathfrak c$ and at most $2^{\mathfrak c}$, for example for $M=\mathcal P(\mathbb R)$.

## Description

The space has [cardinality at most $2^{\mathfrak c}$](../../families/layered-coded-points/values/cardinality-power.md) but [more than $\mathfrak c$ points](../../families/layered-coded-points/values/cardinality-not-c.md). It is [completely regular](../../families/layered-coded-points/values/completely-regular.md), [connected](../../families/layered-coded-points/values/connected.md) and [locally connected](../../families/layered-coded-points/values/locally-connected.md), but it has [no countable dispersion set](../../families/layered-coded-points/values/has-countable-dispersion-set.md). It satisfies the [countable chain condition](../../families/layered-coded-points/values/countable-chain-condition.md), and it is [anticompact](../../families/layered-coded-points/values/anticompact.md). It is neither [separable](../../families/layered-coded-points/values/separable.md) nor [countably tight](../../families/layered-coded-points/values/countable-tightness.md), and it is neither [metacompact](../../families/layered-coded-points/values/metacompact.md) nor [countably paracompact](../../families/layered-coded-points/values/countably-paracompact.md). It is a [$G_\delta$ space](../../families/layered-coded-points/values/gdelta-space.md), so it is [countably metacompact](../../theorems/gdelta-space-implies-countably-metacompact.md). It is [meagre in itself](../../families/layered-coded-points/values/second-category.md).
