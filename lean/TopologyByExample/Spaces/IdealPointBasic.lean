/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointHull

/-!
# Basic neighbourhoods at functions constant off a chosen set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

variable {D Y : Type} [TopologicalSpace Y]

/-- A function constant outside a chosen set has a base with a common
target condition at the special point and on all external coordinates. -/
theorem basic_at {M : Set D} {B : Set (Set Y)} (hb : IsTopologicalBasis B)
    {x : Option D → Y} (hx : ∀ d ∉ M, x (some d) = x none)
    {W : Set (Option D → Y)} (ho : IsOpen W) (hw : x ∈ W) :
    ∃ P ∈ tests M B, ∃ V ∈ B, ∃ T : Set D, T.Finite ∧ Disjoint T M ∧
      x ∈ basic P V T ∧ basic P V T ⊆ W := by
  classical
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp ho _ hw
  let K := some ⁻¹' (↑F : Set (Option D))
  let T := K \ M
  have hk : K.Finite := F.finite_toSet.preimage (Option.some_injective D).injOn
  have ht : T.Finite := hk.sdiff
  let L : Set (Option D) := ↑F \ some '' M
  have hl : L.Finite := F.finite_toSet.sdiff
  have hu' : IsOpen (⋂ z ∈ L, u z) := hl.isOpen_biInter fun z hz ↦ (hu z hz.1).1
  have hn : x none ∈ ⋂ z ∈ L, u z := by
    refine mem_iInter₂.mpr fun z hz ↦ ?_
    have he : x z = x none := by
      cases z with
      | none => rfl
      | some d => exact hx d (fun hd ↦ hz.2 (mem_image_of_mem _ hd))
    rw [← he]
    exact (hu _ hz.1).2
  obtain ⟨V, hv, hm, hs⟩ := hb.exists_subset_of_mem_open hn hu'
  have hV (z) (hz : z ∈ L) : V ⊆ u z := fun _ h ↦ mem_iInter₂.mp (hs h) z hz
  have ht' (d : D) (hd : d ∈ T) : some d ∈ L := by
    refine ⟨hd.1, ?_⟩
    rintro ⟨e, he, heq⟩
    exact hd.2 ((Option.some_injective _ heq) ▸ he)
  have hf : (K ∩ M).Finite := hk.inter_of_left _
  have : Finite (K ∩ M : Set D) := hf
  choose v hv' hx' hvu using fun d : ↥(K ∩ M) ↦ hb.exists_subset_of_mem_open
    (hu (some d.val) d.property.1).2 (hu _ d.property.1).1
  let p (d : ↥(K ∩ M)) := (d.val, v d)
  have hp : range p ∈ tests M B := by
    refine ⟨finite_range _, ?_⟩
    rintro _ ⟨d, rfl⟩
    exact ⟨d.property.2, hv' d⟩
  refine ⟨_, hp, V, hv, T, ht, disjoint_sdiff_left, ⟨?_, hm, ?_⟩, ?_⟩
  · rintro _ ⟨d, rfl⟩
    exact hx' d
  · intro d hd
    rwa [hx d hd.2]
  rintro y ⟨hy, hy', hy''⟩
  apply hsub
  rintro (_ | d) hd
  · exact hV none ⟨hd, by simp⟩ hy'
  by_cases hd' : d ∈ M
  · let e : ↥(K ∩ M) := ⟨d, hd, hd'⟩
    exact hvu e (hy _ (mem_range_self e))
  exact hV _ (ht' d ⟨hd, hd'⟩) (hy'' d ⟨hd, hd'⟩)

end TopologyByExample.IdealPoint
