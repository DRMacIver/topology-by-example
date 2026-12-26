/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Lists
import all TopologyByExample.Forcing.CreatureQSet.Numbers
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Set.Card.Arithmetic

/-!
# The sets of labels which are kept

For a sequence of trees each of which reads a sequence of narrow sets of strings we choose, for each
node and each list of strings, a big set of labels at the node which do not increase the measure of
the strings on the list too much. The choice is arithmetical in the sequence. If only lists of
strings with a large measure are considered then all fixed points of the chosen sets of labels
belong to a narrow slalom, which is arithmetical in the sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.PointKept

open MeasuredQSet PartitionTight CreatureQSet Encodable Filter

/-! ### Arithmetical choices -/

section Choice

variable {α : Type*} [Primcodable α] {𝒩 : Set (Set ℕ)}

open Classical in
/-- The list with the smallest code which has a property, or the empty list if there is none. -/
noncomputable def least (Q : List ℕ → Prop) : List ℕ :=
  if h : ∃ n : ℕ, ∃ o : List ℕ, encode o = n ∧ Q o then (Nat.find_spec h).choose else []

/-- The least list has the property. -/
theorem least_spec {Q : List ℕ → Prop} (h : ∃ o, Q o) : Q (least Q) := by
  classical
  have h' : ∃ n : ℕ, ∃ o : List ℕ, encode o = n ∧ Q o := h.imp' encode fun o ho ↦ ⟨o, rfl, ho⟩
  rw [least, dite_eq_left h']
  exact (Nat.find_spec h').choose_spec.2

/-- The description of the least list. -/
theorem least_eq_iff {Q : List ℕ → Prop} {o : List ℕ} : least Q = o ↔
    (Q o ∧ ∀ b, encode b < encode o → ¬ Q b) ∨ (o = [] ∧ ∀ b, ¬ Q b) := by
  classical
  by_cases h : ∃ o, Q o
  · have h' : ∃ n : ℕ, ∃ o : List ℕ, encode o = n ∧ Q o := h.imp' encode fun o ho ↦ ⟨o, rfl, ho⟩
    have h1 : encode (least Q) = Nat.find h' := by
      rw [least, dite_eq_left h']
      exact (Nat.find_spec h').choose_spec.1
    have h2 : ∀ b, encode b < encode (least Q) → ¬ Q b := fun b hb hQ ↦
      Nat.find_min h' (h1 ▸ hb) ⟨b, rfl, hQ⟩
    constructor
    · rintro rfl
      exact .inl ⟨least_spec h, h2⟩
    · rintro (⟨h3, h4⟩ | ⟨-, h3⟩)
      · refine encode_injective (le_antisymm ?_ ?_)
        · exact not_lt.mp fun h5 ↦ h2 _ h5 h3
        · exact not_lt.mp fun h5 ↦ h4 _ h5 (least_spec h)
      · exact (h.elim h3).elim
  · have h1 : least Q = [] := by
      rw [least, dite_eq_right]
      rintro ⟨-, o, -, ho⟩
      exact h ⟨o, ho⟩
    rw [h1]
    refine ⟨fun h2 ↦ .inr ⟨h2.symm, not_exists.mp h⟩, ?_⟩
    rintro (⟨h2, -⟩ | ⟨h2, -⟩)
    exacts [(h ⟨_, h2⟩).elim, h2.symm]

/-- **Arithmetical choices.** The choice of the least list is arithmetical. -/
theorem ar_least (h𝒩 : ArithClosed 𝒩) {Q : α → List ℕ → Prop}
    (hQ : Ar 𝒩 fun p : α × List ℕ ↦ Q p.1 p.2) :
    Ar 𝒩 fun p : α × List ℕ ↦ least (Q p.1) = p.2 := by
  obtain ⟨F, hF, hFQ⟩ : ∃ F : α × List ℕ → Prop, Ar 𝒩 F ∧ ∀ a b, Q a b ↔ F (a, b) :=
    ⟨_, hQ, fun _ _ ↦ Iff.rfl⟩
  simp only [least_eq_iff, hFQ]
  arith h𝒩 [hF]

/-- The number of lists of a given length with entries from small sets. -/
theorem encard_lists_le {γ : Type*} {S : ℕ → Set γ} {m n : ℕ} (hS : ∀ j < n, (S j).encard ≤ m) :
    {t : List γ | t.length = n ∧ ∀ (j : ℕ) (b : γ), t[j]? = some b → b ∈ S j}.encard ≤
      (m ^ n : ℕ) := by
  induction n with
  | zero =>
    rw [pow_zero, Nat.cast_one, ← Set.encard_singleton ([] : List γ)]
    exact Set.encard_le_encard fun u hu ↦ List.length_eq_zero_iff.mp hu.1
  | succ n ih =>
    have hs : {t : List γ | t.length = n + 1 ∧ ∀ (j : ℕ) (b : γ), t[j]? = some b → b ∈ S j} ⊆
        (fun q : List γ × γ ↦ q.1 ++ [q.2]) ''
          ({t | t.length = n ∧ ∀ (j : ℕ) (b : γ), t[j]? = some b → b ∈ S j} ×ˢ S n) := by
      rintro u ⟨hl, hu⟩
      have hne : u ≠ [] := by rintro rfl; simp at hl
      have hu' := List.dropLast_append_getLast hne
      have hl' : u.dropLast.length = n := by rw [List.length_dropLast]; omega
      refine ⟨(u.dropLast, u.getLast hne), ⟨⟨hl', fun i d hd ↦ hu i d ?_⟩, ?_⟩, hu'⟩
      · rw [← hu', List.getElem?_append_left (List.getElem?_eq_some_iff.mp hd).1, hd]
      · refine hu n _ ?_
        conv_lhs => rw [← hu', ← hl']
        simp
    refine (Set.encard_le_encard hs).trans ((Set.encard_image_le _ _).trans ?_)
    rw [Set.encard_prod, pow_succ, Nat.cast_mul]
    exact mul_le_mul' (ih fun j hj ↦ hS j (by omega)) (hS n (by omega))

end Choice

/-! ### The choice of labels -/

/-- A notion of big sets of labels: large subsets of a set of labels contain sets which are big with
an exponent which is smaller by one. -/
def Thins (B : ℕ → ℕ → Finset ℕ → Prop) : Prop :=
  ∀ j ≥ 1, ∀ O A : Finset ℕ, A ⊆ O → A.Nonempty → O.card ≤ 16 * Num.C j * A.card →
    ∃ O' ⊆ A, O'.Nonempty ∧ ∀ n, B j (n + 1) O → B j n O'

/-- The set `D` of labels is a good choice at the node `u` for the list `τ` of strings. -/
structure IsCut (B : ℕ → ℕ → Finset ℕ → Prop) (O : List ℕ → Finset ℕ) (R : ℕ → List ℕ → Set Str)
    (e : ℕ → ℕ) (u : List ℕ) (τ : List (Option Str)) (D : Finset ℕ) : Prop where
  sub : D ⊆ O u
  ne : D.Nonempty
  kept : ∀ d ∈ D, Kept O R e τ u d
  big : ∀ n, B u.length (n + 1) (O u) → B u.length n D

variable {B : ℕ → ℕ → Finset ℕ → Prop} {O : List ℕ → Finset ℕ} {R : ℕ → List ℕ → Set Str}
  {e w : ℕ → ℕ}

/-- Good choices exist. -/
theorem Reads.exists_isCut (h : Reads O R e w) (hB : Thins B) {u : List ℕ} (hu : 1 ≤ u.length)
    {τ : List (Option Str)} (hτ : τ.length ≤ u.length + 1) : ∃ D, IsCut B O R e u τ D := by
  classical
  have hC : 2 ^ (u.length + 2) ≤ Num.C u.length := (fit_C hu).two_pow_le
  have h1 := h.card_kept hτ hC
  have h2 : ((O u).filter (Kept O R e τ u)).Nonempty := by
    rw [← Finset.card_pos]
    by_contra h0
    rw [Nat.eq_zero_of_not_pos h0, mul_zero] at h1
    exact absurd (h.ne u).card_pos (not_lt.mpr h1)
  obtain ⟨D, hD, hne, hb⟩ := hB _ hu (O u) _ (Finset.filter_subset _ _) h2 h1
  exact ⟨D, hD.trans (Finset.filter_subset _ _), hne, fun d hd ↦ (Finset.mem_filter.mp (hD hd)).2,
    hb⟩

variable {𝒩 : Set (Set ℕ)} {l : ℕ → ℕ} {Os : ℕ → List ℕ → Finset ℕ}
  {Rs : ℕ → ℕ → List ℕ → Set Str} {es ws : ℕ → ℕ → ℕ}

/-- The comparison of two real numbers in terms of rational numbers. -/
theorem le_mul_iff {x y : ℝ} (hy : 0 ≤ y) (m : ℕ) : x ≤ (1 + 1 / 2 ^ m) * y ↔
    ∀ a b : ℕ, (a : ℝ) ≤ b * x → ((a * 2 ^ m : ℕ) : ℝ) ≤ (b * (2 ^ m + 1) : ℕ) * y := by
  have hm : (0 : ℝ) < 2 ^ m := by positivity
  have h1 : (1 + 1 / 2 ^ m : ℝ) * 2 ^ m = 2 ^ m + 1 := by field_simp
  constructor
  · intro h a b hab
    push_cast
    have h2 := mul_le_mul_of_nonneg_left h (Nat.cast_nonneg (α := ℝ) b)
    calc (a : ℝ) * 2 ^ m ≤ b * ((1 + 1 / 2 ^ m) * y) * 2 ^ m :=
          mul_le_mul_of_nonneg_right (hab.trans h2) hm.le
      _ = b * ((1 + 1 / 2 ^ m) * 2 ^ m) * y := by ring
      _ = _ := by rw [h1]
  · intro h
    by_contra hc
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (not_le.mp hc)
    have hq0 : (0 : ℝ) < q := lt_of_le_of_lt (by positivity) hq1
    have hq0' : 0 < q := by exact_mod_cast hq0
    have hd : (0 : ℝ) < q.den := by exact_mod_cast q.den_pos
    have hn : ((q.num.toNat : ℕ) : ℝ) = q * q.den := by
      have h2 : ((q.num.toNat : ℕ) : ℤ) = q.num := Int.toNat_of_nonneg (Rat.num_pos.mpr hq0').le
      have h3 : (q.num : ℚ) = q * q.den := (Rat.mul_den_eq_num q).symm
      have h4 : ((q.num.toNat : ℕ) : ℚ) = q * q.den := by rw [← h3]; exact_mod_cast h2
      exact_mod_cast h4
    have h2 := h q.num.toNat q.den (by
      rw [hn, mul_comm]
      exact mul_le_mul_of_nonneg_left hq2.le hd.le)
    push_cast at h2
    rw [hn, ← h1] at h2
    have h3 : (q : ℝ) * (q.den * 2 ^ m) ≤ ((1 + 1 / 2 ^ m) * y) * (q.den * 2 ^ m) := by linarith
    exact absurd (le_of_mul_le_mul_right h3 (by positivity)) (not_le.mpr hq1)

/-- **The labels which are kept are arithmetical.** -/
theorem ReadsSeq.ar_kept (h : ReadsSeq 𝒩 l Os Rs es ws) (h𝒩 : ArithClosed 𝒩) :
    Ar 𝒩 fun p : (ℕ × List ℕ × List (Option Str)) × ℕ ↦
      Kept (Os p.1.1) (Rs p.1.1) (es p.1.1) p.1.2.2 p.1.2.1 p.2 := by
  obtain ⟨E, hE, hEe⟩ : ∃ E : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 E ∧ ∀ L j v, es L j = v ↔ E ((L, j), v) :=
    ⟨_, h.arE, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨S, hS, hSR⟩ : ∃ S : (ℕ × ℕ) × List ℕ × Str → Prop, Ar 𝒩 S ∧
    ∀ L j v σ, σ ∈ Rs L j v ↔ S ((L, j), v, σ) := ⟨_, h.arR, fun _ _ _ _ ↦ Iff.rfl⟩
  have hm := ar_le_meas h𝒩 (ι := ℕ × List (Option Str)) (O := fun i ↦ Os i.1)
    (G := fun i v ↦ Meets (Rs i.1) i.2 v)
    (h.arO.comp h𝒩 (f := fun p : (ℕ × List (Option Str)) × List ℕ × ℕ ↦ (p.1.1, p.2.1, p.2.2))
      (by arith h𝒩))
    (by
      simp only [Meets, hSR]
      arith h𝒩 [hS]) fun i ↦ (h.reads i.1).ne
  obtain ⟨M, hM, hMm⟩ : ∃ M : (ℕ × List (Option Str)) × (ℕ × ℕ) × ℕ × List ℕ → Prop, Ar 𝒩 M ∧
    ∀ (L : ℕ) (τ : List (Option Str)) (a b n : ℕ) (u : List ℕ),
      (a : ℝ) ≤ b * meas app (Os L) (Meets (Rs L) τ) n u ↔ M ((L, τ), (a, b), n, u) :=
    ⟨_, hm, fun _ _ _ _ _ _ ↦ Iff.rfl⟩
  have hl (L i v : ℕ) : latest (es L) i = v ↔
      (∀ j v' : ℕ, j ≤ i → E ((L, j), v') → v' ≤ v) ∧ ∃ j ≤ i, E ((L, j), v) := by
    simp only [← hEe]
    constructor
    · rintro rfl
      refine ⟨fun j v' hj hv ↦ hv ▸ le_latest hj, ?_⟩
      obtain ⟨j, hj, he⟩ := Finset.exists_mem_eq_sup (Finset.range (i + 1)) (by simp) (es L)
      exact ⟨j, by simpa [Nat.lt_succ_iff] using hj, he.symm⟩
    · rintro ⟨h1, j, hj, h2⟩
      exact le_antisymm (Finset.sup_le fun j hj ↦ h1 j _ (by simpa [Nat.lt_succ_iff] using hj) rfl)
        (h2 ▸ le_latest hj)
  have hmul : Primrec₂ fun a b : ℕ ↦ a * b := Primrec.nat_mul
  have happ : Primrec₂ app :=
    Primrec.list_append.comp .fst (Primrec.list_cons.comp .snd (.const []))
  have : Ar 𝒩 fun p : (ℕ × List ℕ × List (Option Str)) × ℕ ↦ ∃ v : ℕ,
      ((∀ j v' : ℕ, j ≤ p.1.2.1.length → E ((p.1.1, j), v') → v' ≤ v) ∧
        ∃ j ≤ p.1.2.1.length, E ((p.1.1, j), v)) ∧
      ∀ a b : ℕ, M ((p.1.1, p.1.2.2), (a, b), v - (p.1.2.1.length + 1), app p.1.2.1 p.2) →
        M ((p.1.1, p.1.2.2), (a * 2 ^ (p.1.2.1.length + 1), b * (2 ^ (p.1.2.1.length + 1) + 1)),
          v - p.1.2.1.length, p.1.2.1) := by
    arith h𝒩 [hE, hM, CreatureQSet.Num.primrec_pow, hmul, happ]
  refine this.of_iff fun p ↦ ?_
  simp only [← hl, ← hMm, exists_eq_left']
  rw [Kept, le_mul_iff mass_nonneg]
  simp only [mass, length_app]

/-- The chosen set of labels at the node `u` for the list `τ` of strings. -/
noncomputable def cut (B : ℕ → ℕ → Finset ℕ → Prop) (O : List ℕ → Finset ℕ)
    (R : ℕ → List ℕ → Set Str) (e : ℕ → ℕ) (u : List ℕ) (τ : List (Option Str)) : Finset ℕ :=
  (least fun o ↦ IsCut B O R e u τ o.toFinset).toFinset

/-- The chosen set of labels is a good choice. -/
theorem Reads.isCut_cut (h : Reads O R e w) (hB : Thins B) {u : List ℕ} (hu : 1 ≤ u.length)
    {τ : List (Option Str)} (hτ : τ.length ≤ u.length + 1) :
    IsCut B O R e u τ (cut B O R e u τ) := by
  obtain ⟨D, hD⟩ := h.exists_isCut hB hu hτ
  exact least_spec (Q := fun o ↦ IsCut B O R e u τ o.toFinset)
    ⟨D.toList, by rwa [Finset.toList_toFinset]⟩

/-- **The choice of labels is arithmetical.** -/
theorem ReadsSeq.ar_cut (h : ReadsSeq 𝒩 l Os Rs es ws) (h𝒩 : ArithClosed 𝒩)
    (hBA : Ar 𝒩 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset) :
    Ar 𝒩 fun p : (ℕ × List ℕ × List (Option Str)) × List ℕ ↦
      cut B (Os p.1.1) (Rs p.1.1) (es p.1.1) p.1.2.1 p.1.2.2 = p.2.toFinset := by
  classical
  let Q (a : ℕ × List ℕ × List (Option Str)) (o : List ℕ) : Prop :=
    IsCut B (Os a.1) (Rs a.1) (es a.1) a.2.1 a.2.2 o.toFinset
  obtain ⟨S, hS, hSO⟩ : ∃ S : ℕ × List ℕ × ℕ → Prop, Ar 𝒩 S ∧ ∀ L t d, d ∈ Os L t ↔ S (L, t, d) :=
    ⟨_, h.arO, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨K, hK, hKk⟩ : ∃ K : (ℕ × List ℕ × List (Option Str)) × ℕ → Prop, Ar 𝒩 K ∧
    ∀ L u τ d, Kept (Os L) (Rs L) (es L) τ u d ↔ K ((L, u, τ), d) :=
      ⟨_, h.ar_kept h𝒩, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Bl, hBl, hBb⟩ : ∃ Bl : ℕ × ℕ × List ℕ → Prop, Ar 𝒩 Bl ∧
    ∀ j n o, B j n (List.toFinset o) ↔ Bl (j, n, o) := ⟨_, hBA, fun _ _ _ ↦ Iff.rfl⟩
  have hQ : Ar 𝒩 fun p : (ℕ × List ℕ × List (Option Str)) × List ℕ ↦ Q p.1 p.2 := by
    have : Ar 𝒩 fun p : (ℕ × List ℕ × List (Option Str)) × List ℕ ↦
        (∀ d : ℕ, d ∈ p.2 → S (p.1.1, p.1.2.1, d)) ∧
          (∃ d : ℕ, d ∈ p.2) ∧ (∀ d : ℕ, d ∈ p.2 → K (p.1, d)) ∧
          ∀ (n : ℕ) (o : List ℕ), (∀ d : ℕ, (d ∈ o → S (p.1.1, p.1.2.1, d)) ∧
            (S (p.1.1, p.1.2.1, d) → d ∈ o)) → Bl (p.1.2.1.length, n + 1, o) →
              Bl (p.1.2.1.length, n, p.2) := by
      arith h𝒩 [hS, hK, hBl]
    refine this.of_iff fun ⟨⟨L, u, τ⟩, o⟩ ↦ ?_
    simp only [← hSO, ← hKk, ← hBb]
    constructor
    · rintro ⟨h1, ⟨d, hd⟩, h3, h4⟩
      refine ⟨fun d hd ↦ h1 d (List.mem_toFinset.mp hd), ⟨d, List.mem_toFinset.mpr hd⟩,
        fun d hd ↦ h3 d (List.mem_toFinset.mp hd), fun n hn ↦ h4 n (Os L u).toList (fun d ↦
          ⟨Finset.mem_toList.mp, Finset.mem_toList.mpr⟩) (by rwa [Finset.toList_toFinset])⟩
    · rintro ⟨h1, ⟨d, hd⟩, h3, h4⟩
      refine ⟨fun d hd ↦ h1 (List.mem_toFinset.mpr hd), ⟨d, List.mem_toFinset.mp hd⟩,
        fun d hd ↦ h3 d (List.mem_toFinset.mpr hd), fun n o ho hn ↦ h4 n ?_⟩
      have : o.toFinset = Os L u := Finset.ext fun d ↦ by
        rw [List.mem_toFinset]
        exact ⟨(ho d).1, (ho d).2⟩
      exact this ▸ hn
  obtain ⟨F, hF, hFf⟩ : ∃ F : (ℕ × List ℕ × List (Option Str)) × List ℕ → Prop, Ar 𝒩 F ∧
    ∀ a o, least (Q a) = o ↔ F (a, o) := ⟨_, ar_least h𝒩 hQ, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : (ℕ × List ℕ × List (Option Str)) × List ℕ ↦ ∃ o : List ℕ, F (p.1, o) ∧
      ∀ d : ℕ, (d ∈ o → d ∈ p.2) ∧ (d ∈ p.2 → d ∈ o) := by arith h𝒩 [hF]
  refine this.of_iff fun ⟨⟨L, u, τ⟩, o⟩ ↦ ?_
  simp only [← hFf, exists_eq_left']
  rw [Finset.ext_iff]
  simp only [cut, Q, List.mem_toFinset, iff_def]

/-! ### The fixed points -/

/-- The list `τ` contains only heavy strings at the level `i`. -/
def HeavyList (O : List ℕ → Finset ℕ) (R : ℕ → List ℕ → Set Str) (e : ℕ → ℕ) (i : ℕ)
    (τ : List (Option Str)) : Prop :=
  τ.length = i + 1 ∧ ∀ (j : ℕ) (σ : Str), τ[j]? = some (some σ) → Heavy O R e i j σ

/-- The list of the strings at the active places is a list of heavy strings. -/
theorem heavyList_actives {y : ℕ → Str} {k i : ℕ} : HeavyList O R e i (actives O R e y k i) :=
  ⟨length_actives, fun _ _ h ↦ (getElem?_actives.mp h).2 ▸ (getElem?_actives.mp h).1.2.2⟩

/-- There are few lists of heavy strings. -/
theorem Reads.encard_heavyList_le (h : Reads O R e w) (i : ℕ) :
    {τ | HeavyList O R e i τ}.encard ≤ ((heavyWidth w i + 1) ^ (i + 1) : ℕ) := by
  let S (j : ℕ) : Set (Option Str) := insert none (some '' {σ | Heavy O R e i j σ})
  refine (Set.encard_le_encard fun τ hτ ↦ ?_).trans (encard_lists_le (S := S) fun j hj ↦ ?_)
  · refine ⟨hτ.1, fun j b hb ↦ ?_⟩
    cases b with
    | none => exact .inl rfl
    | some σ => exact .inr ⟨σ, hτ.2 j σ hb, rfl⟩
  · refine (Set.encard_insert_le _ _).trans ?_
    rw [Nat.cast_add, Nat.cast_one]
    exact add_le_add_left ((Set.encard_image_le _ _).trans (h.encard_heavy_le (by omega))) 1

/-- The fixed points of the chosen sets of labels at the level `i`, for the first trees and lists of
heavy strings. The fixed points of a set `D` of labels are `F i D`. -/
def FixedAt (B : ℕ → ℕ → Finset ℕ → Prop) (F : ℕ → Finset ℕ → Set ℕ) (Os : ℕ → List ℕ → Finset ℕ)
    (Rs : ℕ → ℕ → List ℕ → Set Str) (es : ℕ → ℕ → ℕ)
    (D : ℕ → List ℕ → List (Option Str) → Finset ℕ) (i : ℕ) : Set ℕ :=
  {p | ∃ L ≤ i, ∃ u τ, Full u ∧ u.length = i ∧ HeavyList (Os L) (Rs L) (es L) i τ ∧
    B i 0 (D L u τ) ∧ p ∈ F i (D L u τ)}

/-- A bound for the number of fixed points. -/
def fixedWidth (w fx : ℕ → ℕ) (i : ℕ) : ℕ :=
  (i + 1) * (nodes i * ((heavyWidth w i + 1) ^ (i + 1) * fx i))

/-- The bound is narrow. -/
theorem narrow_fixedWidth {fx : ℕ → ℕ} (hw : Narrow w) (hf : Narrow fx) :
    Narrow (fixedWidth w fx) := by
  have h1 : Narrow fun i ↦ i + 1 := (narrow_two_pow 1).mono (.of_forall fun i ↦ by
    rw [pow_one]
    exact (Nat.le_succ (i + 1)).trans Nat.lt_two_pow_self.le)
  have h2 : Narrow fun i ↦ heavyWidth w i + 1 := ((narrow_heavyWidth hw).add
    (narrow_two_pow 0)).mono (.of_forall fun i ↦ Nat.add_le_add_left (Nat.one_le_two_pow) _)
  refine h1.mul (narrow_nodes.mul (((h2.pow 1).mono (.of_forall fun i ↦ ?_)).mul hf))
  exact Nat.pow_le_pow_right (Nat.succ_pos _) (by rw [pow_one]; omega)

/-- **There are few fixed points.** -/
theorem encard_fixedAt_le {fx : ℕ → ℕ} (h : ∀ L, Reads (Os L) (Rs L) (es L) w)
    {F : ℕ → Finset ℕ → Set ℕ} (hF : ∀ i D, B i 0 D → (F i D).encard ≤ fx i)
    (D : ℕ → List ℕ → List (Option Str) → Finset ℕ) (i : ℕ) :
    (FixedAt B F Os Rs es D i).encard ≤ fixedWidth w fx i := by
  classical
  have hu : {u : List ℕ | Full u ∧ u.length = i}.encard ≤ (nodes i : ℕ) := by
    refine (encard_full_le i).trans (Nat.cast_le.mpr (le_trans ?_ (prod_le_nodes i)))
    exact Finset.prod_le_prod_of_subset_of_one_le (Finset.range_mono (Nat.le_succ i))
      fun j _ _ ↦ labels_pos j
  have huf := Set.finite_of_encard_le_coe hu
  have hτf (L : ℕ) := Set.finite_of_encard_le_coe ((h L).encard_heavyList_le i)
  let F' (L : ℕ) (u : List ℕ) (τ : List (Option Str)) : Set ℕ :=
    {p | B i 0 (D L u τ) ∧ p ∈ F i (D L u τ)}
  have h1 : FixedAt B F Os Rs es D i ⊆ ⋃ L ∈ Finset.range (i + 1), ⋃ u ∈ huf.toFinset,
      ⋃ τ ∈ (hτf L).toFinset, F' L u τ := by
    rintro p ⟨L, hL, u, τ, h1, h2, h3, h4⟩
    simp only [Set.mem_iUnion]
    exact ⟨L, Finset.mem_range.mpr (by omega), u, huf.mem_toFinset.mpr ⟨h1, h2⟩, τ,
      (hτf L).mem_toFinset.mpr h3, h4⟩
  have key {ι : Type} (s : Finset ι) (f : ι → Set ℕ) (m n : ℕ) (hs : s.card ≤ m)
      (hf : ∀ a ∈ s, (f a).encard ≤ n) : (⋃ a ∈ s, f a).encard ≤ (m * n : ℕ) := by
    refine (Finset.set_encard_biUnion_le _ _).trans ((Finset.sum_le_card_nsmul _ _ _ hf).trans ?_)
    rw [nsmul_eq_mul, ← Nat.cast_mul]
    exact Nat.cast_le.mpr (Nat.mul_le_mul_right _ hs)
  refine (Set.encard_le_encard h1).trans (key _ _ _ _ (Finset.card_range _).le fun L _ ↦
    key _ _ _ _ ?_ fun u _ ↦ key _ _ _ _ ?_ fun τ _ ↦ ?_)
  · rw [huf.encard_eq_coe_toFinset_card] at hu
    exact_mod_cast hu
  · have := (h L).encard_heavyList_le i
    rw [(hτf L).encard_eq_coe_toFinset_card] at this
    exact_mod_cast this
  · by_cases hb : B i 0 (D L u τ)
    · exact (Set.encard_le_encard (show F' L u τ ⊆ F i (D L u τ) from fun _ hp ↦ hp.2)).trans
        (hF i _ hb)
    · have : F' L u τ = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun p hp ↦ hb hp.1
      rw [this, Set.encard_empty]
      exact zero_le

/-- **The fixed points are arithmetical.** -/
theorem ReadsSeq.ar_fixedAt (h : ReadsSeq 𝒩 l Os Rs es ws) (h𝒩 : ArithClosed 𝒩)
    (hBA : Ar 𝒩 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset) {F : ℕ → Finset ℕ → Set ℕ}
    (hFA : Ar 𝒩 fun p : ℕ × List ℕ × ℕ ↦ p.2.2 ∈ F p.1 p.2.1.toFinset)
    {D : ℕ → List ℕ → List (Option Str) → Finset ℕ}
    (hD : Ar 𝒩 fun p : (ℕ × List ℕ × List (Option Str)) × List ℕ ↦
      D p.1.1 p.1.2.1 p.1.2.2 = p.2.toFinset) :
    Ar 𝒩 fun p : ℕ × ℕ ↦ p.2 ∈ FixedAt B F Os Rs es D p.1 := by
  classical
  obtain ⟨H, hH, hHh⟩ : ∃ H : ℕ × ℕ × ℕ × Str → Prop, Ar 𝒩 H ∧
    ∀ L i j σ, Heavy (Os L) (Rs L) (es L) i j σ ↔ H (L, i, j, σ) :=
      ⟨_, h.ar_heavy h𝒩, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Bl, hBl, hBb⟩ : ∃ Bl : ℕ × ℕ × List ℕ → Prop, Ar 𝒩 Bl ∧
    ∀ j n o, B j n (List.toFinset o) ↔ Bl (j, n, o) := ⟨_, hBA, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨F', hF', hFf⟩ : ∃ F' : ℕ × List ℕ × ℕ → Prop, Ar 𝒩 F' ∧
    ∀ i o p, p ∈ F i (List.toFinset o) ↔ F' (i, o, p) := ⟨_, hFA, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨D', hD', hDd⟩ : ∃ D' : (ℕ × List ℕ × List (Option Str)) × List ℕ → Prop, Ar 𝒩 D' ∧
    ∀ L u τ o, D L u τ = List.toFinset o ↔ D' ((L, u, τ), o) := ⟨_, hD, fun _ _ _ _ ↦ Iff.rfl⟩
  have hU := ar_full h𝒩
  have : Ar 𝒩 fun p : ℕ × ℕ ↦ ∃ L ≤ p.1, ∃ (u : List ℕ) (τ : List (Option Str)), Full u ∧
      u.length = p.1 ∧ (τ.length = p.1 + 1 ∧ ∀ (j : ℕ) (σ : Str), τ[j]? = some (some σ) →
        H (L, p.1, j, σ)) ∧ ∃ o : List ℕ, D' ((L, u, τ), o) ∧ Bl (p.1, 0, o) ∧
          F' (p.1, o, p.2) := by
    arith h𝒩 [hH, hBl, hF', hD', hU]
  refine this.of_iff fun p ↦ exists_congr fun L ↦ and_congr_right fun _ ↦ exists_congr fun u ↦
    exists_congr fun τ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  simp only [HeavyList, hHh]
  refine and_congr_right fun _ ↦ ?_
  simp only [← hDd, ← hBb, ← hFf]
  constructor
  · rintro ⟨o, h1, h2⟩
    rwa [h1]
  · exact fun h1 ↦ ⟨(D L u τ).toList, by rw [Finset.toList_toFinset],
      by rwa [Finset.toList_toFinset]⟩

end TopologyByExample.Forcing.PointKept
