/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Probability.Distributions.Uniform
public import Mathlib.Probability.ProductMeasure
public import TopologyByExample.Forcing.PartitionTight.Pieces
public import TopologyByExample.Forcing.PartitionTight.Row
public import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
import Mathlib.Data.Set.Finite.List

/-!
# Sets of strings of finite weight

The weight of a set of finite binary sequences is the sum of the numbers `2⁻ⁿ`, where `n` is the
length of the sequence. If the weight is less than one, then some point of the Cantor space has no
initial segment in the set. The bounds for the weight are arithmetical properties of the set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.RandomGuess

open PartitionTight Encodable MeasureTheory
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

/-! ### Points without initial segments in a light set -/

/-- The fair measure on two points. -/
def coin : Measure Bool := Measure.uniformOfFinset Finset.univ

instance : IsProbabilityMeasure coin := ⟨by
  rw [coin, Measure.uniformOfFinset_apply]
  simp [ENNReal.div_self]⟩

/-- The product of countably many fair measures on two points. -/
def coins : Measure (ℕ → Bool) := Measure.infinitePi fun _ ↦ coin

instance : IsProbabilityMeasure coins := by unfold coins; infer_instance

theorem coins_le (s : Str) : coins {x | seg x s.length = s} ≤ 2⁻¹ ^ s.length := by
  have he : {x : ℕ → Bool | seg x s.length = s} ⊆
      Set.pi (Finset.range s.length : Finset ℕ) fun i ↦ {s.getD i false} := by
    intro x hx i hi
    have hi : i < s.length := by simpa using hi
    have hx : seg x s.length = s := hx
    have : (seg x s.length)[i]? = s[i]? := by rw [hx]
    simp only [seg, List.getElem?_map, List.getElem?_range hi, Option.map_some] at this
    simp [← this]
  refine (measure_mono he).trans ?_
  rw [coins, Measure.infinitePi_pi _ fun _ _ ↦ (Set.toFinite _).measurableSet]
  have h1 (b : Bool) : coin {b} = 2⁻¹ := by
    rw [coin, Measure.uniformOfFinset_apply_singleton]
    simp
  simp [h1]

/-- **A set of weight less than one is avoided by a point.** -/
theorem exists_avoid (h : weight T < 1) : ∃ x, ∀ k, seg x k ∉ T := by
  by_contra! hc
  have h1 : (Set.univ : Set (ℕ → Bool)) ⊆ ⋃ s : Str, {x | s ∈ T ∧ seg x s.length = s} := by
    intro x _
    obtain ⟨k, hk⟩ := hc x
    exact Set.mem_iUnion.mpr ⟨_, hk, by simp⟩
  have h2 : (1 : ℝ≥0∞) ≤ weight T := by
    rw [← measure_univ (μ := coins)]
    refine (measure_mono h1).trans ((measure_iUnion_le _).trans (tsum_le_tsum fun s ↦ ?_))
    by_cases hs : s ∈ T
    · rw [Set.indicator_of_mem hs]
      exact (measure_mono (Set.ofPred_subset_ofPred.mpr fun x hx ↦ hx.2)).trans (coins_le s)
    · rw [Set.indicator_of_notMem hs]
      simp [hs]
  exact absurd h (not_lt.mpr h2)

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
