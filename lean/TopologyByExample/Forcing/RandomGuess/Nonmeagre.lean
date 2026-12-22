/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Points
import Mathlib.Algebra.Order.Group.Indicator
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Set.Finite.List

/-!
# Families of sets which guess sequences of light sets are not meagre

Let `𝒱 ⊆ 𝒲` be two arithmetically closed families of sets of natural numbers. Assume that for each
sequence of sets of strings which is chosen in `𝒲` from a double sequence in `𝒱`, and whose `n`-th
term has weight at most `2⁻ⁿ`, some set of finite weight in `𝒱` contains infinitely many terms. Then
every sequence of nowhere dense trees in `𝒲` is avoided by a point in `𝒱`.

If each set of strings of finite weight in `𝒲` is passed by a point in `𝒱`, then every point in `𝒲`
belongs to a nowhere dense tree in `𝒱`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.RandomGuess

open PartitionTight Encodable
open scoped ENNReal

variable {𝒩 𝒱 𝒲 : Set (Set ℕ)} {α β : Type*} [Primcodable α] [Primcodable β]

/-! ### Choice -/

/-- **Dependent choice** with a given first value. -/
theorem exists_rec (h𝒩 : ArithClosed 𝒩) {R : ℕ → β → β → Prop}
    (hR : Ar 𝒩 fun p : ℕ × β × β ↦ R p.1 p.2.1 p.2.2) (h : ∀ j b, ∃ b', R j b b') (b₀ : β) :
    ∃ f : ℕ → β, f 0 = b₀ ∧ (∀ j, R j (f j) (f (j + 1))) ∧ Ar 𝒩 fun p : ℕ × β ↦ f p.1 = p.2 := by
  let R' (j v v' : ℕ) : Prop := ∃ b' : β, v' = encode b' + 1 ∧ (v = 0 → b' = b₀) ∧
    ∀ b : β, v = encode b + 1 → R (j - 1) b b'
  have hR' : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ R' p.1 p.2.1 p.2.2 := by
    obtain ⟨Q, hQ, h'⟩ : ∃ Q : ℕ × β × β → Prop, Ar 𝒩 Q ∧ ∀ j b b', R j b b' ↔ Q (j, b, b') :=
      ⟨_, hR, fun _ _ _ ↦ Iff.rfl⟩
    have h0 : Primrec fun _ : (ℕ × ℕ × ℕ) × β ↦ b₀ := .const _
    simp only [R', h']
    arith h𝒩 [hQ, Primrec.nat_sub, h0]
  obtain ⟨F, h0, hF, hFA⟩ := Ar.exists_seq h𝒩 hR' fun j v ↦ by
    by_cases hv : ∃ b : β, v = encode b + 1
    · obtain ⟨b, rfl⟩ := hv
      obtain ⟨b', hb'⟩ := h (j - 1) b
      exact ⟨_, b', rfl, fun h ↦ by omega, fun c hc ↦ encode_injective (by omega : encode b =
        encode c) ▸ hb'⟩
    · exact ⟨_, b₀, rfl, fun _ ↦ rfl, fun b hb ↦ (hv ⟨b, hb⟩).elim⟩
  choose f hf hf0 hfs using hF
  refine ⟨f, hf0 0 h0, fun j ↦ by simpa using hfs (j + 1) (f j) (hf j), ?_⟩
  have := hFA.comp h𝒩 (f := fun p : ℕ × β ↦ (p.1 + 1, encode p.2 + 1)) (by arith h𝒩)
  refine this.of_iff fun ⟨j, b⟩ ↦ ?_
  simp [hf]

/-- **Choice** for an arithmetical relation. -/
theorem exists_choice (h𝒩 : ArithClosed 𝒩) {R : ℕ → β → Prop}
    (hR : Ar 𝒩 fun p : ℕ × β ↦ R p.1 p.2) (h : ∀ j, ∃ b, R j b) :
    ∃ f : ℕ → β, (∀ j, R j (f j)) ∧ Ar 𝒩 fun p : ℕ × β ↦ f p.1 = p.2 := by
  obtain ⟨b₀, hb₀⟩ := h 0
  obtain ⟨f, h0, hf, hfA⟩ := exists_rec h𝒩 (R := fun j _ b ↦ R (j + 1) b)
    (hR.comp h𝒩 (f := fun p : ℕ × β × β ↦ (p.1 + 1, p.2.2)) (by arith h𝒩))
    (fun j _ ↦ h (j + 1)) b₀
  refine ⟨f, fun j ↦ ?_, hfA⟩
  cases j with
  | zero => exact h0 ▸ hb₀
  | succ j => exact hf j

/-! ### Weights -/

/-- The weight of the image under a map which lengthens all strings by the same amount. -/
theorem weight_image {f : Str → Str} (hf : Function.Injective f) {k : ℕ}
    (hk : ∀ s, (f s).length = s.length + k) (T : Set Str) :
    weight (f '' T) = weight T * 2⁻¹ ^ k := by
  unfold weight
  rw [← tsum_subtype, ← tsum_subtype,
    tsum_image (fun s : Str ↦ (2⁻¹ : ℝ≥0∞) ^ s.length) hf.injOn, ← ENNReal.tsum_mul_right]
  exact tsum_congr fun s ↦ by rw [hk, pow_add]

/-- The sum of the weights of pairwise disjoint subsets. -/
theorem tsum_weight_le {ι : Type*} {D : ι → Set Str} {S : Set Str}
    (hd : ∀ i j s, s ∈ D i → s ∈ D j → i = j) (hS : ∀ i, D i ⊆ S) :
    ∑' i, weight (D i) ≤ weight S := by
  unfold weight
  rw [tsum_comm]
  refine tsum_le_tsum fun s ↦ ?_
  by_cases h : ∃ i, s ∈ D i
  · obtain ⟨i, hi⟩ := h
    rw [tsum_eq_single i fun j hj ↦ Set.indicator_of_notMem (fun h ↦ hj (hd _ _ _ h hi)) _]
    exact Set.indicator_le_indicator_of_subset (hS i) (fun _ ↦ zero_le) s
  · push Not at h
    simp [h]

/-- The weight of a level. -/
theorem weight_level (L : ℕ) : weight {s | s.length = L} = 1 := by
  induction L with
  | zero =>
    unfold weight
    rw [tsum_eq_single [] fun s hs ↦ Set.indicator_of_notMem (by simpa using hs) _]
    simp
  | succ L ih =>
    have hi (b : Bool) : Function.Injective fun s : Str ↦ b :: s := fun _ _ h ↦ by simpa using h
    have hw (b : Bool) := weight_image (hi b) (k := 1) (fun s ↦ by simp) {s | s.length = L}
    simp only [ih, one_mul, pow_one] at hw
    have hu : {s : Str | s.length = L + 1} = ⋃ b : Bool, (fun s : Str ↦ b :: s) ''
        {s | s.length = L} := by
      ext s
      cases s with
      | nil => simp
      | cons b s => cases b <;> simp
    refine le_antisymm ?_ ?_
    · rw [hu]
      refine (weight_iUnion_le _).trans ?_
      simp only [hw, tsum_bool]
      rw [ENNReal.inv_two_add_inv_two]
    · have := tsum_weight_le (S := {s : Str | s.length = L + 1})
        (D := fun b : Bool ↦ (fun s : Str ↦ b :: s) '' {s | s.length = L}) (by
          rintro i j s ⟨t, -, rfl⟩ ⟨t', -, h⟩
          exact (List.cons.inj h).1.symm) (by
          rintro i s ⟨t, ht, rfl⟩
          simpa using ht)
      simp only [hw, tsum_bool, ENNReal.inv_two_add_inv_two] at this
      exact this

/-- Pairwise disjoint sets of strings of the same weight `2⁻ⁿ`. -/
def block (n c : ℕ) : Set Str := {s | s.length = n + Nat.pair n c ∧
  ∀ i : ℕ, i < n → s[i]? = some false}

/-- The weight of the block. -/
theorem weight_block (n c : ℕ) : weight (block n c) = 2⁻¹ ^ n := by
  have h : block n c = (fun t : Str ↦ List.replicate n false ++ t) ''
      {s | s.length = Nat.pair n c} := by
    ext s
    constructor
    · rintro ⟨hl, hs⟩
      refine ⟨s.drop n, by simp [hl], ?_⟩
      have : s.take n = List.replicate n false := by
        refine List.ext_getElem? fun i ↦ ?_
        by_cases hi : i < n
        · rw [List.getElem?_take_of_lt hi, hs i hi]
          simp [hi]
        · rw [List.getElem?_eq_none (by simp; omega), List.getElem?_eq_none (by simp; omega)]
      simp only [← this, List.take_append_drop]
    · rintro ⟨t, ht, rfl⟩
      have ht : t.length = Nat.pair n c := ht
      refine ⟨by simp [ht], fun i hi ↦ ?_⟩
      rw [List.getElem?_append_left (by simpa using hi)]
      simp [hi]
  rw [h, weight_image (fun _ _ h ↦ by simpa using h) (k := n) (fun s ↦ by simp [add_comm]),
    weight_level, one_mul]

/-- Only few of the blocks are contained in a set of finite weight. -/
theorem card_block_le {S : Set Str} {C n : ℕ} (hS : weight S ≤ C) (hn : C ≤ 2 ^ n) (F : Finset ℕ)
    (hF : ∀ c ∈ F, block n c ⊆ S) : F.card ≤ 4 ^ n := by
  have h1 := tsum_weight_le (D := fun c : F ↦ block n c) (S := S) (fun c c' s h h' ↦ by
    have h := h.1.symm.trans h'.1
    exact Subtype.ext (Nat.pair_eq_pair.mp (by omega : Nat.pair n c = Nat.pair n c')).2)
    fun c ↦ hF c c.property
  simp only [weight_block, tsum_fintype, Finset.sum_const, Finset.card_univ, Fintype.card_coe,
    nsmul_eq_mul] at h1
  have h2 : (F.card : ℝ≥0∞) ≤ C * 2 ^ n := by
    calc (F.card : ℝ≥0∞) = F.card * 2⁻¹ ^ n * 2 ^ n := by
          rw [mul_assoc, ← mul_pow, ENNReal.inv_mul_cancel (by simp) (by simp), one_pow, mul_one]
      _ ≤ C * 2 ^ n := by gcongr; exact h1.trans hS
  have h3 : F.card ≤ C * 2 ^ n := by exact_mod_cast h2
  refine h3.trans ((Nat.mul_le_mul_right _ hn).trans (le_of_eq ?_))
  rw [← mul_pow]
  rfl

/-! ### Guessing -/

/-- The family `𝒱` guesses the sequences of light sets given by `𝒲`. -/
structure Guesses (𝒱 𝒲 : Set (Set ℕ)) : Prop where
  left : ArithClosed 𝒱
  right : ArithClosed 𝒲
  sub : 𝒱 ⊆ 𝒲
  pass : ∀ T : Set Str, (Ar 𝒲 fun s ↦ s ∈ T) → weight T ≠ ∞ →
    ∃ y : ℕ → Bool, (Ar 𝒱 fun i ↦ y i = true) ∧ Passes y T
  catch_ : ∀ F : ℕ → ℕ → Set Str, (Ar 𝒱 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ F p.1.1 p.1.2) →
    (∀ n c, weight (F n c) ≤ 2⁻¹ ^ n) → ∀ g : ℕ → ℕ, (Ar 𝒲 fun p : ℕ × ℕ ↦ g p.1 = p.2) →
    ∃ S : Set Str, (Ar 𝒱 fun s ↦ s ∈ S) ∧ weight S ≠ ∞ ∧ ∀ k : ℕ, ∃ n ≥ k, F n (g n) ⊆ S

namespace Guesses

/-- Arithmetical properties for the smaller family. -/
theorem lift (h : Guesses 𝒱 𝒲) {R : α → Prop} (hR : Ar 𝒱 R) : Ar 𝒲 R := h.sub hR

/-- Every function in `𝒲` agrees infinitely often with a partial function in `𝒱`. -/
theorem exists_agree (h : Guesses 𝒱 𝒲) {g : ℕ → ℕ} (hg : Ar 𝒲 fun p : ℕ × ℕ ↦ g p.1 = p.2) :
    ∃ X : ℕ → ℕ → Prop, (Ar 𝒱 fun p : ℕ × ℕ ↦ X p.1 p.2) ∧
      (∀ i v v', X i v → X i v' → v = v') ∧ ∀ k : ℕ, ∃ i ≥ k, X i (g i) := by
  classical
  have h𝒱 := h.left
  have h𝒲 := h.right
  have h4 : Primrec fun n : ℕ ↦ 4 ^ n :=
    (Primrec.nat_mul.comp primrec_two_pow primrec_two_pow).of_eq fun n ↦
      (mul_pow 2 2 n).symm
  obtain ⟨L, hL, hLA⟩ := exists_choice (β := List ℕ) h𝒲
    (R := fun n L ↦ ∀ j v : ℕ, j < 4 ^ n → g (Nat.pair n j) = v → L[j]? = some v) (by
      obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒲 Q ∧ ∀ i v, g i = v ↔ Q (i, v) :=
        ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
      simp only [hQ']
      arith h𝒲 [hQ, h4, Primrec₂.natPair])
    fun n ↦ ⟨(List.range (4 ^ n)).map fun j ↦ g (Nat.pair n j), fun j v hj hv ↦ by simp [hj, hv]⟩
  have hbA : Ar 𝒱 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ block p.1.1 p.1.2 := by
    simp only [block, Set.mem_ofPred_eq]
    arith h𝒱 [Primrec₂.natPair, Primrec.nat_add]
  obtain ⟨S, hS, hSw, hSc⟩ := h.catch_ block hbA (fun n c ↦ (weight_block n c).le)
    (fun n ↦ encode (L n)) (by
      obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × List ℕ → Prop, Ar 𝒲 Q ∧ ∀ i v, L i = v ↔ Q (i, v) :=
        ⟨_, hLA, fun _ _ ↦ Iff.rfl⟩
      have : Ar 𝒲 fun p : ℕ × ℕ ↦ ∃ l : List ℕ, Q (p.1, l) ∧ encode l = p.2 := by arith h𝒲 [hQ]
      exact this.of_iff fun p ↦ by simp [← hQ'])
  let H (n c : ℕ) : Prop := block n c ⊆ S
  have hH : Ar 𝒱 fun p : ℕ × ℕ ↦ H p.1 p.2 := by
    obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar 𝒱 Q ∧
      ∀ i v s, s ∈ block i v ↔ Q ((i, v), s) := ⟨_, hbA, fun _ _ _ ↦ Iff.rfl⟩
    have : Ar 𝒱 fun p : ℕ × ℕ ↦ ∀ s : Str, Q ((p.1, p.2), s) → s ∈ S := by arith h𝒱 [hQ, hS]
    exact this.of_iff fun p ↦ forall_congr' fun s ↦ by rw [← hQ']
  let I (n j c : ℕ) : Prop := H n c ∧ ∃ l : List ℕ, l.length = j ∧
    (∀ a b : ℕ, a < b → b < l.length → ¬ l[a]? = l[b]?) ∧ ∀ c' : ℕ, c' ∈ l → c' < c ∧ H n c'
  let J (n j c : ℕ) : Prop := I n j c ∧ ∀ l : List ℕ, l.length = j + 1 →
    (∀ a b : ℕ, a < b → b < l.length → ¬ l[a]? = l[b]?) → ∃ c' : ℕ, c' ∈ l ∧ ¬ (c' < c ∧ H n c')
  have hJu {n j c c' : ℕ} (hc : J n j c) (hc' : J n j c') : c = c' := by
    have key {c c' : ℕ} (hc : J n j c) (hc' : J n j c') : ¬ c < c' := fun hlt ↦ by
      obtain ⟨⟨h1, l, hl, hln, hlH⟩, -⟩ := hc
      have hn := List.nodup_iff_getElem?_ne_getElem?.mpr hln
      obtain ⟨d, hd, hd'⟩ := hc'.2 (c :: l) (by simp [hl])
        (List.nodup_iff_getElem?_ne_getElem?.mp
          (List.nodup_cons.mpr ⟨fun h ↦ (hlH c h).1.false, hn⟩))
      rcases List.mem_cons.mp hd with rfl | hd
      · exact hd' ⟨hlt, h1⟩
      · exact hd' ⟨(hlH d hd).1.trans hlt, (hlH d hd).2⟩
    exact le_antisymm (not_lt.mp (key hc' hc)) (not_lt.mp (key hc hc'))
  refine ⟨fun i v ↦ ∃ l : List ℕ, J i.unpair.1 i.unpair.2 (encode l) ∧ l[i.unpair.2]? = some v,
    ?_, fun i v v' ⟨l, hl, hv⟩ ⟨l', hl', hv'⟩ ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒱 Q ∧ ∀ i v, H i v ↔ Q (i, v) :=
      ⟨_, hH, fun _ _ ↦ Iff.rfl⟩
    simp only [J, I, hQ']
    arith h𝒱 [hQ, Primrec.unpair]
  · obtain rfl := encode_injective (hJu hl hl')
    exact Option.some.inj (hv.symm.trans hv')
  · obtain ⟨C, hC⟩ := ENNReal.exists_nat_gt hSw
    obtain ⟨n, hn, hnS⟩ := hSc (max k C)
    have hCn : C ≤ 2 ^ n := (le_trans (le_max_right _ _) hn).trans Nat.lt_two_pow_self.le
    let F : Finset ℕ := (Finset.range (encode (L n))).filter (H n)
    have hF : F.card + 1 ≤ 4 ^ n := by
      rw [← Finset.card_insert_of_notMem (s := F) (a := encode (L n)) (by simp [F])]
      refine card_block_le hC.le hCn _ fun c hc ↦ ?_
      rcases Finset.mem_insert.mp hc with rfl | hc
      · exact hnS
      · exact (Finset.mem_filter.mp hc).2
    refine ⟨Nat.pair n F.card, ((le_max_left _ _).trans hn).trans (Nat.left_le_pair _ _), L n, ?_,
      ?_⟩
    · rw [Nat.unpair_pair]
      refine ⟨⟨hnS, F.toList, by simp, List.nodup_iff_getElem?_ne_getElem?.mp F.nodup_toList,
        fun c hc ↦ by simpa [F] using hc⟩, fun l hl hln ↦ ?_⟩
      by_contra! hc
      have hn := List.nodup_iff_getElem?_ne_getElem?.mpr hln
      have : l.toFinset ⊆ F := fun c h ↦ by simpa [F] using hc c (by simpa using h)
      have := Finset.card_le_card this
      rw [List.toFinset_card_of_nodup hn] at this
      dsimp at hl
      omega
    · rw [Nat.unpair_pair]
      exact hL n _ _ (by omega) rfl

/-- The functions in `𝒱` are not dominated by a function in `𝒲`. -/
theorem exists_ge (h : Guesses 𝒱 𝒲) {g : ℕ → ℕ} (hg : Ar 𝒲 fun p : ℕ × ℕ ↦ g p.1 = p.2) :
    ∃ φ : ℕ → ℕ, (Ar 𝒱 fun p : ℕ × ℕ ↦ φ p.1 = p.2) ∧ Monotone φ ∧ (∀ n, n < φ n) ∧
      ∀ k : ℕ, ∃ n ≥ k, g n ≤ φ n := by
  have h𝒱 := h.left
  obtain ⟨X, hX, hXu, hXk⟩ := h.exists_agree hg
  obtain ⟨φ, h0, hφ, hφA⟩ := exists_rec h𝒱 (β := ℕ) (b₀ := 1)
    (R := fun j b b' ↦ b ≤ b' ∧ j + 1 < b' ∧ ∀ w, X (j + 1) w → w ≤ b') (by
      obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒱 Q ∧ ∀ i v, X i v ↔ Q (i, v) :=
        ⟨_, hX, fun _ _ ↦ Iff.rfl⟩
      simp only [hQ']
      arith h𝒱 [hQ]) fun j b ↦ by
        by_cases hw : ∃ w, X (j + 1) w
        · obtain ⟨w, hw⟩ := hw
          exact ⟨b + j + 2 + w, by omega, by omega, fun w' hw' ↦ by
            rw [hXu _ _ _ hw' hw]; omega⟩
        · exact ⟨b + j + 2, by omega, by omega, fun w hw' ↦ (hw ⟨w, hw'⟩).elim⟩
  refine ⟨φ, hφA, monotone_nat_of_le_succ fun j ↦ (hφ j).1, fun n ↦ ?_, fun k ↦ ?_⟩
  · cases n with
    | zero => omega
    | succ n => exact (hφ n).2.1
  · obtain ⟨n, hn, hnX⟩ := hXk (k + 1)
    obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    exact ⟨n + 1, by omega, (hφ n).2.2 _ hnX⟩

/-- There is a partition into intervals in `𝒱` such that infinitely many intervals are long. -/
theorem exists_grid (h : Guesses 𝒱 𝒲) {g : ℕ → ℕ} (hg : Ar 𝒲 fun p : ℕ × ℕ ↦ g p.1 = p.2)
    (hm : Monotone g) : ∃ f : ℕ → ℕ, (Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2) ∧ StrictMono f ∧
      ∀ k : ℕ, ∃ m ≥ k, g (f m) ≤ f (m + 1) := by
  have h𝒱 := h.left
  have h𝒲 := h.right
  obtain ⟨φ, hφA, hφm, hφ, hφg⟩ := h.exists_ge (g := fun n ↦ g (g n)) (by
    obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒲 Q ∧ ∀ i v, g i = v ↔ Q (i, v) :=
      ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒲 fun p : ℕ × ℕ ↦ ∃ w : ℕ, Q (p.1, w) ∧ Q (w, p.2) := by arith h𝒲 [hQ]
    exact this.of_iff fun p ↦ by simp [← hQ'])
  obtain ⟨f, h0, hf, hfA⟩ := exists_rec h𝒱 (β := ℕ) (b₀ := 0) (R := fun _ b b' ↦ φ b = b')
    (hφA.comp h𝒱 (f := fun p : ℕ × ℕ × ℕ ↦ (p.2.1, p.2.2)) (by arith h𝒱)) fun _ b ↦ ⟨_, rfl⟩
  have hfm : StrictMono f := strictMono_nat_of_lt_succ fun m ↦ hf m ▸ hφ (f m)
  refine ⟨f, hfA, hfm, fun k ↦ ?_⟩
  obtain ⟨n, hn, hng⟩ := hφg (f k)
  obtain ⟨m, hm1, hm2⟩ : ∃ m, f m ≤ n ∧ n < f (m + 1) := by
    clear hn hng
    induction n with
    | zero => exact ⟨0, by omega, by have := hfm Nat.zero_lt_one; simpa [h0] using this⟩
    | succ n ih =>
      obtain ⟨m, h1, h2⟩ := ih
      by_cases h : n + 1 < f (m + 1)
      · exact ⟨m, by omega, h⟩
      · exact ⟨m + 1, by omega, by have := hfm (by omega : m + 1 < m + 1 + 1); omega⟩
  have hkm : k ≤ m := Nat.lt_succ_iff.mp (hfm.lt_iff_lt.mp (hn.trans_lt hm2))
  by_cases hc : g (f m) ≤ f (m + 1)
  · exact ⟨m, hkm, hc⟩
  · refine ⟨m + 1, by omega, ?_⟩
    have h1 : f (m + 1) ≤ g n := by have := hm hm1; omega
    exact (hm h1).trans (hng.trans ((hφm hm2.le).trans (hf (m + 1)).le))

/-- The first components of a list of pairs are pairwise different. -/
def Separate (l : List (ℕ × Str)) : Prop :=
  ∀ a b : ℕ, a < b → b < l.length → ¬ (l.map Prod.fst)[a]? = (l.map Prod.fst)[b]?

private theorem separate_iff {l : List (ℕ × Str)} : Separate l ↔ (l.map Prod.fst).Nodup := by
  rw [List.nodup_iff_getElem?_ne_getElem?]
  simp [Separate]

/-- **Guessing on an infinite set.** A sequence of strings in `𝒲` agrees at infinitely many members
of a given infinite set in `𝒲` with a partial sequence in `𝒱`. -/
theorem exists_agree_on (h : Guesses 𝒱 𝒲) {A : ℕ → Prop} (hA : Ar 𝒲 A)
    (hAi : ∀ k : ℕ, ∃ m ≥ k, A m) {v : ℕ → Str} (hv : Ar 𝒲 fun p : ℕ × Str ↦ v p.1 = p.2) :
    ∃ Y : ℕ → Str → Prop, (Ar 𝒱 fun p : ℕ × Str ↦ Y p.1 p.2) ∧
      (∀ m w w', Y m w → Y m w' → w = w') ∧ ∀ k : ℕ, ∃ m ≥ k, A m ∧ Y m (v m) := by
  classical
  have h𝒱 := h.left
  have h𝒲 := h.right
  have hfst : Primrec fun l : List (ℕ × Str) ↦ l.map Prod.fst :=
    Primrec.list_map .id (Primrec.fst.comp₂ Primrec₂.right)
  have hsep (𝒩 : Set (Set ℕ)) (h𝒩 : ArithClosed 𝒩) : Ar 𝒩 Separate := by
    unfold Separate
    arith h𝒩 [hfst]
  obtain ⟨L, hL, hLA⟩ := exists_choice (β := List (ℕ × Str)) h𝒲
    (R := fun i L ↦ L.length = i + 1 ∧ Separate L ∧
      ∀ p : ℕ × Str, p ∈ L → i ≤ p.1 ∧ A p.1 ∧ v p.1 = p.2) (by
      obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒲 Q ∧ ∀ i w, v i = w ↔ Q (i, w) :=
        ⟨_, hv, fun _ _ ↦ Iff.rfl⟩
      have := hsep 𝒲 h𝒲
      simp only [hQ']
      arith h𝒲 [hQ, hA, this]) fun i ↦ by
    have key (n : ℕ) : ∃ L : List (ℕ × Str), L.length = n ∧ Separate L ∧
        ∀ p, p ∈ L → i ≤ p.1 ∧ A p.1 ∧ v p.1 = p.2 := by
      induction n with
      | zero => exact ⟨[], rfl, by simp [Separate], by simp⟩
      | succ n ih =>
        obtain ⟨L, hl, hs, hL⟩ := ih
        obtain ⟨m, hm, hmA⟩ := hAi (i + (L.map Prod.fst).sum + 1)
        refine ⟨(m, v m) :: L, by simp [hl], separate_iff.mpr ?_, fun p hp ↦ ?_⟩
        · refine List.nodup_cons.mpr ⟨fun h ↦ ?_, separate_iff.mp hs⟩
          have := List.le_sum_of_mem h
          dsimp at this
          omega
        · rcases List.mem_cons.mp hp with rfl | hp
          · exact ⟨by dsimp; omega, hmA, rfl⟩
          · exact hL p hp
    exact key (i + 1)
  obtain ⟨X, hX, hXu, hXk⟩ := h.exists_agree (g := fun i ↦ encode (L i)) (by
    obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × List (ℕ × Str) → Prop, Ar 𝒲 Q ∧ ∀ i v, L i = v ↔ Q (i, v) :=
      ⟨_, hLA, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒲 fun p : ℕ × ℕ ↦ ∃ l : List (ℕ × Str), Q (p.1, l) ∧ encode l = p.2 := by
      arith h𝒲 [hQ]
    exact this.of_iff fun p ↦ by simp [← hQ'])
  obtain ⟨P, h0, hP, hPA⟩ := exists_rec h𝒱 (β := List (ℕ × Str)) (b₀ := [])
    (R := fun j b b' ↦ b.length = j → ∃ p : ℕ × Str, b' = p :: b ∧
      (∀ q : ℕ × Str, q ∈ b → ¬ q.1 = p.1) ∧
      ∀ l : List (ℕ × Str), X j (encode l) → l.length = j + 1 → Separate l → p ∈ l) (by
      obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒱 Q ∧ ∀ i v, X i v ↔ Q (i, v) :=
        ⟨_, hX, fun _ _ ↦ Iff.rfl⟩
      have := hsep 𝒱 h𝒱
      simp only [hQ']
      arith h𝒱 [hQ, this]) fun j b ↦ by
    by_cases hl : ∃ l : List (ℕ × Str), X j (encode l) ∧ l.length = j + 1 ∧ Separate l
    · obtain ⟨l, hlX, hll, hls⟩ := hl
      by_cases hb : b.length = j
      · obtain ⟨p, hp, hpb⟩ : ∃ p ∈ l, ∀ q ∈ b, ¬ q.1 = p.1 := by
          by_contra! hc
          have h1 : l.map Prod.fst ⊆ b.map Prod.fst := fun m hm ↦ by
            obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hm
            obtain ⟨q, hq, h⟩ := hc p hp
            exact List.mem_map.mpr ⟨q, hq, h⟩
          have := ((separate_iff.mp hls).subperm h1).length_le
          simp only [List.length_map] at this
          omega
        exact ⟨p :: b, fun _ ↦ ⟨p, rfl, hpb, fun l' hl' _ _ ↦
          encode_injective (hXu _ _ _ hlX hl') ▸ hp⟩⟩
      · exact ⟨[], fun h ↦ (hb h).elim⟩
    · refine ⟨((b.map Prod.fst).sum + 1, []) :: b, fun _ ↦ ⟨_, rfl, fun q hq he ↦ ?_,
        fun l h1 h2 h3 ↦ (hl ⟨l, h1, h2, h3⟩).elim⟩⟩
      have := List.le_sum_of_mem (List.mem_map_of_mem (f := Prod.fst) hq)
      dsimp at he
      omega
  have hlen (j : ℕ) : (P j).length = j := by
    induction j with
    | zero => simp [h0]
    | succ j ih =>
      obtain ⟨p, hp, -⟩ := hP j ih
      simp [hp, ih]
  have hsub {i j : ℕ} (hij : i ≤ j) : P i ⊆ P j := by
    induction hij with
    | refl => exact fun _ h ↦ h
    | step _ ih =>
      obtain ⟨p, hp, -⟩ := hP _ (hlen _)
      rw [hp]
      exact fun x hx ↦ List.mem_cons_of_mem _ (ih hx)
  have huniq (j : ℕ) : ∀ p ∈ P j, ∀ q ∈ P j, p.1 = q.1 → p = q := by
    induction j with
    | zero => simp [h0]
    | succ j ih =>
      obtain ⟨p, hp, hpn, -⟩ := hP j (hlen j)
      rw [hp]
      intro a ha b hb hab
      rcases List.mem_cons.mp ha with h1 | h1 <;> rcases List.mem_cons.mp hb with h2 | h2
      · exact h1.trans h2.symm
      · exact (hpn b h2 (h1 ▸ hab.symm)).elim
      · exact (hpn a h1 (h2 ▸ hab)).elim
      · exact ih a h1 b h2 hab
  refine ⟨fun m w ↦ ∃ j, (m, w) ∈ P j, ?_, fun m w w' ⟨j, hj⟩ ⟨j', hj'⟩ ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × List (ℕ × Str) → Prop, Ar 𝒱 Q ∧ ∀ i v, P i = v ↔ Q (i, v) :=
      ⟨_, hPA, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒱 fun p : ℕ × Str ↦ ∃ (j : ℕ) (l : List (ℕ × Str)), Q (j, l) ∧ (p.1, p.2) ∈ l := by
      arith h𝒱 [hQ]
    exact this.of_iff fun p ↦ by simp [← hQ']
  · exact (Prod.mk.inj (huniq (max j j') _ (hsub (le_max_left _ _) hj) _
      (hsub (le_max_right _ _) hj') rfl)).2
  · obtain ⟨i, hi, hiX⟩ := hXk k
    obtain ⟨p, hp, -, hpl⟩ := hP i (hlen i)
    obtain ⟨h1, h2, h3⟩ := (hL i).2.2 p (hpl _ hiX (hL i).1 (hL i).2.1)
    exact ⟨p.1, hi.trans h1, h2, i + 1, by rw [hp, h3]; exact List.mem_cons_self ..⟩

/-- For each string there is an extension which leads every string of a finite list out of the
given trees. -/
private theorem exists_escape {T : ℕ → Set Str} (hT : ∀ j s, ∃ t, s <+: t ∧ t ∉ T j) (u₀ : Str)
    (K : List (Str × ℕ)) : ∃ u, u₀.length ≤ u.length ∧
      ∀ p ∈ K, ∃ t, p.1 <+: t ∧ t <+: p.1 ++ u ∧ t ∉ T p.2 := by
  induction K with
  | nil => exact ⟨u₀, le_rfl, by simp⟩
  | cons p K ih =>
    obtain ⟨u, hu, h⟩ := ih
    obtain ⟨_, ⟨w, rfl⟩, ht⟩ := hT p.2 (p.1 ++ u)
    refine ⟨u ++ w, by simp; omega, fun q hq ↦ ?_⟩
    rcases List.mem_cons.mp hq with rfl | hq
    · exact ⟨_, ⟨u ++ w, by simp⟩, by simp, ht⟩
    · obtain ⟨t, h1, h2, h3⟩ := h q hq
      exact ⟨t, h1, h2.trans ⟨w, by simp⟩, h3⟩

/-- **Every sequence of nowhere dense trees in `𝒲` is avoided by a point in `𝒱`.** -/
theorem exists_avoids (h : Guesses 𝒱 𝒲) {T : ℕ → Set Str}
    (hTA : Ar 𝒲 fun p : ℕ × Str ↦ p.2 ∈ T p.1) (hT : ∀ j s, ∃ t, s <+: t ∧ t ∉ T j) :
    ∃ x : ℕ → Bool, (Ar 𝒱 fun i ↦ x i = true) ∧ ∀ j, ∃ k, seg x k ∉ T j := by
  classical
  have h𝒱 := h.left
  have h𝒲 := h.right
  let P (n : ℕ) (u : Str) : Prop := ∀ (s : Str) (j : ℕ), s.length = n → j ≤ n →
    ∃ t : Str, s <+: t ∧ t <+: s ++ u ∧ ¬ t ∈ T j
  have hP (n : ℕ) (u₀ : Str) : ∃ u, u₀.length ≤ u.length ∧ P n u := by
    obtain ⟨u, hu, h⟩ := exists_escape hT u₀
      ((List.finite_length_eq (α := Bool) n).toFinset.toList ×ˢ List.range (n + 1))
    exact ⟨u, hu, fun s j hs hj ↦ h (s, j) (by simp [hs]; omega)⟩
  obtain ⟨u₀, -, hu₀⟩ := hP 0 []
  obtain ⟨u, h0, hu, huA⟩ := exists_rec h𝒲 (β := Str) (b₀ := u₀)
    (R := fun j b b' ↦ b.length ≤ b'.length ∧ P (j + 1) b') (by
      obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒲 Q ∧ ∀ i v, v ∈ T i ↔ Q (i, v) :=
        ⟨_, hTA, fun _ _ ↦ Iff.rfl⟩
      simp only [P, hQ']
      arith h𝒲 [hQ]) fun j b ↦ hP (j + 1) b
  have huP (n : ℕ) : P n (u n) := by
    cases n with
    | zero => exact h0 ▸ hu₀
    | succ n => exact (hu n).2
  have huA' : ∃ Q : ℕ × Str → Prop, Ar 𝒲 Q ∧ ∀ i v, u i = v ↔ Q (i, v) :=
    ⟨_, huA, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨f, hfA, hfm, hfg⟩ := h.exists_grid (g := fun n ↦ n + (u n).length) (by
    obtain ⟨Q, hQ, hQ'⟩ := huA'
    have : Ar 𝒲 fun p : ℕ × ℕ ↦ ∃ w : Str, Q (p.1, w) ∧ p.1 + w.length = p.2 := by
      arith h𝒲 [hQ, Primrec.nat_add]
    exact this.of_iff fun p ↦ by simp [← hQ']) (monotone_nat_of_le_succ fun n ↦ by
      have := (hu n).1
      omega)
  have hfA' : ∃ Q : ℕ × ℕ → Prop, Ar 𝒱 Q ∧ ∀ i v, f i = v ↔ Q (i, v) :=
    ⟨_, hfA, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Y, hYA, hYu, hY⟩ := h.exists_agree_on (A := fun m ↦ f m + (u (f m)).length ≤ f (m + 1))
    (v := fun m ↦ u (f m)) (by
      obtain ⟨Q, hQ, hQ'⟩ := huA'
      obtain ⟨F, hF, hF'⟩ := hfA'
      have hF := h.lift hF
      have : Ar 𝒲 fun m : ℕ ↦ ∃ (a b : ℕ) (w : Str), F (m, a) ∧ F (m + 1, b) ∧ Q (a, w) ∧
          a + w.length ≤ b := by arith h𝒲 [hQ, hF, Primrec.nat_add]
      exact this.of_iff fun m ↦ by simp [← hQ', ← hF']) hfg (by
      obtain ⟨Q, hQ, hQ'⟩ := huA'
      obtain ⟨F, hF, hF'⟩ := hfA'
      have hF := h.lift hF
      have : Ar 𝒲 fun p : ℕ × Str ↦ ∃ a : ℕ, F (p.1, a) ∧ Q (a, p.2) := by arith h𝒲 [hQ, hF]
      exact this.of_iff fun m ↦ by simp [← hQ', ← hF'])
  let X (i : ℕ) : Prop := ∃ (m : ℕ) (w : Str), Y m w ∧ f m ≤ i ∧ i < f (m + 1) ∧
    w[i - f m]? = some true
  refine ⟨fun i ↦ decide (X i), ?_, fun j ↦ ?_⟩
  · obtain ⟨F, hF, hF'⟩ := hfA'
    obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒱 Q ∧ ∀ i v, Y i v ↔ Q (i, v) :=
      ⟨_, hYA, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒱 fun i : ℕ ↦ ∃ (m : ℕ) (w : Str) (a b : ℕ), F (m, a) ∧ F (m + 1, b) ∧ Q (m, w) ∧
        a ≤ i ∧ i < b ∧ w[i - a]? = some true := by arith h𝒱 [hQ, hF, Primrec.nat_sub]
    refine this.of_iff fun i ↦ ?_
    simp [← hF', ← hQ', X]
  · obtain ⟨m, hm, hmf, hmY⟩ := hY j
    generalize hx : (fun i ↦ decide (X i)) = x
    have hxi {i : ℕ} (hi : i < (u (f m)).length) : some (x (f m + i)) = (u (f m))[i]? := by
      have key : X (f m + i) ↔ (u (f m))[i]? = some true := by
        constructor
        · rintro ⟨m', w, hw, h1, h2, h3⟩
          have h4 : m' < m + 1 := hfm.lt_iff_lt.mp (by omega)
          have h5 : m < m' + 1 := hfm.lt_iff_lt.mp (by omega)
          obtain rfl : m' = m := by omega
          rw [hYu _ _ _ hw hmY] at h3
          simpa using h3
        · exact fun h ↦ ⟨m, _, hmY, by omega, by omega, by simpa using h⟩
      rw [← hx, List.getElem?_eq_getElem hi] at *
      simp only [key]
      cases (u (f m))[i] <;> simp
    have hseg : seg x (f m + (u (f m)).length) = seg x (f m) ++ u (f m) := by
      refine List.ext_getElem? fun i ↦ ?_
      by_cases h1 : i < f m
      · rw [List.getElem?_append_left (by simpa using h1)]
        simp only [seg, List.getElem?_map]
        rw [List.getElem?_range h1, List.getElem?_range (by omega)]
      · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le (not_lt.mp h1)
        rw [List.getElem?_append_right (by simp)]
        by_cases h2 : i < (u (f m)).length
        · rw [length_seg, Nat.add_sub_cancel_left, ← hxi h2, seg, List.getElem?_map,
            List.getElem?_range (by omega)]
          rfl
        · rw [List.getElem?_eq_none (by simp; omega), List.getElem?_eq_none (by simp; omega)]
    obtain ⟨t, -, h2, h3⟩ := huP (f m) (seg x (f m)) j (by simp) (hm.trans (hfm.le_apply))
    exact ⟨t.length, eq_seg (hseg ▸ h2) ▸ h3⟩

/-- **Every point in `𝒲` belongs to a nowhere dense tree in `𝒱`.** -/
theorem exists_tree (h : Guesses 𝒱 𝒲) {z : ℕ → Bool} (hz : Ar 𝒲 fun i ↦ z i = true) :
    ∃ T : Set Str, (Ar 𝒱 fun s ↦ s ∈ T) ∧ (∀ s, ∃ t, s <+: t ∧ t ∉ T) ∧ ∀ k, seg z k ∈ T := by
  classical
  have h𝒱 := h.left
  have h𝒲 := h.right
  let C (n : ℕ) : Set Str := {s | s.length = 2 ^ (n + 1) ∧
    ∀ i : ℕ, 2 ^ n ≤ i → i < 2 ^ (n + 1) → s[i]? = some (z i)}
  have hC (n : ℕ) : weight (C n) ≤ 2⁻¹ ^ n := by
    have hp : 2 ^ (n + 1) = 2 ^ n + 2 ^ n := by ring
    have h1 : C n ⊆ (fun t : Str ↦ t ++ (seg z (2 ^ (n + 1))).drop (2 ^ n)) ''
        {s | s.length = 2 ^ n} := by
      rintro s ⟨hl, hs⟩
      refine ⟨s.take (2 ^ n), by simp [hl, hp], List.ext_getElem? fun i ↦ ?_⟩
      dsimp
      by_cases h1 : i < 2 ^ n
      · rw [List.getElem?_append_left (by simp [hl, hp, h1]), List.getElem?_take_of_lt h1]
      · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le (not_lt.mp h1)
        rw [List.getElem?_append_right (by simp [hl, hp]), List.getElem?_drop]
        simp only [List.length_take, hl, hp]
        rw [show 2 ^ n + (2 ^ n + i - min (2 ^ n) (2 ^ n + 2 ^ n)) = 2 ^ n + i by omega]
        by_cases h2 : 2 ^ n + i < 2 ^ n + 2 ^ n
        · rw [hs _ (by omega) (by omega)]
          simp [seg, List.getElem?_range h2]
        · rw [List.getElem?_eq_none (by simp; omega), List.getElem?_eq_none (by omega)]
    refine (weight_mono h1).trans ?_
    rw [weight_image (fun _ _ h ↦ by simpa using h) (k := 2 ^ n) (fun s ↦ by simp [hp]),
      weight_level, one_mul]
    exact pow_le_pow_of_le_one zero_le (by simp) Nat.lt_two_pow_self.le
  have h2 : Primrec fun n : ℕ ↦ 2 ^ n := primrec_two_pow
  obtain ⟨y, hy, k₀, hk₀⟩ := h.pass (⋃ n, C n) (by
    have : Ar 𝒲 fun s : Str ↦ ∃ n : ℕ, s.length = 2 ^ (n + 1) ∧ ∀ i : ℕ, 2 ^ n ≤ i →
        i < 2 ^ (n + 1) → (s[i]? = some true ∧ z i = true) ∨
          (s[i]? = some false ∧ ¬ z i = true) := by
      arith h𝒲 [hz, h2]
    refine this.of_iff fun s ↦ ?_
    simp only [C, Set.mem_iUnion, Set.mem_ofPred_eq]
    refine exists_congr fun n ↦ and_congr_right fun _ ↦ forall_congr' fun i ↦
      forall₂_congr fun _ _ ↦ ?_
    cases z i <;> simp) (ne_top_of_le_ne_top (b := 1 + 1) (by simp)
      ((weight_iUnion_le _).trans ((tsum_le_tsum hC).trans (by
        rw [ENNReal.tsum_geometric, ENNReal.one_sub_inv_two, inv_inv]
        norm_num))))
  let T : Set Str := {s | ∀ n : ℕ, k₀ ≤ 2 ^ (n + 1) → 2 ^ (n + 1) ≤ s.length →
    ∃ i : ℕ, 2 ^ n ≤ i ∧ i < 2 ^ (n + 1) ∧ ¬ s[i]? = some (y i)}
  refine ⟨T, ?_, fun s ↦ ?_, fun k n hn hk ↦ ?_⟩
  · have : Ar 𝒱 fun s : Str ↦ ∀ n : ℕ, k₀ ≤ 2 ^ (n + 1) → 2 ^ (n + 1) ≤ s.length →
        ∃ i : ℕ, 2 ^ n ≤ i ∧ i < 2 ^ (n + 1) ∧
          ¬ ((s[i]? = some true ∧ y i = true) ∨ (s[i]? = some false ∧ ¬ y i = true)) := by
      have h0 : Primrec fun _ : Str × ℕ ↦ k₀ := .const _
      arith h𝒱 [hy, h2, h0]
    refine this.of_iff fun s ↦ ?_
    simp only [T, Set.mem_ofPred_eq]
    refine forall_congr' fun n ↦ forall₂_congr fun _ _ ↦ exists_congr fun i ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ not_congr ?_
    cases y i <;> simp
  · let n := s.length + k₀
    have hn : n < 2 ^ n := Nat.lt_two_pow_self
    have hp : 2 ^ (n + 1) = 2 ^ n + 2 ^ n := by ring
    refine ⟨s ++ (seg y (2 ^ (n + 1))).drop s.length, by simp, fun h ↦ ?_⟩
    obtain ⟨i, h1, h2, h3⟩ := h n (by omega) (by simp; omega)
    refine h3 ?_
    rw [List.getElem?_append_right (by omega), List.getElem?_drop,
      show s.length + (i - s.length) = i by omega]
    simp [seg, h2]
  · by_contra! hc
    simp only [length_seg] at hk
    refine hk₀ (2 ^ (n + 1)) hn (Set.mem_iUnion.mpr ⟨n, by simp, fun i h1 h2 ↦ ?_⟩)
    have h3 := hc i h1 h2
    simp only [seg, List.getElem?_map] at h3 ⊢
    rw [List.getElem?_range (by omega)] at h3 ⊢
    exact h3.symm

end Guesses

end TopologyByExample.Forcing.RandomGuess
