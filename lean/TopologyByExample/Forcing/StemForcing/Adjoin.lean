/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.Density
import TopologyByExample.Forcing.StringMeasure.Guesses
import Mathlib.Analysis.SpecificLimits.Basic
import TopologyByExample.Forcing.Arithmetic.Choice

/-!
# Adjoining a random point to an arithmetically closed family

Let `𝒱` be a family of sets of natural numbers which is closed under arithmetical definitions. A
relation between numbers and points of the Cantor space is approximable if each of its sections is
given, for each `k`, by finitely many terms of the point, up to an open set of measure at most
`2⁻ᵏ`, where all these data are arithmetical in members of `𝒱`. The sections of the approximable
relations at a point `a` form a family `adjoin 𝒱 a`. It contains `𝒱` and the point, and it is closed
under arithmetical definitions.

So everything which is defined arithmetically from `a` and members of `𝒱` is given by continuous
functions in `𝒱`, up to small sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.RandomKept

open PartitionTight RandomGuess Encodable
open scoped ENNReal

/-- Approximations of a relation between numbers and points. For points without an initial segment
in `E n k` the relation holds at `n` if and only if the initial segment of length `h n k`
satisfies `C n k`. -/
structure Approx (𝒱 : Set (Set ℕ)) (R : ℕ → (ℕ → Bool) → Prop) where
  /-- The lengths. -/
  h : ℕ → ℕ → ℕ
  /-- The approximations. -/
  C : ℕ → ℕ → Str → Prop
  /-- The exceptional sets. -/
  E : ℕ → ℕ → Set Str
  ar_h : Ar 𝒱 fun p : (ℕ × ℕ) × ℕ ↦ h p.1.1 p.1.2 = p.2
  ar_C : Ar 𝒱 fun p : (ℕ × ℕ) × Str ↦ C p.1.1 p.1.2 p.2
  ar_E : Ar 𝒱 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ E p.1.1 p.1.2
  weight_le : ∀ n k, weight (E n k) ≤ 2⁻¹ ^ k
  agree : ∀ n k y, (∀ l, seg y l ∉ E n k) → (R n y ↔ C n k (seg y (h n k)))

/-- The family of the sections of approximable relations at the point. -/
def adjoin (𝒱 : Set (Set ℕ)) (a : ℕ → Bool) : Set (Set ℕ) :=
  {S | ∃ R, Nonempty (Approx 𝒱 R) ∧ ∀ n, n ∈ S ↔ R n a}

variable {𝒱 : Set (Set ℕ)} {R R' : ℕ → (ℕ → Bool) → Prop} {a : ℕ → Bool} {T : Set Str}

/-- The minimal members of a set of strings. -/
def least (T : Set Str) : Set Str := {s | s ∈ T ∧ ∀ t : Str, t <+: s → t ∈ T → t = s}

/-- The minimal members have weight at most one. -/
theorem weight_least_le (T : Set Str) : weight (least T) ≤ 1 := by
  have := weight_antichain_le (d := fun _ ↦ 1) (u := []) (q := 1) (T := least T)
    ⟨by simp, by simp, by norm_num⟩ one_pos (fun s hs t ht h ↦ ht.2 s h hs.1) (by simp)
  simpa using this

/-- A point with an initial segment in the set has an initial segment which is minimal. -/
theorem exists_least {y : ℕ → Bool} {l : ℕ} (h : seg y l ∈ T) : ∃ m ≤ l, seg y m ∈ least T := by
  classical
  have hex : ∃ l, seg y l ∈ T := ⟨l, h⟩
  refine ⟨Nat.find hex, Nat.find_min' hex h, Nat.find_spec hex, fun t ht hT ↦ ?_⟩
  refine ht.eq_of_length_le ?_
  rw [length_seg]
  exact Nat.find_min' hex (eq_seg ht ▸ hT)

/-- A sum of powers. -/
theorem tsum_shift (k : ℕ) : ∑' m : ℕ, (2⁻¹ : ℝ≥0∞) ^ (m + k + 1) = 2⁻¹ ^ k := by
  simp only [pow_succ, pow_add]
  rw [ENNReal.tsum_mul_right, ENNReal.tsum_mul_right, ENNReal.tsum_geometric,
    ENNReal.one_sub_inv_two, inv_inv, mul_right_comm, ENNReal.mul_inv_cancel (by simp) (by simp),
    one_mul]

namespace Approx

/-- Relations which are given by finitely many terms of the point. -/
def ofLocal (h𝒱 : ArithClosed 𝒱) {h : ℕ → ℕ} {C : ℕ → Str → Prop}
    (hh : Ar 𝒱 fun p : ℕ × ℕ ↦ h p.1 = p.2) (hC : Ar 𝒱 fun p : ℕ × Str ↦ C p.1 p.2) :
    Approx 𝒱 fun n y ↦ C n (seg y (h n)) where
  h n _ := h n
  C n _ := C n
  E _ _ := ∅
  ar_h := hh.comp h𝒱 (f := fun p : (ℕ × ℕ) × ℕ ↦ (p.1.1, p.2)) (by arith h𝒱)
  ar_C := hC.comp h𝒱 (f := fun p : (ℕ × ℕ) × Str ↦ (p.1.1, p.2)) (by arith h𝒱)
  ar_E := by
    have : Ar 𝒱 fun p : (ℕ × ℕ) × Str ↦ ¬ p.2 = p.2 := by arith h𝒱
    exact this.of_iff fun p ↦ by simp
  weight_le n k := by simp [weight]
  agree _ _ _ _ := Iff.rfl

/-- Negation. -/
def not (h𝒱 : ArithClosed 𝒱) (A : Approx 𝒱 R) : Approx 𝒱 fun n y ↦ ¬ R n y where
  h := A.h
  C n k s := ¬ A.C n k s
  E := A.E
  ar_h := A.ar_h
  ar_C := A.ar_C.not h𝒱
  ar_E := A.ar_E
  weight_le := A.weight_le
  agree n k y hy := not_congr (A.agree n k y hy)

/-- Substitution. -/
def comap (h𝒱 : ArithClosed 𝒱) (A : Approx 𝒱 R) {f : ℕ → ℕ} (hf : Primrec f) :
    Approx 𝒱 fun n y ↦ R (f n) y where
  h n := A.h (f n)
  C n := A.C (f n)
  E n := A.E (f n)
  ar_h := A.ar_h.comp h𝒱 (f := fun p : (ℕ × ℕ) × ℕ ↦ ((f p.1.1, p.1.2), p.2)) (by arith h𝒱 [hf])
  ar_C := A.ar_C.comp h𝒱 (f := fun p : (ℕ × ℕ) × Str ↦ ((f p.1.1, p.1.2), p.2)) (by arith h𝒱 [hf])
  ar_E := A.ar_E.comp h𝒱 (f := fun p : (ℕ × ℕ) × Str ↦ ((f p.1.1, p.1.2), p.2)) (by arith h𝒱 [hf])
  weight_le n := A.weight_le (f n)
  agree n := A.agree (f n)

private theorem take_seg {y : ℕ → Bool} {i l : ℕ} (h : i ≤ l) : (seg y l).take i = seg y i := by
  have := eq_seg (x := y) (k := l) (List.take_prefix i (seg y l))
  rwa [List.length_take, length_seg, min_eq_left h] at this

/-- Conjunction. -/
def and (h𝒱 : ArithClosed 𝒱) (A : Approx 𝒱 R) (B : Approx 𝒱 R') :
    Approx 𝒱 fun n y ↦ R n y ∧ R' n y where
  h n k := A.h n (k + 1) + B.h n (k + 1)
  C n k s := A.C n (k + 1) (s.take (A.h n (k + 1))) ∧ B.C n (k + 1) (s.take (B.h n (k + 1)))
  E n k := A.E n (k + 1) ∪ B.E n (k + 1)
  ar_h := by
    obtain ⟨P, hP, h⟩ : ∃ P : (ℕ × ℕ) × ℕ → Prop, Ar 𝒱 P ∧ ∀ n k l, A.h n k = l ↔ P ((n, k), l) :=
      ⟨_, A.ar_h, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨Q, hQ, h'⟩ : ∃ P : (ℕ × ℕ) × ℕ → Prop, Ar 𝒱 P ∧ ∀ n k l, B.h n k = l ↔ P ((n, k), l) :=
      ⟨_, B.ar_h, fun _ _ _ ↦ Iff.rfl⟩
    have : Ar 𝒱 fun p : (ℕ × ℕ) × ℕ ↦ ∃ l l' : ℕ, P ((p.1.1, p.1.2 + 1), l) ∧
        Q ((p.1.1, p.1.2 + 1), l') ∧ l + l' = p.2 := by arith h𝒱 [hP, hQ]
    exact this.of_iff fun p ↦ by simp [← h, ← h']
  ar_C := by
    obtain ⟨P, hP, h⟩ : ∃ P : (ℕ × ℕ) × ℕ → Prop, Ar 𝒱 P ∧ ∀ n k l, A.h n k = l ↔ P ((n, k), l) :=
      ⟨_, A.ar_h, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨Q, hQ, h'⟩ : ∃ P : (ℕ × ℕ) × ℕ → Prop, Ar 𝒱 P ∧ ∀ n k l, B.h n k = l ↔ P ((n, k), l) :=
      ⟨_, B.ar_h, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨P', hP', g⟩ : ∃ P : (ℕ × ℕ) × Str → Prop, Ar 𝒱 P ∧ ∀ n k l, A.C n k l ↔ P ((n, k), l) :=
      ⟨_, A.ar_C, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨Q', hQ', g'⟩ : ∃ P : (ℕ × ℕ) × Str → Prop, Ar 𝒱 P ∧
      ∀ n k l, B.C n k l ↔ P ((n, k), l) := ⟨_, B.ar_C, fun _ _ _ ↦ Iff.rfl⟩
    have : Ar 𝒱 fun p : (ℕ × ℕ) × Str ↦ ∃ l l' : ℕ, P ((p.1.1, p.1.2 + 1), l) ∧
        Q ((p.1.1, p.1.2 + 1), l') ∧ P' ((p.1.1, p.1.2 + 1), p.2.take l) ∧
          Q' ((p.1.1, p.1.2 + 1), p.2.take l') := by arith h𝒱 [hP, hQ, hP', hQ']
    exact this.of_iff fun p ↦ by simp [← h, ← h', ← g, ← g']
  ar_E := .or h𝒱
    (A.ar_E.comp h𝒱 (f := fun p : (ℕ × ℕ) × Str ↦ ((p.1.1, p.1.2 + 1), p.2)) (by arith h𝒱))
    (B.ar_E.comp h𝒱 (f := fun p : (ℕ × ℕ) × Str ↦ ((p.1.1, p.1.2 + 1), p.2)) (by arith h𝒱))
  weight_le n k := by
    refine (weight_union_le _ _).trans ((add_le_add (A.weight_le _ _) (B.weight_le _ _)).trans ?_)
    rw [pow_succ, ← mul_add, ENNReal.inv_two_add_inv_two, mul_one]
  agree n k y hy := by
    have h1 := A.agree n (k + 1) y fun l h ↦ hy l (.inl h)
    have h2 := B.agree n (k + 1) y fun l h ↦ hy l (.inr h)
    rw [take_seg (Nat.le_add_right _ _), take_seg (Nat.le_add_left _ _), h1, h2]

/-- The open set which approximates a projection. -/
private def opn (A : Approx 𝒱 R) (n k : ℕ) : Set Str := {s | ∃ m : ℕ,
  A.h (Nat.pair n m) (m + (k + 1) + 1) ≤ s.length ∧
    A.C (Nat.pair n m) (m + (k + 1) + 1) (s.take (A.h (Nat.pair n m) (m + (k + 1) + 1)))}

private theorem ar_least_opn (h𝒱 : ArithClosed 𝒱) (A : Approx 𝒱 R) :
    Ar 𝒱 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ least (A.opn p.1.1 p.1.2) := by
  have h1 : Ar 𝒱 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ A.opn p.1.1 p.1.2 := by
    obtain ⟨P, hP, h⟩ : ∃ P : (ℕ × ℕ) × ℕ → Prop, Ar 𝒱 P ∧ ∀ n k l, A.h n k = l ↔ P ((n, k), l) :=
      ⟨_, A.ar_h, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨P', hP', g⟩ : ∃ P : (ℕ × ℕ) × Str → Prop, Ar 𝒱 P ∧ ∀ n k l, A.C n k l ↔ P ((n, k), l) :=
      ⟨_, A.ar_C, fun _ _ _ ↦ Iff.rfl⟩
    have h2 : Primrec₂ Nat.pair := Primrec₂.natPair
    have : Ar 𝒱 fun p : (ℕ × ℕ) × Str ↦ ∃ m l : ℕ,
        P ((Nat.pair p.1.1 m, m + (p.1.2 + 1) + 1), l) ∧ l ≤ p.2.length ∧
          P' ((Nat.pair p.1.1 m, m + (p.1.2 + 1) + 1), p.2.take l) := by
      arith h𝒱 [hP, hP', h2]
    exact this.of_iff fun p ↦ by simp [opn, ← h, ← g]
  obtain ⟨Q, hQ, h⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar 𝒱 Q ∧ ∀ n k s, s ∈ A.opn n k ↔ Q ((n, k), s) :=
    ⟨_, h1, fun _ _ _ ↦ Iff.rfl⟩
  simp only [least, Set.mem_ofPred_eq, h]
  arith h𝒱 [hQ]

private theorem exists_length (h𝒱 : ArithClosed 𝒱) (A : Approx 𝒱 R) : ∃ g : ℕ → ℕ → ℕ,
    (∀ n k, weight (tail (least (A.opn n k)) (g n k)) ≤ 2⁻¹ ^ (k + 1)) ∧
      Ar 𝒱 fun p : (ℕ × ℕ) × ℕ ↦ g p.1.1 p.1.2 = p.2 := by
  have h1 := ar_least_opn h𝒱 A
  have h2 : Ar 𝒱 fun p : ((ℕ × ℕ) × ℕ) × Str ↦
      p.2 ∈ tail (least (A.opn p.1.1.1 p.1.1.2)) p.1.2 := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar 𝒱 Q ∧
      ∀ n k s, s ∈ least (A.opn n k) ↔ Q ((n, k), s) := ⟨_, h1, fun _ _ _ ↦ Iff.rfl⟩
    simp only [tail, Set.mem_ofPred_eq, h]
    arith h𝒱 [hQ]
  have h3 := (ar_le h𝒱 (F := fun q : (ℕ × ℕ) × ℕ ↦ tail (least (A.opn q.1.1 q.1.2)) q.2) h2).comp h𝒱
    (f := fun p : ℕ × ℕ ↦ (((p.1.unpair.1, p.1.unpair.2), p.2), p.1.unpair.2 + 1)) (by
      have : Primrec Nat.unpair := Primrec.unpair
      arith h𝒱 [this])
  obtain ⟨f, hf, hfA⟩ := exists_choice h𝒱 h3 fun j ↦ by
    obtain ⟨N, hN⟩ := exists_tail_le (ne_top_of_le_ne_top ENNReal.one_ne_top
      (weight_least_le (A.opn j.unpair.1 j.unpair.2))) (j.unpair.2 + 1)
    exact ⟨N, le_iff.mpr hN⟩
  refine ⟨fun n k ↦ f (Nat.pair n k), fun n k ↦ ?_, ?_⟩
  · have := le_iff.mp (hf (Nat.pair n k))
    simpa using this
  · have h2 : Primrec₂ Nat.pair := Primrec₂.natPair
    exact hfA.comp h𝒱 (f := fun p : (ℕ × ℕ) × ℕ ↦ (Nat.pair p.1.1 p.1.2, p.2)) (by arith h𝒱 [h2])

/-- **Projection.** -/
theorem proj (h𝒱 : ArithClosed 𝒱) (A : Approx 𝒱 R) :
    Nonempty (Approx 𝒱 fun n y ↦ ∃ m, R (Nat.pair n m) y) := by
  obtain ⟨g, hg, hgA⟩ := exists_length h𝒱 A
  have h1 := ar_least_opn h𝒱 A
  obtain ⟨Q, hQ, h⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar 𝒱 Q ∧
    ∀ n k s, s ∈ least (A.opn n k) ↔ Q ((n, k), s) := ⟨_, h1, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨G, hG, h'⟩ : ∃ Q : (ℕ × ℕ) × ℕ → Prop, Ar 𝒱 Q ∧
    ∀ n k s, g n k = s ↔ Q ((n, k), s) := ⟨_, hgA, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨P, hP, h''⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar 𝒱 Q ∧
    ∀ n k s, s ∈ A.E n k ↔ Q ((n, k), s) := ⟨_, A.ar_E, fun _ _ _ ↦ Iff.rfl⟩
  refine ⟨{
    h := g
    C n k s := ∃ t : Str, t <+: s ∧ t ∈ least (A.opn n k)
    E n k := {s | s ∈ tail (least (A.opn n k)) (g n k) ∨
      ∃ m : ℕ, s ∈ A.E (Nat.pair n m) (m + (k + 1) + 1)}
    ar_h := hgA
    ar_C := by
      simp only [h]
      arith h𝒱 [hQ]
    ar_E := by
      have h2 : Primrec₂ Nat.pair := Primrec₂.natPair
      have : Ar 𝒱 fun p : (ℕ × ℕ) × Str ↦ (Q ((p.1.1, p.1.2), p.2) ∧
          ∃ l : ℕ, G ((p.1.1, p.1.2), l) ∧ l ≤ p.2.length) ∨
            ∃ m : ℕ, P ((Nat.pair p.1.1 m, m + (p.1.2 + 1) + 1), p.2) := by
        arith h𝒱 [hQ, hG, hP, h2]
      exact this.of_iff fun p ↦ by simp [tail, ← h, ← h', ← h'']
    weight_le n k := by
      have h3 : {s | s ∈ tail (least (A.opn n k)) (g n k) ∨
          ∃ m : ℕ, s ∈ A.E (Nat.pair n m) (m + (k + 1) + 1)} ⊆ tail (least (A.opn n k)) (g n k) ∪
            ⋃ m : ℕ, A.E (Nat.pair n m) (m + (k + 1) + 1) := fun s hs ↦
        hs.imp id fun ⟨m, hm⟩ ↦ Set.mem_iUnion.mpr ⟨m, hm⟩
      refine (weight_mono h3).trans ((weight_union_le _ _).trans ((add_le_add (hg n k)
        ((weight_iUnion_le _).trans ((tsum_le_tsum fun m ↦ A.weight_le _ _).trans
          (tsum_shift _).le))).trans ?_))
      rw [pow_succ, ← mul_add, ENNReal.inv_two_add_inv_two, mul_one]
    agree n k y hy := ?_ }⟩
  have h2 (m : ℕ) := A.agree (Nat.pair n m) (m + (k + 1) + 1) y fun l h ↦ hy l (.inr ⟨m, h⟩)
  constructor
  · rintro ⟨m, hm⟩
    have h3 : seg y (A.h (Nat.pair n m) (m + (k + 1) + 1)) ∈ A.opn n k :=
      ⟨m, by simp, by rw [take_seg le_rfl]; exact (h2 m).mp hm⟩
    obtain ⟨l, -, hl⟩ := exists_least h3
    refine ⟨_, seg_prefix y (not_lt.mp fun hlt ↦ hy l (.inl ⟨hl, ?_⟩)), hl⟩
    simpa using hlt.le
  · rintro ⟨t, ht, ⟨m, h3, h4⟩, -⟩
    refine ⟨m, (h2 m).mpr ?_⟩
    rw [eq_seg ht, length_seg] at h3
    rwa [eq_seg ht, take_seg h3] at h4

end Approx

/-- The members of the family belong to the extended family. -/
theorem subset_adjoin (h𝒱 : ArithClosed 𝒱) : 𝒱 ⊆ adjoin 𝒱 a := by
  intro S hS
  have hS' : Ar 𝒱 fun n : ℕ ↦ n ∈ S := by simpa [Ar] using hS
  exact ⟨fun n _ ↦ n ∈ S, ⟨.ofLocal h𝒱 (h := fun _ ↦ 0) (C := fun n _ ↦ n ∈ S) (by arith h𝒱)
    (hS'.comp h𝒱 .fst)⟩, fun _ ↦ Iff.rfl⟩

/-- **Closure under arithmetical definitions.** -/
theorem arithClosed_adjoin (h𝒱 : ArithClosed 𝒱) (a : ℕ → Bool) : ArithClosed (adjoin 𝒱 a) where
  zero := subset_adjoin h𝒱 h𝒱.zero
  compl := fun ⟨_, ⟨A⟩, h⟩ ↦ ⟨_, ⟨A.not h𝒱⟩, fun n ↦ not_congr (h n)⟩
  inter := fun ⟨_, ⟨A⟩, h⟩ ⟨_, ⟨B⟩, h'⟩ ↦ ⟨_, ⟨A.and h𝒱 B⟩, fun n ↦ and_congr (h n) (h' n)⟩
  proj := fun ⟨_, ⟨A⟩, h⟩ ↦ ⟨_, A.proj h𝒱, fun _ ↦ exists_congr fun _ ↦ h _⟩
  comap := fun ⟨_, ⟨A⟩, h⟩ hf ↦ ⟨_, ⟨A.comap h𝒱 (Primrec.nat_iff.mpr hf)⟩, fun _ ↦ h _⟩

variable {α : Type*} [Primcodable α]

/-- Arithmetical properties for the family are arithmetical for the extended family. -/
theorem ar_adjoin (h𝒱 : ArithClosed 𝒱) {P : α → Prop} (h : Ar 𝒱 P) : Ar (adjoin 𝒱 a) P :=
  subset_adjoin h𝒱 h

/-- Being an initial segment of the point is arithmetical for the extended family. -/
theorem ar_adjoin_seg (h𝒱 : ArithClosed 𝒱) (a : ℕ → Bool) :
    Ar (adjoin 𝒱 a) fun p : ℕ × Str ↦ seg a p.1 = p.2 := by
  have h1 : Primrec fun n : ℕ ↦ ((decode n : Option (ℕ × Str)).getD (0, [])).1 :=
    Primrec.fst.comp (Primrec.option_getD.comp .decode (.const _))
  let g (n : ℕ) : ℕ := ((decode n : Option (ℕ × Str)).getD (0, [])).1
  have A : Approx 𝒱 fun n y ↦ ∃ p : ℕ × Str, decode n = some p ∧ seg y (g n) = p.2 :=
    .ofLocal h𝒱 (h := g) (C := fun n s ↦ ∃ p : ℕ × Str, decode n = some p ∧ s = p.2)
      (.eq h𝒱 (h1.comp .fst) .snd) (by arith h𝒱)
  refine ⟨_, ⟨A⟩, fun n ↦ exists_congr fun p ↦ and_congr_right fun hp ↦ ?_⟩
  have : g n = p.1 := by simp only [g, hp, Option.getD_some]
  rw [this]

end TopologyByExample.Forcing.RandomKept
