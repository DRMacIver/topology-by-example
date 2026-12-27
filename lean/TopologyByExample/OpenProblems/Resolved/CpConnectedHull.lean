/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRealSupport

/-!
# Detecting connectedness by countable projections in the cube

Suppose a dense subspace of a cube has the same countable projections
as a connected superset. Any separation of the smaller space gives two
open sets whose closures cover the cube. These closures must meet on the
larger space. Since their membership tests together need only countably
many coordinates, they already meet on the smaller space, a contradiction.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.CpConnected

private theorem test {I : Type} {U : Set (I → unitInterval)} (ho : IsOpen U) :
    ∃ D : Set I, D.Countable ∧ ∀ z ∈ closure U, ∀ w,
      (∀ i ∈ D, z i = w i) → w ∈ closure U := by
  classical
  obtain ⟨D, hc, hD⟩ := CpReal.support_open (J := fun _ : I ↦ Icc (0 : ℝ) 1) ho
  refine ⟨D, hc, fun z hz w he ↦ ?_⟩
  let T (v : I → unitInterval) (i : I) := if i ∈ D then v i else w i
  have ht : Continuous T := by
    refine continuous_pi fun i ↦ ?_
    by_cases h : i ∈ D
    · simp only [T, ite_eq_left h]
      exact continuous_apply i
    · simp only [T, ite_eq_right h]
      exact continuous_const
  have hw : T z = w := by
    funext i
    by_cases h : i ∈ D
    · exact (ite_eq_left h).trans (he i h)
    · exact ite_eq_right h
  have hm : MapsTo T U (closure U) :=
    fun v hv ↦ hD v hv _ fun i hi ↦ (ite_eq_left hi).symm
  exact closure_minimal (image_subset_iff.mpr hm) isClosed_closure
    (image_closure_subset_closure_image ht ⟨z, hz, hw⟩)

/-- Preconnectedness descends to a dense subspace of a cube realizing
all countable coordinate prescriptions from the larger space. -/
public theorem hull {I : Type} {A Y : Set (I → unitInterval)} (hd : Dense A) (hAY : A ⊆ Y)
    (hY : IsPreconnected Y) (h : ∀ y ∈ Y, ∀ D : Set I, D.Countable →
      ∃ x ∈ A, ∀ i ∈ D, x i = y i) : IsPreconnected A := by
  rintro U V hu hv hc ⟨a, ha, hau⟩ ⟨b, hb, hbv⟩
  have hy : Y ⊆ closure U ∪ closure V := fun y _ ↦
    closure_minimal (hc.trans (union_subset_union subset_closure subset_closure))
      (isClosed_closure.union isClosed_closure) (hd y)
  obtain ⟨y, hyY, hyU, hyV⟩ := isPreconnected_closed_iff.mp hY _ _
    isClosed_closure isClosed_closure hy ⟨a, hAY ha, subset_closure hau⟩
      ⟨b, hAY hb, subset_closure hbv⟩
  obtain ⟨D, hdD, hD⟩ := test hu
  obtain ⟨E, hdE, hE⟩ := test hv
  obtain ⟨x, hx, he⟩ := h y hyY _ (hdD.union hdE)
  have hne : (U ∩ V).Nonempty := by
    rcases hc hx with hxu | hxv
    · exact mem_closure_iff.mp (hE y hyV x fun i hi ↦ (he i (.inr hi)).symm) _ hu hxu
    · rw [inter_comm]
      exact mem_closure_iff.mp (hD y hyU x fun i hi ↦ (he i (.inl hi)).symm) _ hv hxv
  obtain ⟨z, hz, hza⟩ := hd.inter_open_nonempty _ (hu.inter hv) hne
  exact ⟨z, hza, hz⟩

end TopologyByExample.OpenProblems.Resolved.CpConnected
