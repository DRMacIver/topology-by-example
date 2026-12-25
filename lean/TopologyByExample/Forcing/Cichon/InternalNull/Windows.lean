/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalNull.Coordinates
public import TopologyByExample.Forcing.Cichon.InternalNull.Levels
public import TopologyByExample.Forcing.Cichon.Category.Simple
import Mathlib.Data.Nat.Pairing

/-!
# Increasing clopen approximations to each tree complement

The slots indexed by pairs (k,j) will cover the complement of one tree.
Choose its index so even the first slot has enough budget for any one
of the level complements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.NullTrees

open ZFSet Preparation Preparation.Random MeasureTheory Point

/-- The level obtained from the bits of a real. -/
def window (z : ℕ → ℕ) (k n : ℕ) : ClopenPiece := by
  classical
  exact ⟨n, Finset.univ.filter fun v => z (index (k, ⟨n, v⟩)) ≠ 0⟩

/-- A tree index with sufficiently small complement. -/
def rankAt (k : ℕ) : ℕ := 2 ^ Nat.pair k 0

/-- Open set seen by level n of the tree designated for k. -/
def uncovered (z : ℕ → ℕ) (k n : ℕ) : Set Bits :=
  (region (window z (rankAt k) n))ᶜ

/-- The necessary estimates on the level complements. -/
def Valid (z : ℕ → ℕ) : Prop :=
  ∀ k, Monotone (uncovered z k) ∧
    ∀ n, μ.real (uncovered z k n) ≤ (2⁻¹ : ℝ) ^ Nat.pair k 0

variable {N : Set ZFSet.{u}} [TransitiveModel N] {c a : ZFSet.{u}} {z : ℕ → ℕ}

theorem Reads.window_eq (hr : Reads c z) (k n : ℕ) :
    window z k n = layer (apply c (zfNat k)) n := by
  classical
  have he : (Finset.univ.filter fun v : Fin n → Bool => z (index (k, ⟨n, v⟩)) ≠ 0) =
      cantorLevelSet (apply c (zfNat k)) n := by
    apply Finset.ext
    intro v
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, level_iff]
    exact (hr k n v).symm
  exact congrArg (Sigma.mk n) he

theorem Reads.valid (hr : Reads c z) (hc : IsNullCodeIn N c) : Valid z := by
  intro k
  obtain ⟨ht, hd⟩ := hc.2 (rankAt k)
  constructor
  · intro n m hn
    simp only [uncovered, hr.window_eq]
    exact Set.compl_subset_compl.mpr (layers_anti ht.1 hn)
  intro n
  rw [uncovered, hr.window_eq, inv_pow, ← one_div]
  refine (complement_bound (hd n)).trans ?_
  refine one_div_le_one_div_of_le (by positivity) ?_
  simp only [rankAt, Nat.cast_pow, Nat.cast_ofNat]
  exact le_add_of_nonneg_right zero_le_one

theorem Reads.uncovered (hr : Reads c z) (ha : IsFunc omega (zfNat 2) a)
    (he : InNullCode a c) (k : ℕ) : ∃ n, sequence a ∈ uncovered z k n := by
  obtain ⟨n, hn⟩ := not_forall.mp (mt (in_body ha _).mpr (he (rankAt k)))
  exact ⟨n, by rw [NullTrees.uncovered, hr.window_eq]; exact hn⟩

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem readable_window (z : RealName B) (k n : ℕ) :
    Readable fun w => window (real w z) k n := by
  classical
  let F (w : Point B) : Finset (Fin n → Bool) :=
    Finset.univ.filter fun v => real w z (index (k, ⟨n, v⟩)) ≠ 0
  have h : Readable F := by
    intro s
    simp_rw [Finset.ext_iff]
    refine Represented.all fun v => Represented.iff ?_ (Represented.const _)
    simp only [F, Finset.mem_filter, Finset.mem_univ, true_and]
    exact (readable_read _).test (fun x => x ≠ 0)
  exact h.map (fun s => (⟨n, s⟩ : ClopenPiece))

end TopologyByExample.Forcing.Reflection.NullTrees
