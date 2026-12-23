/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.PolyTransfer

/-!
# Deriving the splitting property from the sign inequality

We prove the final step of `notes/forcing/eight-models/transfer.md`
(lines 269–278): if an assignment of signs `Z : ℕ → Bool` satisfies the
degree-1 sign inequality (no sequence of single-variable terms `± x_{e(n)}`
is bounded above by `-ε < 0` on a tail), then the set `{ n | Z n = true }`
splits every infinite subset of `ℕ`.

We also record the clean `Series ℕ` evaluation formulas for single-variable
linear terms `± x_k`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open CaptureSmall CaptureSmall.Walsh

/-- The degree-1 Walsh series evaluating to `c * sign (z k)`. -/
def linearTerm (k : ℕ) (c : ℝ) : Series ℕ :=
  fun s ↦ if s = {k} then c else 0

/-- `linearTerm k c` is centered and satisfies `PolyBound` with bounds `(1, |c|, |c|)`. -/
theorem linearTerm_polyBound (k : ℕ) (c : ℝ) :
    PolyBound (linearTerm k c) 1 |c| |c| ∧ linearTerm k c ∅ = 0 := by
  refine ⟨⟨⟨?_, ?_⟩, abs_nonneg c, ?_⟩, ?_⟩
  · intro s hs
    unfold linearTerm
    split_ifs with heq
    · subst heq; simp at hs
    · rfl
  · intro s
    classical
    calc ∑ a ∈ s, |linearTerm k c a|
        = ∑ a ∈ s, if a = {k} then |c| else 0 :=
            Finset.sum_congr rfl fun a _ ↦ by
              unfold linearTerm; split_ifs <;> simp
      _ ≤ |c| := by
            rw [Finset.sum_ite_eq']
            split_ifs <;> simp [abs_nonneg]
  · intro s _
    unfold linearTerm
    split_ifs <;> simp [abs_nonneg]
  · unfold linearTerm
    simp

/-- Evaluation of `linearTerm k c` at any sign assignment `z`. -/
theorem value_linearTerm (k : ℕ) (c : ℝ) (z : ℕ → Bool) :
    value (linearTerm k c) z = c * sign (z k) := by
  unfold value linearTerm
  rw [tsum_eq_single {k}]
  · simp [char]
  · intro s hs
    simp [hs]

/-- The degree-1 sign-nonnegativity property for a sign assignment `Z`:
for every sequence `e : ℕ → ℕ` and every `η ∈ {-1, 1}`, infinitely many
indices `n` satisfy `0 ≤ η * sign (Z (e n))` (i.e. `Z (e n)` equals both
`true` and `false` infinitely often whenever `e` is strictly increasing). -/
def SignBalanced (Z : ℕ → Bool) : Prop :=
  ∀ (F : ℕ → Series ℕ),
    (∀ n, PolyBound (F n) 1 1 1 ∧ F n ∅ = 0) →
    (∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n ≥ N, -(ε) < value (F n) Z)

/-- The splitting property for a Boolean subset `Z : ℕ → Bool` on `ℕ`:
for every infinite set `A` (enumerated by `e : ℕ → ℕ`), both `Z ∘ e = true`
and `Z ∘ e = false` occur infinitely often. -/
def SplitsInfinite (Z : ℕ → Bool) : Prop :=
  ∀ (e : ℕ → ℕ), StrictMono e →
    (∀ N : ℕ, ∃ n ≥ N, Z (e n) = true) ∧
    (∀ N : ℕ, ∃ n ≥ N, Z (e n) = false)

/-- Final step of `transfer.md` (lines 269–278): `SignBalanced Z` implies that
`{ n | Z n = true }` splits every infinite subset of `ℕ`. -/
theorem splitsInfinite_of_signBalanced {Z : ℕ → Bool} (hZ : SignBalanced Z) :
    SplitsInfinite Z := by
  intro e _
  constructor
  · intro N
    obtain ⟨n, hn, hgt⟩ := hZ (fun k ↦ linearTerm (e k) (-1))
      (fun k ↦ by simpa using linearTerm_polyBound (e k) (-1)) (1 / 2) (by norm_num) N
    rw [value_linearTerm] at hgt
    refine ⟨n, hn, ?_⟩
    cases h : Z (e n)
    · rw [h] at hgt; simp [sign] at hgt; linarith
    · rfl
  · intro N
    obtain ⟨n, hn, hgt⟩ := hZ (fun k ↦ linearTerm (e k) 1)
      (fun k ↦ by simpa using linearTerm_polyBound (e k) 1) (1 / 2) (by norm_num) N
    rw [value_linearTerm, one_mul] at hgt
    refine ⟨n, hn, ?_⟩
    cases h : Z (e n)
    · rfl
    · rw [h] at hgt; simp [sign] at hgt; linarith

/-- Equivalence between `SplitsInfinite Z` and the standard set-splitting statement:
for every infinite `A ⊆ ℕ`, both `A ∩ Z` and `A \ Z` are infinite. -/
theorem splits_set_of_splitsInfinite {Z : ℕ → Bool} (hZ : SplitsInfinite Z)
    {A : Set ℕ} (hA : A.Infinite) :
    (A ∩ { n | Z n = true }).Infinite ∧ (A \ { n | Z n = true }).Infinite := by
  let e : ℕ → ℕ := Nat.nth (· ∈ A)
  have he_mono : StrictMono e := Nat.nth_strictMono hA
  have he_mem : ∀ n, e n ∈ A := fun n ↦ Nat.nth_mem_of_infinite hA n
  obtain ⟨hT, hF⟩ := hZ e he_mono
  constructor
  · apply Set.infinite_of_forall_exists_gt
    intro k
    obtain ⟨n, hn, hzn⟩ := hT (k + 1)
    exact ⟨e n, ⟨he_mem n, hzn⟩,
      lt_of_lt_of_le (Nat.lt_succ_self k) (hn.trans (he_mono.id_le n))⟩
  · apply Set.infinite_of_forall_exists_gt
    intro k
    obtain ⟨n, hn, hzn⟩ := hF (k + 1)
    exact ⟨e n, ⟨he_mem n, by simp [hzn]⟩,
      lt_of_lt_of_le (Nat.lt_succ_self k) (hn.trans (he_mono.id_le n))⟩

end TopologyByExample.Forcing.CaptureSmallTransfer
