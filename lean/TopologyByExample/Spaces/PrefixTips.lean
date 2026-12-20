/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrefixProjection
public import TopologyByExample.Spaces.ColouredLadder
import all TopologyByExample.Theorems.CoverGames

/-!
# A metacompact coloured fan under diamond

The projection to the coloured ladder fan lets us transfer selections
from both ordinary covers and compact covers. Images of compact sets
are compact, so the split fan cannot be sigma-compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PrefixTips

open CoverGames OrdinalCombinatorics
open Coloured (Supports System)

variable {d : Supports}

/-- A compact covering would project to a compact covering of the original fan. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace (Fan d) := by
  rintro ⟨⟨K, hk, hc⟩⟩
  apply Coloured.not_sigmaCompact (d := d)
  refine ⟨fun n ↦ project '' K n, fun n ↦ compact_image (hk n), ?_⟩
  rw [← image_iUnion, hc, image_univ, surjective_project.range_eq]

/-- Lift the relatively compact pieces of the coloured ladder fan. -/
theorem sigmaRelative : SigmaRelative (Fan d) := by
  classical
  obtain ⟨s, hs, hc⟩ := (Coloured.sigmaRelative (d := d)).out
  refine ⟨fun n ↦ project ⁻¹' s n, ?_, fun n U hu ↦ ?_⟩
  · rw [← preimage_iUnion, hs, preimage_univ]
  have hcov : project ⁻¹' (univ : Set (Coloured.Fan d)) ⊆ ⋃ i : U, i.val := by
    intro x _
    obtain ⟨u, hv, hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
    exact mem_iUnion.mpr ⟨⟨u, hv⟩, hx (mem_singleton x)⟩
  have hl : ∃ G : Finset U, project ⁻¹' s n ⊆ ⋃ i ∈ G, i.val := by
    refine lift_cover (fun i : U ↦ i.val) (fun i ↦ hu.2.1 _ i.property) hcov ?_
    intro W ho hw
    have h : Legal .point (range W) := by
      refine ⟨⟨_, mem_range_self ∅⟩, forall_mem_range.mpr ho, fun h ↦ (h rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hw (mem_univ x))
      exact ⟨_, mem_range_self j, singleton_subset_iff.mpr hj⟩
    obtain ⟨V, hv, hf, hV⟩ := hc n _ h
    choose! f he using fun v (h : v ∈ V) ↦ hv h
    refine ⟨hf.toFinset.image f, fun x hx ↦ ?_⟩
    obtain ⟨v, h, hvx⟩ := hV hx
    exact mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem f (hf.mem_toFinset.mpr h),
      (he v h).symm ▸ hvx⟩
  obtain ⟨G, hG⟩ := hl
  refine ⟨_, image_subset_iff.mpr (fun i _ ↦ i.property), G.finite_toSet.image Subtype.val,
    fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hx'⟩ := mem_iUnion₂.mp (hG hx)
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hi, hx'⟩

private theorem legal_upper {U : Set (Set (Fan d))} (h : Legal .compact U) :
    Legal .compact (upper '' U) := by
  refine ⟨h.1.image _, forall_mem_image.mpr (fun _ hu ↦ open_upper (h.2.1 _ hu)), ?_, ?_⟩
  · rintro _ ⟨u, hu, he⟩
    apply h.2.2.1 (by simp)
    have e : u = univ := eq_univ_of_forall fun x ↦
      (show project x ∈ upper u by rw [he]; trivial) x rfl
    exact e ▸ hu
  intro K hk
  obtain ⟨u, hu, hs⟩ := h.2.2.2 _ (compact_preimage hk)
  exact ⟨upper u, mem_image_of_mem _ hu, fun y hy x he ↦ hs (show project x ∈ K from he ▸ hy)⟩

variable {d : System}

private theorem select (U : ℕ → Set (Set (Fan d.toSupports)))
    (hu : ∀ n, Legal .compact (U n)) :
    ∃ V : ℕ → Set (Set (Fan d.toSupports)), (∀ n, V n ⊆ U n ∧ (V n).Finite) ∧
      Covers .compact (⋃ n, V n) := by
  classical
  obtain ⟨F, _, hF⟩ := (Coloured.kMenger (d := d)).out
  let W := fun n ↦ upper '' U n
  obtain ⟨hw, hc⟩ := hF W (fun n ↦ legal_upper (hu n))
  choose! f hf he using fun n v (h : v ∈ F W n) ↦ (hw n).1 h
  refine ⟨fun n ↦ f n '' F W n, fun n ↦ ⟨image_subset_iff.mpr (fun _ h ↦ hf n _ h),
    (show (F W n).Finite from (hw n).2).image _⟩, ?_⟩
  intro K hk
  obtain ⟨v, hv, hs⟩ := hc _ (compact_image hk)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  refine ⟨f n v, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩, fun x hx ↦ ?_⟩
  have hy : project x ∈ upper (f n v) := by rw [he n v hn]; exact hs (mem_image_of_mem _ hx)
  exact hy x rfl

/-- Use finite selections on the original fan to cover the projections of compacta. -/
theorem kMenger : Wins .compact .fin .sequence (Fan d.toSupports) := by
  classical
  choose! V hv hc using select (d := d)
  refine ⟨V, ?_, fun U hu ↦ ⟨hv U hu, hc U hu⟩⟩
  intro U W n h
  rw [show U = W from funext fun i ↦ h i trivial]

/-- The fan with binary tips built from the coloured ladder system. -/
abbrev Space (h : Diamond) := Fan (Classical.choice (Coloured.exists_system h)).toSupports

end TopologyByExample.PrefixTips
