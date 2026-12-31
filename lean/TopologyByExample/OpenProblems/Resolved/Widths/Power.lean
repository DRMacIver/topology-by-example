/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Closure
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Cardinals.ForcingBaseTwin006
import TopologyByExample.Theorems.NumberOfOpenSets.Singular
import TopologyByExample.Theorems.PseudocompactBaire
import Mathlib.Topology.Algebra.Group.Quotient

/-!
# Sizes of pseudocompact abelian groups under GCH

An infinite pseudocompact Hausdorff group has uncountably many points.
If countably many sets cover the group, one of their generated subgroups
has open closure and hence finite index after closure. This rules out a
jump in cardinality on taking the countable power, assuming GCH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Widths

open scoped Cardinal

variable {G : Type} [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
    [T2Space G] [PseudocompactSpace G]

theorem finite_discrete {X : Type} [TopologicalSpace X] [DiscreteTopology X]
    [PseudocompactSpace X] : Finite X := by
  by_contra! h
  exact not_pseudocompactSpace_of_isClosed_of_isOpen_singleton infinite_univ
    isClosed_univ (fun _ _ ↦ isOpen_discrete _) ‹PseudocompactSpace X›

omit [T2Space G] in
theorem finite_quotient {K : AddSubgroup G} (h : IsOpen (K : Set G)) : Finite (G ⧸ K) := by
  have : DiscreteTopology (G ⧸ K) := QuotientAddGroup.discreteTopology_iff.mpr h
  have : PseudocompactSpace (G ⧸ K) := PseudocompactSpace.of_surjective
    QuotientAddGroup.continuous_mk QuotientAddGroup.mk_surjective
  exact finite_discrete

theorem uncountable [Infinite G] : ℵ₀ < #G := by
  by_contra! h
  have : Countable G := mk_le_aleph0_iff.mp h
  let := IsTopologicalAddGroup.rightUniformSpace G
  have : BaireSpace G := PseudocompactSpace.baireSpace_of_completelyRegularSpace
  obtain ⟨x, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (fun a : G ↦ isClosed_singleton (x := a))
    (eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, mem_singleton _⟩)
  have he : y = x := interior_subset hy
  have ho : IsOpen ({x} : Set G) := isOpen_iff_mem_nhds.mpr fun z hz ↦ by
    rw [show z = y from (mem_singleton_iff.mp hz).trans he.symm]
    exact mem_interior_iff_mem_nhds.mp hy
  have h₀ : IsOpen ({0} : Set G) := by
    simpa using ho.preimage (continuous_const_add x)
  have := discreteTopology_of_isOpen_singleton_zero h₀
  exact not_finite_iff_infinite.mpr ‹Infinite G› finite_discrete

theorem size_of_cover {I : Type} [Countable I] {A : I → Set G} (hA : ⋃ i, A i = Set.univ) :
    ∃ i, #G ≤ 2 ^ ((2 : Cardinal) ^ max #(A i) ℵ₀) := by
  let K (i : I) := (AddSubgroup.closure (A i)).topologicalClosure
  have hcov : ⋃ i, (K i : Set G) = Set.univ := eq_univ_of_subset
    (hA.symm.le.trans (iUnion_mono fun _ ↦ AddSubgroup.subset_closure.trans subset_closure)) rfl
  let := IsTopologicalAddGroup.rightUniformSpace G
  have : BaireSpace G := PseudocompactSpace.baireSpace_of_completelyRegularSpace
  obtain ⟨i, x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (fun i ↦ (show IsClosed (K i : Set G) from isClosed_closure)) hcov
  have ho : IsOpen (K i : Set G) :=
    (K i).isOpen_of_mem_nhds (mem_interior_iff_mem_nhds.mp hx)
  have := finite_quotient ho
  let μ := max #(A i) ℵ₀
  have hm : ℵ₀ ≤ 2 ^ ((2 : Cardinal) ^ μ) :=
    (le_max_right _ _).trans ((cantor _).le.trans (cantor _).le)
  refine ⟨i, ?_⟩
  rw [mk_congr (AddSubgroup.addGroupEquivQuotientProdAddSubgroup (s := K i)), mk_prod,
    lift_id, lift_id]
  exact mul_le_of_le hm ((lt_aleph0_of_finite _).le.trans hm)
    (ShelahThin.closure_bound (le_max_right _ _) (MixedGroups.mk_closure _))

theorem power_le [Infinite G] (h : Cardinals.GCH.{0}) : #G ^ ℵ₀ ≤ #G := by
  have hg := uncountable (G := G)
  have hs (μ : Cardinal.{0}) (hm : ℵ₀ ≤ μ) (hl : μ < #G) :
      ((2 : Cardinal) ^ μ) ^ ℵ₀ ≤ #G := by
    rw [← power_mul, mul_aleph0_eq hm, h _ hm]
    exact Order.succ_le_of_lt hl
  by_cases hc : ℵ₀ < (#G).ord.cof
  · apply Cardinals.countable_power_le_of_bounded hg.le hc
    intro μ hm
    exact (power_le_power_right ((le_max_left _ _).trans (cantor _).le)).trans
      (hs _ (le_max_right _ _) (max_lt hm hg))
  let I := (#G).ord.ToType
  have hi : #I = #G := mk_ord_toType _
  obtain ⟨e⟩ := Cardinal.eq.mp hi
  obtain ⟨S, hS, he⟩ := Order.exists_cof_eq I
  have : Countable S := le_aleph0_iff_set_countable.mp
    ((he.trans (Ordinal.cof_toType _)).le.trans (le_of_not_gt hc))
  let A (i : S) := e '' Iic i.val
  have hcov : ⋃ i, A i = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi', hx⟩ := hS (e.symm x)
    exact mem_iUnion.mpr ⟨⟨i, hi'⟩, _, hx, e.apply_symm_apply _⟩
  obtain ⟨i, hle⟩ := size_of_cover hcov
  let μ := max #(A i) ℵ₀
  have hl : μ < #G := max_lt (mk_image_le.trans_lt
    ((mk_Iic_lt i.val (by simp [I]) (hg.le.trans_eq hi.symm)).trans_eq hi)) hg
  have hm : ℵ₀ ≤ μ := le_max_right _ _
  rcases lt_or_ge ((2 : Cardinal) ^ μ) #G with hlt | hge
  · exact (power_le_power_right hle).trans (hs _ (hm.trans (cantor _).le) hlt)
  exact (power_le_power_right hge).trans (hs _ hm hl)

end TopologyByExample.OpenProblems.Resolved.Widths
