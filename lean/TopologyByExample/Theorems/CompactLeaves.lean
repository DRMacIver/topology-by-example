/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteLeafSequences
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.Instances.Rat

/-!
# Compactifying the private sequence extension

Enlarging a compact set to include whole fibres keeps it compact
and makes it the closure of a set of isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.FiniteLeafExtension

variable {X : Type*} [TopologicalSpace X]

instance [T2Space X] : T2Space (FiniteLeafExtension X) where
  t2 := by
    rintro (x | a) (y | b) h
    · obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation (show x ≠ y from fun e ↦ h (e ▸ rfl))
      exact ⟨expand U, expand V, hu.preimage continuous_proj, hv.preimage continuous_proj,
        hx, hy, hd.preimage proj⟩
    · exact ⟨_, _, (clopen_leaf b).1.isOpen_compl, (clopen_leaf b).2, h, rfl,
        disjoint_compl_left⟩
    · exact ⟨_, _, (clopen_leaf a).2, (clopen_leaf a).1.isOpen_compl, rfl, h.symm,
        disjoint_compl_right⟩
    exact ⟨_, _, (clopen_leaf a).2, (clopen_leaf a).1.isOpen_compl, rfl, h.symm,
      disjoint_compl_right⟩

private theorem fibre_meets {V : Set (OnePoint (FiniteLeafExtension X))} (ho : IsOpen V)
    {x : FiniteLeafExtension X} (hx : (x : OnePoint _) ∈ V) :
    ∃ a : X × ℕ, a.1 = proj x ∧ (leaf a : OnePoint _) ∈ V := by
  cases x with
  | base q =>
    have ht := (continuous_coe.tendsto (base q)).comp
      (tendsto_leaf (u := fun _ ↦ q) tendsto_const_nhds)
    obtain ⟨n, hn⟩ := (ht.eventually (ho.eventually_mem hx)).exists
    exact ⟨(q, n), rfl, hn⟩
  | leaf a => exact ⟨a, rfl, hx⟩

private theorem shrink_infty [T2Space X] {U : Set (OnePoint (FiniteLeafExtension X))}
    (ho : IsOpen U) (hx : ∞ ∈ U) : ∃ V, IsOpen V ∧ ∞ ∈ V ∧ interior (closure V) ⊆ U := by
  let K := proj '' (((↑) : FiniteLeafExtension X → OnePoint _) ⁻¹' U)ᶜ
  have hk : IsCompact K := ((isOpen_iff_of_mem hx).mp ho).2.image continuous_proj
  have hc := compact_expand hk
  let V := (OnePoint.some '' expand K)ᶜ
  refine ⟨V, isOpen_compl_image_coe.mpr ⟨hc.isClosed, hc⟩, infty_notMem_image_coe, ?_⟩
  intro z hz
  induction z using OnePoint.rec with
  | infty => exact hx
  | coe x =>
    by_contra hn
    obtain ⟨a, ha, hm⟩ := fibre_meets (x := x) isOpen_interior hz
    have hleaf : IsOpen ({↑(leaf a)} : Set (OnePoint (FiniteLeafExtension X))) := by
      rw [← image_singleton]
      exact isOpen_image_coe.mpr (clopen_leaf a).2
    obtain ⟨_, rfl, hv⟩ := mem_closure_iff.mp (interior_subset hm) _ hleaf rfl
    exact hv ⟨leaf a, ⟨x, hn, ha.symm⟩, rfl⟩

private theorem proper_nhds (x : X) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (IsCompact Wᶜ → CompactSpace X) := by
  by_contra! hn
  have hc : CompactSpace X := by
    constructor
    refine isCompact_iff_finite_subcover.mpr fun U ho hu ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hu (mem_univ x))
    obtain ⟨F, hf⟩ := (hn _ (ho i) hi).1.elim_finite_subcover U ho ((subset_univ _).trans hu)
    classical
    refine ⟨insert i F, fun y _ ↦ ?_⟩
    by_cases hy : y ∈ U i
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hy⟩
    obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hf hy)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hm⟩
  exact (hn univ isOpen_univ trivial).2 hc

private theorem shrink_base [SemiregularSpace X] {U : Set (OnePoint X)}
    (ho : IsOpen U) {x : X} (hx : (x : OnePoint X) ∈ U) :
    ∃ V, IsOpen V ∧ (x : OnePoint X) ∈ V ∧ interior (closure V) ⊆ U := by
  obtain ⟨W, hw, hxw, hc⟩ := proper_nhds x
  obtain ⟨B, hb, hxb, hs⟩ := (semiregularSpace_iff_isRegularOpen.mp
    (inferInstance : SemiregularSpace X)).exists_subset_of_mem_open
    (show x ∈ W ∩ OnePoint.some ⁻¹' U from ⟨hxw, hx⟩) (hw.inter (ho.preimage continuous_coe))
  have hr : IsRegularOpen B := hb
  let V := OnePoint.some '' B
  refine ⟨V, isOpen_image_coe.mpr hr.isOpen, mem_image_of_mem _ hxb, ?_⟩
  have hsub : OnePoint.some ⁻¹' interior (closure V) ⊆ B := by
    have hi := preimage_interior_subset_interior_preimage continuous_coe (t := closure V)
    rwa [show OnePoint.some ⁻¹' closure V = closure B from
      (isOpenEmbedding_coe.isEmbedding.closure_eq_preimage_closure_image B).symm,
      isRegularOpen_iff.mp hr] at hi
  intro z hz
  induction z using OnePoint.rec with
  | coe y => exact (hs (hsub hz)).2
  | infty =>
    have hk := ((isOpen_iff_of_mem hz).mp isOpen_interior).2
    have := hc (hk.of_isClosed_subset hw.isClosed_compl
      (compl_subset_compl.mpr (hsub.trans (hs.trans inter_subset_left))))
    have hcl : IsClosed (range (OnePoint.some : X → OnePoint X)) := by
      rw [← image_univ]
      exact isClosed_image_coe.mpr ⟨isClosed_univ, isCompact_univ⟩
    exact (infty_notMem_range_coe
      (closure_minimal (image_subset_range _ _) hcl (interior_subset hz))).elim

/-- The one-point compactification of a private sequence extension of a Hausdorff
space is semiregular. -/
theorem semiregular_onePoint [T2Space X] : SemiregularSpace (OnePoint (FiniteLeafExtension X)) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  intro z U hz ho
  have h : ∃ V, IsOpen V ∧ z ∈ V ∧ interior (closure V) ⊆ U := by
    induction z using OnePoint.rec with
    | infty => exact shrink_infty ho hz
    | coe x => exact shrink_base ho hz
  obtain ⟨V, hv, hx, hs⟩ := h
  exact ⟨_, isRegularOpen_interior_closure V, interior_maximal subset_closure hv hx, hs⟩

end TopologyByExample.FiniteLeafExtension
