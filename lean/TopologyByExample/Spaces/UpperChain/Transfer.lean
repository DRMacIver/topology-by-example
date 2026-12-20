/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Operators.SparseTwin001
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# Open extensions and two kinds of convergence test

A well-ordered net converging into an open subspace is eventually in the
subspace. Compact Hausdorff tests detect even the specialisation of one
point to another, by allowing a constant sequence with a different limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- The compact Hausdorff tests for openness detect specialisation. -/
theorem generalization_of_compact_tests {U : Set X}
    (h : ∀ (K : Type u) [TopologicalSpace K], [CompactSpace K] → [T2Space K] →
      ∀ f : K → X, Continuous f → IsOpen (f ⁻¹' U))
    {x y : X} (hxy : x ⤳ y) (hy : y ∈ U) : x ∈ U := by
  let f : OnePoint (ULift.{u} ℕ) → X := fun z ↦ z.elim y fun _ ↦ x
  have hf : Continuous f := (OnePoint.continuous_iff f).mpr
    ⟨tendsto_const_nhds.mono_right hxy.nhds_le_nhds, continuous_const⟩
  have : NoncompactSpace (ULift.{u} ℕ) := ⟨fun h ↦ infinite_univ h.finite_of_discrete⟩
  obtain ⟨_, hm⟩ := OnePoint.denseRange_coe.exists_mem_open (h _ f hf) ⟨∞, hy⟩
  exact hm

/-- A copy of βℕ contained in an embedded subspace lifts to that subspace. -/
theorem lift_betaNat {i : X → Y} (hi : IsEmbedding i) {f : Ultrafilter ℕ → Y}
    (hf : IsEmbedding f) (h : ∀ z, f z ∈ range i) : ContainsBetaNat X := by
  choose g hg using h
  refine ⟨g, hi.of_comp_iff.mp ?_⟩
  rwa [show i ∘ g = f from funext hg]

namespace RadialMore

/-- Pseudoradiality passes to open subspaces. -/
theorem Pseudo.of_openEmbedding {f : X → Y} (hf : IsOpenEmbedding f) (h : Pseudo Y) :
    Pseudo X := by
  refine ⟨fun A ha ↦ ?_⟩
  let B := {y : Y | ∀ x, f x = y → x ∈ A}
  have hb : ChainClosed B := by
    intro S _ _ _ hs y ht x hx
    subst y
    obtain ⟨j, hj⟩ := eventually_atTop.mp (ht
      (hf.isOpen_range.mem_nhds (mem_range_self x)))
    choose g hg using fun i : S ↦ show (max i j).val ∈ range f from
      hj (max i j) (le_max_right _ _)
    refine ha.mem (f := g) (fun i ↦ hs (max i j).property _ (hg i))
      (hf.tendsto_nhds_iff.mpr (ht.congr' ?_))
    filter_upwards [eventually_ge_atTop j] with i hi
    exact (show f (g i) = i.val by rw [hg, max_eq_left hi]).symm
  have he : f ⁻¹' B = A := by
    ext x
    exact ⟨fun hx ↦ hx _ rfl, fun hx y hy ↦ hf.injective hy ▸ hx⟩
  exact he ▸ (h.out _ hb).preimage hf.continuous


end RadialMore

namespace OpenExtension

/-- Open extensions preserve compact generation. -/
theorem generated (h : CompactlyGeneratedSpace X) : CompactlyGeneratedSpace (OpenExtension X) := by
  apply compactlyGeneratedSpace_of_isOpen
  intro U hu
  refine isOpen_iff.mpr ⟨CompactlyGeneratedSpace.isOpen' ?_, fun hp ↦ ?_⟩
  · intro K _ _ _ g hg
    exact hu _ _ (isEmbedding_some.continuous.comp hg)
  · exact eq_univ_of_forall fun z ↦ generalization_of_compact_tests hu (specializes_point z) hp

/-- A nontrivial Hausdorff subspace misses the added point. -/
theorem betaNat_base (h : ContainsBetaNat (OpenExtension X)) : ContainsBetaNat X := by
  obtain ⟨f, hf⟩ := h.out
  apply lift_betaNat isEmbedding_some hf
  intro z
  rw [range_some, mem_compl_iff, mem_singleton_iff]
  intro he
  have : Nontrivial (Ultrafilter ℕ) := Ultrafilter.pure_injective.nontrivial
  obtain ⟨w, hw⟩ := exists_ne z
  exact hw (hf.isInducing.specializes_iff.mp (he.symm ▸ specializes_point (f w))).eq

/-- Open extension preserves and reflects pseudoradiality. -/
theorem pseudo_iff : RadialMore.Pseudo (OpenExtension X) ↔ RadialMore.Pseudo X := by
  refine ⟨RadialMore.Pseudo.of_openEmbedding isOpenEmbedding_some, fun h ↦ ?_⟩
  refine ⟨fun A ha ↦ isClosed_iff.mpr ⟨h.out _ (ha.preimage isEmbedding_some.continuous), ?_⟩⟩
  rintro ⟨z, hz⟩
  exact ha.mem (I := ℕ) (fun _ ↦ hz)
    (tendsto_const_nhds.mono_right (specializes_point z).nhds_le_nhds)

end OpenExtension

end TopologyByExample
