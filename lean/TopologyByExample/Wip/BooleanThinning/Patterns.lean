/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanThinning.Heights
public import Mathlib.Data.Fintype.BigOperators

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

/-- The choice with no skipped successor cardinals. -/
def value (e : Pattern n) : ℕ → Cardinal.{u}
  | 0 => ℵ₁
  | k + 1 =>
    if h : k < 2 * n + 1 then
      if e ⟨k, h⟩ then succ (value e k) else value e k
    else value e k

/-- Steps never decrease the cardinal. -/
theorem monotone (e : Pattern n) : Monotone (value.{u} e) := by
  apply monotone_nat_of_le_succ
  intro k
  rw [value]
  split
  · split
    · exact le_succ _
    · exact le_rfl
  · exact le_rfl

private theorem isSucc (e : Pattern n) (k : ℕ) :
    ∃ κ : Cardinal.{u}, ℵ₀ ≤ κ ∧ value e k = succ κ := by
  induction k with
  | zero => exact ⟨ℵ₀, le_rfl, succ_aleph0.symm⟩
  | succ k ih =>
    rw [value]
    split
    · split
      · obtain ⟨κ, h, heq⟩ := ih
        exact ⟨_, h.trans ((le_succ _).trans heq.ge), rfl⟩
      · exact ih
    · exact ih

/-- The chain starts at the first uncountable cardinal. -/
theorem uncountable (e : Pattern n) (k : ℕ) : ℵ₀ < value.{u} e k := by
  obtain ⟨κ, h, heq⟩ := isSucc e k
  exact h.trans_lt ((lt_succ κ).trans_eq heq.symm)

/-- Every entry is a regular cardinal. -/
theorem regular (e : Pattern n) (k : ℕ) : (value.{u} e k).IsRegular := by
  obtain ⟨_, h, heq⟩ := isSucc e k
  rw [heq]
  exact isRegular_succ h

/-- Under GCH each entry satisfies the continuum equation. -/
theorem power (e : Pattern n) (k : ℕ) (gch : GCH.{u}) :
    value e k ^ ℵ₀ = value.{u} e k := by
  obtain ⟨κ, h, heq⟩ := isSucc e k
  rw [heq]
  exact ((le_powerlt _ (h.trans_lt (lt_succ κ))).trans (gch.succ_power h)).antisymm
    (self_le_power _ one_lt_aleph0.le)

/-- A vector of parameters for the requested pattern, using the successor
cardinal at each strict increase. -/
def targets (e : Pattern n) (gch : GCH.{u}) : Targets.{u} n where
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
  c_power := power e _ gch
  c_uncountable := uncountable e _

/-- Reading the parameters recovers the original chain. -/
theorem entry_targets (e : Pattern n) (gch : GCH.{u}) (k : ℕ) (hk : k ≤ 2 * n + 1) :
    (targets e gch).entry k = value e k := by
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
theorem matches_targets (e : Pattern n) (gch : GCH.{u}) : (targets e gch).Matches e := by
  intro i
  rw [entry_targets _ _ _ i.isLt.le, entry_targets _ _ _ i.isLt, value,
    dite_eq_left i.isLt]
  split
  · exact lt_succ _
  · rfl

/-- The assignment of parameters to patterns is injective, allowing all
`2 ^ (2 * n + 1)` cases to be distinguished. -/
def embedding (gch : GCH.{u}) : Pattern n ↪ Targets.{u} n where
  toFun e := targets e gch
  inj' := by
    intro e f h
    change targets e gch = targets f gch at h
    have he := matches_targets e gch
    rw [h] at he
    exact he.unique (matches_targets f gch)

/-- There are 512 input patterns for four pairs of characteristics. -/
theorem card_four : Fintype.card (Pattern 4) = 512 := by
  unfold Pattern
  rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]
  rfl

end Pattern

end TopologyByExample.Forcing.Thinning
