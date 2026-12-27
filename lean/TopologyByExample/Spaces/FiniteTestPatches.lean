/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestBasic

/-!
# Conflicting prescriptions

Two patches are disjoint exactly when their finite prescriptions
conflict. Otherwise a row can satisfy both, however high the thresholds.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set

variable (D : Data)

open Space

open Classical in
/-- One occurrence of a finite prescription. -/
def record (p : D.I → D.K) (J : Finset D.I) (k : ℕ) : D.Row where
  graph := J.image fun i ↦ (i, p i)
  functional := by
    intro i a b ha hb
    obtain ⟨j, -, h⟩ := Finset.mem_image.mp ha
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    obtain ⟨l, -, h⟩ := Finset.mem_image.mp hb
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rfl
  height := k

theorem mem_graph (p : D.I → D.K) (J : Finset D.I) (k : ℕ) {i : D.I} (hi : i ∈ J) :
    (i, p i) ∈ (D.record p J k).graph := by
  classical
  exact Finset.mem_image.mpr ⟨i, hi, rfl⟩

theorem realized (y : D.Y) (J : Finset D.I) (k : ℕ) :
    row (D.record (fun i ↦ D.label i y) J k) ∈ D.patch y J k :=
  ⟨le_rfl, fun _ ↦ D.mem_graph _ _ _⟩

/-- The test shared by two prescriptions must receive distinct labels
for the corresponding patches to be disjoint. -/
theorem disjoint_iff {y z : D.Y} {J L : Finset D.I} {k l : ℕ} :
    Disjoint (D.patch y J k) (D.patch z L l) ↔ D.Conflict y z J L := by
  classical
  constructor
  · intro h
    by_contra h'
    let p (i : D.I) := if i ∈ J then D.label i y else D.label i z
    let r := D.record p (J ∪ L) (max k l)
    refine disjoint_left.mp h (show row r ∈ D.patch y J k from
      ⟨le_max_left _ _, fun i hi ↦ ?_⟩)
      ⟨le_max_right _ _, fun i hi ↦ ?_⟩
    · have e : p i = D.label i y := ite_eq_left hi
      rw [← e]
      exact D.mem_graph _ _ _ (Finset.mem_union_left _ hi)
    have e : p i = D.label i z := by
      by_cases hj : i ∈ J
      · exact (ite_eq_left hj).trans (Classical.byContradiction fun hn ↦ h' ⟨i, hj, hi, hn⟩)
      exact ite_eq_right hj
    rw [← e]
    exact D.mem_graph _ _ _ (Finset.mem_union_right _ hi)
  rintro ⟨i, hi, hj, hn⟩
  apply disjoint_left.mpr
  rintro (w | r) ha hb
  · exact hn (congrArg (D.label i) ((show w = y from ha).symm.trans hb))
  exact hn (r.functional i _ _ (ha.2 i hi) (hb.2 i hj))

end TopologyByExample.FiniteTests.Data
