/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.CantorPrefix

/-!
# Skipping a specified number of tags in a prefix replacement

For each n, apply the prefix replacement to bit zero and the bits
strictly after n, leaving the n intervening bits unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

namespace CantorPrefix

/-- Move the second bit of the sequence out of the way. -/
def skip : Pair ≃ₜ Bool × Pair where
  toFun p := (p.2 0, p.1, pop p.2)
  invFun q := (q.2.1, push q.1 q.2.2)
  left_inv _ := Prod.ext rfl (push_pop rfl)
  right_inv _ := rfl
  continuous_toFun := ((continuous_apply 0).comp continuous_snd).prodMk
    (continuous_fst.prodMk (continuous_pop.comp continuous_snd))
  continuous_invFun := (continuous_fst.comp continuous_snd).prodMk
    (continuous_push continuous_fst (continuous_snd.comp continuous_snd))

/-- Iterate the operation of skipping the second bit. -/
def delayed : ℕ → Pair ≃ₜ Pair
  | 0 => prefixChange
  | n + 1 => skip.trans (((Homeomorph.refl Bool).prodCongr (delayed n)).trans skip.symm)

theorem delayed_succ (n : ℕ) (x : Pair) :
    delayed (n + 1) x = ((delayed n (x.1, pop x.2)).1,
      push (x.2 0) (delayed n (x.1, pop x.2)).2) := rfl

theorem delayed_preserves (n : ℕ) (x : Pair) (i : ℕ) (hi : i < n) :
    (delayed n x).2 i = x.2 i := by
  induction n generalizing x i with
  | zero => omega
  | succ n ih =>
    cases i with
    | zero => rfl
    | succ i => exact ih (x.1, pop x.2) i (by omega)

theorem delayed_true (n : ℕ) (x : Pair) (hx : x.1 = true) :
    (delayed n x).1 = true := by
  induction n generalizing x with
  | zero =>
    change (forward x).1 = true
    simp [forward, hx]
  | succ n ih => exact ih (x.1, pop x.2) hx

/-- The zero sequence. -/
abbrev emptyBits : Bits := fun _ ↦ false

theorem delayed_empty (n : ℕ) : delayed n (false, emptyBits) = (false, emptyBits) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [delayed_succ]
    change ((delayed n (false, emptyBits)).1,
      push false (delayed n (false, emptyBits)).2) = _
    rw [ih]
    exact Prod.ext rfl (push_pop (t := emptyBits) rfl)

theorem delayed_preimage (n : ℕ) : ((delayed n).symm (true, emptyBits)).1 = false := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih

/-- Compress the clopen first-bit cylinder while fixing the next n bits. -/
def compress (n : ℕ) := splitBits.trans ((delayed n).trans splitBits.symm)

theorem compress_empty (n : ℕ) : compress n emptyBits = emptyBits := by
  change push (delayed n (false, emptyBits)).1 (delayed n (false, emptyBits)).2 = _
  rw [delayed_empty]
  exact push_pop (t := emptyBits) rfl

theorem compress_true (n : ℕ) (x : Bits) (hx : x 0 = true) : compress n x 0 = true :=
  delayed_true n (splitBits x) hx

theorem compress_preserves (n : ℕ) (x : Bits) (i : ℕ) (hi : i < n) :
    compress n x (i + 1) = x (i + 1) :=
  delayed_preserves n (splitBits x) i hi

theorem compress_preimage (n : ℕ) :
    (compress n).symm (push true emptyBits) 0 = false :=
  delayed_preimage n

end CantorPrefix

end TopologyByExample.Independence
