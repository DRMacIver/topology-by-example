/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Ellentuck.Open
public import Mathlib.Topology.Baire.BaireMeasurable
import TopologyByExample.Spaces.Ellentuck.Fusion

/-!
# Ellentuck's category theorem

The Ramsey-null sets coincide with the nowhere dense sets. They are closed under countable
unions by fusion, so they coincide with the meagre sets as well. Complete Ramseyness is
equivalent to having the Baire property. This is the category characterization of Ellentuck
(1974), Corollary 8 and Theorem 9.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.Ellentuck

variable {S : Set Ellentuck}

/-- A Ramsey-null family has nowhere dense closure, since every neighbourhood
contains an open interval avoiding the family. -/
theorem RamseyNull.isNowhereDense (h : RamseyNull S) : IsNowhereDense S := by
  rw [isNowhereDense_iff_forall_notMem_nhds]
  intro X _ hc
  obtain ⟨s, hs, hsS⟩ := (hasBasis X).mem_iff.mp hc
  obtain ⟨B, hBX, hB, hd⟩ := h s (val X) (infinite_val X)
  obtain ⟨Y, hY⟩ := interval_nonempty s hB
  have hcY : Y ∈ closure S := hsS ⟨hY.1, hY.2.trans (union_subset hs hBX)⟩
  obtain ⟨Z, hZ, hZS⟩ := mem_closure_iff.mp hcY _ (isOpen_interval s B) hY
  exact disjoint_left.mp hd hZ hZS

/-- Every nowhere dense family is Ramsey null. An interval homogeneous for the
dense open complement of its closure must lie in that complement. -/
theorem ramseyNull_of_isNowhereDense (h : IsNowhereDense S) : RamseyNull S := by
  obtain ⟨ho, hd⟩ := isClosed_isNowhereDense_iff_compl.mp ⟨isClosed_closure, h.closure⟩
  intro s A hA
  obtain ⟨B, hBA, hB, hb | hb⟩ := completelyRamsey_of_isOpen ho s A hA
  · exact ⟨B, hBA, hB, disjoint_left.mpr fun _ hX hXS ↦ hb hX (subset_closure hXS)⟩
  · obtain ⟨X, hX, hXS⟩ := hd.inter_open_nonempty _ (isOpen_interval s B)
      (interval_nonempty s hB)
    exact (disjoint_left.mp hb hX hXS).elim

/-- Ramsey nullity is equivalent to nowhere density. -/
theorem isNowhereDense_iff_ramseyNull : IsNowhereDense S ↔ RamseyNull S :=
  ⟨ramseyNull_of_isNowhereDense, RamseyNull.isNowhereDense⟩

/-- At stage n of fusion avoid the first n families. -/
private theorem ramseyNull_iUnion_nat {U : ℕ → Set Ellentuck} (h : ∀ i, RamseyNull (U i)) :
    RamseyNull (⋃ i, U i) := by
  let P (k : ℕ) (s : Finset ℕ) (A : Set ℕ) := ∀ i < k, Disjoint (interval s A) (U i)
  have mono (k s A B) (hBA : B ⊆ A) (hp : P k s A) : P k s B :=
    fun i hi ↦ (hp i hi).mono_left (interval_mono s hBA)
  have step (k s A) (hA : A.Infinite) (hp : P k s A) :
      ∃ B ⊆ A, B.Infinite ∧ P (k + 1) s B ∧ ∀ i ∈ B, P (k + 1) (insert i s) B := by
    obtain ⟨B, hBA, hB, hb⟩ := h k s A hA
    have hp' : P (k + 1) s B := by
      intro i hi
      rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hik
      · exact hb
      · exact mono _ _ _ _ hBA hp i hik
    exact ⟨B, hBA, hB, hp', fun i hi j hj ↦
      (hp' j hj).mono_left (interval_insert_subset s hi)⟩
  intro s A hA
  obtain ⟨B, hBA, hB, hf⟩ := fusion P mono step s A hA (fun i hi ↦ (Nat.not_lt_zero i hi).elim)
  refine ⟨B, hBA, hB, disjoint_left.mpr fun X hX hXU ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hXU
  obtain ⟨_, hk, r, _, hr, hp⟩ := hf (val X) hX.1 hX.2 (i + 1) ∅ (by simp)
  refine disjoint_left.mp (hp i hk) (show X ∈ interval r (val X \ ↑r) from ⟨hr, ?_⟩) hi
  intro j hj
  exact (em (j ∈ r)).imp_right fun hjr ↦ ⟨hj, hjr⟩

/-- Meagreness in the Ellentuck topology is equivalent to Ramsey nullity. -/
theorem isMeagre_iff_ramseyNull : IsMeagre S ↔ RamseyNull S := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.isNowhereDense.isMeagre⟩
  obtain ⟨T, hT, hc, rfl⟩ := isMeagre_iff_eq_countable_union_isNowhereDense.mp h
  rcases T.eq_empty_or_nonempty with rfl | hne
  · rw [sUnion_empty]
    exact ramseyNull_of_isNowhereDense isNowhereDense_empty
  obtain ⟨U, rfl⟩ := hc.exists_eq_range hne
  rw [sUnion_range]
  exact ramseyNull_iUnion_nat fun i ↦ ramseyNull_of_isNowhereDense (hT _ (mem_range_self i))

/-- Ellentuck's Corollary 8. Meagre sets are nowhere dense. -/
theorem isMeagre_iff_isNowhereDense : IsMeagre S ↔ IsNowhereDense S :=
  isMeagre_iff_ramseyNull.trans isNowhereDense_iff_ramseyNull.symm

/-- Ramsey-null families form a countably complete ideal. -/
theorem RamseyNull.iUnion {ι : Type*} [Countable ι] {U : ι → Set Ellentuck}
    (h : ∀ i, RamseyNull (U i)) : RamseyNull (⋃ i, U i) :=
  isMeagre_iff_ramseyNull.mp (isMeagre_iUnion fun i ↦ isMeagre_iff_ramseyNull.mpr (h i))

/-- The points of a completely Ramsey family outside its interior are Ramsey null. -/
theorem CompletelyRamsey.ramseyNull_sdiff_interior (h : CompletelyRamsey S) :
    RamseyNull (S \ interior S) := by
  intro s A hA
  obtain ⟨B, hBA, hB, hb | hb⟩ := h s A hA
  · exact ⟨B, hBA, hB, disjoint_left.mpr fun _ hX hx ↦
      hx.2 (interior_maximal hb (isOpen_interval s B) hX)⟩
  · exact ⟨B, hBA, hB, hb.mono_right sdiff_subset⟩

/-- Completely Ramsey families have the Baire property. -/
theorem CompletelyRamsey.baireMeasurableSet (h : CompletelyRamsey S) : BaireMeasurableSet S := by
  have hm := isMeagre_iff_ramseyNull.mpr h.ramseyNull_sdiff_interior
  have ho : IsOpen (interior S) := isOpen_interior
  simpa only [union_sdiff_cancel interior_subset] using
    ho.baireMeasurableSet.union hm.baireMeasurableSet

/-- A family with the Baire property agrees with an open family off a Ramsey-null
exception. After thinning to avoid the exception, homogeneity transfers. -/
theorem completelyRamsey_of_baireMeasurableSet (h : BaireMeasurableSet S) :
    CompletelyRamsey S := by
  obtain ⟨U, hU, he⟩ := h.residualEq_isOpen
  have hm : IsMeagre {X | ¬ (X ∈ S ↔ X ∈ U)} := by
    rw [IsMeagre]
    filter_upwards [eventuallyEqSet_iff.mp he] with X hx
    exact fun hn ↦ hn hx
  intro s A hA
  obtain ⟨B, hBA, hB, hb⟩ := isMeagre_iff_ramseyNull.mp hm s A hA
  have hmem (X) (hX : X ∈ interval s B) : X ∈ S ↔ X ∈ U :=
    not_not.mp (disjoint_left.mp hb hX)
  obtain ⟨C, hCB, hC, hc⟩ := completelyRamsey_of_isOpen hU s B hB
  refine ⟨C, hCB.trans hBA, hC, hc.imp ?_ ?_⟩
  · exact fun hu X hX ↦ (hmem X (interval_mono s hCB hX)).mpr (hu hX)
  · exact fun hd ↦ disjoint_left.mpr fun X hX hx ↦
      disjoint_left.mp hd hX ((hmem X (interval_mono s hCB hX)).mp hx)

/-- Ellentuck's Theorem 9. A family of infinite subsets of the natural numbers has
the Baire property in the Ellentuck topology if and only if it is completely Ramsey. -/
theorem baireMeasurableSet_iff_completelyRamsey : BaireMeasurableSet S ↔ CompletelyRamsey S :=
  ⟨completelyRamsey_of_baireMeasurableSet, CompletelyRamsey.baireMeasurableSet⟩

end TopologyByExample.Ellentuck
