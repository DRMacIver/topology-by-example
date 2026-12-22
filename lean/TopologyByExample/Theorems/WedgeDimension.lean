/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Theorems.PolishSpacesCore
import Mathlib.Tactic.TypeStar

/-!
# Covering dimension of a wedge

Choose a single label for the common point before refining the cover on
each summand. Then refinements agree at that point and descend to the quotient.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Topology

namespace TopologyByExample

/-- Collapsing a closed subset to one point preserves an upper bound on covering dimension. -/
theorem coveringDimLe_collapse {X : Type*} [TopologicalSpace X] {A : Set X}
    (ha : IsClosed A) {n : ℕ} (hd : CoveringDimLe X n) : CoveringDimLe (Collapse A) n := by
  classical
  intro m U ho hc
  let q := Collapse.mk A
  obtain ⟨j, hj⟩ : ∃ j : Option (Fin m), ∀ x ∈ A, ∃ i, j = some i ∧ q x ∈ U i := by
    rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha'⟩
    · exact ⟨none, by simp⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (q a))
    exact ⟨some i, fun x hx ↦ ⟨i, rfl, (show q a = q x from Collapse.mk_eq_mk_of_mem ha' hx) ▸ hi⟩⟩
  let W (i : Fin m) := if j = some i then q ⁻¹' U i else (q ⁻¹' U i) \ A
  have hw (i) : IsOpen (W i) := by
    have h := (ho i).preimage (show Continuous q from Collapse.continuous_mk)
    unfold W
    split
    · exact h
    · exact h.sdiff ha
  have hcov : (⋃ i, W i) = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ A
    · obtain ⟨i, hi, h⟩ := hj x hx
      exact mem_iUnion.mpr ⟨i, by simpa [W, hi] using h⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (q x))
    refine mem_iUnion.mpr ⟨i, ?_⟩
    unfold W
    split
    · exact hi
    · exact ⟨hi, hx⟩
  obtain ⟨V, hv, hs, hvu, hm⟩ := hd m W hw hcov
  have label (x) (hx : x ∈ A) (i) (hi : x ∈ V i) : j = some i := by
    by_contra h
    have h' := hs i hi
    rw [show W i = (q ⁻¹' U i) \ A from ite_eq_right h] at h'
    exact h'.2 hx
  have sat (i) : q ⁻¹' (q '' V i) = V i := by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro x ⟨y, hy, e⟩
    rcases Collapse.mk_eq_mk_iff.mp e with rfl | ⟨hya, hxa⟩
    · exact hy
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hvu.symm ▸ mem_univ x)
    have : i = k := Option.some.inj ((label y hya i hy).symm.trans (label x hxa k hk))
    exact this.symm ▸ hk
  refine ⟨fun i ↦ q '' V i, fun i ↦ ?_, fun i ↦ ?_, ?_, fun z ↦ ?_⟩
  · apply (show IsQuotientMap q from Collapse.isQuotientMap_mk).isOpen_preimage.mp
    rw [sat]
    exact hv i
  · rintro _ ⟨x, hx, rfl⟩
    have h := hs i hx
    unfold W at h
    split at h
    · exact h
    · exact h.1
  · rw [← image_iUnion, hvu, image_univ, range_eq_univ.mpr (show Function.Surjective q from
      Collapse.surjective_mk)]
  · obtain ⟨x, rfl⟩ := (show Function.Surjective q from Collapse.surjective_mk) z
    have h (i) : q x ∈ q '' V i ↔ x ∈ V i := Set.ext_iff.mp (sat i) x
    simpa only [h] using hm x

/-- The same bound applies to an arbitrary number of disjoint copies. -/
theorem coveringDimLe_discrete_copies {X D : Type*} [TopologicalSpace X] [TopologicalSpace D]
    [DiscreteTopology D] {n : ℕ} (hd : CoveringDimLe X n) : CoveringDimLe (X × D) n := by
  intro m U ho hc
  choose V hv hs hu hm using fun d : D ↦ hd m (fun i ↦ (fun x ↦ (x, d)) ⁻¹' U i)
    (fun i ↦ (ho i).preimage (continuous_id.prodMk continuous_const))
    (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun i ↦ {p | p.1 ∈ V p.2 i}, fun i ↦ ?_, fun i p h ↦ hs p.2 i h, ?_,
    fun p ↦ hm p.2 p.1⟩
  · apply isOpen_iff_mem_nhds.mpr
    rintro ⟨x,d⟩ hx
    refine Filter.mem_of_superset (prod_mem_nhds ((hv d i).mem_nhds hx)
      ((isOpen_discrete ({d} : Set D)).mem_nhds (mem_singleton d))) ?_
    rintro ⟨y,e⟩ ⟨hy, he⟩
    change e = d at he
    subst e
    exact hy
  · apply eq_univ_of_forall
    intro p
    obtain ⟨i, hi⟩ := mem_iUnion.mp ((hu p.2).symm ▸ mem_univ p.1)
    exact mem_iUnion.mpr ⟨i, hi⟩

/-- The wedge of the lines through the origin has covering dimension at most one. -/
theorem RadialInterval.dimAtMostOne : DimAtMostOneSpace RadialInterval := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have h : DimAtMostOneSpace ℝ := PolishSpaces.embeddableInRealLine_dimAtMostOne
  exact ⟨Homeomorph.coveringDimLe_of_homeomorph RadialInterval.homeomorphWedge.symm
    (coveringDimLe_collapse RadialInterval.isClosed_zeroSet
      (coveringDimLe_discrete_copies h.out))⟩

end TopologyByExample
