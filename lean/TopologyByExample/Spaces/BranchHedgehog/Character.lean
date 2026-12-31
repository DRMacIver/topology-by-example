/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.Outer
public import TopologyByExample.Spaces.BranchHedgehog.TipTails
public import TopologyByExample.Cardinals.Inequalities

/-!
# Character of compact sets containing the root

There are at most continuum many open sets, by the countable
network. Any outer base of a compact set containing the root
has at least that many members.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open Cardinal Cardinals

theorem open_bound : #{U : Set Space | IsOpen U} ≤ 𝔠 := by
  obtain ⟨N, hc, hn⟩ := network.out
  let f (U : {U : Set Space | IsOpen U}) := {A : N | A.val ⊆ U.val}
  have h {U V} (he : f U ⊆ f V) : U.val ⊆ V.val := by
    intro x hx
    obtain ⟨A, ha, hm, hs⟩ := hn x U.val U.property hx
    exact he (show (⟨A, ha⟩ : N) ∈ f U from hs) hm
  have hi : Injective f := fun _ _ he ↦ Subtype.ext ((h he.subset).antisymm (h he.symm.subset))
  exact (mk_le_of_injective hi).trans (mk_set.trans_le
    ((power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.mpr hc)).trans_eq
      two_power_aleph0))

theorem compact_character {K : Set Space} (hk : IsCompact K) (hx : root ∈ K)
    {B : Set (Set Space)} (hb : ∀ b ∈ B, IsOpen b ∧ K ⊆ b)
    (hr : ∀ U, IsOpen U → K ⊆ U → ∃ b ∈ B, b ⊆ U) : #B = 𝔠 := by
  have hc : #Branch = 𝔠 := by
    rw [show #Branch = _ from mk_arrow ℕ ℕ, lift_id, mk_nat, aleph0_power_aleph0]
  refine le_antisymm ((mk_le_mk_of_subset ?_).trans open_bound) ?_
  · exact fun b hm ↦ (hb b hm).1
  rw [← hc]
  exact outer_bound (aleph0_lt_continuum.trans_eq hc.symm) escape tails hk hx hb hr

theorem root_character : localCharacter Space root = 𝔠 ∧
    character Space = 𝔠 ∧ weight Space = 𝔠 := by
  obtain ⟨B, hb, hr, he⟩ := exists_nhds_basis_mk_eq_localCharacter root
  have hc : localCharacter Space root = 𝔠 := he.symm.trans
    (compact_character isCompact_singleton rfl
      (fun b hm ↦ ⟨(hb b hm).1, singleton_subset_iff.mpr (hb b hm).2⟩)
      (fun U hu hs ↦ hr U hu (hs rfl)))
  have hw : weight Space ≤ 𝔠 :=
    (weight_le_iff aleph0_le_continuum).mpr ⟨_, isTopologicalBasis_opens, open_bound⟩
  have hl := hc.ge.trans (localCharacter_le_character root)
  exact ⟨hc, le_antisymm ((character_le_weight Space).trans hw) hl,
    le_antisymm hw (hl.trans (character_le_weight Space))⟩

end TopologyByExample.BranchHedgehog
