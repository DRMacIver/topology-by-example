/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Live
public import TopologyByExample.Theorems.CoreCube.Retraction

/-!
# Recognition of infinite rows

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

open CoreBase

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]


theorem live_above_row {r : A.Index} {i : Option ℕ} {x : Space A S T}
    (h : row r i ⤳ x) (hl : Live x) : ∃ m, x = row r (some m) := by
  obtain ⟨j, rfl, _⟩ := above_row h
  cases j with
  | none => exact (leaf_not_live r hl).elim
  | some n => exact ⟨n, rfl⟩

theorem row_not_rich (r : A.Index) (i : Option ℕ) :
    ¬ Rich (row r i : Space A S T) := by
  rintro ⟨y, z, hy, hz, hyz, hzy, ly, lz⟩
  obtain ⟨m, rfl⟩ := live_above_row hy ly
  obtain ⟨n, rfl⟩ := live_above_row hz lz
  rcases le_total m n with h | h
  · exact hyz (row_specializes.mpr h)
  · exact hzy (row_specializes.mpr h)

theorem site_rich (d : A.D) : Rich (base d.val : Space A S T) := by
  refine ⟨row (d, 0) (some 0), row (d, 1) (some 0),
    foot_specializes _, foot_specializes _, ?_, ?_, row_live _ _, row_live _ _⟩
  · intro h
    obtain ⟨_, he, _⟩ := above_row h
    simp at he
  · intro h
    obtain ⟨_, he, _⟩ := above_row h
    simp at he

theorem rich_of_base_live (H : ChainData A S T) {b : A.B}
    (hl : Live (base b : Space A S T)) : Rich (base b : Space A S T) := by
  by_cases hb : b ∈ A.D
  · exact site_rich ⟨b, hb⟩
  rcases H.off b hb with h | h
  · obtain ⟨f, h0, hf⟩ := hl
    have hu := (hf 0).1
    rw [h0] at hu
    have he := foot_unique hb (h _ (base_specializes.mp hu)).symm
    exact ((hf 0).2 (h0.trans he.symm)).elim
  · exact rich_map embedding_base h

/-- The spine points are precisely the live points without branching live successors. -/
theorem spine_iff (H : ChainData A S T) (x : Space A S T) :
    Live x ∧ ¬ Rich x ↔ ∃ r n, x = row r (some n) := by
  constructor
  · rintro ⟨hl, hr⟩
    cases x with
    | left s => exact (not_live_of_closed closed_left H.first s hl).elim
    | right t => exact (not_live_of_closed closed_right H.second t hl).elim
    | base b => exact (hr (rich_of_base_live H hl)).elim
    | row r i =>
      cases i with
      | none => exact (leaf_not_live r hl).elim
      | some n => exact ⟨r, n, rfl⟩
  · rintro ⟨r, n, rfl⟩
    exact ⟨row_live _ _, row_not_rich _ _⟩

theorem spine_image (H : ChainData A S T) (e : Space A S T ≃ₜ Space A S T)
    (r : A.Index) (n : ℕ) : ∃ s m, e (row r (some n)) = row s (some m) :=
  (spine_iff H _).mp ⟨(live_iff e _).mpr (row_live _ _),
    mt (rich_iff e _).mp (row_not_rich _ _)⟩

end Space

end TopologyByExample.CoreCube
