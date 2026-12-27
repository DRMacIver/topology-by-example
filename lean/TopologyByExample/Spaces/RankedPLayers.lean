/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPFull
public import TopologyByExample.Theorems.Refinements
import all TopologyByExample.Theorems.MeasurableCoverBounds

/-!
# Countable-order refinements in a space of bounded extent

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

open OpenProblems

variable {X : Type} [TopologicalSpace X] [T1Space X]

theorem layer_bound {U V : Set (Set X)} (h : OpenRefinement U V)
    (he : ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ 𝔠) :
    ∃ W ⊆ U, #W ≤ 𝔠 ∧ ∀ x, {v ∈ V | x ∈ v}.Countable → x ∈ ⋃₀ W := by
  let T := {x | {v ∈ V | x ∈ v}.Countable}
  obtain ⟨D, ht, hc, hd, hs⟩ := BelowMeasurable.independent h T
  let B := ⋃ d ∈ D, {v ∈ V | d ∈ v}
  have hb : #B ≤ 𝔠 := indexed_le (he D hc hd) fun _ h ↦ countable_le (ht h)
  have hv : B ⊆ V := by
    intro v h
    obtain ⟨d, _, hm⟩ := mem_iUnion₂.mp h
    exact hm.1
  choose f hf hsub using fun b : B ↦ h.refines b.val (hv b.property)
  refine ⟨range f, ?_, mk_range_le.trans hb, fun x hx ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact hf _
  obtain ⟨d, hD, v, hv, hdv, hxv⟩ := hs x hx
  let t : B := ⟨v, mem_iUnion₂.mpr ⟨d, hD, hv, hdv⟩⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self t, hsub t hxv⟩

/-- Countable order at one stage per point suffices for the continuum bound. -/
theorem degree_of_layers (he : ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ 𝔠)
    (h : CoverRefinable X fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Countable) :
    topLindelofDegree X ≤ 𝔠 := by
  apply csInf_le (OrderBot.bddBelow _)
  intro U ho hc
  obtain ⟨V, hv, hs⟩ := h.refineCover U ho hc
  choose W hw hB ht using fun n ↦ layer_bound (hv n) he
  refine ⟨⋃ n, W n, iUnion_subset hw,
    family_le (mk_nat.le.trans aleph0_le_continuum) hB, eq_univ_of_forall ?_⟩
  intro x
  obtain ⟨n, hn⟩ := hs x
  exact sUnion_mono (subset_iUnion W n) (ht n x hn)

theorem no_layers (A : Type) [Nonempty A] :
    ¬CoverRefinable (Space A .full) (fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Countable) := by
  intro h
  have hle := degree_of_layers (fun _ ↦ space_discrete_le) h
  rw [full_degree] at hle
  exact (Order.lt_succ _).not_ge hle

theorem not_meta_full (A : Type) [Nonempty A] : ¬MetaLindelofSpace (Space A .full) := by
  intro h
  apply no_layers A
  constructor
  intro U ho hc
  obtain ⟨V, hv, hs⟩ := h.refineCover U ho hc
  exact ⟨V, hv, fun x ↦ ⟨0, hs x⟩⟩

theorem not_submeta_full (A : Type) [Nonempty A] : ¬SubmetacompactSpace (Space A .full) := by
  intro h
  apply no_layers A
  constructor
  intro U ho hc
  obtain ⟨V, hv, hs⟩ := h.refineCover U ho hc
  exact ⟨V, hv, fun x ↦ (hs x).imp fun _ h ↦ h.countable⟩

end TopologyByExample.RankedP
