/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Separation.Basic

/-!
# Adding one point for each ordered pair of distinct points

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

universe u

/-- An ordered pair of distinct points. -/
structure Edge (X : Type u) where
  /-- The first entry of the pair. -/
  left : X
  /-- The second entry of the pair. -/
  right : X
  /-- The entries are distinct. -/
  ne : left ≠ right

/-- The old points and one new point for each ordered pair. -/
inductive Extension (X : Type u)
  /-- An old point. -/
  | base (x : X)
  /-- The new point of an ordered pair. -/
  | tip (e : Edge X)

namespace Extension

variable {X : Type u} [TopologicalSpace X]

/-- A neighbourhood of a new point contains deleted neighbourhoods
of both endpoints, in the open original space. -/
instance : TopologicalSpace (Extension X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ e, tip e ∈ U →
    base ⁻¹' U ∈ 𝓝[≠] e.left ∧ base ⁻¹' U ∈ 𝓝[≠] e.right
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨univ_mem, univ_mem⟩⟩
  isOpen_inter := fun U V hu hv ↦
    ⟨hu.1.inter hv.1, fun e he ↦ ⟨inter_mem (hu.2 e he.1).1 (hv.2 e he.2).1,
      inter_mem (hu.2 e he.1).2 (hv.2 e he.2).2⟩⟩
  isOpen_sUnion := by
    intro 𝒰 h𝒰
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h𝒰 _ hu).1
    intro e he
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp he
    have hs := preimage_mono (f := base) (subset_sUnion_of_mem hu)
    exact ⟨mem_of_superset ((h𝒰 _ hu).2 e hm).1 hs,
      mem_of_superset ((h𝒰 _ hu).2 e hm).2 hs⟩

theorem open_iff (U : Set (Extension X)) :
    IsOpen U ↔ IsOpen (base ⁻¹' U) ∧ ∀ e, tip e ∈ U →
      base ⁻¹' U ∈ 𝓝[≠] e.left ∧ base ⁻¹' U ∈ 𝓝[≠] e.right := Iff.rfl

omit [TopologicalSpace X] in
theorem base_injective : Injective (@base X) := fun _ _ h ↦ base.inj h

omit [TopologicalSpace X] in
theorem tip_injective : Injective (@tip X) := fun _ _ h ↦ tip.inj h

/-- The old space sits as an open subspace. -/
theorem embedding : IsOpenEmbedding (@base X) := by
  refine .of_continuous_injective_isOpenMap
    (continuous_def.mpr fun U hu ↦ ((open_iff U).mp hu).1) base_injective ?_
  intro U hu
  refine (open_iff _).mpr ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ base_injective]
  rintro e ⟨_, _, he⟩
  cases he

/-- Any set of new points is closed. -/
theorem closed_tips (E : Set (Edge X)) : IsClosed (tip '' E) := by
  apply isOpen_compl_iff.mp
  have he : base ⁻¹' (tip '' E)ᶜ = univ := by
    ext x
    simp
  exact (open_iff _).mpr (by rw [he]; exact ⟨isOpen_univ, fun _ _ ↦ ⟨univ_mem, univ_mem⟩⟩)

instance [T1Space X] : T1Space (Extension X) := by
  constructor
  intro z
  apply isOpen_compl_iff.mp
  have hf := ((finite_singleton z).preimage base_injective.injOn).isClosed.isOpen_compl
  rw [open_iff, preimage_compl]
  have hn : ∀ x : X, (base ⁻¹' {z})ᶜ ∈ 𝓝[≠] x := by
    intro x
    by_cases he : base x = z
    · refine mem_of_superset self_mem_nhdsWithin ?_
      exact fun y hy hz ↦ hy (base_injective ((show base y = z from hz).trans he.symm))
    exact mem_nhdsWithin_of_mem_nhds (hf.mem_nhds he)
  exact ⟨hf, fun _ _ ↦ ⟨hn _, hn _⟩⟩

theorem left_limit (e : Edge X) : Tendsto base (𝓝[≠] e.left) (𝓝 (tip e)) :=
  tendsto_nhds.mpr fun _ ho he ↦ (((open_iff _).mp ho).2 e he).1

theorem right_limit (e : Edge X) : Tendsto base (𝓝[≠] e.right) (𝓝 (tip e)) :=
  tendsto_nhds.mpr fun _ ho he ↦ (((open_iff _).mp ho).2 e he).2

variable [∀ x : X, (𝓝[≠] x).NeBot]

/-- The base is dense when it has no isolated points. -/
theorem dense : DenseRange (@base X) := by
  rintro (x | e)
  · exact subset_closure (mem_range_self _)
  exact mem_closure_of_tendsto (left_limit e) (Eventually.of_forall fun x ↦ mem_range_self x)

end Extension

end TopologyByExample.OrderedCantorPairs
