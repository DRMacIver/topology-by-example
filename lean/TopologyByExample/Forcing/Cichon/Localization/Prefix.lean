/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.Exceptions

/-!
# Localizing long prefixes

Encode the prefix of length width (n + 1) by one natural number. For a
position k, take the least n such that the prefix reaches k. The number of
exceptions at that stage fits into the slalom at k, and we can read the
k-th entry from each possible prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Cichon.Localization

open Preparation Preparation.Random Point

theorem width_mono : Monotone width := fun _ _ h ↦
  Nat.mul_le_mul (Nat.add_le_add_right h _) (Nat.pow_le_pow_right (by decide) h)

theorem width_unbounded (k : ℕ) : ∃ n, k < width (n + 1) :=
  ⟨k, lt_of_lt_of_le (show k < k + 1 + 1 by omega) (Nat.le_mul_of_pos_right _ (by positivity))⟩

/-- First prefix containing the k-th entry. -/
def block (k : ℕ) : ℕ := Nat.find (width_unbounded k)

theorem block_spec (k : ℕ) : k < width (block k + 1) := Nat.find_spec (width_unbounded k)

theorem block_width (k : ℕ) : width (block k) ≤ k + 1 := by
  cases h : block k with
  | zero => simp [width]
  | succ n =>
    have hn : n < block k := by omega
    exact (not_lt.mp (Nat.find_min (width_unbounded k) hn)).trans (Nat.le_succ k)

theorem le_block {k n : ℕ} (h : width n ≤ k) : n ≤ block k := by
  by_contra! hn
  exact (block_spec k).not_ge ((width_mono hn).trans h)

/-- A fixed encoding of each finite sequence of the required length by a natural number. -/
def store (n : ℕ) : (Fin (width (n + 1)) → ℕ) → ℕ :=
  Classical.choose (exists_injective_nat _)

theorem store_injective (n : ℕ) : Function.Injective (store n) :=
  Classical.choose_spec (exists_injective_nat _)

/-- Prefix coding of the localization challenge. -/
def challenge (x : ℕ → ℕ) (n : ℕ) : ℕ := store n (fun i ↦ x i)

/-- Null code whose n-th clopen is the event specified by the n-th challenge. -/
def challengeCode (x : ℕ → ℕ) (n : ℕ) : ℕ := eventCode n (challenge x n)

/-- Read one coordinate back from the prefix code, with arbitrary values on unused codes. -/
def extract (k j : ℕ) : ℕ := Function.invFun (store (block k)) j ⟨k, block_spec k⟩

theorem extract_challenge (x : ℕ → ℕ) (k : ℕ) : extract k (challenge x (block k)) = x k := by
  unfold extract challenge
  rw [Function.leftInverse_invFun (store_injective _)]

/-- Slalom entry for a finite set of exceptional prefixes. -/
def entry (k : ℕ) (s : Finset ℕ) : ℕ :=
  if h : (s.image (extract k)).card ≤ k + 1 then
    (slalom_onto k ⟨s.image (extract k), h⟩).choose
  else 0

/-- The slalom read from a null code. -/
def response (z : ℕ → ℕ) (k : ℕ) : ℕ := entry k (exceptions z (block k))

theorem slalom_response (z : ℕ → ℕ) (k : ℕ) :
    (slalom k (response z k)).val = (exceptions z (block k)).image (extract k) := by
  have hc : ((exceptions z (block k)).image (extract k)).card ≤ k + 1 :=
    Finset.card_image_le.trans ((card_exceptions _ _).trans (block_width _))
  rw [response, entry, dite_eq_left hc, (slalom_onto k ⟨_, hc⟩).choose_spec]

theorem escape {x z : ℕ → ℕ} (h : ¬ Localized x (response z)) :
    ∀ m, ∃ n ≥ m, challenge x n ∉ exceptions z n := by
  intro m
  by_contra! hm
  apply h
  refine ⟨width m, fun k hk ↦ ?_⟩
  rw [slalom_response]
  exact Finset.mem_image.mpr ⟨_, hm _ (le_block hk), extract_challenge _ _⟩

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem readable_challenge (x : RealName B) (n : ℕ) :
    Readable fun w ↦ challenge (real w x) n := by
  let f (w : Point B) := fun i : Fin (width (n + 1)) ↦ real w x i
  have h : Readable f := Readable.function fun i ↦ readable_read (x i)
  exact h.map (store n)

theorem readable_challengeCode (x : RealName B) (n : ℕ) :
    Readable fun w ↦ challengeCode (real w x) n :=
  (readable_challenge x n).map (eventCode n)

theorem readable_response (z : RealName B) (k : ℕ) :
    Readable fun w ↦ response (real w z) k :=
  (readable_exceptions z (block k)).map (entry k)

end TopologyByExample.Forcing.Cichon.Localization
