/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Local cut points from a countable dispersion set

Deleting the dispersion set disconnects an open component. The closures of the
two sides meet in a nonempty countable closed set. An isolated point of this
intersection separates a sufficiently small connected open neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

private theorem dense_compl_of_countable_nlc [T1Space X] [BaireSpace X]
    [NowhereLocallyCompactSpace X] {D : Set X} (hd : D.Countable) : Dense Dᶜ := by
  have := hd.to_subtype
  have h : Dense (⋂ x : D, ({x.val} : Set X)ᶜ) := by
    refine dense_iInter_of_isOpen (fun _ ↦ isClosed_singleton.isOpen_compl) fun x ↦ ?_
    rw [← interior_eq_empty_iff_dense_compl]
    exact NowhereLocallyCompactSpace.out _ isCompact_singleton
  refine h.mono fun x hx hxd ↦ ?_
  have hm : x ∈ ({x} : Set X)ᶜ := mem_iInter.mp hx (⟨x, hxd⟩ : D)
  exact hm rfl

private theorem isolate_on_countable_closed [IsCompletelyMetrizableSpace X]
    {B : Set X} (hb : IsClosed B) (hc : B.Countable) (hne : B.Nonempty) :
    ∃ x ∈ B, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ W ∩ B ⊆ {x} := by
  have := hc.to_subtype
  have := hne.to_subtype
  have := hb.isCompletelyMetrizableSpace
  have h : HasIsolatedPoint B :=
    hasIsolatedPoint_of_countable_of_not_isMeagre_univ not_isMeagre_univ_of_baireSpace
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨W, ho, he⟩ := isOpen_induced_iff.mp hx
  refine ⟨x, x.property, W, ho, ?_, ?_⟩
  · exact show x ∈ Subtype.val ⁻¹' W from he.symm ▸ mem_singleton x
  · rintro y ⟨hy, hyB⟩
    have hz : (⟨y, hyB⟩ : B) ∈ Subtype.val ⁻¹' W := hy
    rw [he] at hz
    exact congrArg Subtype.val (mem_singleton_iff.mp hz)

/-- A nonempty locally connected, completely metrizable, nowhere locally compact
space with a countable dispersion set has a local cut point. -/
theorem exists_local_cut_of_cds [IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X]
    [HasCountableDispersionSet X] [NowhereLocallyCompactSpace X] [Nonempty X] :
    ∃ (V : Set X) (x : X), IsOpen V ∧ IsConnected V ∧ x ∈ V ∧ ¬ IsPreconnected (V \ {x}) := by
  obtain ⟨p⟩ := ‹Nonempty X›
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  let U := connectedComponent p
  have hu : IsClopen U := isClopen_connectedComponent
  have hp : p ∈ U := mem_connectedComponent
  let E := U ∩ Dᶜ
  have he : U ⊆ closure E := (dense_compl_of_countable_nlc hd).open_subset_closure_inter hu.isOpen
  have hn : ¬ IsPreconnected E := by
    intro h
    have hsub : U.Subsingleton := fun _ ha _ hb ↦
      (ht E inter_subset_right h).closure (he ha) (he hb)
    exact (NowhereLocallyCompactSpace.out U hsub.isCompact ▸
      (hu.isOpen.interior_eq.symm ▸ hp : p ∈ interior U) : p ∈ (∅ : Set X))
  simp only [isPreconnected_closed_iff, not_forall] at hn
  obtain ⟨A, C, ha, hc, hac, hpa, hpc, hdis⟩ := hn
  let P := E ∩ A
  let Q := E ∩ C
  have hcov : U ⊆ closure P ∪ closure Q := by
    rw [← closure_union]
    refine he.trans (closure_mono fun x hx ↦ ?_)
    exact (hac hx).imp (fun h ↦ ⟨hx, h⟩) (fun h ↦ ⟨hx, h⟩)
  let B := U ∩ (closure P ∩ closure Q)
  have hne : B.Nonempty := by
    have hconn : IsPreconnected U := isPreconnected_connectedComponent
    apply isPreconnected_closed_iff.mp hconn
      _ _ isClosed_closure isClosed_closure hcov
    · obtain ⟨a, he', ha'⟩ := hpa
      exact ⟨a, he'.1, subset_closure ⟨he', ha'⟩⟩
    · obtain ⟨c, he', hc'⟩ := hpc
      exact ⟨c, he'.1, subset_closure ⟨he', hc'⟩⟩
  have hb : IsClosed B := hu.isClosed.inter (isClosed_closure.inter isClosed_closure)
  have hsubD : B ⊆ D := by
    refine fun x hx ↦ by_contra fun h ↦ hdis ⟨x, ⟨hx.1, h⟩, ?_, ?_⟩
    · exact closure_minimal (show P ⊆ A from inter_subset_right) ha hx.2.1
    · exact closure_minimal (show Q ⊆ C from inter_subset_right) hc hx.2.2
  obtain ⟨x, hx, W, hw, hxw, hwB⟩ := isolate_on_countable_closed hb (hd.mono hsubD) hne
  obtain ⟨V, hv, ho, hxv, hconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X› x
      (W ∩ U) ((hw.inter hu.isOpen).mem_nhds ⟨hxw, hx.1⟩)
  refine ⟨V, x, ho, hconn, hxv, fun h ↦ ?_⟩
  have hmeet {R : Set X} (hr : R ⊆ E) (hxr : x ∈ closure R) :
      ((V \ {x}) ∩ closure R).Nonempty := by
    obtain ⟨y, hyv, hyr⟩ := mem_closure_iff.mp hxr V ho hxv
    refine ⟨y, ⟨hyv, ?_⟩, subset_closure hyr⟩
    rintro rfl
    exact (hr hyr).2 (hsubD hx)
  obtain ⟨y, hy, hp', hq'⟩ := isPreconnected_closed_iff.mp h _ _
    isClosed_closure isClosed_closure (fun y hy ↦ hcov (hv hy.1).2)
    (hmeet (show P ⊆ E from inter_subset_left) hx.2.1)
    (hmeet (show Q ⊆ E from inter_subset_left) hx.2.2)
  exact hy.2 (hwB ⟨(hv hy.1).1, (hv hy.1).2, hp', hq'⟩)

end TopologyByExample.PolishSpaces
