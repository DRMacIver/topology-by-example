/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Arithmetic.Choice
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.Finite

/-!
# Arithmetically selecting a convergent sequence of terms

Suppose a sequence has finite range at each coordinate. A finite initial segment of one
term is recurrent if infinitely many eligible terms agree with it. At each step we choose
a recurrent extension, breaking ties by the first index realizing the extension. Both
conditions are arithmetical uniformly in the length of the initial segment. This gives an
arithmetically defined sequence of eligible indices whose values at coordinate `q` agree
from term `q + 1` on.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.MeasuredQSet

open PartitionTight RandomGuess Filter

variable {𝒩 : Set (Set ℕ)} {P : ℕ → ℕ → Prop} {H : ℕ → ℕ → ℕ → Set ℕ}

private def Agree (H : ℕ → ℕ → ℕ → Set ℕ) (i n j k : ℕ) : Prop :=
  ∀ q < n, H i j q = H i k q

private def Recurrent (P : ℕ → ℕ → Prop) (H : ℕ → ℕ → ℕ → Set ℕ) (i n j : ℕ) : Prop :=
  ∀ b, ∃ k ≥ b, P i k ∧ Agree H i n j k

private def Selected (P : ℕ → ℕ → Prop) (H : ℕ → ℕ → ℕ → Set ℕ) (i n l : ℕ) : Prop :=
  ∀ q < n, ∃ j, Agree H i (q + 1) l j ∧ Recurrent P H i (q + 1) j ∧
    ∀ k, Agree H i q l k → Recurrent P H i (q + 1) k → j ≤ k

private theorem agree_selected {i n m j k q : ℕ} (hj : Selected P H i n j)
    (hk : Selected P H i m k) (hn : q ≤ n) (hm : q ≤ m) : Agree H i q j k := by
  induction q with
  | zero => exact fun _ h ↦ (Nat.not_lt_zero _ h).elim
  | succ q ih =>
    have hp := ih (by omega) (by omega)
    obtain ⟨a, ha, ha', ha''⟩ := hj q hn
    obtain ⟨b, hb, hb', hb''⟩ := hk q hm
    have hab := ha'' b (fun r hr ↦ (hp r hr).trans (hb r (by omega))) hb'
    have hba := hb'' a (fun r hr ↦ (hp r hr).symm.trans (ha r (by omega))) ha'
    obtain rfl := le_antisymm hab hba
    exact fun r hr ↦ (ha r hr).trans (hb r hr).symm

private theorem often_selected {i : ℕ} (hP : ∀ b, ∃ l ≥ b, P i l)
    (hf : ∀ q, (Set.range (fun l ↦ H i l q)).Finite) (n : ℕ) :
    ∃ᶠ l in atTop, P i l ∧ Selected P H i n l := by
  classical
  induction n with
  | zero =>
    refine frequently_atTop.mpr fun b ↦ ?_
    obtain ⟨l, hl, hl'⟩ := hP b
    exact ⟨l, hl, hl', fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  | succ n ih =>
    have h : ∃ᶠ l in atTop, ∃ s ∈ Set.range (fun l ↦ H i l n),
        (P i l ∧ Selected P H i n l) ∧ H i l n = s :=
      ih.mono fun l hl ↦ ⟨_, ⟨l, rfl⟩, hl, rfl⟩
    obtain ⟨s, -, hs⟩ := (hf n).frequently_exists.mp h
    obtain ⟨a, ⟨-, ha⟩, hsa⟩ := hs.exists
    have hr : ∃ j, Agree H i n a j ∧ Recurrent P H i (n + 1) j := by
      refine ⟨a, fun _ _ ↦ rfl, frequently_atTop.mp (hs.mono ?_)⟩
      rintro k ⟨⟨hp, hk⟩, hsk⟩
      refine ⟨hp, fun q hq ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hq with hq | rfl
      · exact agree_selected ha hk le_rfl le_rfl q hq
      · exact hsa.trans hsk.symm
    obtain ⟨ha', hj⟩ := Nat.find_spec hr
    refine frequently_atTop.mpr fun b ↦ ?_
    obtain ⟨l, hl, hp, hl'⟩ := hj b
    have he : Agree H i n a l := fun q hq ↦ (ha' q hq).trans (hl' q (by omega))
    refine ⟨l, hl, hp, fun q hq ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hq with hq | rfl
    · obtain ⟨j, h1, h2, h3⟩ := ha q hq
      exact ⟨j, fun r hr ↦ (he r (by omega)).symm.trans (h1 r hr), h2,
        fun k hk ↦ h3 k (fun r hr ↦ (he r (by omega)).trans (hk r hr))⟩
    · exact ⟨_, fun r hr ↦ (hl' r hr).symm, hj, fun k hk hkr ↦ Nat.find_min' hr
        ⟨fun r h ↦ (he r h).trans (hk r h), hkr⟩⟩

private theorem ar_selected (ha : ArithClosed 𝒩)
    (hP : Ar 𝒩 fun p : ℕ × ℕ ↦ P p.1 p.2)
    (hH : Ar 𝒩 fun p : ℕ × ℕ × ℕ × ℕ ↦ p.2.2.2 ∈ H p.1 p.2.1 p.2.2.1) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ Selected P H p.1 p.2.1 p.2.2 := by
  obtain ⟨A, hA, eA⟩ : ∃ A, Ar 𝒩 A ∧ ∀ i l, P i l ↔ A (i,l) :=
    ⟨_, hP, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB, eB⟩ : ∃ B, Ar 𝒩 B ∧ ∀ i l q v, v ∈ H i l q ↔ B (i,l,q,v) :=
    ⟨_, hH, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, eC⟩ : ∃ C, Ar 𝒩 C ∧ ∀ i n j k, Agree H i n j k ↔ C (i,n,j,k) := by
    refine ⟨fun p ↦ Agree H p.1 p.2.1 p.2.2.1 p.2.2.2, ?_, fun _ _ _ _ ↦ Iff.rfl⟩
    simp only [Agree, Set.ext_iff, eB, iff_iff_implies_and_implies]
    arith ha [hB]
  obtain ⟨D, hD, eD⟩ : ∃ D, Ar 𝒩 D ∧ ∀ i n j, Recurrent P H i n j ↔ D (i,n,j) := by
    refine ⟨fun p ↦ Recurrent P H p.1 p.2.1 p.2.2, ?_, fun _ _ _ ↦ Iff.rfl⟩
    simp only [Recurrent, eA, eC]
    arith ha [hA, hC]
  simp only [Selected, eC, eD]
  arith ha [hC, hD]

/-- In each row with infinitely many eligible terms, choose eligible indices tending to
infinity whose values at coordinate `q` agree from term `q + 1` on. -/
theorem exists_stable (ha : ArithClosed 𝒩)
    (hP : Ar 𝒩 fun p : ℕ × ℕ ↦ P p.1 p.2)
    (hH : Ar 𝒩 fun p : ℕ × ℕ × ℕ × ℕ ↦ p.2.2.2 ∈ H p.1 p.2.1 p.2.2.1)
    (hf : ∀ i q, (Set.range (fun l ↦ H i l q)).Finite) :
    ∃ g : ℕ × ℕ → ℕ, (Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ g p.1 = p.2) ∧
      ∀ i, (∀ b, ∃ l ≥ b, P i l) → (∀ n, n ≤ g (i,n) ∧ P i (g (i,n))) ∧
        ∀ q, ∀ n > q, H i (g (i,n)) q = H i (g (i,q+1)) q := by
  let R (p : ℕ × ℕ) (l : ℕ) := (∀ b, ∃ k ≥ b, P p.1 k) →
    p.2 ≤ l ∧ P p.1 l ∧ Selected P H p.1 p.2 l
  have hR : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ R p.1 p.2 := by
    obtain ⟨A, hA, eA⟩ : ∃ A, Ar 𝒩 A ∧ ∀ i l, P i l ↔ A (i,l) :=
      ⟨_, hP, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨B, hB, eB⟩ : ∃ B, Ar 𝒩 B ∧ ∀ i n l, Selected P H i n l ↔ B (i,n,l) :=
      ⟨_, ar_selected ha hP hH, fun _ _ _ ↦ Iff.rfl⟩
    simp only [R, eA, eB]
    arith ha [hA, hB]
  obtain ⟨g, hg, hg'⟩ := exists_fun ha (R := R) hR fun p ↦ by
    by_cases h : ∀ b, ∃ k ≥ b, P p.1 k
    · obtain ⟨l, hl⟩ := frequently_atTop.mp (often_selected h (hf p.1) p.2) p.2
      exact ⟨l, fun _ ↦ hl⟩
    exact ⟨0, fun h' ↦ (h h').elim⟩
  refine ⟨g, hg, fun i hi ↦ ⟨fun n ↦ ⟨(hg' (i,n) hi).1, (hg' (i,n) hi).2.1⟩,
    fun q n hn ↦ ?_⟩⟩
  exact agree_selected (hg' (i,n) hi).2.2 (hg' (i,q+1) hi).2.2 hn le_rfl q (by omega)

end TopologyByExample.Forcing.MeasuredQSet
