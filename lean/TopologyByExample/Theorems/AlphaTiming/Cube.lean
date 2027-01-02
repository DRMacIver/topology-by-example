/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Infinite
public import TopologyByExample.Theorems.AlphaTiming.Powers
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A third timing coordinate

The grid rule gives α₃. A third coordinate asks for infinite
intersection with infinitely many rows in each of infinitely many
blocks. Here we spell out the equivalent double-array formulation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Timing

open Choice

variable {X : Type*} [TopologicalSpace X] {x : X} {m n : ℕ}

/-- Positive sets for the third Fubini power of Fin. -/
def Cube (H : Set ℕ) : Prop :=
  {i | {j | {k | Nat.pair (Nat.pair i j) k ∈ H}.Infinite}.Infinite}.Infinite

/-- Higher finite stages imply lower ones. -/
theorem static_stage_mono (h : m ≤ n) :
    Static x (· ∉ stage n) → Static x (· ∉ stage m) :=
  static_of_below (law_stage m) (law_stage n) (stage_below_iff.mpr h)

/-- The first stage is ordinary α₄. -/
theorem static_zero : Static x (· ∉ stage 0) ↔ Selects .four x := static_infinite

/-- The grid is the next stage. -/
theorem grid_eq : Grid = (· ∉ stage 1) := by
  funext H
  exact propext (not_congr (mem_fubini (I := fin) (A := H)).symm)

/-- The second stage is ordinary α₃. -/
theorem static_one : Static x (· ∉ stage 1) ↔ Selects .three x :=
  grid_eq ▸ static_grid

/-- The third stage is the cube rule. -/
theorem cube_eq : Cube = (· ∉ stage 2) := by
  funext H
  change Cube H = (H ∉ fubini (fubini fin))
  rw [mem_fubini, mem_fubini]
  rfl

/-- A choice on a positive set for the cube is precisely one converging
set meeting infinitely many rows in infinitely many blocks, each time
in an infinite intersection. -/
theorem static_cube :
    Static x Cube ↔ ∀ s : ℕ → ℕ → Set X, (∀ i, Rows x (s i)) →
      ∃ A, Converges x A ∧ {i | {j | (s i j ∩ A).Infinite}.Infinite}.Infinite := by
  rw [cube_eq]
  change Static x (· ∉ fubini (stage 1)) ↔ _
  rw [static_fubini (law_stage 1)]
  constructor
  · intro h s hs
    let t (n : ℕ) := s n.unpair.1 n.unpair.2
    obtain ⟨H, ⟨A, ha, hm⟩, hi⟩ := h t (fun _ ↦ hs _ _)
    have hg : Grid H := grid_eq.symm ▸ hi
    refine ⟨A, ha, hg.mono fun i h ↦ ?_⟩
    apply (show {j | Nat.pair i j ∈ H}.Infinite from h).mono
    intro j hj
    simpa only [t, Nat.unpair_pair, mem_ofPred_eq] using
      (show (t (Nat.pair i j) ∩ A).Infinite from hm _ hj)
  intro h s hs
  obtain ⟨A, ha, hi⟩ := h (fun i j ↦ s (Nat.pair i j)) (fun i ↦ hs.reindex _)
  refine ⟨{n | (s n ∩ A).Infinite}, ⟨A, ha, fun _ h ↦ h⟩, ?_⟩
  exact grid_eq ▸ (show Grid {n | (s n ∩ A).Infinite} from hi)

/-- The cube property lies between α₂ and α₃. -/
theorem cube_bounds :
    (Selects .two x → Static x Cube) ∧ (Static x Cube → Selects .three x) := by
  rw [cube_eq]
  exact ⟨static_of_two (law_stage 2), fun h ↦ static_one.mp (static_stage_mono (by decide) h)⟩

end TopologyByExample.Alpha.Timing
