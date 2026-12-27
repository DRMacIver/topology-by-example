/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Probability.Distributions.Uniform
public import Mathlib.Probability.ProductMeasure
public import TopologyByExample.Forcing.StringMeasure.Weight
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.NormNum

/-!
# Points and sets of strings

The probability measure of a sequence of independent fair bits gives the measure `2⁻ⁿ` to the points
which extend a given string of length `n`. Hence a set of strings of weight less than one is avoided
by a point. A point passes a set of strings if only finitely many of its initial segments belong to
the set. For sets of finite weight such a point can be chosen arithmetically.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.FairBits

open MeasureTheory PartitionTight RandomGuess

/-- A shorter initial segment is an initial segment of a longer one. -/
theorem take_seg {y : ℕ → Bool} {i l : ℕ} (h : i ≤ l) : (seg y l).take i = seg y i := by
  have := eq_seg (x := y) (k := l) (List.take_prefix i (seg y l))
  rwa [List.length_take, length_seg, min_eq_left h] at this

/-- The fair measure on two points. -/
def coin : Measure Bool := Measure.uniformOfFinset Finset.univ

instance : IsProbabilityMeasure coin := ⟨by
  rw [coin, Measure.uniformOfFinset_apply]
  simp [ENNReal.div_self]⟩

theorem coin_singleton (b : Bool) : coin {b} = 2⁻¹ := by
  rw [coin, Measure.uniformOfFinset_apply_singleton]
  simp

/-- Independent fair bits, one for each natural number. -/
def bits : Measure (ℕ → Bool) := Measure.infinitePi fun _ ↦ coin

instance : IsProbabilityMeasure bits := by
  unfold bits
  infer_instance

/-- The points which extend the string. -/
def cyl (s : Str) : Set (ℕ → Bool) := {y | seg y s.length = s}

theorem mem_cyl {s : Str} {y : ℕ → Bool} : y ∈ cyl s ↔ seg y s.length = s := Iff.rfl

/-- The probability of prescribed values at finitely many places. -/
theorem bits_values (F : Finset ℕ) (v : ℕ → Bool) :
    bits {y | ∀ i ∈ F, y i = v i} = 2⁻¹ ^ F.card := by
  have h : {y : ℕ → Bool | ∀ i ∈ F, y i = v i} = Set.pi (F : Set ℕ) fun i ↦ {v i} := by
    ext y
    simp [Set.mem_pi]
  rw [h, bits, Measure.infinitePi_pi _ fun _ _ ↦ (Set.toFinite _).measurableSet]
  simp [coin_singleton]

theorem measurableSet_values (F : Finset ℕ) (v : ℕ → Bool) :
    MeasurableSet {y : ℕ → Bool | ∀ i ∈ F, y i = v i} := by
  have h : {y : ℕ → Bool | ∀ i ∈ F, y i = v i} = Set.pi (F : Set ℕ) fun i ↦ {v i} := by
    ext y
    simp [Set.mem_pi]
  exact h ▸ .pi F.countable_toSet fun _ _ ↦ (Set.toFinite _).measurableSet

private theorem cyl_eq (s : Str) :
    cyl s = {y | ∀ i ∈ Finset.range s.length, y i = s.getD i false} := by
  ext y
  simp only [cyl, Set.mem_ofPred_eq, Finset.mem_range]
  constructor
  · intro h i hi
    have := congrArg (fun t : Str ↦ t.getD i false) h
    simpa [seg, hi] using this
  · intro h
    refine List.ext_getElem (by simp) fun i h1 h2 ↦ ?_
    simpa [seg, h2] using h i h2

theorem measurableSet_cyl (s : Str) : MeasurableSet (cyl s) := cyl_eq s ▸ measurableSet_values _ _

/-- The probability of an initial segment. -/
theorem measure_cyl (s : Str) : bits (cyl s) = 2⁻¹ ^ s.length := by
  rw [cyl_eq, bits_values, Finset.card_range]

theorem bits_cyl (s : Str) : bits.real (cyl s) = 2⁻¹ ^ s.length := by
  simp [measureReal_def, measure_cyl]

/-- The initial segments of a given length are measurable. -/
theorem measurableSet_seg (L : ℕ) (D : Str → Prop) : MeasurableSet {y | D (seg y L)} := by
  have h : {y : ℕ → Bool | D (seg y L)} = ⋃ s ∈ {s : Str | s.length = L ∧ D s}, cyl s := by
    ext y
    simp only [Set.mem_ofPred_eq, Set.mem_iUnion, cyl]
    exact ⟨fun h ↦ ⟨seg y L, ⟨by simp, h⟩, by simp⟩, fun ⟨s, ⟨hl, h⟩, hs⟩ ↦ by rwa [← hl, hs]⟩
  rw [h]
  exact .biUnion (Set.to_countable _) fun s _ ↦ measurableSet_cyl s

/-- The probability of an event given by a list of initial segments. -/
theorem bits_list {l : List Str} (hl : l.Nodup) {L : ℕ} (h : ∀ s ∈ l, s.length = L) :
    bits.real {y | seg y L ∈ l} = l.length / 2 ^ L := by
  classical
  have he : {y : ℕ → Bool | seg y L ∈ l} = ⋃ s ∈ l.toFinset, cyl s := by
    ext y
    simp only [Set.mem_ofPred_eq, Set.mem_iUnion, List.mem_toFinset, cyl, exists_prop]
    exact ⟨fun hy ↦ ⟨_, hy, by simp⟩, fun ⟨s, hs, hy⟩ ↦ by rw [h s hs] at hy; rwa [hy]⟩
  rw [he, measureReal_biUnion_finset (fun s hs t ht hst ↦ ?_) fun s _ ↦ measurableSet_cyl s]
  · rw [Finset.sum_congr rfl fun s hs ↦ (bits_cyl s).trans
      (by rw [h s (List.mem_toFinset.mp hs)]), Finset.sum_const,
      List.toFinset_card_of_nodup hl, nsmul_eq_mul, inv_pow, div_eq_mul_inv]
  · refine Set.disjoint_left.mpr fun y hy hy' ↦ hst ?_
    have h1 := h s (by simpa using hs)
    have h2 := h t (by simpa using ht)
    simp only [cyl, Set.mem_ofPred_eq, h1, h2] at hy hy'
    exact hy.symm.trans hy'

/-! ### Points with an initial segment in a set -/

/-- The points with an initial segment in the set. -/
def hits (T : Set Str) : Set (ℕ → Bool) := {x | ∃ k, seg x k ∈ T}

theorem hits_eq (T : Set Str) : hits T = ⋃ s ∈ T, cyl s := by
  ext x
  simp only [hits, Set.mem_ofPred_eq, Set.mem_iUnion, cyl, exists_prop]
  exact ⟨fun ⟨k, hk⟩ ↦ ⟨_, hk, by simp⟩, fun ⟨s, hs, h⟩ ↦ ⟨s.length, h.symm ▸ hs⟩⟩

theorem measurableSet_hits (T : Set Str) : MeasurableSet (hits T) :=
  hits_eq T ▸ .biUnion (Set.to_countable _) fun s _ ↦ measurableSet_cyl s

/-- The weight bounds the probability of an initial segment in the set. -/
theorem bits_hits_le (T : Set Str) : bits (hits T) ≤ weight T := by
  rw [hits_eq]
  refine (measure_iUnion_le _).trans (tsum_le_tsum fun s ↦ ?_)
  by_cases hs : s ∈ T <;> simp [hs, measure_cyl]

/-- For pairwise incomparable strings the weight is this probability. -/
theorem weight_eq_bits {T : Set Str} (h : ∀ s ∈ T, ∀ t ∈ T, s <+: t → s = t) :
    weight T = bits (hits T) := by
  rw [hits_eq, measure_biUnion (Set.to_countable _) (fun s hs t ht hst ↦ ?_)
    fun s _ ↦ measurableSet_cyl s, weight, ← tsum_subtype]
  · exact tsum_congr fun s ↦ (measure_cyl _).symm
  · refine Set.disjoint_left.mpr fun x hx hx' ↦ hst ?_
    simp only [cyl, Set.mem_ofPred_eq] at hx hx'
    rcases le_total s.length t.length with hl | hl
    · exact h s hs t ht (hx ▸ hx' ▸ seg_prefix x (by simpa [hx, hx'] using hl))
    · exact (h t ht s hs (hx ▸ hx' ▸ seg_prefix x (by simpa [hx, hx'] using hl))).symm

end TopologyByExample.Forcing.FairBits

namespace TopologyByExample.Forcing.RandomGuess

open MeasureTheory PartitionTight Encodable
open scoped ENNReal

variable {𝒩 : Set (Set ℕ)} {T : Set Str}

/-- **A set of weight less than one is avoided by a point.** -/
theorem exists_avoid (h : weight T < 1) : ∃ x, ∀ k, seg x k ∉ T := by
  by_contra! hc
  have h1 := FairBits.bits_hits_le T
  rw [show FairBits.hits T = Set.univ from Set.eq_univ_of_forall hc, measure_univ] at h1
  exact absurd h (not_lt.mpr h1)

/-- Only finitely many initial segments of the point belong to the set. -/
def Passes (x : ℕ → Bool) (T : Set Str) : Prop := ∃ n, ∀ k, n ≤ k → seg x k ∉ T

/-- A point which passes a set passes all smaller sets. -/
theorem Passes.mono {S : Set Str} {x : ℕ → Bool} (h : Passes x S) (hT : T ⊆ S) : Passes x T :=
  h.imp fun _ h k hk hs ↦ h k hk (hT hs)

/-- An initial segment with one more term. -/
theorem seg_succ (x : ℕ → Bool) (k : ℕ) : seg x (k + 1) = seg x k ++ [x k] := by
  simp [seg, List.range_succ]

/-- There are arbitrarily long members above the string. -/
private def Ext (T : Set Str) (s : Str) : Prop := ∀ m : ℕ, ∃ t : Str, s <+: t ∧ m ≤ t.length ∧ t ∈ T

private theorem Ext.step {s : Str} (h : Ext T s) : ∃ b, Ext T (s ++ [b]) := by
  by_contra! hc
  have hc (b) := not_forall.mp (hc b)
  choose m hm using hc
  obtain ⟨t, ⟨r, rfl⟩, hl, ht⟩ := h (m false + m true + s.length + 1)
  cases r with
  | nil => simp at hl
  | cons b r =>
    refine hm b ⟨_, ⟨r, by simp⟩, ?_, ht⟩
    cases b <;> omega

/-- **A tree with a branch has an arithmetical branch.** -/
theorem exists_branch (h𝒩 : ArithClosed 𝒩) (hT : Ar 𝒩 fun s ↦ s ∈ T)
    (hp : ∀ s t : Str, s ∈ T → t <+: s → t ∈ T) {z : ℕ → Bool} (hz : InBody T z) :
    ∃ x : ℕ → Bool, (Ar 𝒩 fun i ↦ x i = true) ∧ InBody T x := by
  classical
  have hE : Ar 𝒩 (Ext T) := by unfold Ext; arith h𝒩 [hT]
  obtain ⟨f, hf0, hf, hfA⟩ := Ar.exists_seq h𝒩 (R := fun _ v v' ↦ ∀ s : Str, encode s = v →
      ∃ s' : Str, encode s' = v' ∧ (Ext T s → Ext T s' ∧ ∃ b : Bool, s' = s ++ [b]))
    (by arith h𝒩 [hE]) fun j v ↦ by
      by_cases h : ∃ s : Str, encode s = v
      · obtain ⟨s, rfl⟩ := h
        by_cases hs : Ext T s
        · obtain ⟨b, hb⟩ := hs.step
          exact ⟨encode (s ++ [b]), fun t ht ↦ ⟨_, rfl, fun _ ↦
            ⟨hb, b, by rw [encode_injective ht]⟩⟩⟩
        · exact ⟨encode s, fun t ht ↦ ⟨_, rfl, fun h ↦ (hs (encode_injective ht ▸ h)).elim⟩⟩
      · exact ⟨0, fun s hs ↦ (h ⟨s, hs⟩).elim⟩
  have key (j : ℕ) : ∃ s : Str, encode s = f j ∧ Ext T s ∧ s.length = j := by
    induction j with
    | zero => exact ⟨[], hf0.symm, fun m ↦ ⟨_, List.nil_prefix, by simp, hz m⟩, rfl⟩
    | succ j ih =>
      obtain ⟨s, hs, he, hl⟩ := ih
      obtain ⟨s', hs', h⟩ := hf j s hs
      obtain ⟨he', b, rfl⟩ := h he
      exact ⟨_, hs', he', by simp [hl]⟩
  choose s hs he hl using key
  have hstep (j : ℕ) : ∃ b, s (j + 1) = s j ++ [b] := by
    obtain ⟨s', hs', h⟩ := hf j _ (hs j)
    obtain rfl := encode_injective (hs'.trans (hs (j + 1)).symm)
    exact (h (he j)).2
  let x (i : ℕ) : Bool := decide ((s (i + 1))[i]? = some true)
  have hseg (j : ℕ) : seg x j = s j := by
    induction j with
    | zero => exact (List.length_eq_zero_iff.mp (hl 0)).symm
    | succ j ih =>
      obtain ⟨b, hb⟩ := hstep j
      rw [seg_succ, ih, hb]
      have : x j = b := by simp [x, hb, hl]
      rw [this]
  refine ⟨x, ?_, fun k ↦ ?_⟩
  · obtain ⟨F, hF, hFf⟩ : ∃ F : ℕ × ℕ → Prop, Ar 𝒩 F ∧ ∀ j v, f j = v ↔ F (j, v) :=
      ⟨_, hfA, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒩 fun i : ℕ ↦ ∃ t : Str, F (i + 1, encode t) ∧ t[i]? = some true := by
      arith h𝒩 [hF]
    refine this.of_iff fun i ↦ ⟨?_, fun h ↦ ⟨s (i + 1), (hFf _ _).mp (hs _).symm, by
      simpa [x] using h⟩⟩
    rintro ⟨t, ht, hi⟩
    obtain rfl := encode_injective (((hFf _ _).mpr ht).symm.trans (hs (i + 1)).symm)
    simpa [x] using hi
  · rw [hseg]
    obtain ⟨t, ht, -, h⟩ := he k 0
    exact hp _ _ h ht

/-- **A point which passes countably many sets.** -/
theorem exists_passes (h𝒩 : ArithClosed 𝒩) {F : ℕ → Set Str}
    (hF : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ F p.1) : ∃ x : ℕ → Bool, (Ar 𝒩 fun i ↦ x i = true) ∧
      ∀ n, weight (F n) ≠ ∞ → Passes x (F n) := by
  classical
  let H (n N : ℕ) : Prop := Le (tail (F n) N) (n + 2)
  let B : Set Str := {s | ∃ n N : ℕ, s ∈ F n ∧ N ≤ s.length ∧ H n N}
  have hB : weight B < 1 := by
    let N (n : ℕ) : ℕ := if h : ∃ N, H n N then Nat.find h else 0
    let F' (n : ℕ) : Set Str := {s | s ∈ tail (F n) (N n) ∧ ∃ N, H n N}
    have h1 : B ⊆ ⋃ n, F' n := by
      rintro s ⟨n, M, hs, hl, hM⟩
      refine Set.mem_iUnion.mpr ⟨n, ⟨hs, ?_⟩, M, hM⟩
      have h : ∃ N, H n N := ⟨M, hM⟩
      simp only [N, dite_eq_left h]
      exact (Nat.find_min' h hM).trans hl
    have h2 (n : ℕ) : weight (F' n) ≤ 2⁻¹ ^ (n + (1 + 1)) := by
      by_cases h : ∃ N, H n N
      · have h3 : F' n ⊆ tail (F n) (N n) := fun s hs ↦ hs.1
        refine (weight_mono h3).trans (le_iff.mp ?_)
        simp only [N, dite_eq_left h]
        exact Nat.find_spec h
      · have : F' n = ∅ :=
          Set.eq_empty_of_forall_notMem fun s (hs : _ ∧ ∃ N, H n N) ↦ h hs.2
        simp [this, weight]
    refine ((weight_mono h1).trans ((weight_iUnion_le _).trans (tsum_le_tsum h2))).trans_lt ?_
    rw [tsum_pow_add]
    simp
  obtain ⟨z, hz⟩ := exists_avoid hB
  have hHA : Ar 𝒩 fun p : ℕ × ℕ ↦ H p.1 p.2 := by
    have h1 : Ar 𝒩 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ tail (F p.1.1) p.1.2 := by
      obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ a s, s ∈ F a ↔ Q (a, s) :=
        ⟨_, hF, fun _ _ ↦ Iff.rfl⟩
      simp only [tail, Set.mem_ofPred_eq, h]
      arith h𝒩 [hQ]
    exact (ar_le h𝒩 (F := fun q : ℕ × ℕ ↦ tail (F q.1) q.2) h1).comp h𝒩
      (f := fun p : ℕ × ℕ ↦ (p, p.1 + 2)) (by arith h𝒩)
  have hBA : Ar 𝒩 fun s ↦ s ∈ B := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ a s, s ∈ F a ↔ Q (a, s) :=
      ⟨_, hF, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨P, hP, h'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ a s, H a s ↔ Q (a, s) :=
      ⟨_, hHA, fun _ _ ↦ Iff.rfl⟩
    simp only [B, Set.mem_ofPred_eq, h, h']
    arith h𝒩 [hQ, hP]
  obtain ⟨x, hx, hxT⟩ := exists_branch h𝒩 (T := {s | ∀ t : Str, t <+: s → t ∉ B})
    (by simp only [Set.mem_ofPred_eq]; arith h𝒩 [hBA])
    (fun s t hs ht u hu ↦ hs u (hu.trans ht)) (z := z) fun k t ht ↦ eq_seg ht ▸ hz _
  refine ⟨x, hx, fun n hn ↦ ?_⟩
  obtain ⟨N, hN⟩ := exists_tail_le hn (n + 2)
  exact ⟨N, fun k hk hs ↦ hxT k _ (List.prefix_refl _)
    ⟨n, N, hs, by simpa using hk, le_iff.mpr hN⟩⟩

end TopologyByExample.Forcing.RandomGuess
