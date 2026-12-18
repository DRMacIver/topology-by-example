/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteRealPower
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.LeafBundle010
public import TopologyByExample.Spaces.LeafBundle013
public import TopologyByExample.Spaces.SparseTwin029
public import TopologyByExample.Spaces.TinyBundle005
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Geometry and cardinality of the finite-support real power

Finite supports are stable under linear combinations, so convex neighbourhoods
in the product give arc connected neighbourhoods in the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.FiniteRealPower

variable {ι : Type}

private def subspace (ι : Type) : Submodule ℝ (ι → ℝ) where
  carrier := FiniteRealPower ι
  zero_mem' := by simp [FiniteRealPower]
  add_mem' := by
    intro x y hx hy
    exact (Set.Finite.union hx hy).subset (Function.support_add _ _)
  smul_mem' := by
    intro c x hx
    exact Set.Finite.subset hx (Function.support_const_smul_subset _ _)

/-- Every pair of distinct points is joined by a straight arc. -/
theorem arc : InjectivelyPathConnectedSpace (FiniteRealPower ι) := by
  change InjectivelyPathConnectedSpace (subspace ι)
  exact injectivelyPathConnectedSpace_of_real_vector_space

/-- The subspace has a basis of open convex sets. -/
theorem localArc : LocallyInjectivelyPathConnectedSpace (FiniteRealPower ι) := by
  change LocallyInjectivelyPathConnectedSpace (subspace ι)
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨V, ⟨hV, hconv⟩, hsub⟩ :=
    (LocallyConvexSpace.convex_basis (𝕜 := ℝ) x).mem_iff.mp (hU.mem_nhds hx)
  exact ⟨interior V, isOpen_interior, mem_interior_iff_mem_nhds.mpr hV,
    interior_subset.trans hsub, injectivelyPathConnectedSpace_of_convex hconv.interior⟩

/-- A finite list of indices and values determines each point. -/
theorem card [Infinite ι] : #(FiniteRealPower ι) = max #ι continuum := by
  classical
  let e : (ι →₀ ℝ) ≃ FiniteRealPower ι :=
    { toFun := fun f ↦ ⟨f, f.support.finite_toSet.subset fun _ hi ↦ Finsupp.mem_support_iff.mpr hi⟩
      invFun := fun x ↦ Finsupp.ofSupportFinite x.val x.property
      left_inv := fun _ ↦ DFunLike.ext _ _ fun _ ↦ rfl
      right_inv := fun _ ↦ Subtype.ext rfl }
  rw [← e.cardinal_eq, mk_finsupp_of_infinite, mk_real]

/-- Indexing by the reals gives continuum many points. -/
theorem card_real : #(FiniteRealPower ℝ) = continuum := by rw [card, mk_real, max_self]

/-- Indexing by sets of reals gives power continuum many points. -/
theorem card_set : #(FiniteRealPower (Set ℝ)) = 2 ^ continuum := by
  rw [card, mk_set, mk_real, max_eq_left (cantor _).le]

/-- A second power set takes the cardinality above power continuum. -/
theorem card_large : ¬ #(FiniteRealPower (Set (Set ℝ))) ≤ 2 ^ continuum := by
  rw [card, mk_set, mk_set, mk_real]
  exact not_le_of_gt ((cantor _).trans_le (le_max_left _ _))

open Filter

/-- With uncountably many coordinates, the origin is not a Gδ. -/
theorem not_first [Uncountable ι] : ¬FirstCountableTopology (FiniteRealPower ι) := by
  classical
  intro h
  let z : FiniteRealPower ι := ⟨0, by simp [FiniteRealPower]⟩
  let e : ι → FiniteRealPower ι := fun i ↦
    ⟨fun j ↦ if j = i then 1 else 0, (finite_singleton i).subset fun j hj ↦ by
      by_contra hn
      exact hj (by simp [show j ≠ i from hn])⟩
  have he : Tendsto e cofinite (𝓝 z) := by
    rw [IsInducing.subtypeVal.tendsto_nhds_iff]
    refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_cofinite_ne j] with i hi
    simp [z, e, Ne.symm hi]
  obtain ⟨T, ho, hc, ht⟩ := IsGδ.singleton z
  have hcount : (⋃ U ∈ T, (e ⁻¹' U)ᶜ).Countable := by
    refine hc.biUnion fun U hu ↦ Set.Finite.countable ?_
    exact he ((ho U hu).mem_nhds (mem_sInter.mp (ht ▸ mem_singleton z) U hu))
  apply Set.not_countable_univ (α := ι)
  refine hcount.mono fun i _ ↦ ?_
  by_contra hn
  have hm : e i ∈ ⋂₀ T := fun U hu ↦ by
    by_contra hn'
    exact hn (mem_biUnion hu (show i ∈ (e ⁻¹' U)ᶜ from hn'))
  rw [← ht, mem_singleton_iff] at hm
  have h1 : (e i).val i = z.val i := by rw [hm]
  simp [e, z] at h1

end TopologyByExample.FiniteRealPower
