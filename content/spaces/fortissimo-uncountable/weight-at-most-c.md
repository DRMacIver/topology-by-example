---
value: true
status: lean
lean: TopologyByExample.Fortissimo.weightAtMostContinuum
lean_proof: TopologyByExample.Fortissimo.weightAtMostContinuum (by change Cardinal.mk (Option ℝ) ≤ Cardinal.continuum; rw [Cardinal.mk_option, Cardinal.mk_real, Cardinal.add_eq_left Cardinal.aleph0_le_continuum (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)])
---
The representative with ordinary points indexed by $\mathbb{R}$ has [cardinality $\mathfrak{c}$](cardinality-c.md). The only non-isolated point is the added point, and every open neighbourhood of it has countable complement. The [weight bound from cocountable neighbourhoods](../../theorems/isolated-or-cocountable-weight.md) applies. $\blacksquare$
