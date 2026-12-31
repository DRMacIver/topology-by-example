/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Visitors.Refinement
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A lift into a sequential group

The union of the word stages is a subgroup. With the final topology it
is sequential and still receives each stage of the original map
continuously.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section



variable {Z : Type} [UniformSpace Z] [Group Z] (f : W → Z)

private def generated : Subgroup Z where
  carrier := {x | ∃ n, x ∈ span f n}
  one_mem' := ⟨0, span_one _ _⟩
  inv_mem' := by
    rintro x ⟨n, h⟩
    exact ⟨n + 1, by simpa using span_div f (span_one f n) h⟩
  mul_mem' := by
    rintro x y ⟨n, hx⟩ ⟨m, hy⟩
    have h₁ := span_mono f (le_max_left n m) hx
    have h₂ := span_mono f (le_max_right n m) hy
    have h₃ := span_div f (span_one _ _) h₂
    have h₄ := span_div f (span_mono f (Nat.le_succ _) h₁) h₃
    exact ⟨_, by simpa using h₄⟩

private def layer (n : ℕ) : Set (generated f) := (generated f).subtype ⁻¹' span f n

private theorem layer_param {n : ℕ} (h : Param (span f n)) : Param (layer f n) := by
  obtain ⟨X, _, u, hm, hu, he⟩ := h
  have h₁ (x : X) : u x ∈ span f n := he ▸ mem_range_self x
  let v (x : X) : generated f := ⟨u x, n, h₁ x⟩
  refine ⟨X, _, v, hm, hu.subtype_mk _, ?_⟩
  ext x
  constructor
  · rintro ⟨p, rfl⟩
    exact h₁ _
  intro hx
  obtain ⟨p, hp⟩ := (show x.val ∈ range u from he.symm ▸ (show x.val ∈ span f n from hx))
  exact ⟨p, Subtype.ext hp⟩

private theorem layer_exhausts (x : generated f) : ∃ n, x ∈ layer f n := x.property

private theorem layer_mono : Monotone (layer f) := fun _ _ h _ hx ↦ span_mono f h hx

/-- Factor all the stages at once through the sequential subgroup. -/
theorem lift_sequential [IsTopologicalGroup Z] [T2Space Z] [CompleteSpace Z]
    (hf : ∀ n, ContinuousOn f (level n)) :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (i : G →* Z) (g : W → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ Continuous i ∧
      (∀ n, ContinuousOn g (level n)) ∧ ∀ x ∈ points, i (g x) = f x := by
  classical
  have hp (n) : Param (layer f n) := layer_param f (represented hf n)
  have hg := group_final hp (layer_mono f) (layer_exhausts f)
    (fun _ _ hx _ hy ↦ span_div f hx hy)
  have hs := sequential_final hp
  have hmem (x : W) (hx : x ∈ points) : f x ∈ generated f := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact ⟨n, span_contains _ _ (mem_image_of_mem _ hn)⟩
  let g (x : W) : generated f := if h : x ∈ points then ⟨f x, hmem x h⟩ else 1
  have he (x) (hx : x ∈ points) : (g x).val = f x := by simp [g, hx]
  have hc (n : ℕ) : @ContinuousOn W (generated f) _ (finalSpace (layer f)) g (level n) := by
    refine (@continuousOn_iff_continuous_domRestrict _ _ _ (finalSpace (layer f)) _ _).mpr ?_
    refine into_final (n := n) ?_ ?_
    · apply IsEmbedding.subtypeVal.isInducing.continuous_iff.mpr
      exact (hf n).domRestrict.congr fun x ↦ (he x (level_le _ x.property)).symm
    intro x
    change (g x).val ∈ span f n
    rw [he x (level_le _ x.property)]
    exact span_contains _ _ (mem_image_of_mem _ x.property)
  have hi : @Continuous (generated f) Z (finalSpace (layer f)) _ (generated f).subtype :=
    @Continuous.comp _ _ _ (finalSpace (layer f)) _ _ _ _ continuous_subtypeVal from_final
  let t := finalSpace (layer f)
  have ht : @T2Space (generated f) t :=
    @T2Space.of_injective_continuous _ _ t _ _ _ Subtype.val_injective hi
  exact ⟨generated f, inferInstance, t, (generated f).subtype, g, hg, ht, hs, hi, hc, he⟩

assert_standard_axioms lift_sequential

end

end TopologyByExample.OpenProblems.Resolved.Visitors
