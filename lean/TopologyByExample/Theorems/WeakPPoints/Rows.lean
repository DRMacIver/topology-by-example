/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Matrix
public import Mathlib.Data.Finset.Preimage

/-!
# Coding finite prescriptions in many rows

A finite table uses natural numbers for its rows. The row coding need
only distinguish the finitely many rows involved in the prescription.
The same idea allows one to record which labels are present in each row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

namespace Rows

variable {I L C X : Type}

/-- The finite section at a row. -/
def row (p : Finset (ℕ × X)) (n : ℕ) : Finset X :=
  p.preimage (Prod.mk n) (fun _ _ _ _ h ↦ congrArg Prod.snd h)

theorem mem_row {p : Finset (ℕ × X)} {n : ℕ} {x : X} : x ∈ row p n ↔ (n, x) ∈ p :=
  Finset.mem_preimage

/-- The finite table of prescribed values, using the row code `f`. -/
def table (f : I → ℕ) (F : Finset I) (P : I → Finset X) : Finset (ℕ × X) := by
  classical
  exact F.biUnion fun i ↦ (P i).image (Prod.mk (f i))

theorem mem_table {F : Finset I} {f : I → ℕ} {P : I → Finset X} {n : ℕ} {x : X} :
    (n, x) ∈ table f F P ↔ ∃ i ∈ F, f i = n ∧ x ∈ P i := by
  classical
  unfold table
  constructor
  · intro h
    obtain ⟨i, hi, he⟩ := Finset.mem_biUnion.mp h
    obtain ⟨y, hy, he⟩ := Finset.mem_image.mp he
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    exact ⟨i, hi, rfl, hy⟩
  · rintro ⟨i, hi, rfl, hx⟩
    exact Finset.mem_biUnion.mpr ⟨i, hi, Finset.mem_image.mpr ⟨x, hx, rfl⟩⟩

theorem row_table {F : Finset I} {f : I → ℕ} (hf : InjOn f (F : Set I))
    (P : I → Finset X) {i : I} (hi : i ∈ F) : row (table f F P) (f i) = P i := by
  ext x
  rw [mem_row, mem_table]
  constructor
  · rintro ⟨j, hj, he, hx⟩
    exact hf hj hi he ▸ hx
  · exact fun hx ↦ ⟨i, hi, rfl, hx⟩

variable {H : Hat L C}

/-- All labels appearing in the given tests. -/
def labels (F : Finset I) (v : I → Test H) : Finset L := by
  classical
  exact F.biUnion fun i ↦ (v i).labels

theorem mem_labels {F : Finset I} {v : I → Test H} {a : L} :
    a ∈ labels F v ↔ ∃ i ∈ F, a ∈ (v i).labels := by
  classical
  exact Finset.mem_biUnion

/-- The incidence table of label codes at each row code. -/
def incidence (f : I → ℕ) (g : L → ℕ) (F : Finset I) (v : I → Test H) :=
  table f F fun i ↦ (v i).labels.image g

theorem read_incidence {F : Finset I} {v : I → Test H} {f : I → ℕ} {g : L → ℕ}
    (hf : InjOn f (F : Set I)) (hg : InjOn g (labels F v : Set L))
    {i : I} (hi : i ∈ F) {a : L} (ha : a ∈ labels F v)
    (h : (f i, g a) ∈ incidence f g F v) : a ∈ (v i).labels := by
  obtain ⟨j, hj, he, hx⟩ := mem_table.mp h
  obtain ⟨b, hb, he'⟩ := Finset.mem_image.mp hx
  obtain rfl := hf hj hi he
  obtain rfl := hg (mem_labels.mpr ⟨_, hj, hb⟩) ha he'
  exact hb

end Rows

end TopologyByExample.WeakPPoints
