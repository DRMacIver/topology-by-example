/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.Cover
public import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.StringMeasure.Weight

/-!
# Arithmetical information about densities

A family of densities is coded by the set of its dyadic lower bounds. The relative measures of
finite sets of strings are compared with dyadic numbers by arithmetical relations. Subsets of the
model which describe these relations and the stems of the conditions are the parameters of formulas
about the convergence of relative measures.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept

open TransitiveModel PartitionTight Encodable

variable {d : ℕ → Str → ℝ} {x y : ℝ}

/-- The index, the string and the precision with a given code. -/
def place (j : ℕ) : ℕ × Str × ℕ := (decode j).getD (0, [], 0)

/-- The list of strings with a given code. -/
def strList (c : ℕ) : List Str := (decode c).getD []

/-- The code of the statement that the density with the index `m` is at least `i / 2ⁿ` at `w`. -/
def low (m : ℕ) (w : Str) (n i : ℕ) : ℕ := encode (m, w, n, i)

/-- The set of the codes of all dyadic lower bounds of a family of densities. -/
def tab (d : ℕ → Str → ℝ) : Set ℕ := {c | ∃ m w n i, low m w n i = c ∧ (i : ℝ) / 2 ^ n ≤ d m w}

/-- Codes of lower bounds. -/
theorem mem_tab {m n i : ℕ} {w : Str} : low m w n i ∈ tab d ↔ (i : ℝ) / 2 ^ n ≤ d m w := by
  constructor
  · rintro ⟨m', w', n', i', h, h'⟩
    obtain ⟨rfl, rfl, rfl, rfl⟩ : m' = m ∧ w' = w ∧ n' = n ∧ i' = i := by
      simpa using encode_injective h
    exact h'
  · exact fun h ↦ ⟨m, w, n, i, rfl, h⟩

/-- Decoding places is primitive recursive. -/
theorem primrec_place : Primrec place := Primrec.option_getD.comp .decode (.const _)

/-- Decoding lists of strings is primitive recursive. -/
theorem primrec_strList : Primrec strList := Primrec.option_getD.comp .decode (.const _)

/-- Comparison of real numbers by dyadic lower bounds. -/
theorem le_of_dyadic (hx : 0 ≤ x) (h : ∀ n i : ℕ, (i : ℝ) / 2 ^ n ≤ x → (i : ℝ) / 2 ^ n ≤ y) :
    x ≤ y := by
  refine le_of_forall_pos_le_add fun e he ↦ ?_
  obtain ⟨n, hn⟩ := exists_pow_lt he
  have h2 : (0 : ℝ) < 2 ^ n := by positivity
  have h1 := h n ⌊x * 2 ^ n⌋₊ (by
    rw [div_le_iff₀ h2]
    exact Nat.floor_le (by positivity))
  have h3 := Nat.lt_floor_add_one (x * 2 ^ n)
  have h4 : x ≤ (⌊x * 2 ^ n⌋₊ : ℝ) / 2 ^ n + 2⁻¹ ^ n := by
    rw [inv_pow, ← one_div, ← add_div, le_div_iff₀ h2]
    exact h3.le
  linarith

/-- Approximation of a real number by a multiple of a power of two. -/
theorem exists_dyadic (hx : 0 ≤ x) (n : ℕ) :
    ∃ i : ℕ, |(i : ℝ) / 2 ^ n - x| ≤ 2⁻¹ ^ n * 2⁻¹ := by
  refine ⟨⌊x * 2 ^ n + 2⁻¹⌋₊, ?_⟩
  have h0 : (0 : ℝ) < 2 ^ n := by positivity
  have h1 := Nat.floor_le (show 0 ≤ x * 2 ^ n + 2⁻¹ by positivity)
  have h2 := Nat.lt_floor_add_one (x * 2 ^ n + 2⁻¹)
  generalize (⌊x * 2 ^ n + 2⁻¹⌋₊ : ℝ) = z at h1 h2
  have h3 : z / 2 ^ n - x = (z - x * 2 ^ n) * 2⁻¹ ^ n := by
    rw [inv_pow]
    field_simp
  rw [h3, abs_mul, abs_of_nonneg (show (0 : ℝ) ≤ 2⁻¹ ^ n by positivity), mul_comm]
  refine mul_le_mul_of_nonneg_left (abs_le.mpr ⟨?_, ?_⟩) (by positivity) <;> linarith

section Arithmetic

variable {𝒩 : Set (Set ℕ)}

private theorem ar_lower (hA : ArithClosed 𝒩) : Ar 𝒩 fun p : (List Str × Str) × ℕ × ℕ × ℕ ↦
    (p.2.1 : ℝ) / 2 ^ p.2.2.1 - 2⁻¹ ^ p.2.2.2 ≤ dens p.1.1 p.1.2 := by
  have h2 := RandomGuess.primrec_two_pow
  refine (Ar.prim hA (primrecPred_le_dens.comp (f := fun p : (List Str × Str) × ℕ × ℕ × ℕ ↦
    (p.1, p.2.1 * 2 ^ p.2.2.2 - 2 ^ p.2.2.1, p.2.2.1 + p.2.2.2))
      (by arith hA [h2, Primrec.nat_mul]))).of_iff fun ⟨⟨L, w⟩, i, n, k⟩ ↦ ?_
  dsimp only
  have h0 := (isDensity_dens L).nonneg w
  generalize dens L w = z at h0 ⊢
  have h7 : (i : ℝ) / 2 ^ n - 2⁻¹ ^ k = (i * 2 ^ k - 2 ^ n) / 2 ^ (n + k) := by
    rw [pow_add, inv_pow]
    field_simp
  rw [h7]
  rcases le_total (2 ^ n) (i * 2 ^ k) with h8 | h8
  · rw [Nat.cast_sub h8]
    push_cast
    rfl
  · rw [Nat.sub_eq_zero_of_le h8, Nat.cast_zero, zero_div]
    refine iff_of_true h0 (le_trans (div_nonpos_of_nonpos_of_nonneg ?_ (by positivity)) h0)
    have : ((i * 2 ^ k : ℕ) : ℝ) ≤ (2 ^ n : ℕ) := Nat.cast_le.mpr h8
    push_cast at this
    linarith

/-- The strings in the lists. -/
def StrRel (j L c : ℕ) : Prop := ∃ s ∈ strList L, encode ((place j).1, s) = c

/-- The lower bounds of the relative measures. -/
def LoRel (j L i : ℕ) : Prop :=
  (i : ℝ) / 2 ^ (place j).2.2 - 2⁻¹ ^ (place j).2.2 ≤ dens (strList L) (place j).2.1

/-- The upper bounds of the relative measures. -/
def UpRel (j L i : ℕ) : Prop :=
  dens (strList L) (place j).2.1 ≤ (i : ℝ) / 2 ^ (place j).2.2 + 2⁻¹ ^ (place j).2.2

/-- The strings in the lists, for codes of lower bounds. -/
def StrRel' (c L y : ℕ) : Prop :=
  ∃ m w n i, low m w n i = c ∧ ∃ s ∈ strList L, encode (m, s) = y

/-- The approximate lower bounds. -/
def LoRel' (c k L : ℕ) : Prop :=
  ∃ m w n i, low m w n i = c ∧ (i : ℝ) / 2 ^ n - 2⁻¹ ^ k ≤ dens (strList L) w

/-- The strings in the lists are given arithmetically. -/
theorem ar_strRel (hA : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ StrRel p.1 p.2.1 p.2.2 := by
  have h2 := primrec_place
  have h3 := primrec_strList
  unfold StrRel
  arith hA [h2, h3]

/-- The lower bounds are arithmetical. -/
theorem ar_loRel (hA : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ LoRel p.1 p.2.1 p.2.2 := by
  have h2 := primrec_place
  have h3 := primrec_strList
  exact (ar_lower hA).comp hA (f := fun p : ℕ × ℕ × ℕ ↦
    ((strList p.2.1, (place p.1).2.1), p.2.2, (place p.1).2.2, (place p.1).2.2))
      (by arith hA [h2, h3])

/-- The upper bounds are arithmetical. -/
theorem ar_upRel (hA : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ UpRel p.1 p.2.1 p.2.2 := by
  have h2 := primrec_place
  have h3 := primrec_strList
  refine (Ar.prim hA (primrecPred_dens_le.comp (f := fun p : ℕ × ℕ × ℕ ↦
    ((strList p.2.1, (place p.1).2.1), p.2.2 + 1, (place p.1).2.2))
      (by arith hA [h2, h3]))).of_iff fun p ↦ ?_
  dsimp only [UpRel]
  rw [inv_pow, ← one_div, ← add_div, Nat.cast_add, Nat.cast_one]

/-- The strings in the lists are given arithmetically by codes of lower bounds. -/
theorem ar_strRel' (hA : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ StrRel' p.1 p.2.1 p.2.2 := by
  have h3 := primrec_strList
  unfold StrRel' low
  arith hA [h3]

/-- The approximate lower bounds are arithmetical. -/
theorem ar_loRel' (hA : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ LoRel' p.1 p.2.1 p.2.2 := by
  have h3 := primrec_strList
  have h1 : Ar 𝒩 fun p : (ℕ × ℕ × ℕ) × ℕ × Str × ℕ × ℕ ↦
      (p.2.2.2.2 : ℝ) / 2 ^ p.2.2.2.1 - 2⁻¹ ^ p.1.2.1 ≤ dens (strList p.1.2.2) p.2.2.1 :=
    (ar_lower hA).comp hA (f := fun p : (ℕ × ℕ × ℕ) × ℕ × Str × ℕ × ℕ ↦
      ((strList p.1.2.2, p.2.2.1), p.2.2.2.2, p.2.2.2.1, p.1.2.1)) (by arith hA [h3])
  have h2 : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ ∃ x : ℕ × Str × ℕ × ℕ, encode x = p.1 ∧
      (x.2.2.2 : ℝ) / 2 ^ x.2.2.1 - 2⁻¹ ^ p.2.1 ≤ dens (strList p.2.2) x.2.1 :=
    .ex hA (.and hA (by arith hA) h1)
  refine h2.of_iff fun p ↦ ?_
  constructor
  · rintro ⟨⟨m, w, n, i⟩, h⟩
    exact ⟨m, w, n, i, h⟩
  · rintro ⟨m, w, n, i, h⟩
    exact ⟨(m, w, n, i), h⟩

end Arithmetic

/-- Parameters of the formulas: the conditions with their stems, the conditions whose stem is a
successor of a finite sequence, and arithmetical information. -/
structure Info where
  /-- The pairs of a condition and its stem. -/
  st : ZFSet.{u}
  /-- The triples of a condition, a sequence and a number which give the stem of the condition. -/
  su : ZFSet.{u}
  /-- The strings in the lists. -/
  r₁ : ZFSet.{u}
  /-- The lower bounds. -/
  r₂ : ZFSet.{u}
  /-- The upper bounds. -/
  r₃ : ZFSet.{u}
  /-- The strings in the lists, for codes of lower bounds. -/
  s₁ : ZFSet.{u}
  /-- The approximate lower bounds. -/
  s₂ : ZFSet.{u}

/-- The set describes a relation between natural numbers. -/
def Describes (ρ : ZFSet.{u}) (R : ℕ → ℕ → ℕ → Prop) : Prop :=
  ∀ j L c : ℕ, ZFSet.pair (zfNat j) (ZFSet.pair (zfNat L) (zfNat c)) ∈ ρ ↔ R j L c

/-- The parameters belong to a set. -/
structure Info.In (I : Info.{u}) (N : Set ZFSet.{u}) : Prop where
  st : I.st ∈ N
  su : I.su ∈ N
  r₁ : I.r₁ ∈ N
  r₂ : I.r₂ ∈ N
  r₃ : I.r₃ ∈ N
  s₁ : I.s₁ ∈ N
  s₂ : I.s₂ ∈ N

/-- Decoding the code of a list. -/
theorem strList_encode (L : List Str) : strList (encode L) = L := by simp [strList]

end TopologyByExample.Forcing.RandomKept
