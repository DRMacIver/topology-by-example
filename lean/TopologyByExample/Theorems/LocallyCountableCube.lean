/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Product
import Mathlib.Order.Filter.Cocardinal

/-!
# A Boolean cube image with a non-Gδ limit point

Choose a countable clopen neighbourhood at each point. Their indicator
functions give a map into a Boolean cube which misses the origin. Each
coordinate is zero off a countable set. Each neighbourhood of the origin
therefore misses only countably many image points. This gives a Lindelöf
space in which the origin is not a Gδ point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample

/-- Adjoin a non-Gδ point to a continuous image of an uncountable locally countable
zero-dimensional space. -/
public theorem exists_nonGdelta_cube_image {X : Type} [TopologicalSpace X] [ZeroDimensionalSpace X]
    [Uncountable X] (h : ∀ x : X, ∃ A ∈ 𝓝 x, A.Countable) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (_ : T1Space Y) (_ : ZeroDimensionalSpace Y)
      (_ : LindelofSpace Y) (p : Y) (g : X → Y), Continuous g ∧ (∀ y : Y, y = p ∨ y ∈ range g) ∧
      ∀ N : ℕ → Set Y, (∀ n, N n ∈ 𝓝 p) → ∃ y, y ≠ p ∧ ∀ n, y ∈ N n := by
  have hd (x : X) : ∃ D : Set X, IsClopen D ∧ x ∈ D ∧ D.Countable := by
    obtain ⟨A, ha, hac⟩ := h x
    obtain ⟨D, ⟨hc, hx⟩, hs⟩ := (nhds_basis_isClopen x).mem_iff.mp ha
    exact ⟨D, hc, hx, hac.mono hs⟩
  choose D ho hi hc using hd
  let z : X → Bool := fun _ ↦ false
  let f : X → X → Bool := fun x i ↦ (D i).boolIndicator x
  have hf : Continuous f :=
    continuous_pi fun i ↦ (continuous_boolIndicator_iff_isClopen _).mpr (ho i)
  have ht : Tendsto f cocountable (𝓝 z) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    have hm : (D i)ᶜ ∈ cocountable := mem_cocountable.mpr (by rw [compl_compl]; exact hc i)
    exact eventually_of_mem hm fun x hx ↦ ((D i).notMem_iff_boolIndicator x |>.mp hx).symm
  let Z := insert z (range f)
  let p : Z := ⟨z, mem_insert _ _⟩
  let g : X → Z := fun x ↦ ⟨f x, mem_insert_of_mem _ (mem_range_self _)⟩
  have hcov : ∀ y : Z, y = p ∨ y ∈ range g := by
    rintro ⟨y, rfl | ⟨x, rfl⟩⟩
    · exact Or.inl rfl
    · exact Or.inr ⟨x, rfl⟩
  have hg : Tendsto g cocountable (𝓝 p) := tendsto_subtype_rng.mpr ht
  refine ⟨Z, inferInstance, inferInstance, zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal,
    ?_, p, g, hf.subtype_mk _, hcov, ?_⟩
  · refine ⟨isLindelof_of_countable_subcover fun U hu hU ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hU (mem_univ p))
    have hsmall : (U i)ᶜ.Countable := by
      apply ((mem_cocountable.mp (hg ((hu i).mem_nhds hi))).image g).mono
      intro y hy
      rcases hcov y with rfl | ⟨x, rfl⟩
      · exact (hy hi).elim
      · exact ⟨x, hy, rfl⟩
    obtain ⟨s, hs, hsu⟩ := hsmall.isLindelof.elim_countable_subcover U hu
      ((subset_univ _).trans hU)
    refine ⟨insert i s, hs.insert i, fun y _ ↦ ?_⟩
    by_cases hy : y ∈ U i
    · exact mem_iUnion₂.mpr ⟨i, mem_insert i s, hy⟩
    obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hsu hy)
    exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem i hj, hyj⟩
  intro N hN
  have hcN := countable_iUnion fun n ↦ mem_cocountable.mp (hg (hN n))
  have hne : (⋃ i, (g ⁻¹' N i)ᶜ) ≠ univ := fun he ↦ not_countable_univ (he ▸ hcN)
  obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem _).mp hne
  refine ⟨g x, ?_, fun n ↦ Classical.byContradiction fun hn ↦ hx (mem_iUnion.mpr ⟨n, hn⟩)⟩
  intro he
  have he' : (D x).boolIndicator x = false := congrFun (congrArg Subtype.val he) x
  exact ((D x).notMem_iff_boolIndicator x).mpr he' (hi x)

end TopologyByExample
