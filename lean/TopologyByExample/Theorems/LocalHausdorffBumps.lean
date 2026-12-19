/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.LocalHausdorffCategory
import all TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
import all TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.LocalHausdorffCategory
import Mathlib.Tactic.TypeStar

/-!
# Bump functions in paracompact locally Hausdorff spaces

Each nonempty open set contains a nonempty open set with Hausdorff closure.
Urysohn's lemma on the closure and extension by zero give a continuous bump
on the whole space. This suffices to detect an infinite locally finite open
family and to find cozero complements under the countable chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LocallyHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [ParacompactSpace X] [LocallyHausdorffSpace X]

/-- Every nonempty open set contains the support of a nonnegative continuous
function taking the value one somewhere. -/
theorem exists_bump {U : Set X} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ f : C(X, ℝ), (∀ x, 0 ≤ f x) ∧ Function.support f ⊆ U ∧ ∃ x, f x = 1 := by
  classical
  obtain ⟨G, hgu, hg, ⟨x, hx⟩, hsh⟩ := shrink_region ho hne
  obtain ⟨H, hh, hxh, ht⟩ := chart x
  obtain ⟨V, hv, hxv, hsub⟩ := hsh x hx _ (hg.inter hh) ⟨hx, hxh⟩
  let F := closure V
  have hc : IsClosed F := isClosed_closure
  have : T2Space F := (IsEmbedding.inclusion (hsub.trans inter_subset_right)).t2Space
  have : ParacompactSpace F := hc.isClosedEmbedding_subtypeVal.paracompactSpace
  let p : F := ⟨x, subset_closure hxv⟩
  obtain ⟨g, hzero, hone, hb⟩ := exists_continuous_zero_one_of_isClosed
    (hv.isClosed_compl.preimage (continuous_subtypeVal (p := (· ∈ F))))
    (isClosed_singleton (x := p)) (disjoint_singleton_right.mpr fun h ↦ h hxv)
  let f (y : X) := if hy : y ∈ F then g ⟨y, hy⟩ else 0
  have h0 (y : X) (hy : y ∉ V) : f y = 0 := by
    unfold f
    split
    · exact hzero hy
    rfl
  have hf : Continuous f := by
    have hcov : F ∪ Vᶜ = univ := eq_univ_of_forall fun y ↦
      or_iff_not_imp_right.mpr fun h ↦ subset_closure (not_not.mp h)
    rw [← continuousOn_univ, ← hcov, continuousOn_union_iff_of_isClosed hc hv.isClosed_compl]
    refine ⟨continuousOn_iff_continuous_domRestrict.mpr ?_, continuousOn_const.congr h0⟩
    refine g.continuous.congr fun y ↦ ?_
    change g y = f y
    unfold f
    rw [dite_eq_left y.property]
  refine ⟨⟨f, hf⟩, fun y ↦ ?_, ?_, x, (dite_eq_left p.property).trans (hone rfl)⟩
  · change 0 ≤ f y
    unfold f
    split
    · exact (hb _).1
    exact le_rfl
  · intro y hy
    have hyv : y ∈ V := by_contra fun h ↦ hy (h0 y h)
    exact hgu (hsub (subset_closure hyv)).1

/-- An infinite locally finite family would give a continuous sum with
arbitrarily high peaks. -/
theorem finite_nonempty_of_pseudocompact [PseudocompactSpace X] {ι : Type*} {U : ι → Set X}
    (hl : LocallyFinite U) (ho : ∀ i, IsOpen (U i)) : {i | (U i).Nonempty}.Finite := by
  classical
  by_contra hi
  let e := Set.Infinite.natEmbedding _ hi
  choose f hpos hs x hx using fun n ↦ exists_bump (ho (e n)) (e n).property
  let g (n : ℕ) (y : X) := (n : ℝ) * f n y
  have hg (n : ℕ) : Continuous (g n) := continuous_const.mul (f n).continuous
  have hsub (n : ℕ) : Function.support (g n) ⊆ U (e n) := by
    intro y hy
    exact hs n (right_ne_zero_of_mul hy)
  have hlf := (hl.comp_injective (Subtype.val_injective.comp e.injective)).subset hsub
  let F : C(X, ℝ) := ⟨fun y ↦ ∑ᶠ n, g n y, continuous_finsum hg hlf⟩
  obtain ⟨M, hm⟩ := PseudocompactSpace.bddAbove_range F
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hle : g n (x n) ≤ F (x n) :=
    single_le_finsum n (hlf.point_finite (x n)) fun k ↦
      mul_nonneg (Nat.cast_nonneg k) (hpos k (x n))
  have he : g n (x n) = n := by simp [g, hx]
  exact hn.not_ge (he ▸ hle.trans (hm (mem_range_self (x n))))

/-- A locally finite open refinement reduces to a finite cover. -/
theorem compact_of_pseudocompact [PseudocompactSpace X] : CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hcov, hl, hsub⟩ := precise_refinement U ho (univ_subset_iff.mp hc)
  have hfin := finite_nonempty_of_pseudocompact hl hv
  refine ⟨hfin.toFinset, fun x _ ↦ ?_⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov x
  exact mem_iUnion₂.mpr ⟨i, hfin.mem_toFinset.mpr ⟨x, hi⟩, hsub i hi⟩

/-- Countably many cozero sets suffice to approximate the union of all
cozero sets disjoint from a given set. Bumps witness density in the exterior. -/
theorem cozeroComplemented_of_ccc
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CozeroComplementedSpace X := by
  constructor
  intro U _
  let S := {V : Set X | IsCozero V ∧ Disjoint U V}
  obtain ⟨C, hC, hc, hd⟩ := CompactHausdorff.ccc_exists_countable_dense_subfamily hccc
    (𝒰 := S) (fun _ h ↦ h.1.isOpen)
  refine ⟨⋃₀ C, isCozero_sUnion hc (fun _ h ↦ (hC h).1),
    disjoint_sUnion_right.mpr (fun _ h ↦ (hC h).2), fun x ↦ ?_⟩
  by_contra hx
  obtain ⟨f, _, hsub, y, hy⟩ := exists_bump isClosed_closure.isOpen_compl ⟨x, hx⟩
  have hv : Function.support f ∈ S := ⟨cozero_ne f, disjoint_left.mpr fun _ hu hf ↦
    hsub hf (subset_closure (.inl hu))⟩
  have hyf : y ∈ Function.support f := fun h ↦ one_ne_zero (hy.symm.trans h)
  exact hsub hyf (closure_mono subset_union_right (hd (mem_sUnion.mpr ⟨_, hv, hyf⟩)))

end TopologyByExample.LocallyHausdorffSpace
