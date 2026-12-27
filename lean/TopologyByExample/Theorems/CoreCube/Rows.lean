/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Pieces

/-!
# The specialization order on a row and the closed attachments

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- Constrain just one row and keep its entire complement. -/
def window (r : A.Index) (U : Set (Option ℕ)) : Set (Space A S T) :=
  {x | ∀ i, x = row r i → i ∈ U}

omit [TopologicalSpace S] [TopologicalSpace T] in
@[simp]
theorem mem_window {r : A.Index} {U : Set (Option ℕ)} {i : Option ℕ} :
    (row r i : Space A S T) ∈ window r U ↔ i ∈ U := by
  simp [window]

theorem open_window (r : A.Index) (U : Set (Option ℕ))
    (hl : ∀ i j, Below (A.code r) i j → j ∈ U → i ∈ U) :
    IsOpen (window r U : Set (Space A S T)) := by
  refine open_iff.mpr ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [show base ⁻¹' (window r U : Set (Space A S T)) = univ by ext; simp [window]]
    exact isOpen_univ
  · rw [show left ⁻¹' (window r U : Set (Space A S T)) = univ by ext; simp [window]]
    exact isOpen_univ
  · rw [show right ⁻¹' (window r U : Set (Space A S T)) = univ by ext; simp [window]]
    exact isOpen_univ
  · simp [window]
  · intro s i j hij hj l he
    obtain ⟨rfl, rfl⟩ := row.inj he
    exact hl _ _ hij (mem_window.mp hj)
  · refine fun _ _ ↦ ⟨univ, isOpen_univ, trivial, r.2 + 1, ?_⟩
    intro d _ _ _ j hj i l he
    have he' : j = r.2 := congrArg Prod.snd (row.inj he).1
    omega

theorem closed_row (r : A.Index) : IsClosed (range (row r : Option ℕ → Space A S T)) := by
  apply isOpen_compl_iff.mp
  rw [show (range (row r : Option ℕ → Space A S T))ᶜ = window r ∅ by
    ext x
    simp [window, eq_comm]]
  exact open_window _ _ fun _ _ _ h ↦ h

theorem row_specializes {r : A.Index} {i j : Option ℕ} :
    (row r i : Space A S T) ⤳ row r j ↔ Below (A.code r) i j := by
  constructor
  · intro h
    have ho : IsOpen (window r {l | Below (A.code r) l j} : Set (Space A S T)) :=
      open_window r _ fun _ _ hl hm ↦ hl.trans hm
    exact mem_window.mp (h.mem_open ho (mem_window.mpr (Below.refl j)))
  · intro h
    exact specializes_iff_forall_open.mpr fun _ hu ↦ (open_iff.mp hu).lower r i j h

theorem above_row {r : A.Index} {i : Option ℕ} {x : Space A S T} (h : row r i ⤳ x) :
    ∃ j, x = row r j ∧ Below (A.code r) i j := by
  obtain ⟨j, rfl⟩ := h.mem_closed (closed_row r) (mem_range_self i)
  exact ⟨j, rfl, row_specializes.mp h⟩

theorem above_left {s : S} {x : Space A S T} (h : left s ⤳ x) :
    ∃ t, x = left t ∧ s ⤳ t := by
  obtain ⟨t, rfl⟩ := h.mem_closed closed_left.isClosed_range (mem_range_self s)
  exact ⟨t, rfl, closed_left.isInducing.specializes_iff.mp h⟩

theorem above_right {s : T} {x : Space A S T} (h : right s ⤳ x) :
    ∃ t, x = right t ∧ s ⤳ t := by
  obtain ⟨t, rfl⟩ := h.mem_closed closed_right.isClosed_range (mem_range_self s)
  exact ⟨t, rfl, closed_right.isInducing.specializes_iff.mp h⟩

end Space

end TopologyByExample.CoreCube
