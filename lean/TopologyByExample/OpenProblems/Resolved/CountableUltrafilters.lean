/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02

/-!
# Ultrafilters that contain a countable set

Let `D` be an uncountable set and let `Y` consist of the ultrafilters on `D` that contain a
countable set, with the topology of the Stone–Čech compactification of the discrete space `D`. The
closure of an open set `U` consists of the ultrafilters that contain the set of all points of `D` in
`U`, so `Y` is extremally disconnected. Each sequence in `Y` lies in the compact set of all
ultrafilters that contain one countable set, so `Y` is pseudocompact. These sets are open and cover
`Y`, and countably many of them contain only countably many points of `D`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CountableUltrafilters

/-- The ultrafilters on the real numbers that contain a countable set. -/
private abbrev Y : Type := {u : Ultrafilter ℝ // ∃ A ∈ u, A.Countable}

/-- The members of `Y` that contain `A`. -/
private def box (A : Set ℝ) : Set Y := {u | A ∈ u.val}

private theorem isOpen_box (A : Set ℝ) : IsOpen (box A) :=
  (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal

/-- The principal ultrafilter at a point. -/
private def pt (x : ℝ) : Y := ⟨pure x, {x}, mem_singleton x, countable_singleton x⟩

private theorem exists_box {U : Set Y} (hU : IsOpen U) {u : Y} (hu : u ∈ U) :
    ∃ A, u ∈ box A ∧ box A ⊆ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨_, ⟨A, rfl⟩, hA, hAV⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hu hV
  exact ⟨A, hA, fun v hv ↦ hAV hv⟩

private theorem pt_mem {A : Set ℝ} {x : ℝ} : pt x ∈ box A ↔ x ∈ A := Iff.rfl

private theorem closure_eq {U : Set Y} (hU : IsOpen U) : closure U = box (pt ⁻¹' U) := by
  ext u
  rw [mem_closure_iff]
  constructor
  · intro h
    by_contra hu
    obtain ⟨v, hv, hvU⟩ := h (box (pt ⁻¹' U)ᶜ) (isOpen_box _)
      (Ultrafilter.compl_mem_iff_notMem.2 hu)
    obtain ⟨B, hvB, hB⟩ := exists_box hU hvU
    obtain ⟨x, hx, hxB⟩ := Ultrafilter.nonempty_of_mem (inter_mem hv hvB)
    exact hx (hB (pt_mem.2 hxB))
  · intro h V hV huV
    obtain ⟨B, huB, hB⟩ := exists_box hV huV
    obtain ⟨x, hx, hxB⟩ := Ultrafilter.nonempty_of_mem (inter_mem h huB)
    exact ⟨pt x, hB (pt_mem.2 hxB), hx⟩

private instance : ExtremallyDisconnected Y where
  open_closure U hU := by
    rw [closure_eq hU]
    exact isOpen_box _

private theorem isCompact_box {A : Set ℝ} (hA : A.Countable) : IsCompact (box A) := by
  rw [Subtype.isCompact_iff]
  convert (ultrafilter_isClosed_basic A).isCompact using 1
  ext u
  exact ⟨fun ⟨v, hv, h⟩ ↦ h ▸ hv, fun h ↦ ⟨⟨u, A, h, hA⟩, h, rfl⟩⟩

private theorem bounded (f : C(Y, ℝ)) : BddAbove (range f) := by
  by_contra h
  have (n : ℕ) : ∃ u, (n : ℝ) < f u := by
    by_contra! hn
    exact h ⟨n, by rintro _ ⟨u, rfl⟩; exact hn u⟩
  choose u hu using this
  choose A hA hAc using fun n ↦ (u n).property
  obtain ⟨M, hM⟩ := ((isCompact_box (countable_iUnion hAc)).image f.continuous).bddAbove
  obtain ⟨n, hn⟩ := exists_nat_ge M
  exact absurd ((hu n).trans_le (hM ⟨u n, mem_of_superset (hA n) (subset_iUnion A n), rfl⟩))
    (not_lt.2 hn)

private instance : PseudocompactSpace Y where
  bddAbove_and_bddBelow_range f := by
    refine ⟨bounded f, ?_⟩
    obtain ⟨M, hM⟩ := bounded (-f)
    refine ⟨-M, ?_⟩
    rintro _ ⟨u, rfl⟩
    exact neg_le.1 (hM ⟨u, rfl⟩)

private theorem not_weaklyLindelof : ¬WeaklyLindelofSpace Y := by
  intro h
  obtain ⟨V, hV, hc, hd⟩ := h.out (box '' {A | A.Countable})
    (by rintro _ ⟨A, -, rfl⟩; exact isOpen_box A)
    (eq_univ_of_forall fun u ↦ by
      obtain ⟨A, hA, hAc⟩ := u.property
      exact ⟨box A, ⟨A, hAc, rfl⟩, hA⟩)
  have hcount : {x : ℝ | pt x ∈ ⋃₀ V}.Countable := by
    refine Countable.mono (s₂ := ⋃ v ∈ V, pt ⁻¹' v) (fun x ⟨v, hv, hx⟩ ↦ mem_iUnion₂.2 ⟨v, hv, hx⟩)
      (hc.biUnion fun v hv ↦ ?_)
    obtain ⟨A, hA, rfl⟩ := hV hv
    exact hA
  obtain ⟨x, hx⟩ : ∃ x, x ∉ {x : ℝ | pt x ∈ ⋃₀ V} := by
    by_contra! h
    exact not_countable_univ (hcount.mono fun x _ ↦ h x)
  obtain ⟨u, hu, hu'⟩ := hd.inter_open_nonempty (box {x}) (isOpen_box _)
    ⟨pt x, pt_mem.2 rfl⟩
  have : u = pt x := Subtype.ext (Ultrafilter.eq_of_le (Filter.le_pure_iff.2 hu))
  rw [this] at hu'
  exact hx hu'

open FrontierMined in
/-- An extremally disconnected pseudocompact space need not be weakly Lindelöf. -/
theorem op11405 : RankedTriple0631 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_weaklyLindelof⟩

end TopologyByExample.OpenProblems.Resolved.CountableUltrafilters
