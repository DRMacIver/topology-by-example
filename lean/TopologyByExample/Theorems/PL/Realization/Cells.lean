/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Barycentric
import Mathlib.Tactic.Linarith

/-!
# Open simplices and their coordinates

The points with a specified support form an open simplex. Forgetting
one of its coordinates identifies it with an open subset of a vector
space. When the support is maximal the simplex is open in the complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL.Realization

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V} {s : Finset V}

/-- The relative interior of a face in barycentric coordinates. -/
def cell (K : PreAbstractSimplicialComplex V) (s : Finset V) : Set (Realization K) :=
  {x | x.support = s}

theorem cell_nonempty (hs : s ∈ K) : (cell K s).Nonempty :=
  ⟨barycentre ⟨s, hs⟩, support_barycentre _⟩

/-- The open star of a face. -/
def star (K : PreAbstractSimplicialComplex V) (s : Finset V) : Set (Realization K) :=
  {x | s ⊆ x.support}

theorem isOpen_star (K : PreAbstractSimplicialComplex V) (s : Finset V) :
    IsOpen (star K s) := by
  have h : star K s = ⋂ i ∈ s, {x : Realization K | 0 < x.val i} := by
    ext x
    simp only [star, mem_ofPred_eq, mem_iInter, ← mem_support]
    rfl
  rw [h]
  exact s.finite_toSet.isOpen_biInter fun i _ ↦ isOpen_lt continuous_const (continuous_coord K i)

theorem cell_eq_star (hs : Maximal (· ∈ K) s) : cell K s = star K s := by
  ext x
  exact ⟨fun h ↦ (show x.support = s from h).ge,
    fun hx ↦ le_antisymm (hs.2 x.support_mem hx) hx⟩

theorem isOpen_cell (hs : Maximal (· ∈ K) s) : IsOpen (cell K s) :=
  (cell_eq_star hs).symm ▸ isOpen_star K s

/-- The interior of a simplex after deleting one coordinate. -/
def corner (ι : Type*) [Fintype ι] : Set (ι → ℝ) :=
  {w | (∀ i, 0 < w i) ∧ ∑ i, w i < 1}

theorem isOpen_corner (ι : Type*) [Fintype ι] : IsOpen (corner ι) := by
  have h : IsOpen {w : ι → ℝ | ∀ i, 0 < w i} := by
    rw [ofPred_forall]
    exact isOpen_iInter_of_finite fun i ↦ isOpen_lt continuous_const (continuous_apply i)
  exact h.inter (isOpen_lt (continuous_finsetSum _ fun i _ ↦ continuous_apply i) continuous_const)

variable [DecidableEq V] {v : V}

private theorem sum_erase (hv : v ∈ s) (w : V → ℝ) (hw : ∀ i ∉ s, w i = 0) :
    (∑ i : ↥(s.erase v), w i.val) + w v = ∑ i, w i := by
  rw [show (∑ i : ↥(s.erase v), w i.val) = ∑ i ∈ s.erase v, w i from
    Finset.sum_attach _ _, Finset.sum_erase_add _ _ hv]
  exact Finset.sum_subset (Finset.subset_univ _) fun i _ hi ↦ hw i hi

private def read (hv : v ∈ s) (x : cell K s) : corner ↥(s.erase v) := by
  have hs : x.val.support = s := x.property
  have hp (i) (hi : i ∈ s) : 0 < x.val.val i := (x.val.mem_support i).mp (hs.symm ▸ hi)
  have hh := sum_erase hv x.val.val (fun i hi ↦
    (x.val.notMem_support_iff _).mp (hs.symm ▸ hi))
  rw [x.val.sum_eq_one] at hh
  exact ⟨fun i ↦ x.val.val i.val, fun i ↦ hp i.val (Finset.mem_of_mem_erase i.property),
    by linarith only [hh, hp _ hv]⟩

private def fill (s : Finset V) (v : V) (w : ↥(s.erase v) → ℝ) (i : V) : ℝ :=
  if hi : i ∈ s.erase v then w ⟨i, hi⟩ else if i = v then 1 - ∑ j, w j else 0

omit [Fintype V] in
private theorem fill_same (w : ↥(s.erase v) → ℝ) : fill s v w v = 1 - ∑ j, w j := by
  simp [fill]

omit [Fintype V] in
private theorem fill_ne (w : ↥(s.erase v) → ℝ) (i : ↥(s.erase v)) :
    fill s v w i.val = w i := by
  rw [fill, dite_eq_left i.property]

omit [Fintype V] in
private theorem fill_off (hv : v ∈ s) (w : ↥(s.erase v) → ℝ) {i : V} (hi : i ∉ s) :
    fill s v w i = 0 := by
  have hne : i ≠ v := by rintro rfl; exact hi hv
  simp [fill, hi, hne]

omit [Fintype V] in
private theorem fill_pos (w : corner ↥(s.erase v)) {i : V} (hi : i ∈ s) :
    0 < fill s v w.val i := by
  by_cases h : i = v
  · rw [h, fill_same]
    exact sub_pos.mpr w.property.2
  rw [fill, dite_eq_left (Finset.mem_erase.mpr ⟨h, hi⟩)]
  exact w.property.1 _

private def write (hs : s ∈ K) (hv : v ∈ s) (w : corner ↥(s.erase v)) : cell K s := by
  have hsum : ∑ i, fill s v w.val i = 1 := by
    rw [← sum_erase hv _ (fun _ hi ↦ fill_off hv _ hi), fill_same]
    simp only [fill_ne, add_sub_cancel]
  have hn (i) : 0 ≤ fill s v w.val i := by
    by_cases hi : i ∈ s
    · exact (fill_pos w hi).le
    · exact (fill_off hv _ hi).ge
  have h (i) (hi : 0 < fill s v w.val i) : i ∈ s :=
    by_contra fun hm ↦ hi.ne' (fill_off hv _ hm)
  let x : Realization K := ⟨fill s v w.val, hn, hsum, s, hs, h⟩
  exact ⟨x, Finset.ext fun i ↦ (mem_support x i).trans ⟨h i, fill_pos w⟩⟩

private theorem write_read (hs : s ∈ K) (hv : v ∈ s) (x : cell K s) :
    write hs hv (read hv x) = x := by
  have h (i) (hi : i ∉ s) : x.val.val i = 0 :=
    (x.val.notMem_support_iff i).mp ((show x.val.support = s from x.property).symm ▸ hi)
  refine Subtype.ext (Subtype.ext (funext fun i ↦ ?_))
  change fill s v (fun j ↦ x.val.val j.val) i = x.val.val i
  by_cases hi : i ∈ s
  · by_cases he : i = v
    · rw [he, fill_same]
      have heq := (sum_erase hv x.val.val h).trans x.val.sum_eq_one
      exact sub_eq_of_eq_add' heq.symm
    rw [fill, dite_eq_left (Finset.mem_erase.mpr ⟨he, hi⟩)]
  rw [fill_off hv _ hi, h _ hi]

/-- Forgetting one coordinate is a homeomorphism onto an open corner. -/
@[no_expose] def cellHomeomorph (hs : s ∈ K) (hv : v ∈ s) :
    cell K s ≃ₜ corner ↥(s.erase v) where
  toFun := read hv
  invFun := write hs hv
  left_inv := write_read hs hv
  right_inv w := Subtype.ext (funext (fill_ne w.val))
  continuous_toFun := Continuous.subtype_mk (continuous_pi fun i : ↥(s.erase v) ↦
    (continuous_coord K i.val).comp continuous_subtypeVal) _
  continuous_invFun := by
    refine Continuous.subtype_mk (Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _) _
    change Continuous fun w : corner ↥(s.erase v) ↦ fill s v w.val i
    by_cases hi : i ∈ s.erase v
    · simp only [fill, dite_eq_left hi]
      exact (continuous_apply _).comp continuous_subtypeVal
    simp only [fill, dite_eq_right hi]
    by_cases he : i = v
    · simp only [ite_eq_left he]
      exact continuous_const.sub (continuous_finsetSum _ fun j _ ↦
        (continuous_apply j).comp continuous_subtypeVal)
    simp only [ite_eq_right he]
    exact continuous_const

end TopologyByExample.PL.Realization
