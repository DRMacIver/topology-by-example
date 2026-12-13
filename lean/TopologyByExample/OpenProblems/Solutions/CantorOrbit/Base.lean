/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib

/-!
# Products of spheres with antipodal actions

Use the boundary of the cross-polytope as a sphere. The dimension of the sphere
at index `j` is the number of subsets of the preceding indices.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

/-- The boundary of the cross-polytope of dimension `d + 1`. -/
abbrev Sphere (d : ℕ) := {v : Fin (d + 1) → ℝ // ∑ i, |v i| = 1}

/-- Antipodal reflection. -/
def antipode {d : ℕ} (x : Sphere d) : Sphere d :=
  ⟨-x.val, by simp only [Pi.neg_apply, abs_neg, x.property]⟩

/-- The first `n` sphere factors. -/
abbrev Block (n : ℕ) := (j : Fin n) → Sphere (2 ^ j.val)

/-- Change the sign of one block coordinate. -/
def flip {n : ℕ} (j : Fin n) (x : Block n) : Block n :=
  fun i ↦ if i = j then antipode (x i) else x i

/-- A simultaneous sign change. -/
def turn {n : ℕ} (e : Fin n → Bool) (x : Block n) : Block n :=
  fun i ↦ if e i then antipode (x i) else x i

/-- Every continuous scalar function is constant on some orbit in each finite block. -/
def FiniteOrbitProperty : Prop :=
  ∀ n : ℕ, ∀ u : Block n → ℝ, Continuous u →
    ∃ x : Block n, ∀ e : Fin n → Bool, u (turn e x) = u x

/-- Reflection is an involution. -/
@[simp]
theorem antipode_antipode {d : ℕ} (x : Sphere d) : antipode (antipode x) = x := by
  apply Subtype.ext
  exact neg_neg x.val

/-- The positive vertex on axis `i`. -/
def pole {d : ℕ} (i : Fin (d + 1)) : Sphere d :=
  ⟨fun j ↦ if i = j then 1 else 0, by simp [apply_ite abs]⟩

instance (d : ℕ) : Inhabited (Sphere d) := ⟨pole 0⟩

instance (d : ℕ) : CompactSpace (Sphere d) := by
  change CompactSpace ↥{v : Fin (d + 1) → ℝ | ∑ i, |v i| = 1}
  apply isCompact_iff_compactSpace.mp
  refine (isCompact_Icc (a := fun _ : Fin (d + 1) ↦ (-1 : ℝ)) (b := fun _ ↦ 1)).of_isClosed_subset
    (isClosed_eq (by fun_prop) continuous_const) ?_
  intro v hv
  have h (i : Fin (d + 1)) : |v i| ≤ 1 := by
    calc
      _ ≤ ∑ j, |v j| := Finset.single_le_sum (f := fun j ↦ |v j|)
        (fun _ _ ↦ abs_nonneg _) (Finset.mem_univ i)
      _ = 1 := hv
  exact ⟨fun i ↦ (abs_le.mp (h i)).1, fun i ↦ (abs_le.mp (h i)).2⟩

/-- Nontrivial characters of the sign group, indexed by their supports. -/
abbrev Supports (n : ℕ) := {s : Finset (Fin n) // s.Nonempty}

/-- The simultaneous zero assertion for one function per nontrivial character. -/
def CommonZero : Prop :=
  ∀ n : ℕ, ∀ g : Supports n → Block n → ℝ, (∀ s, Continuous (g s)) →
    (∀ s j x, g s (flip j x) = if j ∈ s.val then -g s x else g s x) →
    ∃ x, ∀ s, g s x = 0

end TopologyByExample.OpenProblems.Solutions.CantorOrbit
