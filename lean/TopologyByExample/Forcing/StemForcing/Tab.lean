/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.Information
public import TopologyByExample.Forcing.StemForcing.Admissible
public import TopologyByExample.Forcing.StemForcing.State
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomGuess.RealChoice
import TopologyByExample.Forcing.StringMeasure.Weight
import TopologyByExample.Forcing.Arithmetic.Choice

/-!
# Arithmetical descriptions of states

A family of densities is given by the set of its dyadic lower bounds. In terms of this set, the
comparison of the densities with rational numbers is arithmetical, and so is the property that the
densities stay below a number smaller than one along a point, in the point as additional parameter.
Hence the states of the recursion for forcings with stems are definable in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomKept

open TransitiveModel PartitionTight RandomGuess Encodable

variable {α : Type*} [Primcodable α] {𝒱 : Set (Set ℕ)} {a : ℕ → Bool}

private theorem primrec_low {m n i : α → ℕ} {w : α → Str} (hm : Primrec m) (hw : Primrec w)
    (hn : Primrec n) (hi : Primrec i) : Primrec fun x ↦ low (m x) (w x) (n x) (i x) :=
  Primrec.encode.comp (.pair hm (.pair hw (.pair hn hi)))

/-- Upper bounds of densities are arithmetical in the lower bounds. -/
theorem ar_le_rat (h𝒱 : ArithClosed 𝒱) {d : α → ℕ → Str → ℝ} (hd : ∀ x m w, 0 ≤ d x m w)
    (h : Ar 𝒱 fun p : α × ℕ ↦ p.2 ∈ tab (d p.1)) (q : ℚ) :
    Ar 𝒱 fun p : α × ℕ × Str ↦ d p.1 p.2.1 p.2.2 ≤ q := by
  rcases lt_or_ge q 0 with hq | hq
  · have : Ar 𝒱 fun p : α × ℕ × Str ↦ ¬ p.2.1 = p.2.1 := by arith h𝒱
    refine this.of_iff fun p ↦ iff_of_false (fun h ↦ h rfl) (not_le.mpr ?_)
    exact lt_of_lt_of_le (by exact_mod_cast hq) (hd _ _ _)
  obtain ⟨P, hP, h⟩ : ∃ P : α × ℕ → Prop, Ar 𝒱 P ∧ ∀ x c, c ∈ tab (d x) ↔ P (x, c) :=
    ⟨_, h, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒱 fun p : α × ℕ × Str ↦ ∀ n i : ℕ, P (p.1, low p.2.1 p.2.2 n i) →
      i * q.den ≤ q.num.toNat * 2 ^ n := by
    refine .all h𝒱 (.all h𝒱 (.imp h𝒱 (hP.comp h𝒱 (.pair (Primrec.fst.comp (Primrec.fst.comp .fst))
      (primrec_low (Primrec.fst.comp (Primrec.snd.comp (Primrec.fst.comp .fst)))
        (Primrec.snd.comp (Primrec.snd.comp (Primrec.fst.comp .fst))) (Primrec.snd.comp .fst)
          .snd))) (.prim h𝒱 (Primrec.nat_le.comp (Primrec.nat_mul.comp .snd (.const _))
          (Primrec.nat_mul.comp (.const _) (primrec_two_pow.comp (Primrec.snd.comp .fst)))))))
  refine this.of_iff fun ⟨x, m, w⟩ ↦ ?_
  have hqr : (q : ℝ) = q.num.toNat / q.den := by
    have h1 : ((q.num.toNat : ℤ) : ℚ) = q.num := by
      rw [Int.toNat_of_nonneg (Rat.num_nonneg.mpr hq)]
    have h2 : q = (q.num.toNat : ℚ) / q.den := by
      rw [← Int.cast_natCast (R := ℚ), h1]
      exact (Rat.num_div_den q).symm
    have h3 := congrArg (Rat.cast (K := ℝ)) h2
    rwa [Rat.cast_div, Rat.cast_natCast, Rat.cast_natCast] at h3
  have hden : (0 : ℝ) < q.den := by exact_mod_cast q.den_pos
  have key (n i : ℕ) : i * q.den ≤ q.num.toNat * 2 ^ n ↔ (i : ℝ) / 2 ^ n ≤ q := by
    rw [hqr, div_le_div_iff₀ (by positivity) hden]
    exact_mod_cast Iff.rfl
  simp only [← h, key, mem_tab]
  refine ⟨fun h1 ↦ le_of_dyadic (hd _ _ _) h1, fun h1 n i h2 ↦ h2.trans h1⟩

/-- The densities stay below a number smaller than one, in terms of the lower bounds. -/
theorem below_iff {d : ℕ → Str → ℝ} {m : ℕ} : Below (d m) a ↔ ∃ n i l₀ : ℕ, i < 2 ^ n ∧
    ∀ l : ℕ, l₀ ≤ l → low m (seg a l) n i ∉ tab d := by
  simp only [mem_tab, not_le]
  constructor
  · rintro ⟨c, hc, l₀, h⟩
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (sub_pos.mpr hc) (show (2⁻¹ : ℝ) < 1 by norm_num)
    have h2 : (0 : ℝ) < 2 ^ n := by positivity
    refine ⟨n, 2 ^ n - 1, l₀, Nat.sub_lt (by positivity) one_pos, fun l hl ↦
      (h l hl).trans_lt ?_⟩
    rw [Nat.cast_sub Nat.one_le_two_pow, sub_div]
    push_cast
    rw [div_self h2.ne', one_div, ← inv_pow]
    linarith
  · rintro ⟨n, i, l₀, hi, h⟩
    refine ⟨i / 2 ^ n, ?_, l₀, fun l hl ↦ (h l hl).le⟩
    rw [div_lt_one (by positivity)]
    exact_mod_cast hi

/-- The property is arithmetical in the lower bounds and the point. -/
theorem ar_below (h𝒱 : ArithClosed 𝒱) (ha : Ar 𝒱 fun p : ℕ × Str ↦ seg a p.1 = p.2)
    {d : α → ℕ → Str → ℝ} (h : Ar 𝒱 fun p : α × ℕ ↦ p.2 ∈ tab (d p.1)) :
    Ar 𝒱 fun p : α × ℕ ↦ Below (d p.1 p.2) a := by
  obtain ⟨P, hP, h⟩ : ∃ P : α × ℕ → Prop, Ar 𝒱 P ∧ ∀ x c, c ∈ tab (d x) ↔ P (x, c) :=
    ⟨_, h, fun _ _ ↦ Iff.rfl⟩
  have h1 : Ar 𝒱 fun p : (α × ℕ) × ℕ × ℕ × ℕ × Str ↦
      P (p.1.1, low p.1.2 p.2.2.2.2 p.2.1 p.2.2.1) :=
    hP.comp h𝒱 (.pair (Primrec.fst.comp .fst) (primrec_low (Primrec.snd.comp .fst)
      (Primrec.snd.comp (Primrec.snd.comp (Primrec.snd.comp .snd))) (Primrec.fst.comp .snd)
        (Primrec.fst.comp (Primrec.snd.comp .snd))))
  obtain ⟨Q, hQ, hQi⟩ : ∃ Q : (α × ℕ) × ℕ × ℕ × ℕ × Str → Prop, Ar 𝒱 Q ∧ ∀ x m n i l w,
      P (x, low m w n i) ↔ Q ((x, m), n, i, l, w) := ⟨_, h1, fun _ _ _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨A, hA, hAi⟩ : ∃ A : ℕ × Str → Prop, Ar 𝒱 A ∧ ∀ l w, seg a l = w ↔ A (l, w) :=
    ⟨_, ha, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒱 fun p : α × ℕ ↦ ∃ n i l₀ : ℕ, i < 2 ^ n ∧ ∀ (l : ℕ) (w : Str), l₀ ≤ l →
      A (l, w) → ¬ Q (p, n, i, l, w) := by arith h𝒱 [hA, hQ, primrec_two_pow]
  refine this.of_iff fun ⟨x, m⟩ ↦ ?_
  rw [below_iff]
  simp only [h, ← hAi, ← hQi]
  exact exists_congr fun n ↦ exists_congr fun i ↦ exists_congr fun l₀ ↦ and_congr_right fun _ ↦
    ⟨fun h l hl ↦ h l _ hl rfl, fun h l w hl hw ↦ hw ▸ h l hl⟩

/-! ### States -/

/-- The exponent of the admissible values, the thresholds of the rows and the prescribed values. -/
abbrev Stage : Type := ℕ × Index

/-- The densities `d` describe a good state with the given stage at the point `a`: the prescribed
values and the values of their canonical continuation belong to the sets `S q`, and all sequences
extending the prescribed values with the same property can be continued. -/
def GoodState (a : ℕ → Bool) (S : ℕ → Set ℕ) (d : ℕ → Str → ℝ) (x : Stage) : Prop :=
  Extends x.2.2.length (Adm x.1) (fun σ ↦ Below (d (encode (x.2.1, σ))) a) ∧
    Good (Adm x.1) S (fun σ ↦ Below (d (encode (x.2.1, σ))) a) x.2.2

/-- A code for a point and a sequence of sets. -/
def pointCode (a : ℕ → Bool) (S : ℕ → Set ℕ) : Set ℕ :=
  {c | (∃ l, encode (0, encode (seg a l)) = c) ∨ ∃ q v, v ∈ S q ∧ encode (1, encode (q, v)) = c}

/-- The code belongs to the family if the point and the sequence are arithmetical. -/
theorem pointCode_mem (h𝒱 : ArithClosed 𝒱) {S : ℕ → Set ℕ}
    (ha : Ar 𝒱 fun s : Str ↦ s = seg a s.length) (hS : Ar 𝒱 fun p : ℕ × ℕ ↦ p.2 ∈ S p.1) :
    pointCode a S ∈ 𝒱 := by
  obtain ⟨P, hP, h1⟩ : ∃ P : Str → Prop, Ar 𝒱 P ∧ ∀ s, s = seg a s.length ↔ P s :=
    ⟨_, ha, fun _ ↦ Iff.rfl⟩
  obtain ⟨Q, hQ, h2⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒱 Q ∧ ∀ q v, v ∈ S q ↔ Q (q, v) :=
    ⟨_, hS, fun _ _ ↦ Iff.rfl⟩
  have h3 : Ar 𝒱 fun c : ℕ ↦ (∃ s : Str, P s ∧ encode (0, encode s) = c) ∨
      ∃ q v : ℕ, Q (q, v) ∧ encode (1, encode (q, v)) = c := by arith h𝒱 [hP, hQ]
  refine mem_of_ar (h3.of_iff fun c ↦ or_congr ⟨?_, ?_⟩ ?_)
  · rintro ⟨s, hs, h⟩
    exact ⟨s.length, by rwa [← (h1 s).mpr hs]⟩
  · exact fun ⟨l, h⟩ ↦ ⟨_, (h1 _).mp (by simp), h⟩
  · simp only [h2]

private theorem mem_pointCode_seg {S : ℕ → Set ℕ} {w : Str} :
    encode (0, encode w) ∈ pointCode a S ↔ seg a w.length = w := by
  constructor
  · rintro (⟨l, h⟩ | ⟨q, v, -, h⟩)
    · obtain rfl : seg a l = w := encode_injective (congrArg Prod.snd (encode_injective h))
      simp
    · exact absurd (congrArg Prod.fst (encode_injective h)) (by simp)
  · exact fun h ↦ .inl ⟨w.length, by rw [h]⟩

private theorem mem_pointCode_val {S : ℕ → Set ℕ} {q v : ℕ} :
    encode (1, encode (q, v)) ∈ pointCode a S ↔ v ∈ S q := by
  constructor
  · rintro (⟨l, h⟩ | ⟨q', v', h, h'⟩)
    · exact absurd (congrArg Prod.fst (encode_injective h)) (by simp)
    · have := encode_injective (congrArg Prod.snd (encode_injective h'))
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj this
      exact h
  · exact fun h ↦ .inr ⟨q, v, h, rfl⟩

private theorem uar_below (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ B : Set ℕ → Set ℕ → ℕ → Prop,
    UAr V B ∧ ∀ d a S m, B (tab d) (pointCode a S) m ↔ Below (d m) a := by
  refine ⟨fun G U m ↦ ∃ n i l₀ : ℕ, i < 2 ^ n ∧ ∀ w : Str, l₀ ≤ w.length →
    encode (0, encode w) ∈ U → ¬ low m w n i ∈ G, ?_, fun d a S m ↦ ?_⟩
  · have h1 : UAr V fun G _ (p : (((ℕ × ℕ) × ℕ) × ℕ) × Str) ↦
        low p.1.1.1.1 p.2 p.1.1.1.2 p.1.1.2 ∈ G :=
      .mem_left (primrec_low (Primrec.fst.comp (Primrec.fst.comp (Primrec.fst.comp .fst))) .snd
        (Primrec.snd.comp (Primrec.fst.comp (Primrec.fst.comp .fst)))
          (Primrec.snd.comp (Primrec.fst.comp .fst)))
    have h2 := primrec_two_pow
    refine .ex (.ex (.ex (.and (by uarith [h2]) (.all (.imp (by uarith) (.imp (by uarith)
      (.not h1)))))))
  · rw [below_iff]
    simp only [mem_pointCode_seg]
    exact exists_congr fun n ↦ exists_congr fun i ↦ exists_congr fun l₀ ↦ and_congr_right fun _ ↦
      ⟨fun h l hl ↦ h _ (by simpa using hl) (by simp), fun h w hw h1 ↦ h1 ▸ h _ hw⟩

private theorem uar_canon {V : Set ZFSet.{u}} [TransitiveModel V] {B : Set ℕ → Set ℕ → ℕ → Prop}
    (hB : UAr V B) : UAr V fun G U (p : (ℕ × List ℕ) × Vseq × Vseq) ↦
      Canon (Adm p.1.1) (fun σ ↦ B G U (encode (p.1.2, σ))) p.2.1 p.2.2 := by
  have hA := uar_adm V
  have h1 : UAr V fun G U (p : List ℕ × Vseq) ↦ B G U (encode p) := hB.comp .encode
  unfold Canon
  have h2 : UAr V fun _ _ (p : ((((ℕ × List ℕ) × Vseq × Vseq) × ℕ) × List ℕ)) ↦
      Adm p.1.1.1.1 p.1.2 p.2 := hA.comp (f := fun p : ((((ℕ × List ℕ) × Vseq × Vseq) × ℕ) ×
        List ℕ) ↦ (p.1.1.1.1, p.1.2, p.2)) (by uarith)
  have h3 : UAr V fun G U (p : ((((ℕ × List ℕ) × Vseq × Vseq) × ℕ) × List ℕ)) ↦
      B G U (encode (p.1.1.1.2, p.1.1.2.2.take p.1.2 ++ [p.2])) :=
    h1.comp (f := fun p : ((((ℕ × List ℕ) × Vseq × Vseq) × ℕ) × List ℕ) ↦
      (p.1.1.1.2, p.1.1.2.2.take p.1.2 ++ [p.2])) (by uarith)
  refine .and (by uarith) (.all (.all (.imp (by uarith) (.imp (by uarith) (.and h2 (.and h3 (.all
    (.imp ?_ (.imp ?_ (by uarith))))))))))
  · exact h2.comp (f := fun p : (((((ℕ × List ℕ) × Vseq × Vseq) × ℕ) × List ℕ) × List ℕ) ↦
      (p.1.1, p.2)) (by uarith)
  · exact h3.comp (f := fun p : (((((ℕ × List ℕ) × Vseq × Vseq) × ℕ) × List ℕ) × List ℕ) ↦
      (p.1.1, p.2)) (by uarith)

/-- **Good states are definable.** -/
theorem definable_goodState (V : Set ZFSet.{u}) [TransitiveModel V] {a : ℕ → Bool} {S : ℕ → Set ℕ}
    (hU : pointCode a S ∈ reals V) : ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V P ∧
      ∀ d (x : Stage), tab d ∈ reals V →
        (P (natSet (tab d)) (zfNat (encode x)) ↔ GoodState a S d x) := by
  obtain ⟨B, hB, hBi⟩ := uar_below V
  have hc := uar_canon hB
  have hA := uar_adm V
  have h1 : UAr V fun G U (p : List ℕ × Vseq) ↦ B G U (encode p) := hB.comp .encode
  have hE : UAr V fun G U (x : Stage) ↦ ∀ σ : Vseq, x.2.2.length ≤ σ.length →
      B G U (encode (x.2.1, σ)) → ∃ l, Adm x.1 σ.length l ∧ B G U (encode (x.2.1, σ ++ [l])) := by
    refine .all (.imp (by uarith) (.imp (h1.comp (f := fun p : Stage × Vseq ↦ (p.1.2.1, p.2))
      (by uarith)) (.ex (.and (hA.comp (f := fun p : (Stage × Vseq) × List ℕ ↦
        (p.1.1.1, p.1.2.length, p.2)) (by uarith)) (h1.comp
          (f := fun p : (Stage × Vseq) × List ℕ ↦ (p.1.1.2.1, p.1.2 ++ [p.2])) (by uarith))))))
  have hG : UAr V fun G U (x : Stage) ↦ B G U (encode x.2) ∧ ∀ τ : Vseq,
      Canon (Adm x.1) (fun σ ↦ B G U (encode (x.2.1, σ))) x.2.2 τ → ∀ (q : ℕ) (l : List ℕ),
        τ[q]? = some l → ∀ v, v ∈ l → encode (1, encode (q, v)) ∈ U := by
    refine .and (h1.comp .snd) (.all (.imp (hc.comp (f := fun p : Stage × Vseq ↦
      ((p.1.1, p.1.2.1), p.1.2.2, p.2)) (by uarith)) (by uarith)))
  obtain ⟨P, hP, h⟩ := hE.and hG
  have hU' : natSet.{u} (pointCode a S) ∈ V := hU
  refine ⟨fun g x ↦ P g (natSet (pointCode a S)) x, by zfdef [hP], fun d x hd ↦ ?_⟩
  refine (h _ _ hd hU _).trans ?_
  simp only [encodek, Option.some.injEq, exists_eq_left', hBi, mem_pointCode_val]
  rfl

end TopologyByExample.Forcing.RandomKept
