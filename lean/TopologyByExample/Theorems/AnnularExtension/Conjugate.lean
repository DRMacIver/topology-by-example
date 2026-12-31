/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.OpenPartialHomeomorph.Continuity

/-!
# Transporting a compactly supported homeomorphism through a chart

A conjugate defined in part of a Hausdorff space extends by the identity
when the original map is supported in a compact subset of the chart domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {K : Set X} {h : OpenPartialHomeomorph X Y} {f : X ≃ₜ X}

private theorem preserves (hs : K ⊆ h.source) (hf : ∀ x, x ∉ K → f x = x) :
    MapsTo f h.source h.source := by
  intro x hx
  by_contra hn
  have he := f.injective (hf _ fun hk ↦ hn (hs hk))
  exact hn (he.symm ▸ hx)

variable [T2Space Y]

private theorem extend (hK : IsCompact K) (hs : K ⊆ h.source)
    (hf : ∀ x, x ∉ K → f x = x) :
    ∃ F : Y → Y, Continuous F ∧ (∀ x ∈ h.source, F (h x) = h (f x)) ∧
      ∀ y, y ∉ h '' K → F y = y := by
  classical
  let F (y : Y) := if y ∈ h.target then h (f (h.symm y)) else y
  have he {x} (hx : x ∈ h.source) : F (h x) = h (f x) := by
    simp only [F, ite_eq_left (h.map_source hx), h.left_inv hx]
  have hi (y : Y) (hy : y ∉ h '' K) : F y = y := by
    by_cases ht : y ∈ h.target
    · have hn : h.symm y ∉ K := fun hk ↦ hy ⟨_, hk, h.right_inv ht⟩
      simp only [F, ite_eq_left ht, hf _ hn, h.right_inv ht]
    · exact ite_eq_right ht
  refine ⟨F, continuous_iff_continuousAt.mpr ?_, fun _ hx ↦ he hx, hi⟩
  intro y
  by_cases hy : y ∈ h.target
  · have hf' := preserves hs hf (h.map_target hy)
    refine ((h.continuousAt hf').comp (f := f ∘ h.symm)
      (f.continuous.continuousAt.comp (h.symm.continuousAt hy))).congr ?_
    filter_upwards [h.open_target.mem_nhds hy] with z hz
    exact (ite_eq_left hz).symm
  · have hn : y ∉ h '' K := by
      rintro ⟨x, hx, rfl⟩
      exact hy (h.map_source (hs hx))
    have hc := (hK.image_of_continuousOn (h.continuousOn.mono hs)).isClosed
    refine (continuousAt_id (x := y)).congr ?_
    filter_upwards [hc.isOpen_compl.mem_nhds hn] with z hz
    exact (hi _ hz).symm

/-- Conjugate a compactly supported homeomorphism by a chart defined on its support. -/
theorem exists_conjugate (hK : IsCompact K) (hs : K ⊆ h.source)
    (hf : ∀ x, x ∉ K → f x = x) :
    ∃ F : Y ≃ₜ Y, (∀ x ∈ h.source, F (h x) = h (f x)) ∧
      ∀ y, y ∉ h '' K → F y = y := by
  have hf' (x : X) (hx : x ∉ K) : f.symm x = x :=
    f.symm_apply_eq.mpr (hf x hx).symm
  obtain ⟨F, hc, he, hi⟩ := extend hK hs hf
  obtain ⟨G, hd, hg, hj⟩ := extend hK hs hf'
  have hl : Function.LeftInverse G F := by
    intro y
    by_cases hy : y ∈ h '' K
    · obtain ⟨x, hx, rfl⟩ := hy
      rw [he _ (hs hx), hg _ (preserves hs hf (hs hx)), f.symm_apply_apply]
    · rw [hi _ hy, hj _ hy]
  have hr : Function.RightInverse G F := by
    intro y
    by_cases hy : y ∈ h '' K
    · obtain ⟨x, hx, rfl⟩ := hy
      rw [hg _ (hs hx), he _ (preserves hs hf' (hs hx)), f.apply_symm_apply]
    · rw [hj _ hy, hi _ hy]
  exact ⟨⟨⟨F, G, hl, hr⟩, hc, hd⟩, he, hi⟩

end TopologyByExample.FixedPointIndex.CollarFill
