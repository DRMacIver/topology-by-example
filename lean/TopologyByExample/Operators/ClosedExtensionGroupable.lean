/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.OmegaGroupableImages

/-!
# Closed extensions and groupable ω-covers

Adjoining the new point identifies the proper open sets of a space with the nonempty proper open
sets of its closed extension. Groupable ω-subcovers therefore pass in both directions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologyByExample.SelectionPrinciples

namespace TopologyByExample.ClosedExtension

variable {X : Type*}

private def enlarge (s : Set X) : Set (ClosedExtension X) := insert point (some '' s)

private theorem trace_enlarge (s : Set X) : some ⁻¹' enlarge s = s := by
  simp [enlarge]

private theorem eq_univ_of_trace [Nonempty X] [TopologicalSpace X] {s : Set (ClosedExtension X)}
    (ho : IsOpen s) (h : some ⁻¹' s = univ) : s = univ := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have hx (x : X) : some x ∈ s := (Set.ext_iff.mp h x).mpr trivial
  refine eq_univ_of_forall fun z ↦ ?_
  cases z with
  | point => exact point_mem_of_isOpen ho ⟨_, hx x⟩
  | coe x => exact hx x

variable [TopologicalSpace X]

private theorem down (h : OmegaChooseGroupable (ClosedExtension X)) : OmegaChooseGroupable X := by
  classical
  intro U hU
  have hne : ∀ u ∈ U, u ≠ univ := fun u hu he ↦ hU.1.not_univ (he ▸ hu)
  have hc : IsCover (enlarge '' U) := by
    refine ⟨hU.1.nonempty.image _, fun z ↦ ?_, ?_⟩
    · cases z with
      | point =>
        obtain ⟨u, hu⟩ := hU.1.nonempty
        exact ⟨_, mem_image_of_mem _ hu, mem_insert _ _⟩
      | coe x =>
        obtain ⟨u, hu, hx⟩ := hU.1.covers x
        exact ⟨_, mem_image_of_mem _ hu, Or.inr (mem_image_of_mem _ hx)⟩
    · rintro ⟨u, hu, he⟩
      exact hne u hu (by rw [← trace_enlarge u, he, preimage_univ])
  obtain ⟨V, hV, hg⟩ := h (enlarge '' U) ⟨⟨hc, by
      rintro _ ⟨u, hu, rfl⟩
      exact isOpen_insert_point_image (hU.1.isOpen u hu)⟩, ⟨hc, fun s ↦ by
      obtain ⟨u, hu, hs⟩ := hU.2.finite_subset (s.preimage some (some_injective.injOn))
      refine ⟨_, mem_image_of_mem _ hu, fun z hz ↦ ?_⟩
      cases z with
      | point => exact mem_insert _ _
      | coe x => exact Or.inr (mem_image_of_mem _ (hs (by simpa using hz)))⟩⟩
  refine ⟨(fun v ↦ some ⁻¹' v) '' V, ?_, hg.image _ ?_ ?_ some fun _ _ ↦ subset_rfl⟩
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨u, hu, rfl⟩ := hV hv
    rwa [show (fun v ↦ some ⁻¹' v) (enlarge u) = u from trace_enlarge u]
  · intro v hv w hw he
    obtain ⟨u, -, rfl⟩ := hV hv
    obtain ⟨t, -, rfl⟩ := hV hw
    dsimp only at he
    rw [trace_enlarge, trace_enlarge] at he
    rw [he]
  · intro v hv
    obtain ⟨u, hu, rfl⟩ := hV hv
    rw [show some ⁻¹' enlarge u = u from trace_enlarge u]
    exact ⟨hU.1.isOpen u hu, hne u hu⟩

private theorem up [Nonempty X] (h : OmegaChooseGroupable X) :
    OmegaChooseGroupable (ClosedExtension X) := by
  classical
  intro U hU
  obtain ⟨V, hV, hg⟩ := h _ (omegaCovers_preimage hU continuous_some fun u hu he ↦
    hU.1.not_univ (eq_univ_of_trace (hU.1.isOpen u hu) he ▸ hu))
  choose! g hu ht using fun v (hv : v ∈ V) ↦ hV hv
  let r : ClosedExtension X → X := fun z ↦ z.recOn (Classical.arbitrary X) id
  refine ⟨g '' V, ?_, hg.image g ?_ ?_ r ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact hu v hv
  · intro v hv w hw he
    rw [← ht v hv, ← ht w hw, he]
  · exact fun v hv ↦ ⟨hU.1.isOpen _ (hu v hv), fun he ↦ hU.1.not_univ (he ▸ hu v hv)⟩
  · intro v hv z hz
    have hm : ∀ x ∈ v, some x ∈ g v := fun x hx ↦ (Set.ext_iff.mp (ht v hv) x).mpr hx
    cases z with
    | point => exact point_mem_of_isOpen (hU.1.isOpen _ (hu v hv)) ⟨_, hm _ hz⟩
    | coe x => exact hm x hz

/-- Groupable ω-subcovers exist in the closed extension of a nonempty space exactly when they
exist in the space. -/
theorem omegaChooseGroupable_iff [Nonempty X] :
    OmegaChooseGroupable (ClosedExtension X) ↔ OmegaChooseGroupable X := ⟨down, up⟩

end TopologyByExample.ClosedExtension
