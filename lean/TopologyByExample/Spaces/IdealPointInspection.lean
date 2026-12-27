/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointLevels

/-!
# Restricting the original supports to children of cells

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

/-- Admission of a label supported on cells agrees for the two rules. -/
theorem cells_valid {a : Label} (h : supp a ⊆ cells) :
    Valid a ↔ RankedIdeal.Valid a := by
  constructor
  · intro ha
    have hr := ((valid_iff a).mp ha).1
    refine RankedIdeal.valid_single (fun d hd ↦ ⟨(hr d hd).1, ?_⟩)
      (fun _ _ hb ↦ cells_sparse rules RankedIdeal.rich ha hb h)
    exact cell_change RankedIdeal.rich (h hd)
      fun e he ↦ (((valid_iff d).mp (hr d hd).2).1 e he).1
  intro ha
  have hr := ((RankedIdeal.valid_iff a).mp ha).1
  refine (valid_iff a).mpr ⟨fun d hd ↦ ⟨(hr d hd).1, ?_⟩,
    fun _ _ hb ↦ cells_sparse RankedIdeal.rules rich ha hb h⟩
  exact cell_change rich (h hd)
    fun e he ↦ (((RankedIdeal.valid_iff d).mp (hr d hd).2).1 e he).1

/-- Coordinates used by the panel and the private tags. -/
def sites : Set Label := {d | supp d ⊆ cells}

/-- Any test with an extra coordinate fails to match every site. -/
theorem sparse_off {b : Label} (h : b ∉ sites) {S : Set Label} (hs : S ⊆ sites) :
    SparseAt S b := by
  obtain ⟨j, hj, hn⟩ := not_subset.mp h
  refine ⟨{j}, finite_singleton _, fun d hd he ↦ ?_⟩
  have h₁ := (code_true b j).mpr hj
  exact (hn (hs hd ((code_true d j).mp ((he (mem_singleton j)).trans h₁)))).elim

/-- Truncation to these sites sends the original support space into the ideal. -/
theorem sites_valid {a : Label} (ha : Valid a) (hs : supp a ⊆ sites) :
    RankedIdeal.Valid a := by
  obtain ⟨hr, ht⟩ := (valid_iff a).mp ha
  refine RankedIdeal.valid_single (fun d hd ↦
    ⟨(hr d hd).1, (cells_valid (hs hd)).mp (hr d hd).2⟩) ?_
  intro b hb hv
  by_cases h : b ∈ sites
  · exact ht b hb ((cells_valid h).mpr hv)
  exact sparse_off h hs

open Classical in
/-- Discard all other coordinates and restrict to the admitted labels. -/
def inspect (x : RankedSupports.Space) : family.bits := by
  refine ⟨fun d ↦ if d.val ∈ sites then x.val d.val else false, ?_⟩
  obtain ⟨a, ha, he⟩ := x.property
  obtain ⟨b, _, hb, hv⟩ := truncate ha sites
  refine ⟨b, sites_valid hv (hb.symm ▸ inter_subset_right), fun d hd ↦ ?_⟩
  change (if d.val ∈ sites then x.val d.val else false) = true at hd
  rw [hb]
  split at hd
  · exact ⟨(code_true _ _).mp ((congrFun he _).trans hd), by assumption⟩
  contradiction

theorem continuous_inspect : Continuous inspect := by
  classical
  refine Continuous.subtype_mk (continuous_pi fun d ↦ ?_) _
  by_cases h : d.val ∈ sites
  · simp only [h, ite_true]
    exact (continuous_apply _).comp continuous_subtypeVal
  simp only [h, ite_false]
  exact continuous_const

end Ranked.Tree

end TopologyByExample.IdealPoint
