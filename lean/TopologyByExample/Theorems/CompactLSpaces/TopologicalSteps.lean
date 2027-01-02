/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Sequences

/-!
# Topological steps in the construction against compact L-spaces

In the trace-colouring branch of the construction against compact L-spaces, a colour
class is discrete. A countable colouring of an uncountable family therefore produces
a subspace which is not Lindelöf.

In the measure branch, a point outside the closures of all initial segments of the
family cannot lie in its closure in a Fréchet–Urysohn space.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

namespace TopologyByExample.CompactLSpaces

open Set

/-- In a left-separated family, colour the indices differently whenever an earlier
neighbourhood meets a later point. Some monochromatic subspace is then not Lindelöf. -/
theorem exists_not_isLindelof_colorClass {I X : Type*} [LinearOrder I] [TopologicalSpace X]
    (hI : ¬ Countable I) (x : I → X) (U : I → Set X) (color : I → ℕ)
    (hopen : ∀ i, IsOpen (U i)) (hmem : ∀ i, x i ∈ U i)
    (hearlier : ∀ ⦃i j⦄, i < j → x i ∉ U j)
    (hlater : ∀ ⦃i j⦄, i < j → x j ∈ U i → color i ≠ color j) :
    ∃ n : ℕ, ¬ IsLindelof (x '' (color ⁻¹' {n})) := by
  by_contra! h
  apply hI
  refine Countable.of_preimage_singleton (f := color) fun n ↦ ?_
  let C := color ⁻¹' {n}
  obtain ⟨s, hs, hcover⟩ := (h n).elim_countable_subcover (fun i : C ↦ U i)
    (fun i ↦ hopen i) (by
      rintro _ ⟨i, hi, rfl⟩
      exact mem_iUnion.mpr ⟨⟨i, hi⟩, hmem i⟩)
  have heq : s = univ := by
    apply eq_univ_of_forall
    intro i
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcover ⟨i, i.property, rfl⟩)
    obtain ⟨hjs, hji⟩ := mem_iUnion.mp hj
    have hij : (i : I) = (j : I) := by
      rcases lt_trichotomy (i : I) (j : I) with hlt | heq | hgt
      · exact (hearlier hlt hji).elim
      · exact heq
      · have hc : color (j : I) = color (i : I) :=
          (mem_singleton_iff.mp j.property).trans (mem_singleton_iff.mp i.property).symm
        exact (hlater hgt hji hc).elim
    exact (Subtype.ext hij).symm ▸ hjs
  rw [heq, countable_univ_iff] at hs
  exact hs

/-- When every countable set of indices is bounded in a strict initial segment,
every point in the closure of the family is already in one of the initial closures. -/
theorem closure_range_eq_iUnion_closure_image_Iio {I X : Type*} [Preorder I]
    [TopologicalSpace X] [FrechetUrysohnSpace X] (x : I → X)
    (hbound : ∀ s : Set I, s.Countable → ∃ j, s ⊆ Iio j) :
    closure (range x) = ⋃ j, closure (x '' Iio j) := by
  ext z
  constructor
  · intro hz
    obtain ⟨y, hy, hlim⟩ := mem_closure_iff_seq_limit.mp hz
    choose i hi using hy
    obtain ⟨j, hj⟩ := hbound (range i) (countable_range i)
    refine mem_iUnion.mpr ⟨j, mem_closure_iff_seq_limit.mpr ⟨y, ?_, hlim⟩⟩
    exact fun n ↦ ⟨i n, hj (mem_range_self n), hi n⟩
  · intro hz
    obtain ⟨j, hj⟩ := mem_iUnion.mp hz
    exact closure_mono (image_subset_range _ _) hj

end TopologyByExample.CompactLSpaces
