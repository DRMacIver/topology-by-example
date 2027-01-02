/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Readings.Avoid
public import TopologyByExample.Theorems.Transversal.Readings.Mask
import TopologyByExample.Forcing.Arithmetic.Choice

/-!
# Sampling a labelled array

For each finite request, infinitely many steps are reserved for
witnessing a violation of the probability bound if one is available.
Arbitrary old lower bounds on the column and height are allowed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter MeasureTheory
open scoped ENNReal

namespace TopologyByExample.Alpha.Transversal.Readings

open Forcing PartitionTight FairBits OldReals

open Encodable

variable {D : Set (Set ℕ)} {U : Label → Set Stream} {f g : ℕ → ℕ}

/-- A single graph detects all nonvanishing masked rows. -/
def Monitors (T : Test D) (U : Label → Set Stream) : Prop :=
  ∀ a : Request, (∀ᶠ i in atTop, ¬heavy U a (T.t i)) →
    ∀ᶠ n in atTop, ∀ᶠ m in atTop, ¬heavy U a (n, m)

private def meets (f g : ℕ → ℕ) (i : ℕ) (b p : ℕ × ℕ) :=
  b.1 < p.1 ∧ f i ≤ p.1 ∧ g (Nat.pair i p.1) ≤ p.2

private def wanted (U : Label → Set Stream) (i : ℕ) (p : ℕ × ℕ) :=
  ∃ a, encode a = i.unpair.1 ∧ heavy U a p

private def rule (U : Label → Set Stream) (f g : ℕ → ℕ) (i : ℕ) (b p : ℕ × ℕ) :=
  meets f g i b p ∧ ((∃ q, meets f g i b q ∧ wanted U i q) → wanted U i p)

private theorem ar_rule (hD : ArithClosed D) (hu : Coded D U)
    (hf : Ar D (Graph f)) (hg : Ar D (Graph g)) :
    Ar D fun p : ℕ × (ℕ × ℕ) × ℕ × ℕ ↦ rule U f g p.1 p.2.1 p.2.2 := by
  have hm : Ar D fun p : ℕ × (ℕ × ℕ) × ℕ × ℕ ↦ meets f g p.1 p.2.1 p.2.2 := by
    have he (i : ℕ) (b p : ℕ × ℕ) : meets f g i b p ↔
        ∃ l k, Graph f (i, l) ∧ Graph g (Nat.pair i p.1, k) ∧
          b.1 < p.1 ∧ l ≤ p.1 ∧ k ≤ p.2 := by simp [meets, Graph]
    simp only [he]
    arith hD [hf, hg, Primrec₂.natPair]
  obtain ⟨Q, hQ, he⟩ : ∃ Q : Request × ℕ × ℕ → Prop, Ar D Q ∧
      ∀ a p, heavy U a p ↔ Q (a, p) := ⟨_, ar_heavy hD hu, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨R, hR, he'⟩ : ∃ R : ℕ × (ℕ × ℕ) × ℕ × ℕ → Prop, Ar D R ∧
      ∀ i b p, meets f g i b p ↔ R (i, b, p) := ⟨_, hm, fun _ _ _ ↦ Iff.rfl⟩
  simp only [rule, wanted, he, he']
  arith hD [hQ, hR, Primrec.unpair]

private theorem exists_step (U : Label → Set Stream) (f g : ℕ → ℕ)
    (i : ℕ) (b : ℕ × ℕ) : ∃ p, rule U f g i b p := by
  by_cases h : ∃ q, meets f g i b q ∧ wanted U i q
  · obtain ⟨p, hp, hw⟩ := h
    exact ⟨p, hp, fun _ ↦ hw⟩
  let n := max (b.1 + 1) (f i)
  exact ⟨(n, g (Nat.pair i n)), ⟨Nat.succ_le_iff.mp (le_max_left _ _),
    le_max_right _ _, le_rfl⟩,
    fun he ↦ (h he).elim⟩

/-- Build a single old graph, respecting all lower bounds. -/
theorem monitor (hD : ArithClosed D) (hu : Coded D U)
    (hf : Ar D (Graph f)) (hg : Ar D (Graph g)) :
    ∃ T : Test D, Monitors T U ∧
      ∀ i, f i ≤ (T.t i).1 ∧ g (Nat.pair i (T.t i).1) ≤ (T.t i).2 := by
  obtain ⟨F, -, hF, ha⟩ := RandomGuess.exists_rec hD (R := rule U f g)
    (ar_rule hD hu hf hg) (exists_step U f g) (0, 0)
  let T : Test D := ⟨fun i ↦ F (i + 1), strictMono_nat_of_lt_succ fun i ↦ (hF (i + 1)).1.1,
    ha.comp hD (f := fun p : ℕ × ℕ × ℕ ↦ (p.1 + 1, p.2)) (by arith hD)⟩
  refine ⟨T, ?_, fun i ↦ (hF i).1.2⟩
  intro a h
  obtain ⟨N, hn⟩ := eventually_atTop.mp h
  let i := Nat.pair (encode a) N
  have hw : ¬wanted U i (F (i + 1)) := by
    rintro ⟨a', ha', hh⟩
    have eq : a' = a := encode_injective (by simpa [i] using ha')
    subst a'
    exact hn i (Nat.right_le_pair _ _) hh
  filter_upwards [eventually_ge_atTop (max ((F i).1 + 1) (f i))] with n h₁
  filter_upwards [eventually_ge_atTop (g (Nat.pair i n))] with m h₂
  intro hh
  exact hw ((hF i).2 ⟨(n, m), ⟨Nat.succ_le_iff.mp ((le_max_left _ _).trans h₁),
    (le_max_right _ _).trans h₁, h₂⟩, a, by simp [i], hh⟩)

end TopologyByExample.Alpha.Transversal.Readings
