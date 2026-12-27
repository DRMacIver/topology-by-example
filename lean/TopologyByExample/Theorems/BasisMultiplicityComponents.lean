/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityDiscrete
import Mathlib.Topology.Connected.Clopen
import Mathlib.Tactic.TypeStar

/-!
# Countable components of a basis

Restrict a locally countable basis to those members which meet only
countably many others. The components of the intersection graph are
countable and can be numbered independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.HasLocallyCountableBase

variable {X : Type*} [TopologicalSpace X] {B : Set (Set X)} {U V : Set X}

/-- Discard members which meet uncountably many others. -/
theorem star_countable (h : HasLocallyCountableBase X) :
    ∃ B : Set (Set X), IsTopologicalBasis B ∧
      ∀ U ∈ B, {V ∈ B | (V ∩ U).Nonempty}.Countable := by
  obtain ⟨B, hb, h⟩ := h
  let D := {U ∈ B | {V ∈ B | (V ∩ U).Nonempty}.Countable}
  refine ⟨D, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hu ↦ hb.isOpen hu.1) ?_
    intro x W hx hw
    obtain ⟨V, hv, hc⟩ := h x
    obtain ⟨U, hu, hxU, hs⟩ := hb.mem_nhds_iff.mp (Filter.inter_mem (hw.mem_nhds hx) hv)
    refine ⟨U, ⟨hu, hc.mono ?_⟩, hxU, hs.trans inter_subset_left⟩
    rintro A ⟨ha, y, hy, hy'⟩
    exact ⟨ha, y, hy, (hs hy').2⟩
  intro U hu
  refine Set.Countable.mono ?_ hu.2
  exact fun _ hv ↦ ⟨hv.1.1, hv.2⟩

private def component (B : Set (Set X)) (U : Set X) : Set (Set X) :=
  {V | ∀ C : Set (Set X), U ∈ C →
    (∀ A ∈ C, ∀ D ∈ B, (D ∩ A).Nonempty → D ∈ C) → V ∈ C}

omit [TopologicalSpace X] in
private theorem self_mem (B : Set (Set X)) (U : Set X) : U ∈ component B U :=
  fun _ hu _ ↦ hu

omit [TopologicalSpace X] in
private theorem component_eq (hu : U ∈ B) (hv : V ∈ B) (h : (U ∩ V).Nonempty) :
    component B U = component B V :=
  Subset.antisymm
    (fun _ ha C hc hs ↦ ha C (hs _ hc _ hu h) hs)
    (fun _ ha C hc hs ↦ ha C (hs _ hc _ hv (inter_comm U V ▸ h)) hs)

omit [TopologicalSpace X] in
private theorem countable_component
    (hc : ∀ A ∈ B, {D ∈ B | (D ∩ A).Nonempty}.Countable) (hu : U ∈ B) :
    (component B U).Countable := by
  let next (C : Set (Set X)) := ⋃ A ∈ C, {D ∈ B | (D ∩ A).Nonempty}
  let S (n : ℕ) := next^[n] {U}
  have ha (n : ℕ) : S n ⊆ B ∧ (S n).Countable := by
    induction n with
    | zero => exact ⟨singleton_subset_iff.mpr hu, countable_singleton _⟩
    | succ n ih =>
      rw [show S (n+1) = next (S n) from Function.iterate_succ_apply' _ _ _]
      refine ⟨?_, ih.2.biUnion fun A hA ↦ hc A (ih.1 hA)⟩
      intro D hd
      obtain ⟨_, _, h, _⟩ := mem_iUnion₂.mp hd
      exact h
  refine (countable_iUnion fun n ↦ (ha n).2).mono fun _ hv ↦
    hv _ (mem_iUnion.mpr ⟨0, rfl⟩) ?_
  intro A hA D hD he
  obtain ⟨n, hn⟩ := mem_iUnion.mp hA
  refine mem_iUnion.mpr ⟨n+1, ?_⟩
  rw [show S (n+1) = next (S n) from Function.iterate_succ_apply' _ _ _]
  exact mem_iUnion₂.mpr ⟨A, hn, hD, he⟩

/-- Number each component separately to obtain discrete families. -/
theorem sigmaDiscrete (h : HasLocallyCountableBase X) : SigmaDiscreteBase X := by
  obtain ⟨B, hb, hc⟩ := h.star_countable
  choose! f hf using fun C : Set (Set X) ↦
    fun hC : C.Countable ↦ countable_iff_exists_injOn.mp hC
  let D := fun n ↦ {A ∈ B | f (component B A) A = n}
  have he : (⋃ n, D n) = B := by
    ext A
    simp [D]
  refine BasisMultiplicity.sigmaDiscrete.mpr ⟨D, he.symm ▸ hb, fun n x ↦ ?_⟩
  obtain ⟨U, hu, hx, _⟩ := hb.mem_nhds_iff.mp (Filter.univ_mem (f := 𝓝 x))
  refine ⟨U, (hb.isOpen hu).mem_nhds hx, ?_⟩
  change {A ∈ D n | (A ∩ U).Nonempty}.Subsingleton
  rintro A ⟨⟨ha, han⟩, hau⟩ E ⟨⟨he, hen⟩, heu⟩
  have hA := component_eq ha hu hau
  have hE := component_eq he hu heu
  rw [hA] at han
  rw [hE] at hen
  exact hf _ (countable_component hc hu) (hA ▸ self_mem B A) (hE ▸ self_mem B E)
    (han.trans hen.symm)

/-- In a preconnected space all nonempty basic opens lie in a single component. -/
theorem secondCountable_of_preconnected [PreconnectedSpace X] (h : HasLocallyCountableBase X) :
    SecondCountableTopology X := by
  obtain ⟨B, hb, hc⟩ := h.star_countable
  apply hb.sdiff_empty.secondCountableTopology
  rcases isEmpty_or_nonempty X with he | hx'
  · exact to_countable _
  obtain ⟨x⟩ := hx'
  obtain ⟨U, hu, hx, _⟩ := hb.mem_nhds_iff.mp (Filter.univ_mem (f := 𝓝 x))
  have hC : IsClopen (⋃₀ component B U) := by
    refine ⟨isOpen_compl_iff.mp ?_, isOpen_sUnion fun _ hv ↦
      hb.isOpen (hv B hu fun _ _ _ h _ ↦ h)⟩
    rw [isOpen_iff_mem_nhds]
    intro y hy
    obtain ⟨V, hv, hyV, _⟩ := hb.mem_nhds_iff.mp (Filter.univ_mem (f := 𝓝 y))
    refine Filter.mem_of_superset ((hb.isOpen hv).mem_nhds hyV) fun z hz h' ↦ ?_
    obtain ⟨A, ha, hza⟩ := mem_sUnion.mp h'
    exact hy (mem_sUnion.mpr ⟨V, fun C hm hs ↦ hs _ (ha C hm hs) _ hv ⟨z, hz, hza⟩, hyV⟩)
  have he := hC.eq_univ ⟨x, mem_sUnion.mpr ⟨U, self_mem B U, hx⟩⟩
  refine (countable_component hc hu).mono ?_
  rintro V ⟨hv, hn⟩
  obtain ⟨y, hy⟩ := ne_empty_iff_nonempty.mp hn
  obtain ⟨A, ha, hya⟩ := mem_sUnion.mp (he.symm ▸ mem_univ y : y ∈ ⋃₀ component B U)
  exact fun C hm hs ↦ hs _ (ha C hm hs) _ hv ⟨y, hy, hya⟩

end TopologyByExample.HasLocallyCountableBase
