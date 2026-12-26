/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HomogeneousBiLipschitz
public import TopologyByExample.Theorems.BanachCK.LipschitzExtension
import all TopologyByExample.Theorems.CantorBendixsonRank
import Mathlib.Topology.DiscreteSubset
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# The Lipschitz type of C(K,E) at finite Cantor–Bendixson rank

For an arbitrary compact Hausdorff space K of finite rank, the continuous
functions on K with values in a real normed space E are homogeneously
bi-Lipschitz equivalent to the c₀ sum of copies of E on the set of points.
For infinite K this identifies all nonempty finite powers, even when their
Banach space isomorphism types are distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped Cardinal ZeroAtInfty

namespace TopologyByExample.BanachCK

open Banach HomogeneousBiLipschitzEquivalent

universe u

section

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A closed finite-rank subspace splits off up to bi-Lipschitz equivalence. -/
theorem homogeneous_splitRestriction {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {A : Set X} [CompactSpace A] [FiniteCantorBendixsonRankSpace A] (hA : IsClosed A) :
    HomogeneousBiLipschitzEquivalent C(X, E) (C(A, E) × C₀(↥(Aᶜ), E)) := by
  obtain ⟨F, _, hl, hf⟩ := exists_vector_lipschitz_extension_of_finiteRank (E := E)
    (continuous_subtypeVal (p := fun x ↦ x ∈ A)) Subtype.val_injective
  have hr : Function.RightInverse F (vectorRestrictCLM E A) := fun f ↦ ContinuousMap.ext (hf f)
  exact (of_section (vectorRestrictCLM E A) hl hr).trans
    ((HomogeneousBiLipschitzEquivalent.refl _).prodCongr
      (of_equiv (vectorRestrictionKernelEquiv E hA).toContinuousLinearEquiv))

/-- Compact Hausdorff spaces of finite rank give c₀ up to bi-Lipschitz equivalence. -/
theorem homogeneous_c0_of_finiteRank (K : Type u) [TopologicalSpace K] [CompactSpace K]
    [T2Space K] [FiniteCantorBendixsonRankSpace K] :
    HomogeneousBiLipschitzEquivalent C(K, E) C₀(WithDiscreteTopology K, E) := by
  classical
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := K)
  suffices ∀ (k : ℕ) (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y],
      cbDerivedSetIter k (univ : Set Y) = ∅ →
      HomogeneousBiLipschitzEquivalent C(Y, E) C₀(WithDiscreteTopology Y, E) from this n K hn
  intro k
  induction k with
  | zero =>
    intro Y _ _ _ h
    have : DiscreteTopology Y := discreteTopology_iff_isOpen_singleton.mpr fun y ↦
      ((show univ = (∅ : Set Y) from h) ▸ mem_univ y : y ∈ (∅ : Set Y)).elim
    exact of_equiv ((vectorCompactEquivZeroAtInfty E).toContinuousLinearEquiv.trans
      (C0.reindex (WithTopology.equiv Y ⊥).symm))
  | succ k ih =>
    intro Y _ _ _ h
    let D := cbDerivedSet (univ : Set Y)
    have hc : IsClosed D := isClosed_cbDerivedSet_univ
    have : CompactSpace D := isCompact_iff_compactSpace.mp hc.isCompact
    have : DiscreteTopology (↥(Dᶜ)) := discreteTopology_subtype_iff'.mpr fun x hx ↦
      ⟨{x}, not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hx,
        inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
    have hd : cbDerivedSetIter k (univ : Set D) = ∅ := by
      apply image_eq_empty (f := Subtype.val) |>.mp
      rw [cbDerivedSetIter_subtype_val, Subtype.coe_image_univ]
      exact (cbDerivedSetIter_succ_eq k univ).symm.trans h
    have : FiniteCantorBendixsonRankSpace D := ⟨k, hd⟩
    let r : WithDiscreteTopology D ⊕ ↥(Dᶜ) ≃ WithDiscreteTopology Y :=
      ((Equiv.sumCongr (WithTopology.equiv D ⊥) (Equiv.refl _)).trans
        (Equiv.Set.sumCompl D)).trans (WithTopology.equiv Y ⊥).symm
    exact ((homogeneous_splitRestriction E hc).trans
      ((ih D hd).prodCongr (HomogeneousBiLipschitzEquivalent.refl _))).trans
        (of_equiv ((C0.sumEquiv (𝕜 := ℝ)).symm.trans (C0.reindex r)))

variable {K L : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [FiniteCantorBendixsonRankSpace K] [TopologicalSpace L] [CompactSpace L] [T2Space L]
  [FiniteCantorBendixsonRankSpace L]

/-- At finite rank, equipotent compacta have bi-Lipschitz equivalent function spaces. -/
theorem homogeneous_of_finiteRank (e : K ≃ L) :
    HomogeneousBiLipschitzEquivalent C(K, E) C(L, E) := by
  let r := ((WithTopology.equiv K ⊥).trans e).trans (WithTopology.equiv L ⊥).symm
  exact ((homogeneous_c0_of_finiteRank E K).trans (of_equiv
    (C0.reindex (𝕜 := ℝ) r))).trans (homogeneous_c0_of_finiteRank E L).symm

variable (K) [Infinite K]

/-- At finite rank, C(K,E) for infinite K is bi-Lipschitz equivalent to its square. -/
theorem homogeneous_square_of_finiteRank :
    HomogeneousBiLipschitzEquivalent C(K, E) (C(K, E) × C(K, E)) := by
  let I := WithDiscreteTopology K
  have : Infinite I := Infinite.of_injective _ (WithTopology.equiv K ⊥).symm.injective
  have he : #I = #(I ⊕ I) := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.add_eq_self (Cardinal.aleph0_le_mk I)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  have h := homogeneous_c0_of_finiteRank E K
  exact (h.trans (of_equiv ((C0.reindex (𝕜 := ℝ) e).trans C0.sumEquiv))).trans
    (h.symm.prodCongr h.symm)

/-- Every nonempty finite power of C(K,E) is bi-Lipschitz equivalent to C(K,E). -/
theorem homogeneous_power_of_finiteRank (I : Type*) [Fintype I] [Nonempty I] :
    HomogeneousBiLipschitzEquivalent (I → C(K, E)) C(K, E) :=
  (homogeneous_square_of_finiteRank E K).finite_power_of_square I

end

/-- Scalar restriction to a closed finite-rank set splits up to bi-Lipschitz equivalence. -/
theorem biLipschitz_splitRestriction {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {A : Set X} [CompactSpace A] [FiniteCantorBendixsonRankSpace A] (hA : IsClosed A) :
    BiLipschitzEquivalent C(X, ℝ) (C(A, ℝ) × C₀(↥(Aᶜ), ℝ)) :=
  (homogeneous_splitRestriction ℝ hA).biLipschitzEquivalent

/-- The scalar c₀ model at finite rank. -/
theorem biLipschitzEquivalent_c0_of_finiteRank (K : Type u) [TopologicalSpace K] [CompactSpace K]
    [T2Space K] [FiniteCantorBendixsonRankSpace K] :
    BiLipschitzEquivalent C(K, ℝ) C₀(WithDiscreteTopology K, ℝ) :=
  (homogeneous_c0_of_finiteRank ℝ K).biLipschitzEquivalent

variable {K L : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [FiniteCantorBendixsonRankSpace K] [TopologicalSpace L] [CompactSpace L] [T2Space L]
  [FiniteCantorBendixsonRankSpace L]

/-- At finite rank, equipotent compacta have bi-Lipschitz equivalent scalar function spaces. -/
theorem biLipschitzEquivalent_of_finiteRank (e : K ≃ L) :
    BiLipschitzEquivalent C(K, ℝ) C(L, ℝ) :=
  (homogeneous_of_finiteRank ℝ e).biLipschitzEquivalent

variable (K) [Infinite K]

/-- At finite rank, C(K) for infinite K is bi-Lipschitz equivalent to its square. -/
theorem biLipschitzEquivalent_square_of_finiteRank :
    BiLipschitzEquivalent C(K, ℝ) (C(K, ℝ) × C(K, ℝ)) :=
  (homogeneous_square_of_finiteRank ℝ K).biLipschitzEquivalent

/-- Every nonempty finite power of C(K) is bi-Lipschitz equivalent to C(K). -/
theorem biLipschitzEquivalent_power_of_finiteRank (I : Type*) [Fintype I] [Nonempty I] :
    BiLipschitzEquivalent (I → C(K, ℝ)) C(K, ℝ) :=
  (homogeneous_power_of_finiteRank ℝ K I).biLipschitzEquivalent

end TopologyByExample.BanachCK
