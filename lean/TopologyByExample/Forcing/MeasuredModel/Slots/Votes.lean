/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Arithmetic.Specialize
public import TopologyByExample.Forcing.MeasuredModel.Slots.Digits
public import TopologyByExample.Forcing.MeasuredModel.Slots.Prefixes

/-!
# Satisfying the finitely many current requirements

The input to the recursion includes arbitrary reals. Even a malformed code may claim a
digit, but each slot honours only its first claimant. For a fixed earlier stage this
tie-breaking eventually makes no difference, since different reals choose different slots.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MeasuredModel.Slots

open RandomGuess TransitiveModel CreatureQSet MeasuredQSet PartitionTight Filter

/-- A well-defined digit in the first row. -/
def Reports (Z : Set ℕ) (q r : ℕ) : Prop :=
  r < radix q ∧ ∀ s : ℕ, Nat.pair q s ∈ row Z 0 ↔ s = r

/-- The current real has priority, followed by the reals recorded in the inputs. -/
def entry (G Z : Set ℕ) (j : ℕ) : Set ℕ :=
  if j = 0 then Z else row (row G (j - 1)) 3

/-- The entry with index `j` at place `q` requires digit `r` in slot `i`. -/
def Vote (G Z : Set ℕ) (p : ℕ × ℕ × ℕ × ℕ) : Prop :=
  slot (entry G Z p.1) p.2.1 = p.2.2.1 ∧ Reports (entry G Z p.1) p.2.1 p.2.2.2

/-- Agreement with all earlier votes in this slot. -/
def First (G Z : Set ℕ) (q i r : ℕ) : Prop :=
  ∃ j ≤ q, Vote G Z (j, q, i, r) ∧ ∀ k ≤ j, ∀ s, Vote G Z (k, q, i, s) → s = r

/-- A word with the requested digits and one further digit identifying the current real. -/
def Fits (G Z : Set ℕ) (p : ℕ × ℕ) : Prop :=
  (∀ i, slot Z p.1 = i → digit p.1 p.2 (p.1 + 1) = i % radix p.1) ∧
    ∀ i ≤ p.1, ∀ r, First G Z p.1 i r → digit p.1 p.2 i = r

variable {V : Set ZFSet.{u}} [TransitiveModel V] {G Z : Set ℕ} {q i j r s v : ℕ}

theorem Reports.unique (h : Reports Z q r) (h' : Reports Z q s) : r = s :=
  (h'.2 r).mp ((h.2 r).mpr rfl)

theorem First.unique (h : First G Z q i r) (h' : First G Z q i s) : r = s := by
  obtain ⟨j, -, hj, he⟩ := h
  obtain ⟨k, -, hk, he'⟩ := h'
  rcases le_total j k with h | h
  · exact he' j h r hj
  · exact (he k h s hk).symm

/-- The current vote always wins. -/
theorem Fits.own (h : Fits G Z (q, v)) (hr : Reports Z q r) :
    digit q v (slot Z q) = r := by
  refine h.2 _ (slot_le _ _) _ ⟨0, Nat.zero_le _, by simpa [Vote, entry], ?_⟩
  rintro k hk s hs
  obtain rfl := Nat.eq_zero_of_le_zero hk
  exact Reports.unique (by simpa [entry] using hs.2) hr

/-- A record eventually wins every vote it makes. -/
theorem eventually_first (G Z : Set ℕ) (j : ℕ) :
    ∀ᶠ q in atTop, ∀ r, Reports (entry G Z j) q r → First G Z q (slot (entry G Z j) q) r := by
  have he (k : ℕ) : ∀ᶠ q in atTop,
      slot (entry G Z k) q = slot (entry G Z j) q → entry G Z k = entry G Z j := by
    by_cases h : entry G Z k = entry G Z j
    · exact .of_forall fun _ _ ↦ h
    exact (eventually_ne h).mono fun _ hh h' ↦ (hh h').elim
  filter_upwards [eventually_ge_atTop j, (Set.finite_Iic j).eventually_all.mpr fun k _ ↦ he k]
    with q hq h r hr
  refine ⟨j, hq, ⟨rfl, hr⟩, fun k hk s hs ↦ ?_⟩
  exact Reports.unique (h k hk hs.1 ▸ hs.2) hr

/-- A simultaneous vote still leaves many words. -/
theorem many_fitting (G Z : Set ℕ) (q : ℕ) :
    ↑((q + 1) * Num.s q + 1 : ℕ) ≤ {v | v < Num.P q ∧ Fits G Z (q, v)}.encard := by
  classical
  have h (i : ℕ) : ∃ d < radix q, (i = q + 1 → d = slot Z q % radix q) ∧
      (i ≤ q → ∀ r, First G Z q i r → d = r) := by
    by_cases hi : i ≤ q
    · by_cases hr : ∃ r, First G Z q i r
      · obtain ⟨r, hr⟩ := hr
        obtain ⟨_, _, h₀, _⟩ := id hr
        exact ⟨r, h₀.2.1, by omega, fun _ _ h' ↦ hr.unique h'⟩
      · exact ⟨0, radix_pos q, by omega, fun _ r h' ↦ (hr ⟨r, h'⟩).elim⟩
    · exact ⟨_, Nat.mod_lt _ (radix_pos q), fun _ ↦ rfl, fun h ↦ (hi h).elim⟩
  choose d hd hx hv using h
  refine (many_values q d hd).trans (Set.encard_le_encard ?_)
  rintro v ⟨hp, he⟩
  exact ⟨hp, fun i hi ↦ (he _ (Nat.lt_succ_self _)).trans ((hx _ rfl).trans
    (congrArg (· % radix q) hi)), fun i hi r hr ↦ (he i (by omega)).trans (hv _ hi _ hr)⟩

private theorem mem_entry {n : ℕ} :
    n ∈ entry G Z j ↔ (j = 0 ∧ n ∈ Z) ∨ (¬ j = 0 ∧ n ∈ row (row G (j - 1)) 3) := by
  by_cases h : j = 0 <;> simp [entry, h]

/-- The same arithmetic definition works during the choice of the word and in the test of
the resulting stage record. -/
theorem uar_fits {Y : Set ℕ → Set ℕ} (hY : UAr V fun _ U n ↦ n ∈ Y U) :
    UAr V fun G U ↦ Fits G (Y U) := by
  have hp := Primrec₂.natPair
  have h : UAr V fun G U ↦ Vote G (Y U) := by
    change UAr V fun G U p ↦ Vote G (Y U) p
    simp only [Vote, slot_eq, Pre, Reports, row, Set.mem_ofPred_eq, mem_entry]
    uarith [hp, hY, primrec_radix]
  change UAr V fun G U p ↦ Fits G (Y U) p
  simp only [Fits, First, slot_eq, Pre, digit]
  uarith [h, hY, primrec_radix, Primrec.nat_div, Primrec.nat_mod, Num.primrec_pow]

end TopologyByExample.Forcing.MeasuredModel.Slots
