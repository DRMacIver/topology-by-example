/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupCoincidence
public import TopologyByExample.Spaces.BernsteinGroupSeparated
public import TopologyByExample.Spaces.CDHBernsteinGraph
public import Mathlib.Topology.Algebra.Module.Basic

/-!
# A homeomorphism matching separated dense sets has a splittable graph closure

Each rational-slope projection is injective on the dense graph of
the given match. Thus a common point of the closure can be chosen
to avoid all prescribed earlier values of the projections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open CDHBernstein

variable {V : Type} [NormedAddCommGroup V] [Module ℚ V]
  [ContinuousConstSMul ℚ V] {X D E : Set V}

omit [Module ℚ V] [ContinuousConstSMul ℚ V] in
theorem dense_inside (hd : Dense D) (hx : D ⊆ X) : Dense (Subtype.val ⁻¹' D : Set X) := by
  intro x
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, image_preimage_eq_of_subset]
  · exact hd x.val
  · rwa [Subtype.range_val]

omit [Module ℚ V] [ContinuousConstSMul ℚ V] in
private theorem dense_graph (h : X ≃ₜ X) :
    ∃ g : X → relation h, Continuous g ∧ DenseRange g ∧
      ∀ x, (g x).val = (x.val, (h x).val) := by
  let f (x : X) := (x.val, (h x).val)
  have hf : Continuous f :=
    continuous_subtypeVal.prodMk (continuous_subtypeVal.comp h.continuous)
  let g : X → relation h := fun x ↦ ⟨f x, subset_closure (mem_range_self x)⟩
  refine ⟨g, hf.subtype_mk _, ?_, fun _ ↦ rfl⟩
  intro p
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
  exact p.property

theorem graph_split [CompleteSpace V] [Nonempty X] [PerfectSpace X]
    (h : X ≃ₜ X) (hs : Separated D E) (hd : Dense (Subtype.val ⁻¹' D : Set X))
    (he : ∀ x : X, x.val ∈ D → (h x).val ∈ E) : Splittable (relation h) := by
  obtain ⟨g, hg, hr, hp⟩ := dense_graph h
  let T : Option ℚ → relation h → V
    | none => fun p ↦ p.val.1
    | some q => fun p ↦ p.val.2 - q • p.val.1
  have ht (i : Option ℚ) : Continuous (T i) := by
    cases i with
    | none => exact continuous_subtypeVal.fst
    | some q => exact continuous_subtypeVal.snd.sub (continuous_subtypeVal.fst.const_smul q)
  have hi (i : Option ℚ) : InjOn (T i ∘ g) (Subtype.val ⁻¹' D) := by
    intro x hx y hy hu
    cases i with
    | none =>
      simp only [Function.comp_apply, T, hp] at hu
      exact Subtype.ext hu
    | some q =>
      simp only [Function.comp_apply, T, hp] at hu
      apply h.injective
      apply Subtype.ext
      apply hs _ hx _ hy _ (he x hx) _ (he y hy) q
      rw [smul_sub]
      rw [sub_eq_sub_iff_add_eq_add] at hu ⊢
      simpa only [add_comm] using hu
  have hv (i : Option ℚ) := varies hd hg hr (hi i)
  have : Nonempty (relation h) := Nonempty.map g inferInstance
  have hc : IsClosed (relation h) := isClosed_closure
  have : IsCompletelyMetrizableSpace (relation h) := hc.isCompletelyMetrizableSpace
  intro A ha
  obtain ⟨p, hu⟩ := avoid_tests T ht hv ha
  exact ⟨p.val, p.property, hu none, fun q ↦ hu (some q)⟩

end TopologyByExample.BernsteinGroup
