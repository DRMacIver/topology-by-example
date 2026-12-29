/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Factors

/-!
# Products with the double and the book

For a space with no homology above degree two, the two rows of its
product with the double have disjoint degree ranges. In the book the
images of three adjacent doubles split off as separate summands.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

variable {X : Type} [TopologicalSpace X]

/-- No homology above degree two. -/
def Short (X : Type) [TopologicalSpace X] := ∀ n, Subsingleton (H X (n + 3))

theorem Short.vanish (h : Short X) {n : ℕ} (hn : 3 ≤ n) : Subsingleton (H X n) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 3 := ⟨n - 3, by omega⟩
  exact h m

theorem surface_short : Short Surface := Surface.vanish
theorem core_short (b : Bool) : Short (Core b) := fun n ↦ core_vanish b (n + 1)

namespace Double

/-- Cross with a point of the double. -/
def low (X : Type) [TopologicalSpace X] (i : ℕ) :
    H X i →ₗ[ℤ] H (X × Double) i := along X i (pointClass Double)

/-- Cross with the orientation of the double. -/
def high (X : Type) [TopologicalSpace X] (i : ℕ) :
    H X i →ₗ[ℤ] H (X × Double) (i + 3) := along X i orientation

theorem vanish_except {d : ℕ} (hd : d ≠ 0) (h : d ≠ 3) : Subsingleton (H Double d) := by
  match d with
  | 0 => exact (hd rfl).elim
  | 1 => exact vanish_one
  | 2 => exact vanish_two
  | 3 => exact (h rfl).elim
  | n + 4 => exact vanish n

theorem low_bijective (b : Bases X) {i : ℕ} (hi : i ≤ 2) : Bijective (low X i) := by
  constructor
  · rw [low, ← basis_zero]
    exact along_injective b.basis basis i 0 ()
  apply along_surjective b.basis basis i 0 (point_generator Double)
  intro a d he
  by_cases hd : d = 0
  · exact Or.inl (by omega)
  exact Or.inr (Or.inr (vanish_except hd (by omega)))

theorem high_bijective (b : Bases X) (hs : Short X) (i : ℕ) : Bijective (high X i) := by
  constructor
  · rw [high, ← basis_three]
    exact along_injective b.basis basis i 3 ()
  apply along_surjective b.basis basis i 3 orientation_generator
  intro a d he
  by_cases hd : d = 3
  · exact Or.inl (by omega)
  right
  by_cases ha : 3 ≤ a
  · exact Or.inl (hs.vanish ha)
  exact Or.inr (vanish_except (by omega) hd)

end Double

namespace Book

/-- The summand obtained by crossing with a point. -/
def low (X : Type) [TopologicalSpace X] (i : ℕ) :
    H X i →ₗ[ℤ] H (X × Book) i := along X i (pointClass Book)

/-- The class carried by an adjacent double. -/
def high (X : Type) [TopologicalSpace X] (i : ℕ) (s : Side) :
    H X i →ₗ[ℤ] H (X × Book) (i + 3) := along X i (cycle s)

theorem high_relation (i : ℕ) (x : H X i) :
    high X i (true, true) x =
      high X i (false, false) x + high X i (false, true) x - high X i (true, false) x := by
  rw [high, cycle_relation, along_sub, along_add]
  rfl

theorem low_surjective (b : Bases X) : Surjective (low X 1) := by
  apply along_surjective b.basis allBases 1 0 (point_generator Book)
  intro a d he
  by_cases ha : a = 1
  · exact Or.inl ha
  obtain rfl : d = 1 := by omega
  exact Or.inr (Or.inr vanish_one)

/-- Projection onto the summand carried by a point. -/
def lowRow (b : Bases X) (i : ℕ) : H (X × Book) i →ₗ[ℤ] H X i :=
  row b.basis allBases i 0 ()

/-- Projection onto the summand carried by a member of the chosen three doubles. -/
def highRow (b : Bases X) (i : ℕ) (t : Fin 3) : H (X × Book) (i + 3) →ₗ[ℤ] H X i :=
  row b.basis allBases i 3 t

theorem lowRow_low (b : Bases X) (i : ℕ) (x : H X i) :
    lowRow b i (low X i x) = x := by
  rw [low, ← allBases_zero]
  exact row_same b.basis allBases i 0 () x

theorem highRow_basis (b : Bases X) (i : ℕ) (t k : Fin 3) (x : H X i) :
    highRow b i t (along X i (basis k) x) = if k = t then x else 0 := by
  rw [← allBases_three]
  by_cases h : k = t
  · subst k
    rw [ite_eq_left rfl]
    exact row_same b.basis allBases i 3 t x
  rw [ite_eq_right h]
  exact row_other b.basis allBases i 3 t k h x

/-- Combine classes in the three summands. -/
def triple (i : ℕ) (x y z : H X i) : H (X × Book) (i + 3) :=
  high X i (false, false) x + high X i (false, true) y + high X i (true, false) z

theorem triple_eq (i : ℕ) (x y z : H X i) :
    triple i x y z =
      along X i (basis 0) x + along X i (basis 1) y + along X i (basis 2) z := by
  rw [basis_zero, basis_one, basis_two]
  rfl

theorem row_first (b : Bases X) (i : ℕ) (x y z : H X i) :
    highRow b i 0 (triple i x y z) = x := by
  simp [triple_eq, highRow_basis]

theorem row_second (b : Bases X) (i : ℕ) (x y z : H X i) :
    highRow b i 1 (triple i x y z) = y := by
  simp [triple_eq, highRow_basis, show (2 : Fin 3) ≠ 1 by decide]

theorem row_third (b : Bases X) (i : ℕ) (x y z : H X i) :
    highRow b i 2 (triple i x y z) = z := by
  simp [triple_eq, highRow_basis, show (1 : Fin 3) ≠ 2 by decide]

end Book

end TopologyByExample.CWOctagon
