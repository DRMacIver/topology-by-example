/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DSeven.Density

/-!
# The countable powers of six remainder invariants under GCH

At a strong limit of countable cofinality, a large remainder has strictly
larger spread and density. A large cellularity must also be strictly larger.
The usual inequalities transfer these exclusions to cardinality, π-weight
and weight. Under GCH this proves the six countable power equalities in
van Douwen's problem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.DSeven

open Set Filter Topology Cardinal Function

/-- TBE-OP-3737, the positive direction under GCH. -/
theorem of_gch (gch : Cardinals.GCH.{0}) :
    PearlTopologyProceedings2.RudinD7SigmaCompactRemainderCardinalPowerOmega := by
  intro X _ _ _ _ hn
  let K := CompactExhaustion.choice X
  let R := Rem X
  have hw : ℵ₀ < topCellularity R := by
    obtain ⟨s⟩ := scale_of_ne gch (κ := ℵ₀) le_rfl
      (by rw [aleph0_power_aleph0]; exact aleph0_lt_continuum.ne')
    exact lt_cellular s (countable_packs K hn)
  have heq (κ : Cardinal.{0}) (hl : topCellularity R ≤ κ)
      (hu : κ ≤ 2 ^ #R)
      (hcase : κ ≤ topCellularity R ∨ topSpread R ≤ κ ∨ topDensity R ≤ κ) :
      κ ^ ℵ₀ = κ := by
    by_contra hne
    have hm := hw.trans_le hl
    obtain ⟨s⟩ := scale_of_ne gch hm.le hne
    have hr : κ ≤ #R := le_of_not_gt fun h => hu.not_gt (s.small h)
    rcases hcase with hc | hs | hd
    · exact hl.not_gt (lt_cellular s (spacious_of_cellularity K s hm hc))
    · exact hs.not_gt (lt_spread s (spacious_of_size K s hm hr))
    · exact hd.not_gt (density_gap K s hm hr)
  have hs : topCellularity R ≤ topSpread R := le_spread
  have hd : topCellularity R ≤ topDensity R := le_density
  have hp : topCellularity R ≤ topPiWeight R := hd.trans density_le
  have hπ : topPiWeight R ≤ 2 ^ #R := pi_le.trans weight_le
  have hcard := (cantor #R).le
  exact ⟨heq _ (hs.trans spread_le) hcard (.inr (.inl spread_le)),
    heq _ le_rfl (hp.trans hπ) (.inl le_rfl),
    heq _ hd (density_le.trans hπ) (.inr (.inr le_rfl)),
    heq _ hs (spread_le.trans hcard) (.inr (.inl le_rfl)),
    heq _ hp hπ (.inr (.inr density_le)),
    heq _ (hp.trans pi_le) weight_le (.inr (.inr (density_le.trans pi_le)))⟩

end TopologyByExample.OpenProblems.Resolved.DSeven
