/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphConstruction
public import TopologyByExample.Spaces.JonesGraphDense
public import TopologyByExample.Spaces.BernsteinGroupCoincidence
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Algebra.Module.Basic

/-!
# An additive Jones graph failing countable dense homogeneity

For a map matching the chosen dense sets, all rational differences
of first coordinates vary on every open part of the closed graph
relation. This puts that relation among the linear exclusions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open CDHBernstein BernsteinGroup

namespace Example

variable (A : Example)

private theorem pairs (e : A.graph ≃ₜ A.graph) :
    ∃ g : A.graph → relation e, Continuous g ∧ DenseRange g ∧
      ∀ x, (g x).val = (x.val, (e x).val) := by
  let f (x : A.graph) := (x.val, (e x).val)
  have hf : Continuous f :=
    continuous_subtypeVal.prodMk (continuous_subtypeVal.comp e.continuous)
  let g : A.graph → relation e := fun x ↦ ⟨f x, subset_closure (mem_range_self x)⟩
  refine ⟨g, hf.subtype_mk _, ?_, fun _ ↦ rfl⟩
  intro p
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
  exact p.property

theorem eligible_of_match {D E : Set A.graph} (hd : Dense D)
    (hs : BernsteinGroup.Separated (A.axis '' D) (A.axis '' E))
    {e : A.graph ≃ₜ A.graph} (he : e '' D = E) : Eligible .linear (relation e) := by
  obtain ⟨g, hg, hr, hp⟩ := A.pairs e
  let T : Option ℚ → relation e → ℝ
    | none => fun p ↦ p.val.1.1
    | some q => fun p ↦ p.val.2.1 - q • p.val.1.1
  have ht (i : Option ℚ) : Continuous (T i) := by
    cases i with
    | none => exact continuous_subtypeVal.fst.fst
    | some q =>
      exact continuous_subtypeVal.snd.fst.sub (continuous_subtypeVal.fst.fst.const_smul q)
  have hi (i : Option ℚ) : InjOn (T i ∘ g) D := by
    intro x hx y hy hu
    cases i with
    | none =>
      simp only [Function.comp_apply, T, hp] at hu
      exact A.axis.injective hu
    | some q =>
      simp only [Function.comp_apply, T, hp] at hu
      change A.axis (e x) - q • A.axis x = A.axis (e y) - q • A.axis y at hu
      have hm (a : A.graph) (ha : a ∈ D) : A.axis (e a) ∈ A.axis '' E :=
        mem_image_of_mem _ (he ▸ mem_image_of_mem e ha)
      apply e.injective
      apply A.axis.injective
      apply hs _ (mem_image_of_mem _ hx) _ (mem_image_of_mem _ hy) _ (hm x hx) _ (hm y hy) q
      rw [smul_sub, sub_eq_sub_iff_add_eq_add]
      rw [sub_eq_sub_iff_add_eq_add] at hu
      simpa only [add_comm] using hu
  have hv (i : Option ℚ) := varies hd hg hr (hi i)
  have : Nonempty (relation e) := Nonempty.map g inferInstance
  have hc : IsClosed (relation e) := isClosed_closure
  have : IsCompletelyMetrizableSpace (relation e) := hc.isCompletelyMetrizableSpace
  intro B hb
  obtain ⟨p, hu⟩ := avoid_tests T ht hv hb
  refine ⟨p.val.1, p.val.2, p.property, hu none, ?_⟩
  rintro ⟨u, hu', q, heq⟩
  apply hu (some q)
  change p.val.2.1 - q • p.val.1.1 ∈ B
  rw [← heq, add_sub_cancel_right]
  exact hu'

theorem not_cdh_of_guarded (h : Guarded .linear A.graph) :
    ¬CountableDenseHomogeneousSpace A.graph := by
  intro hc
  obtain ⟨D, hd, hu⟩ := exists_countable_dense A.graph
  obtain ⟨E, he, hv, hs⟩ := A.separated hd
  obtain ⟨e, hm⟩ := hc.out D E hd hu he hv
  exact A.single.not_sealed e (h _ isClosed_closure (A.eligible_of_match hu hs hm))

end Example

/-- An additive Jones graph need not be countable dense homogeneous. -/
theorem exists_additive :
    ∃ A : Example, Linear A.graph ∧ ¬CountableDenseHomogeneousSpace A.graph := by
  obtain ⟨A, hl, h⟩ := PartialGraph.construct .linear
  exact ⟨A, hl rfl, A.not_cdh_of_guarded h⟩

end TopologyByExample.JonesGraph
