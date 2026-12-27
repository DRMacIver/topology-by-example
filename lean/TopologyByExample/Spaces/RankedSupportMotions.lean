/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportSplit
public import TopologyByExample.Spaces.RankedSupportProfiles
public import TopologyByExample.Theorems.TinyBundle062
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.ExchangedArguments
public import TopologyByExample.Theorems.StabilizerTransfers

/-!
# Category and homeomorphisms from the rational factor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RankedSupports

namespace Mixed

open HomeoGroups

variable {J : Type} [Nonempty J] (k : J → Bool)

/-- The open projection onto the rational factor witnesses meagreness. -/
theorem meagre : IsMeagre (univ : Set (Mixed k)) := by
  obtain ⟨Z, _, _, _, ⟨e⟩⟩ := rational_factor k
  have hm : IsMeagre (univ : Set ℚ) := by
    have hs (q : ℚ) : IsNowhereDense ({q} : Set ℚ) :=
      isClosed_singleton.isNowhereDense_iff.mpr (interior_singleton q)
    exact (isMeagre_iUnion fun q ↦ (hs q).isMeagre).mono fun q _ ↦
      mem_iUnion.mpr ⟨q, rfl⟩
  exact hm.preimage_of_isOpenMap (continuous_fst.comp e.continuous)
    (isOpenMap_fst.comp e.isOpenMap)

/-- Translating the rational coordinate moves every point. -/
theorem no_fixed : ¬HomeomorphismFixedPointProperty (Mixed k) := by
  intro h
  obtain ⟨Z, _, _, _, ⟨e⟩⟩ := rational_factor k
  have := (Homeomorph.homeomorphismFixedPointProperty_iff e).mp h
  obtain ⟨x, hx⟩ := (prod_hfpp_reflects (X := ℚ) (Y := Z)).1.out
    (Homeomorph.addRight (1 : ℚ))
  change x + 1 = x at hx
  exact one_ne_zero (add_eq_left.mp hx)

/-- A different affine transformation of the rational coordinate can fix
any prescribed point. -/
theorem stabilizers :
    ∀ x : Mixed k, ∃ f : Mixed k ≃ₜ Mixed k, f x = x ∧ f ≠ Homeomorph.refl _ := by
  obtain ⟨Z, _, _, _, ⟨e⟩⟩ := rational_factor k
  apply e.nontrivialPointStabilizers_iff.mpr
  apply prod_stabilizer_left
  intro q
  obtain ⟨u, hu⟩ := exists_gt q
  obtain ⟨v, hv⟩ := exists_gt u
  obtain ⟨f, hf, hh⟩ := rat_stronglyTwoHomogeneous.out q u q v hu.ne (hu.trans hv).ne
  refine ⟨f, hf, fun h ↦ hv.ne ?_⟩
  rw [h] at hh
  exact hh

/-- Independent clopen exchanges on the rational line survive in the product. -/
theorem many : ¬CountableHomeomorphismGroup (Mixed k) := by
  intro h
  obtain ⟨Z, _, _, _, ⟨e⟩⟩ := rational_factor k
  have := (Homeomorph.countableHomeomorphismGroup_iff e).mp h
  exact rat_not_countableHomeo (prod_countableHomeo_reflects (Y := Z)).1

/-- Rational translation also has infinite order. -/
theorem shift : ¬TorsionHomeomorphismGroup (Mixed k) := by
  intro h
  obtain ⟨Z, _, _, _, ⟨e⟩⟩ := rational_factor k
  have := (Homeomorph.torsionHomeomorphismGroup_iff e).mp h
  exact rat_not_torsion (prod_torsion_reflects (Y := Z)).1

/-- The compact-open group property would pass to the rational factor. -/
theorem not_compact_open : ¬CompactOpenHomeoGroup (Mixed k) := by
  obtain ⟨Z, _, _, _, ⟨e⟩⟩ := rational_factor k
  exact fun h ↦ rat_prod_not_compactOpenHomeoGroup
    ((Homeomorph.compactOpenHomeoGroup_iff e).mp h)

end Mixed

end TopologyByExample.RankedSupports
