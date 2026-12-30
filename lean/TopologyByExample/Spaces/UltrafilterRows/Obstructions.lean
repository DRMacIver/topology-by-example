/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterRows.Profile
public import TopologyByExample.Theorems.UltrafilterRows.Scattered
public import TopologyByExample.Theorems.DenseSplitting
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.ChainBases
public import TopologyByExample.Theorems.ProjectiveProperties
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Disjoint open traces and a large continuous image of the Cantor refinement

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

theorem scattered : ScatteredSpace Refinement := earlier.scattered

theorem not_projectively_rothberger : ¬ ProjectivelyRothberger Refinement := by
  intro h
  exact cantor_not_rothberger
    (h Points projection projection_continuous projection.surjective)

/-- Lift a dense subset of the seed to an open subset of the refinement
whose projection is dense in the Cantor set. -/
private theorem lift_dense {A : Set seed} (ha : Dense A) :
    let B := projection ⁻¹' (Subtype.val '' A)
    IsOpen B ∧ B.Countable ∧ Dense (projection '' B) := by
  let B := projection ⁻¹' (Subtype.val '' A)
  have hs : B ⊆ projection ⁻¹' seed :=
    fun x ⟨a, _, he⟩ ↦ show projection x ∈ seed from he ▸ a.property
  refine ⟨isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_,
    (seed_countable.preimage projection.injective).mono hs, ?_⟩
  · exact mem_of_superset (((isolated x).mpr (hs hx)).mem_nhds rfl)
      (singleton_subset_iff.mpr hx)
  rw [image_preimage_eq _ projection.surjective]
  exact dense_seed.denseRange_subtypeVal.dense_image continuous_subtypeVal ha

/-- The seed splits into two disjoint open sets with intersecting closures. -/
theorem not_extremally_disconnected : ¬ ExtremallyDisconnected Refinement := by
  have : TDSpace Points := tdSpace_of_t1Space
  have : CountablePiCharacter seed := CountablePiCharacter.of_first
  obtain ⟨A, B, ha, hb, hd⟩ := ResolvableSpace.of_countablePiCharacter
    (TDSpace.crowded_of_dense PolishSpaces.piNat_not_hasIsolatedPoint dense_seed)
  let U := projection ⁻¹' (Subtype.val '' A)
  let V := projection ⁻¹' (Subtype.val '' B)
  obtain ⟨hu, huc, hud⟩ := lift_dense ha
  obtain ⟨hv, hvc, hvd⟩ := lift_dense hb
  have he : Disjoint U V :=
    (disjoint_image_of_injective Subtype.val_injective hd).preimage projection
  let F (n : ℕ) := if n = 0 then U else V
  have hc (n) : (F n).Countable := by
    unfold F
    split
    · exact huc
    · exact hvc
  have hn (n) : closure (projection '' F n) = univ := by
    unfold F
    split
    · exact hud.closure_eq
    · exact hvd.closure_eq
  obtain ⟨x, hx⟩ := common F hc (by
    simp only [hn, iInter_const]
    rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_univ, mk_points]
    exact Cardinal.aleph0_lt_continuum.not_ge)
  intro h
  exact disjoint_left.mp
    (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen he hu hv)
    (hx 0) (hx 1)

end

end TopologyByExample.UltrafilterRows
