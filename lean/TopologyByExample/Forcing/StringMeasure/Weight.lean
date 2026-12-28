/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
public import TopologyByExample.Forcing.PartitionTight.Pieces
public import TopologyByExample.Forcing.PartitionTight.Arithmetic
import Mathlib.Algebra.Order.Group.Indicator
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Set.Finite.List
import Mathlib.Tactic.NormNum

/-!
# The weight of a set of strings

The weight of a set of strings of zeros and ones is the sum of the numbers `2⁻ⁿ` over its members,
where `n` is the length. We show that this notion is arithmetical, and estimate the weight of the
strings above the members of a set and of unions of families of sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.RandomGuess

open PartitionTight Encodable
open scoped ENNReal

/-- The weight of a set of strings. -/
def weight (T : Set Str) : ℝ≥0∞ := ∑' s, T.indicator (fun s ↦ 2⁻¹ ^ s.length) s

variable {T S : Set Str}

/-- The weight is monotone. -/
theorem weight_mono (h : T ⊆ S) : weight T ≤ weight S :=
  tsum_le_tsum fun s ↦ Set.indicator_le_indicator_of_subset h (fun _ ↦ zero_le) s

/-- The weight of a countable union. -/
theorem weight_iUnion_le {ι : Type*} (F : ι → Set Str) :
    weight (⋃ i, F i) ≤ ∑' i, weight (F i) := by
  unfold weight
  rw [tsum_comm]
  refine tsum_le_tsum fun s ↦ ?_
  by_cases h : s ∈ ⋃ i, F i
  · obtain ⟨i, hi⟩ := Set.mem_iUnion.mp h
    rw [Set.indicator_of_mem h]
    refine le_trans ?_ (le_tsum _ i)
    rw [Set.indicator_of_mem hi]
  · rw [Set.indicator_of_notMem h]
    exact zero_le

/-- The weight of a union of two sets. -/
theorem weight_union_le (T S : Set Str) : weight (T ∪ S) ≤ weight T + weight S := by
  unfold weight
  rw [← tsum_add]
  refine tsum_le_tsum fun s ↦ ?_
  by_cases hT : s ∈ T <;> by_cases hS : s ∈ S <;> simp [hT, hS]

/-- A member contributes to the weight. -/
theorem le_weight {s : Str} (h : s ∈ T) : 2⁻¹ ^ s.length ≤ weight T := by
  refine le_trans ?_ (le_tsum _ s)
  rw [Set.indicator_of_mem h]

/-- The members of length at least `n`. -/
def tail (T : Set Str) (n : ℕ) : Set Str := {s | s ∈ T ∧ n ≤ s.length}

/-! ### Bounds for the weight -/

/-- The sum of the lengths of the intervals given by a list of strings, multiplied by `2ᵐ`. -/
def cost (m : ℕ) (L : List Str) : ℕ := (L.map fun s ↦ 2 ^ (m - s.length)).sum

/-- A finite version of `weight T ≤ 2⁻ⁿ`. -/
def Le (T : Set Str) (n : ℕ) : Prop := ∀ (L : List Str) (m : ℕ), L.Nodup →
  (∀ s, s ∈ L → s ∈ T ∧ s.length ≤ m) → cost m L * 2 ^ n ≤ 2 ^ m

private theorem cost_eq {m : ℕ} {L : List Str} (h : ∀ s ∈ L, s.length ≤ m) :
    (L.map fun s ↦ (2⁻¹ : ℝ≥0∞) ^ s.length).sum * 2 ^ m = cost m L := by
  induction L with
  | nil => simp [cost]
  | cons s L ih =>
    have hs := h s (List.mem_cons_self ..)
    have ih := ih fun t ht ↦ h t (List.mem_cons_of_mem _ ht)
    have he : (2⁻¹ : ℝ≥0∞) ^ s.length * 2 ^ m = 2 ^ (m - s.length) := by
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hs
      rw [pow_add, ← mul_assoc, ← mul_pow, ENNReal.inv_mul_cancel (by simp) (by simp)]
      simp
    simp only [cost, List.map_cons, List.sum_cons, Nat.cast_add, Nat.cast_pow, Nat.cast_ofNat,
      add_mul, he] at ih ⊢
    rw [ih]

/-- The finite version of the bound for the weight. -/
theorem le_iff {n : ℕ} : Le T n ↔ weight T ≤ 2⁻¹ ^ n := by
  have key (L : List Str) (m : ℕ) (h : ∀ s ∈ L, s.length ≤ m) : cost m L * 2 ^ n ≤ 2 ^ m ↔
      (L.map fun s ↦ (2⁻¹ : ℝ≥0∞) ^ s.length).sum ≤ 2⁻¹ ^ n := by
    have h2 (k : ℕ) : (2 : ℝ≥0∞) ^ k ≠ 0 := by simp
    have h2' (k : ℕ) : (2 : ℝ≥0∞) ^ k ≠ ∞ := by simp
    rw [← ENNReal.mul_le_mul_iff_left (h2 m) (h2' m), cost_eq h,
      ← ENNReal.mul_le_mul_iff_left (h2 n) (h2' n), mul_right_comm, ← mul_pow,
      ENNReal.inv_mul_cancel (by simp) (by simp), one_pow, one_mul]
    exact_mod_cast Iff.rfl
  unfold weight
  rw [tsum_eq_iSup_sum, iSup_le_iff]
  constructor
  · intro h F
    classical
    let F' := F.filter (· ∈ T)
    have h1 : ∑ s ∈ F, T.indicator (fun s ↦ (2⁻¹ : ℝ≥0∞) ^ s.length) s =
        (F'.toList.map fun s ↦ (2⁻¹ : ℝ≥0∞) ^ s.length).sum := by
      rw [Finset.sum_map_toList, Finset.sum_filter]
      exact Finset.sum_congr rfl fun s _ ↦ by simp [Set.indicator_apply]
    have hm (s) (hs : s ∈ F'.toList) : s ∈ T ∧ s.length ≤ F.sup List.length := by
      obtain ⟨hs, hT⟩ := Finset.mem_filter.mp (Finset.mem_toList.mp hs)
      exact ⟨hT, Finset.le_sup (f := List.length) hs⟩
    rw [h1, ← key _ _ fun s hs ↦ (hm s hs).2]
    exact h _ _ F'.nodup_toList hm
  · intro h L m hL hm
    classical
    rw [key _ _ fun s hs ↦ (hm s hs).2]
    refine le_trans (le_of_eq ?_) (h L.toFinset)
    rw [List.sum_toFinset _ hL]
    exact congrArg List.sum (List.map_congr_left fun s hs ↦
      (Set.indicator_of_mem (hm s hs).1 fun s ↦ (2⁻¹ : ℝ≥0∞) ^ s.length).symm)

/-- The weight of the tails of a set of finite weight tends to zero. -/
theorem exists_tail_le (h : weight T ≠ ∞) (n : ℕ) : ∃ N, weight (tail T N) ≤ 2⁻¹ ^ n := by
  classical
  have ht := ENNReal.tendsto_tsum_compl_atTop_zero h
  have h0 : (0 : ℝ≥0∞) < 2⁻¹ ^ n := ENNReal.pow_pos (by simp) n
  obtain ⟨F, hF⟩ := (ht.eventually (Iic_mem_nhds h0)).exists
  refine ⟨F.sup List.length + 1, le_trans ?_ hF⟩
  refine le_trans ?_ (tsum_subtype {s | s ∉ F} (T.indicator fun s ↦ 2⁻¹ ^ s.length)).ge
  refine tsum_le_tsum fun s ↦ ?_
  by_cases hs : s ∈ tail T (F.sup List.length + 1)
  · have hF : s ∉ F := fun h ↦ by
      have h1 := Finset.le_sup (f := List.length) h
      have h2 := hs.2
      omega
    rw [Set.indicator_of_mem hs, Set.indicator_of_mem (show s ∈ {s | s ∉ F} from hF),
      Set.indicator_of_mem hs.1]
  · rw [Set.indicator_of_notMem hs]
    exact zero_le

/-- Only finitely many strings have a bounded length. -/
theorem finite_length_lt (n : ℕ) : {s : Str | s.length < n}.Finite :=
  List.finite_length_lt Bool n

/-- A set with a tail of finite weight has finite weight. -/
theorem weight_ne_top_of_tail {N : ℕ} (h : weight (tail T N) ≠ ∞) : weight T ≠ ∞ := by
  have h1 : weight {s : Str | s.length < N} ≠ ∞ := by
    unfold weight
    rw [tsum_eq_sum (s := (finite_length_lt N).toFinset) fun s hs ↦
      Set.indicator_of_notMem (by simpa using hs) _]
    refine ENNReal.sum_ne_top.mpr fun s _ ↦ ne_top_of_le_ne_top ENNReal.one_ne_top ?_
    exact (Set.indicator_le_self' (fun _ _ ↦ zero_le) s).trans
      (pow_le_one₀ (zero_le) (by simp))
  refine ne_top_of_le_ne_top (ENNReal.add_ne_top.mpr ⟨h1, h⟩)
    ((weight_mono fun s hs ↦ ?_).trans (weight_union_le _ _))
  rcases Nat.lt_or_ge s.length N with hl | hl
  · exact .inl hl
  · exact .inr ⟨hs, hl⟩

/-- A finite version of the finiteness of the weight. -/
theorem small_iff : weight T ≠ ∞ ↔ ∃ N, Le (tail T N) 0 := by
  constructor
  · exact fun h ↦ (exists_tail_le h 0).imp fun N hN ↦ le_iff.mpr hN
  · rintro ⟨N, hN⟩
    exact weight_ne_top_of_tail (ne_top_of_le_ne_top (by simp) (le_iff.mp hN))

/-! ### Strings of a given length -/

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

/-- The strings of length `K` above one string. -/
private theorem weight_above_le (K : ℕ) (t : Str) :
    weight {s | s.length = K ∧ t <+: s} ≤ 2⁻¹ ^ t.length := by
  have h : {s | s.length = K ∧ t <+: s} ⊆ (fun u : Str ↦ t ++ u) ''
      {u | u.length = K - t.length} := by
    rintro _ ⟨hl, u, rfl⟩
    exact ⟨u, by simp only [Set.mem_ofPred_eq, List.length_append] at hl ⊢; omega, rfl⟩
  refine (weight_mono h).trans_eq ?_
  rw [weight_image (fun _ _ h ↦ by simpa using h) (k := t.length)
    (fun s ↦ by simp [Nat.add_comm]), weight_level, one_mul]

/-- The strings of length `K` above some member of a set. -/
theorem weight_cone_le (K : ℕ) (A : Set Str) :
    weight {s | s.length = K ∧ ∃ t ∈ A, t <+: s} ≤ weight A := by
  have h : {s | s.length = K ∧ ∃ t ∈ A, t <+: s} ⊆
      ⋃ t, {s | t ∈ A ∧ s.length = K ∧ t <+: s} := by
    rintro s ⟨hl, t, ht, hs⟩
    exact Set.mem_iUnion.mpr ⟨t, ht, hl, hs⟩
  refine (weight_mono h).trans ((weight_iUnion_le _).trans ?_)
  conv_rhs => unfold weight
  refine tsum_le_tsum fun t ↦ ?_
  by_cases ht : t ∈ A
  · rw [Set.indicator_of_mem ht]
    refine (weight_mono ?_).trans (weight_above_le K t)
    rintro s ⟨-, hs⟩
    exact hs
  · have : {s | t ∈ A ∧ s.length = K ∧ t <+: s} = ∅ :=
      Set.eq_empty_of_forall_notMem fun s hs ↦ ht hs.1
    simp [this, weight]

/-- **Few strings lie above members of many light sets.** -/
theorem weight_heavy_le {L K i : ℕ} (g : Str → Set Str)
    (hg : ∀ v, weight (g v) ≤ 2⁻¹ ^ (2 * i)) :
    weight {σ | σ.length = K ∧ 2⁻¹ ^ i < weight {v | v.length = L ∧ ∃ t ∈ g v, t <+: σ}} ≤
      2⁻¹ ^ i := by
  classical
  set H : Set Str := {σ | σ.length = K ∧
    2⁻¹ ^ i < weight {v | v.length = L ∧ ∃ t ∈ g v, t <+: σ}} with hH
  let F (σ v : Str) : ℝ≥0∞ := if v.length = L ∧ σ.length = K ∧ ∃ t ∈ g v, t <+: σ then
    2⁻¹ ^ v.length * 2⁻¹ ^ σ.length else 0
  have h1 : 2⁻¹ ^ i * weight H ≤ ∑' σ, ∑' v, F σ v := by
    conv_lhs => unfold weight
    rw [← ENNReal.tsum_mul_left]
    refine tsum_le_tsum fun σ ↦ ?_
    by_cases hσ : σ ∈ H
    · rw [Set.indicator_of_mem hσ]
      refine (mul_le_mul_left hσ.2.le _).trans_eq ?_
      unfold weight
      rw [← ENNReal.tsum_mul_right]
      refine tsum_congr fun v ↦ ?_
      by_cases hv : v.length = L ∧ ∃ t ∈ g v, t <+: σ
      · rw [Set.indicator_of_mem (show v ∈ {v | v.length = L ∧ ∃ t ∈ g v, t <+: σ} from hv)]
        exact (ite_eq_left ⟨hv.1, hσ.1, hv.2⟩).symm
      · rw [Set.indicator_of_notMem (show v ∉ {v | v.length = L ∧ ∃ t ∈ g v, t <+: σ} from hv),
          zero_mul]
        exact (ite_eq_right fun h ↦ hv ⟨h.1, h.2.2⟩).symm
    · rw [Set.indicator_of_notMem hσ, mul_zero]
      exact zero_le
  have h2 : ∑' σ, ∑' v, F σ v ≤ 2⁻¹ ^ (2 * i) := by
    rw [tsum_comm]
    calc ∑' v, ∑' σ, F σ v
        ≤ ∑' v, {v : Str | v.length = L}.indicator (fun v ↦ 2⁻¹ ^ v.length) v * 2⁻¹ ^ (2 * i) := by
          refine tsum_le_tsum fun v ↦ ?_
          by_cases hv : v.length = L
          · rw [Set.indicator_of_mem (show v ∈ {v : Str | v.length = L} from hv)]
            refine le_trans (le_of_eq ?_)
              (mul_le_mul_right ((weight_cone_le K (g v)).trans (hg v)) _)
            unfold weight
            rw [← ENNReal.tsum_mul_left]
            refine tsum_congr fun σ ↦ ?_
            by_cases hσ : σ.length = K ∧ ∃ t ∈ g v, t <+: σ
            · rw [Set.indicator_of_mem (show σ ∈ {σ | σ.length = K ∧ ∃ t ∈ g v, t <+: σ} from hσ)]
              exact ite_eq_left ⟨hv, hσ⟩
            · rw [Set.indicator_of_notMem
                (show σ ∉ {σ | σ.length = K ∧ ∃ t ∈ g v, t <+: σ} from hσ), mul_zero]
              exact ite_eq_right fun h ↦ hσ h.2
          · have : ∀ σ, F σ v = 0 := fun σ ↦ ite_eq_right fun h ↦ hv h.1
            simp [this]
      _ = 2⁻¹ ^ (2 * i) := by
          rw [ENNReal.tsum_mul_right]
          exact (congrArg (· * _) (weight_level L)).trans (one_mul _)
  have h3 : (2⁻¹ : ℝ≥0∞) ^ i ≠ 0 := pow_ne_zero _ (by simp)
  have h4 : (2⁻¹ : ℝ≥0∞) ^ i ≠ ∞ := ENNReal.pow_ne_top (by simp)
  have h5 : 2⁻¹ ^ i * weight H ≤ 2⁻¹ ^ i * 2⁻¹ ^ i := by
    rw [← pow_add, ← two_mul]
    exact h1.trans h2
  exact (ENNReal.mul_le_mul_iff_right h3 h4).mp h5

/-! ### Unions and lists -/

/-- The members of a light set are long. -/
theorem le_length {T : Set Str} {s : Str} {m : ℕ} (hs : s ∈ T) (h : weight T ≤ 2⁻¹ ^ m) :
    m ≤ s.length := by
  have h1 := (le_weight hs).trans h
  by_contra! hlt
  have h2 : (2⁻¹ : ℝ≥0∞) ^ m < 2⁻¹ ^ s.length := by
    simp only [← ENNReal.inv_pow]
    exact ENNReal.inv_lt_inv.mpr (by exact_mod_cast Nat.pow_lt_pow_right (by omega) hlt)
  exact absurd h1 (not_le.mpr h2)

/-- The weight of a concatenation of lists. -/
theorem weight_flatMap_le {α : Type*} (f : α → List Str) {c : ℝ≥0∞} (l : List α)
    (h : ∀ x ∈ l, weight {s | s ∈ f x} ≤ c) : weight {s | s ∈ l.flatMap f} ≤ l.length * c := by
  induction l with
  | nil => simp [weight]
  | cons x l ih =>
    have h1 : {s | s ∈ (x :: l).flatMap f} = {s | s ∈ f x} ∪ {s | s ∈ l.flatMap f} := by
      ext s
      simp
    rw [h1]
    refine (weight_union_le _ _).trans ((add_le_add (h x (.head _))
      (ih fun y hy ↦ h y (.tail _ hy))).trans_eq ?_)
    rw [List.length_cons, Nat.cast_add, Nat.cast_one, add_mul, one_mul, add_comm]

/-- The sum of a geometric series. -/
theorem tsum_pow_add (k : ℕ) : ∑' n : ℕ, (2⁻¹ : ℝ≥0∞) ^ (n + (k + 1)) = 2⁻¹ ^ k := by
  simp_rw [pow_add, ENNReal.tsum_mul_right, ENNReal.tsum_geometric, ENNReal.one_sub_inv_two,
    inv_inv, pow_one]
  rw [mul_comm, mul_assoc, ENNReal.inv_mul_cancel (by simp) (by simp), mul_one]

/-- The strings which occur in the lists of a double sequence after the diagonal have finite
weight. -/
theorem weight_diagonal_ne_top {F : ℕ → ℕ → Set Str} (h : ∀ i m, weight (F i m) ≤ 2⁻¹ ^ m) :
    weight {s | ∃ i m : ℕ, i ≤ m ∧ s ∈ F i m} ≠ ∞ := by
  have h1 : {s | ∃ i m : ℕ, i ≤ m ∧ s ∈ F i m} ⊆ ⋃ i, ⋃ k, F i (k + i) := by
    rintro s ⟨i, m, him, hs⟩
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' him
    exact Set.mem_iUnion.mpr ⟨i, Set.mem_iUnion.mpr ⟨k, hs⟩⟩
  have h2 (i : ℕ) : weight (⋃ k, F i (k + i)) ≤ 2⁻¹ ^ i * 2 := by
    refine (weight_iUnion_le _).trans ((tsum_le_tsum fun k ↦ h i (k + i)).trans ?_)
    rw [← ENNReal.mul_le_mul_iff_left (c := 2⁻¹) (by simp) (by simp), mul_assoc,
      ENNReal.mul_inv_cancel (by simp) (by simp), mul_one, ← ENNReal.tsum_mul_right]
    simp only [← pow_succ, add_assoc]
    exact (tsum_pow_add i).le
  have h3 : ∑' i : ℕ, (2⁻¹ : ℝ≥0∞) ^ i * 2 = 4 := by
    have : ∑' i : ℕ, (2⁻¹ : ℝ≥0∞) ^ i * 2 = (∑' i : ℕ, 2⁻¹ ^ (i + (0 + 1))) * 4 := by
      rw [← ENNReal.tsum_mul_right]
      refine tsum_congr fun i ↦ ?_
      rw [zero_add, pow_succ, mul_assoc, show (4 : ℝ≥0∞) = 2 * 2 by norm_num, ← mul_assoc 2⁻¹,
        ENNReal.inv_mul_cancel (by simp) (by simp), one_mul]
    rw [this, tsum_pow_add]
    simp
  refine ne_top_of_le_ne_top (b := 4) (by simp) ((weight_mono h1).trans
    ((weight_iUnion_le _).trans ((tsum_le_tsum h2).trans h3.le)))

/-! ### Definability -/

variable {𝒩 : Set (Set ℕ)} {α : Type*} [Primcodable α]

/-- Powers of two. -/
theorem primrec_two_pow : Primrec fun n : ℕ ↦ 2 ^ n :=
  (Primrec.nat_rec₁ 1 (Primrec.nat_mul.comp₂ Primrec₂.right (.const 2))).of_eq fun n ↦ by
    induction n with
    | zero => rfl
    | succ n ih => simpa [pow_succ] using ih

/-- The cost is primitive recursive. -/
theorem primrec_cost : Primrec₂ cost :=
  Primrec.list_sum (Primrec.list_map .snd (primrec_two_pow.comp
    (Primrec.nat_sub.comp (Primrec.fst.comp .fst) (Primrec.list_length.comp .snd))))

/-- Having no repetitions is arithmetical. -/
theorem ar_nodup (h𝒩 : ArithClosed 𝒩) : Ar 𝒩 fun L : List Str ↦ L.Nodup := by
  have : Ar 𝒩 fun L : List Str ↦ ∀ i j : ℕ, i < j → j < L.length → ¬ L[i]? = L[j]? := by
    arith h𝒩
  exact this.of_iff fun L ↦ List.nodup_iff_getElem?_ne_getElem?.symm

/-- The bound for the weight is arithmetical. -/
theorem ar_le (h𝒩 : ArithClosed 𝒩) {F : α → Set Str}
    (hF : Ar 𝒩 fun p : α × Str ↦ p.2 ∈ F p.1) :
    Ar 𝒩 fun p : α × ℕ ↦ Le (F p.1) p.2 := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : α × Str → Prop, Ar 𝒩 Q ∧ ∀ a s, s ∈ F a ↔ Q (a, s) :=
    ⟨_, hF, fun _ _ ↦ Iff.rfl⟩
  have hn := ar_nodup h𝒩
  simp only [Le, h]
  arith h𝒩 [hQ, hn, primrec_cost, Primrec.nat_mul, primrec_two_pow]

/-- Having finite weight is arithmetical. -/
theorem ar_small (h𝒩 : ArithClosed 𝒩) {F : α → Set Str}
    (hF : Ar 𝒩 fun p : α × Str ↦ p.2 ∈ F p.1) : Ar 𝒩 fun a ↦ weight (F a) ≠ ∞ := by
  have h1 : Ar 𝒩 fun p : (α × ℕ) × Str ↦ p.2 ∈ tail (F p.1.1) p.1.2 := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : α × Str → Prop, Ar 𝒩 Q ∧ ∀ a s, s ∈ F a ↔ Q (a, s) :=
      ⟨_, hF, fun _ _ ↦ Iff.rfl⟩
    simp only [tail, Set.mem_ofPred_eq, h]
    arith h𝒩 [hQ]
  have h2 := ar_le h𝒩 (F := fun q : α × ℕ ↦ tail (F q.1) q.2) h1
  obtain ⟨Q, hQ, h⟩ : ∃ Q : (α × ℕ) × ℕ → Prop, Ar 𝒩 Q ∧
      ∀ a n m, Le (tail (F a) n) m ↔ Q ((a, n), m) := ⟨_, h2, fun _ _ _ ↦ Iff.rfl⟩
  simp only [small_iff, h]
  arith h𝒩 [hQ]

end TopologyByExample.Forcing.RandomGuess
