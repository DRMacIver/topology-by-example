/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalCountablyMetacompact
import Mathlib.Tactic.TypeStar

/-!
# Testing countable paracompactness on closed nowhere dense sets

For a decreasing sequence of closed sets with empty intersection, the
union of the frontiers is closed nowhere dense. Expanding the traces on
this union suffices in normal spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- The frontiers of a decreasing sequence of closed sets with empty intersection
form a locally finite family whose union is closed and nowhere dense. -/
theorem closed_nowhereDense_iUnion_frontier (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (ha : Antitone F) (he : ⋂ n, F n = ∅) :
    IsClosed (⋃ n, frontier (F n)) ∧ IsNowhereDense (⋃ n, frontier (F n)) := by
  have out (x : X) : ∃ n, x ∉ F n := by
    by_contra! h
    exact eq_empty_iff_forall_notMem.mp he x (mem_iInter.mpr h)
  have early {x : X} {m n : ℕ} (hx : x ∈ frontier (F m)) (hy : x ∉ F n) : m < n :=
    lt_of_not_ge fun h ↦ hy (ha h ((hc m).frontier_subset hx))
  have hl : LocallyFinite fun n ↦ frontier (F n) := by
    intro x
    obtain ⟨n, hn⟩ := out x
    refine ⟨_, (hc n).isOpen_compl.mem_nhds hn, (finite_Iio n).subset ?_⟩
    rintro m ⟨y, hy, hy'⟩
    exact early hy hy'
  have hb := hl.isClosed_iUnion fun _ ↦ isClosed_frontier
  refine ⟨hb, hb.isNowhereDense_iff.mpr (eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_)⟩
  obtain ⟨n, hn⟩ := out x
  let A := ⋃ i ∈ Finset.range n, frontier (F i)
  have hnd : IsNowhereDense A := IsNowhereDense.biUnion fun i _ ↦
    isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier (hc i))
  have hsub : (⋃ i, frontier (F i)) ∩ (F n)ᶜ ⊆ closure A := by
    rintro y ⟨hy, hy'⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact subset_closure (mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr (early hi hy'), hi⟩)
  exact eq_empty_iff_forall_notMem.mp hnd x (mem_interior_iff_mem_nhds.mpr
    (mem_of_superset (inter_mem (mem_interior_iff_mem_nhds.mp hx)
      ((hc n).isOpen_compl.mem_nhds hn)) hsub))

/-- A normal space is countably paracompact if all its closed nowhere dense
subspaces are countably metacompact. -/
theorem countablyParacompact_of_normal_nowhereDense [NormalSpace X]
    (h : ∀ B : Set X, IsClosed B → IsNowhereDense B → CountablyMetacompactSpace B) :
    CountablyParacompactSpace X := by
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hc ha he
  let B := ⋃ n, frontier (F n)
  obtain ⟨hbc, hbn⟩ := closed_nowhereDense_iUnion_frontier F hc ha he
  have : CountablyMetacompactSpace B := h B hbc hbn
  obtain ⟨V, hv, hfv, hv'⟩ := exists_open_supersets_of_countablyMetacompactSpace
    (fun n ↦ (Subtype.val : B → X) ⁻¹' F n) (fun n ↦ (hc n).preimage continuous_subtypeVal)
    (fun _ _ h ↦ preimage_mono (ha h)) (by rw [← preimage_iInter, he, preimage_empty])
  let C (n : ℕ) := (Subtype.val : B → X) '' (V n)ᶜ
  have hc' (n : ℕ) : IsClosed (C n) := hbc.isClosedMap_subtypeVal _ (hv n).isClosed_compl
  have hcf (n : ℕ) : C n ⊆ (F n)ᶜ := by
    rintro _ ⟨b, hb, rfl⟩ hf
    exact hb (hfv n hf)
  choose U hu hcu huf using fun n ↦ normal_exists_closure_subset (hc' n)
    (hc n).isOpen_compl (hcf n)
  have hbu : B ⊆ ⋃ n, U n := by
    intro x hx
    by_contra h
    refine eq_empty_iff_forall_notMem.mp hv' ⟨x, hx⟩ (mem_iInter.mpr fun n ↦ ?_)
    exact by_contra fun he ↦ h (mem_iUnion.mpr ⟨n, hcu n ⟨⟨x, hx⟩, he, rfl⟩⟩)
  obtain ⟨W, hw, hbw, hwu⟩ := normal_exists_closure_subset hbc (isOpen_iUnion hu) hbu
  let G (n : ℕ) := interior (F n) ∪ (W \ closure (U n))
  have hgf (n : ℕ) : G n ⊆ F n ∪ W := union_subset_union interior_subset sdiff_subset
  refine ⟨G, fun n ↦ isOpen_interior.union (hw.sdiff isClosed_closure), ?_,
    eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  · intro n x hx
    refine or_iff_not_imp_left.mpr fun hxi ↦ ⟨hbw ?_, fun hz ↦ huf n hz hx⟩
    exact mem_iUnion.mpr ⟨n, subset_closure hx, hxi⟩
  have hxw : x ∈ closure W := by
    by_contra h
    refine eq_empty_iff_forall_notMem.mp he x (mem_iInter.mpr fun n ↦ ?_)
    have hx' := closure_mono (hgf n) (mem_iInter.mp hx n)
    rw [closure_union, (hc n).closure_eq] at hx'
    exact hx'.resolve_right h
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hwu hxw)
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (mem_iInter.mp hx n) _ (hu n) hn
  exact hy'.elim (fun h ↦ huf n (subset_closure hy) (interior_subset h))
    fun h ↦ h.2 (subset_closure hy)

end TopologyByExample
