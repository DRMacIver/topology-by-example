/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Thinning a family of discrete blocks

A continuous map distinguishes the points in each block and is constant on every
later block. The images of all other blocks can be covered, up to closure, by
the images of the earlier points and one representative per later block. After
deleting these closed sets, sufficiently large blocks retain their cardinalities
and form one discrete subspace.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal
open TopologyByExample.Cardinals

namespace TopologyByExample.OpenProblems.ShelahThin

/-- Pospíšil's inequality bounds the cardinality of a closure in a Hausdorff space. -/
theorem closure_bound {Y : Type} [TopologicalSpace Y] [T2Space Y] {S : Set Y} {b : Cardinal}
    (hω : ℵ₀ ≤ b) (hS : #S ≤ b) : #(closure S) ≤ 2 ^ ((2 : Cardinal) ^ b) := by
  let f : S → closure S := Set.inclusion subset_closure
  have hd : Dense (range f) := (denseRange_inclusion_iff subset_closure).mpr subset_rfl
  have hb : density (closure S) ≤ b := (density_le_of_dense hd).trans
    (max_le hω (mk_range_le.trans hS))
  exact ((mk_le_card _).trans (card_le_two_pow_two_pow_density _)).trans
    (power_le_power_left two_ne_zero (power_le_power_left two_ne_zero hb))

/-- Discrete blocks large enough to survive their earlier points and the common
images of all later blocks admit a single discrete set dominating their sizes. -/
theorem thin_blocks {I X : Type} [LinearOrder I] [TopologicalSpace X]
    (D : I → Set X) (hn : ∀ i, (D i).Nonempty) (hd : ∀ i, IsDiscrete (D i))
    (π : ∀ i, X → (D i → ℝ)) (hc : ∀ i, Continuous (π i))
    (hi : ∀ i, InjOn (π i) (D i))
    (hconst : ∀ i j, i < j → ∀ x ∈ D j, ∀ y ∈ D j, π i x = π i y)
    (hsize : ∀ i, (2 : Cardinal) ^ ((2 : Cardinal) ^ max ℵ₀ (max #I #(⋃ j < i, D j))) < #(D i)) :
    ∃ E : Set X, IsDiscrete E ∧ ∀ i, #(D i) ≤ #E := by
  classical
  choose r hr using hn
  let past (i : I) := ⋃ j < i, D j
  let b (i : I) := max ℵ₀ (max #I #(past i))
  let W (i : I) := past i ∪ range r
  let K (i : I) := closure (π i '' W i)
  let F (i : I) := π i ⁻¹' K i
  let B (i : I) := D i \ F i
  have hω (i : I) : ℵ₀ ≤ b i := le_max_left _ _
  have hclosed (i : I) : IsClosed (F i) := isClosed_closure.preimage (hc i)
  have hK (i : I) : #(K i) ≤ 2 ^ ((2 : Cardinal) ^ b i) := by
    apply closure_bound (hω i)
    apply mk_image_le.trans
    exact (mk_union_le _ _).trans (add_le_of_le (hω i)
      ((le_max_right _ _).trans (le_max_right _ _))
      (mk_range_le.trans ((le_max_left _ _).trans (le_max_right _ _))))
  have hB (i : I) : #(B i) = #(D i) := by
    apply mk_sdiff_eq_left'
    · apply aleph0_le_mk_set.mp
      exact (hω i).trans (((Cardinal.cantor (b i)).le.trans (Cardinal.cantor _).le).trans
        (hsize i).le)
    · let f (x : (D i ∩ F i : Set X)) : K i := ⟨π i x, x.property.2⟩
      have hf : Function.Injective f := fun x y h ↦ Subtype.ext <|
        hi i x.property.1 y.property.1 (congrArg Subtype.val h)
      exact (mk_le_of_injective hf).trans_lt ((hK i).trans_lt (hsize i))
  have outside {i j : I} (hne : i ≠ j) {x : X} (hx : x ∈ D j) : x ∈ F i := by
    apply subset_closure
    rcases lt_or_gt_of_ne hne with h | h
    · exact ⟨r j, Or.inr (mem_range_self j), (hconst i j h x hx _ (hr j)).symm⟩
    · exact ⟨x, Or.inl (mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨h, hx⟩⟩), rfl⟩
  refine ⟨⋃ i, B i, ?_, fun i ↦ hB i ▸ mk_le_mk_of_subset (subset_iUnion B i)⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨V, hv, hVD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd i) x hi.1
  refine ⟨V ∩ (F i)ᶜ, hv.inter (hclosed i).isOpen_compl, subset_antisymm ?_ ?_⟩
  · rintro y ⟨⟨hy, hyF⟩, hyB⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hyB
    by_cases h : i = j
    · subst j
      exact hVD ▸ (show y ∈ V ∩ D i from ⟨hy, hj.1⟩)
    · exact (hyF (outside h hj.1)).elim
  · exact singleton_subset_iff.mpr ⟨⟨(show x ∈ V ∩ D i from hVD ▸ mem_singleton x).1, hi.2⟩, hx⟩

end TopologyByExample.OpenProblems.ShelahThin
