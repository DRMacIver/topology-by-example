/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Heights
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Choosing every pattern of ties

The entries of the chain are ℵ₁, the lower endpoints in ascending index
order, the upper endpoints in descending index order, and the continuum.
One bit for each gap selects equality or strict inequality. This file chooses
the cardinal parameters, independently of constructing systems with those
parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal Order

namespace TopologyByExample.Forcing.Thinning

variable {n : ℕ}

/-- Strictness choices in a chain of `n` pairs, read from left to right. -/
abbrev Pattern (n : ℕ) := Fin (2 * n + 1) → Bool

/-- The entry at position `k` in the chain. Position zero is ℵ₁ and the
continuum repeats from position `2 * n + 1` onwards. -/
def Targets.entry (p : Targets.{u} n) : ℕ → Cardinal.{u}
  | 0 => ℵ₁
  | k + 1 =>
    if h : k < n then p.b ⟨k, h⟩
    else if h' : k < 2 * n then p.d ⟨2 * n - (k + 1), by omega⟩
    else p.c

/-- A true bit requests strict inequality, a false bit equality. -/
def Targets.Matches (p : Targets.{u} n) (e : Pattern n) : Prop :=
  ∀ i, if e i then p.entry i.val < p.entry (i.val + 1)
       else p.entry i.val = p.entry (i.val + 1)

/-- A set of parameters exhibits just one strictness pattern. -/
theorem Targets.Matches.unique {p : Targets.{u} n} {e f : Pattern n}
    (he : p.Matches e) (hf : p.Matches f) : e = f := by
  funext i
  specialize he i
  specialize hf i
  cases h : e i <;> cases h' : f i <;>
    simp only [h, h', Bool.false_eq_true, ↓reduceIte] at he hf ⊢
  · exact (hf.ne he).elim
  · exact (he.ne hf).elim

namespace Pattern

/-- An increase can start above the ground continuum. This only matters
for the first strict gap when CH fails. -/
def value (e : Pattern n) : ℕ → Cardinal.{u}
  | 0 => ℵ₁
  | k + 1 =>
    if h : k < 2 * n + 1 then
      if e ⟨k, h⟩ then succ (max (value e k) 𝔠) else value e k
    else value e k

/-- Steps never decrease the cardinal. -/
theorem monotone (e : Pattern n) : Monotone (value.{u} e) := by
  apply monotone_nat_of_le_succ
  intro k
  rw [value]
  split
  · split
    · exact (le_max_left _ _).trans (le_succ _)
    · exact le_rfl
  · exact le_rfl

theorem uncountable (e : Pattern n) (k : ℕ) : ℵ₀ < value.{u} e k :=
  (show ℵ₀ < value.{u} e 0 by rw [value, ← succ_aleph0]; exact lt_succ _).trans_le
    (monotone e (Nat.zero_le k))

/-- Every entry is a regular cardinal. -/
theorem regular (e : Pattern n) (k : ℕ) : (value.{u} e k).IsRegular := by
  induction k with
  | zero => exact isRegular_aleph_one
  | succ k ih =>
    rw [value]
    split
    · split
      · exact isRegular_succ (aleph0_le_continuum.trans (le_max_right _ _))
      · exact ih
    · exact ih

private theorem saturated (e : Pattern n) (k : ℕ) :
    (max (value.{u} e k) 𝔠) ^ ℵ₀ ≤ max (value e k) 𝔠 := by
  induction k with
  | zero =>
    rw [value, max_eq_right aleph_one_le_continuum, ← two_power_aleph0,
      ← Cardinal.power_mul, mul_eq_self le_rfl]
  | succ k ih =>
    rw [value]
    split
    · split
      · have he := aleph0_le_continuum.trans (le_max_right (value.{u} e k) 𝔠)
        rw [max_eq_left ((le_max_right _ _).trans (le_succ _))]
        exact succ_power_bound he he ih
      · exact ih
    · exact ih

/-- Only the all-ties input can require a hypothesis on the ground. -/
def Admissible (e : Pattern n) : Prop := (∃ i, e i = true) ∨ (𝔠 : Cardinal.{u}) = ℵ₁

theorem power (e : Pattern n) (ha : Admissible.{u} e) :
    value e (2 * n + 1) ^ ℵ₀ = value.{u} e (2 * n + 1) := by
  have hu : 𝔠 ≤ value.{u} e (2 * n + 1) := by
    rcases ha with ⟨i, hi⟩ | h
    · refine le_trans ?_ (monotone e (show i.val + 1 ≤ 2 * n + 1 from i.isLt))
      rw [value, dite_eq_left i.isLt, ite_eq_left hi]
      exact (le_max_right _ _).trans (le_succ _)
    · rw [h]
      exact monotone e (Nat.zero_le _)
  have h := saturated.{u} e (2 * n + 1)
  rw [max_eq_left hu] at h
  exact h.antisymm (self_le_power _ one_lt_aleph0.le)

/-- A vector of parameters for the requested pattern, skipping above the
ground continuum at the first strict increase. -/
def targets (e : Pattern n) (ha : Admissible.{u} e) : Targets.{u} n where
  b i := value e (i.val + 1)
  d i := value e (2 * n - i.val)
  c := value e (2 * n + 1)
  uncountable _ := uncountable e _
  le i := monotone e (by omega)
  le_c i := monotone e (by omega)
  b_mono _ _ hij := monotone e (Nat.succ_le_succ hij)
  d_anti _ _ hij := monotone e (Nat.sub_le_sub_left hij _)
  b_regular _ := regular e _
  d_regular _ := regular e _
  c_power := power e ha
  c_uncountable := uncountable e _

/-- Reading the parameters recovers the original chain. -/
theorem entry_targets (e : Pattern n) (ha : Admissible.{u} e) (k : ℕ) (hk : k ≤ 2 * n + 1) :
    (targets e ha).entry k = value e k := by
  cases k with
  | zero => rfl
  | succ k =>
    rw [Targets.entry]
    split
    · rfl
    · split
      · change value e (2 * n - (2 * n - (k + 1))) = _
        rw [show 2 * n - (2 * n - (k + 1)) = k + 1 by omega]
      · change value e (2 * n + 1) = _
        rw [show 2 * n + 1 = k + 1 by omega]

/-- Every gap has precisely the requested sign. -/
theorem matches_targets (e : Pattern n) (ha : Admissible.{u} e) : (targets e ha).Matches e := by
  intro i
  rw [entry_targets _ _ _ i.isLt.le, entry_targets _ _ _ i.isLt, value,
    dite_eq_left i.isLt]
  split
  · exact (le_max_left _ _).trans_lt (lt_succ _)
  · rfl

/-- The input conditions exactly classify which tuples can be selected
over the given ground. -/
theorem admissible_iff (e : Pattern n) :
    Admissible.{u} e ↔ ∃ p : Targets.{u} n, p.Matches e := by
  refine ⟨fun h => ⟨_, matches_targets e h⟩, ?_⟩
  rintro ⟨p, hp⟩
  by_cases h : ∃ i, e i = true
  · exact Or.inl h
  have h₀ (k : ℕ) (hk : k ≤ 2 * n + 1) : p.entry k = ℵ₁ := by
    induction k with
    | zero => rfl
    | succ k ih =>
      have hm := hp ⟨k, hk⟩
      rw [ite_eq_right (fun ht => h ⟨_, ht⟩)] at hm
      exact hm.symm.trans (ih (by omega))
  have hc : p.c = ℵ₁ := by
    have hh := h₀ (2 * n + 1) le_rfl
    simpa [Targets.entry, show ¬ 2 * n < n by omega] using hh
  have htwo : 2 ≤ p.c := (show 2 < ℵ₀ from ofNat_lt_aleph0).le.trans p.c_uncountable.le
  exact Or.inr (le_antisymm ((power_le_power_right htwo).trans (p.c_power.trans hc).le)
    aleph_one_le_continuum)

/-- There are 512 input patterns for four pairs of characteristics. -/
theorem card_four : Fintype.card (Pattern 4) = 512 := by
  unfold Pattern
  rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]
  rfl

end Pattern

end TopologyByExample.Forcing.Thinning
