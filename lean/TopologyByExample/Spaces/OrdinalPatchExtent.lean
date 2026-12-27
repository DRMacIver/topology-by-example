/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchProfile
public import Mathlib.Topology.Perfect

/-!
# Accumulation and countable extent

The patch neighbourhoods are compact. A set has an accumulation point
precisely when it meets at least one patch in an infinite set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.System

open Set Filter Topology

variable (M : System)

theorem accumulation_iff (A : Set OmegaOne) :
    (∃ x : M.Space, AccPt x (𝓟 (M.point '' A))) ↔ ∃ a, (M.patch a ∩ A).Infinite := by
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨a, rfl⟩ := M.point.surjective x
    have hi := Set.Infinite.of_accPt
      (hx.nhds_inter ((M.open_patch a).mem_nhds (mem_image_of_mem _ (M.mem a))))
    rw [← Set.image_inter M.point.injective] at hi
    exact ⟨a, hi.of_image _⟩
  rintro ⟨a, ha⟩
  have hi := ha.image M.point.injective.injOn
  obtain ⟨x, _, hx⟩ := hi.exists_accPt_of_subset_isCompact (M.patch_compact a)
    (image_mono inter_subset_left)
  exact ⟨x, hx.mono (principal_mono.mpr (image_mono inter_subset_right))⟩

/-- Every uncountable subset has infinite intersection with some patch. -/
def Catches : Prop :=
  ∀ A : Set OmegaOne, ¬A.Countable → ∃ a, (M.patch a ∩ A).Infinite

theorem extent_iff : (∀ S : Set M.Space, ¬S.Countable → ∃ x, AccPt x (𝓟 S)) ↔ M.Catches := by
  constructor
  · intro h A ha
    apply (M.accumulation_iff A).mp
    exact h _ (fun hc ↦ ha ((hc.preimage M.point.injective).mono (subset_preimage_image _ _)))
  intro h S hs
  let A := M.point ⁻¹' S
  have he : M.point '' A = S := image_preimage_eq _ M.point.surjective
  have ha : ¬A.Countable := fun hc ↦ hs (he ▸ hc.image M.point)
  exact he ▸ (M.accumulation_iff A).mpr (h A ha)

end TopologyByExample.OrdinalPatches.System
