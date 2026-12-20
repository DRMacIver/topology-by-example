/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import Mathlib.Order.Filter.Finite

/-!
# A one-dimensional compactification of two Rubin–Schori–Walsh spaces

The complement of a neighbourhood of infinity has a disjoint shrinking for each
finite open cover. Enlarging the pieces to disjoint open sets in the original
space leaves just one additional member needed at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint
open scoped Function

namespace TopologyByExample.RswOnePoint

/-- The one-point compactification of a totally disconnected Hausdorff space
has covering dimension at most one. -/
theorem dimAtMostOne {X : Type*} [TopologicalSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    DimAtMostOneSpace (OnePoint X) := by
  classical
  constructor
  intro m U ho hu
  obtain ⟨a, ha⟩ := mem_iUnion.mp (show (∞ : OnePoint X) ∈ ⋃ i, U i by rw [hu]; trivial)
  let K : Set X := ((↑) ⁻¹' U a)ᶜ
  have hk : IsCompact K := (isOpen_def.mp (ho a)).1 ha
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : PunctiformSpace K := PolishSpaces.totallyDisconnected_punctiform
  have : ZeroDimensionalSpace K := PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional
  let f : K → OnePoint X := fun x ↦ ↑x.val
  obtain ⟨W, hw, hl, hc, hn⟩ := PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero
    m (fun i ↦ f ⁻¹' U i)
    (fun i ↦ (ho i).preimage (continuous_coe.comp continuous_subtypeVal))
    (by rw [← preimage_iUnion, hu, preimage_univ])
  have hd {i j : Fin m} (hij : i ≠ j) : Disjoint (W i) (W j) := by
    exact disjoint_left.mpr fun x hi hj ↦ hij ((ncard_le_one_iff_subsingleton.mp (hn x)) hi hj)
  let C (i : Fin m) : Set X := Subtype.val '' W i
  have hC (i) : IsCompact (C i) := by
    apply IsCompact.image _ continuous_subtypeVal
    apply IsClosed.isCompact
    have he : (W i)ᶜ = ⋃ j : {j // i ≠ j}, W j.val := by
      ext x
      constructor
      · intro hx
        obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ i, W i by rw [hc]; trivial)
        exact mem_iUnion.mpr ⟨⟨j, by rintro rfl; exact hx hj⟩, hj⟩
      · intro hx
        obtain ⟨j, hj⟩ := mem_iUnion.mp hx
        exact fun hi ↦ disjoint_left.mp (hd j.property) hi hj
    rw [← isOpen_compl_iff, he]
    exact isOpen_iUnion fun j ↦ hw j.val
  have hp : Pairwise (Disjoint on fun i ↦ 𝓝ˢ (C i)) := by
    intro i j hij
    refine (SeparatedNhds.of_isCompact_isCompact (hC i) (hC j) ?_).disjoint_nhdsSet
    apply disjoint_left.mpr
    rintro x ⟨y, hy, rfl⟩ ⟨z, hz, he⟩
    exact disjoint_left.mp (hd hij) hy (Subtype.val_injective he ▸ hz)
  obtain ⟨B, hb, hdB⟩ := hp.exists_mem_filter_of_disjoint
  let V (i : Fin m) := U i ∩ ((↑) '' interior (B i))
  let A (i : Fin m) := if i = a then U i else ∅
  refine ⟨fun i ↦ V i ∪ A i,
    fun i ↦ ((ho i).inter (isOpen_image_coe.mpr isOpen_interior)).union
      (by unfold A; split <;> [exact ho _; exact isOpen_empty]),
    fun i ↦ union_subset inter_subset_left (by
      unfold A
      split
      · exact subset_rfl
      · exact empty_subset _),
    ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : x ∈ U a
    · exact ⟨a, Or.inr (by simpa [A] using hx)⟩
    induction x using OnePoint.rec with
    | infty => exact (hx ha).elim
    | coe x =>
      let y : K := ⟨x, hx⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, W i by rw [hc]; trivial)
      exact ⟨i, Or.inl ⟨hl i hi, x, subset_interior_iff_mem_nhdsSet.mpr (hb i) ⟨y, hi, rfl⟩, rfl⟩⟩
  intro x
  change ({i | x ∈ V i} ∪ {i | x ∈ A i}).ncard ≤ 1 + 1
  apply (ncard_union_le _ _).trans
  apply Nat.add_le_add <;> apply ncard_le_one_iff_subsingleton.mpr
  · rintro i ⟨_, y, hy, rfl⟩ j ⟨_, z, hz, he⟩
    obtain rfl := coe_injective he
    exact Classical.byContradiction fun hij ↦
      disjoint_left.mp (hdB hij) (interior_subset hy) (interior_subset hz)
  · have h : {i | x ∈ A i} ⊆ {a} := by
      intro i hi
      by_contra hn
      have hne : i ≠ a := hn
      simpa [A, hne] using (show x ∈ A i from hi)
    exact subsingleton_singleton.anti h

/-- Two copies of the Rubin–Schori–Walsh space, compactified together. -/
abbrev Space := OnePoint (RSWSpace × Bool)

/-- The original space embeds in either sheet. -/
theorem not_countableDimensional : ¬ CountableDimensionalSpace Space := fun _ ↦
  rswSpace_not_countableDimensional (PolishSpaces.countableDimensionalSpace_of_isEmbedding
    (isOpenEmbedding_coe.isEmbedding.comp (isEmbedding_prodMkLeft false)))

/-- Compact subsets of the base are totally disconnected. -/
theorem dimension : DimAtMostOneSpace Space := by
  have := rswSpace_totallyDisconnected
  exact dimAtMostOne

/-- First countability makes the base compactly generated. -/
theorem kc : KCSpace Space := OnePoint.kcSpace_of_t2_of_firstCountable

private theorem omit_infty (x : RSWSpace × Bool) :
    ∃ U : Set Space, IsRegularOpen U ∧ ↑x ∈ U ∧ ∞ ∉ U := by
  let W : Set (RSWSpace × Bool) := Prod.snd ⁻¹' {x.2}
  have ho : IsOpen W := (isOpen_discrete _).preimage continuous_snd
  have hc : IsClosed W := isClosed_singleton.preimage continuous_snd
  let V : Set Space := (↑) '' W
  refine ⟨_, isRegularOpen_interior_closure V,
    interior_maximal subset_closure (isOpen_image_coe.mpr ho) ⟨x, rfl, rfl⟩, ?_⟩
  intro h
  have hk := (isOpen_def.mp isOpen_interior).1 h
  apply rswSpace_not_compact
  rw [← isCompact_univ_iff]
  have he : Prod.fst '' ((↑) ⁻¹' interior (closure V) : Set (RSWSpace × Bool))ᶜ = univ := by
    refine eq_univ_of_forall fun z ↦ ⟨(z, !x.2), ?_, rfl⟩
    intro hz
    have hw : (z, !x.2) ∈ ((↑) ⁻¹' closure V : Set (RSWSpace × Bool)) :=
      interior_subset (s := closure V) hz
    rw [isOpenMap_coe.preimage_closure_eq_closure_preimage continuous_coe,
      show ((↑) ⁻¹' V : Set (RSWSpace × Bool)) = W from coe_injective.preimage_image W,
      hc.closure_eq] at hw
    simp [W] at hw
  exact he ▸ hk.image continuous_fst

private theorem omit_base (x : RSWSpace × Bool) :
    ∃ U : Set Space, IsRegularOpen U ∧ ∞ ∈ U ∧ ↑x ∉ U := by
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp (rswSpace_dense_isolated x.1)
  let f (n : ℕ) := (u n, x.2)
  have hf : Tendsto f atTop (𝓝 x) := ht.prodMk_nhds tendsto_const_nhds
  have hk := hf.isCompact_insert_range
  let V : Set Space := ((↑) '' insert x (range f))ᶜ
  have hv : IsOpen V := isOpen_compl_image_coe.mpr ⟨hk.isClosed, hk⟩
  refine ⟨_, isRegularOpen_interior_closure V,
    interior_maximal subset_closure hv infty_notMem_image_coe, ?_⟩
  intro hx
  obtain ⟨n, hn⟩ := ((continuous_coe.tendsto x |>.comp hf).eventually
    (isOpen_interior.mem_nhds hx)).exists
  have ho : IsOpen ({f n} : Set (RSWSpace × Bool)) := by
    simpa [f] using (show IsOpen ({u n} : Set RSWSpace) from hu n).prod
      (isOpen_discrete ({x.2} : Set Bool))
  obtain ⟨z, ⟨y, hy, rfl⟩, hz⟩ := mem_closure_iff.mp (interior_subset hn) _
    (isOpen_image_coe.mpr ho) ⟨f n, rfl, rfl⟩
  obtain rfl := mem_singleton_iff.mp hy
  exact hz ⟨_, Or.inr ⟨n, rfl⟩, rfl⟩

/-- The second sheet prevents regularisation of the first from reaching
infinity. In the reverse direction, use a convergent sequence of isolated points. -/
theorem semiHausdorff : SemiHausdorffSpace Space := by
  constructor
  intro x y hxy
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => exact (hxy rfl).elim
    | coe y => exact omit_base y
  | coe x =>
    induction y using OnePoint.rec with
    | infty => exact omit_infty x
    | coe y =>
      obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation (show x ≠ y from
        fun h ↦ hxy (congrArg ((↑) : RSWSpace × Bool → Space) h))
      refine ⟨_, isRegularOpen_interior_closure ((↑) '' U),
        interior_maximal subset_closure (isOpen_image_coe.mpr hu) ⟨x, hx, rfl⟩, ?_⟩
      intro h
      obtain ⟨_, ⟨z, hz, rfl⟩, ⟨w, hw, he⟩⟩ := mem_closure_iff.mp (interior_subset h)
        _ (isOpen_image_coe.mpr hv) ⟨y, hy, rfl⟩
      exact disjoint_left.mp hd (coe_injective he ▸ hw) hz

end TopologyByExample.RswOnePoint
