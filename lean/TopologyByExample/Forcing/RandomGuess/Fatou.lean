/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Ground
public import TopologyByExample.Forcing.RandomGuess.Submodel
import Mathlib.Probability.ProductMeasure
import Mathlib.Probability.Distributions.Uniform
import all TopologyByExample.Forcing.RandomGuess.Weight

/-!
# Fatou's lemma for the systems of tests

Suppose that for each `i` we are given infinitely many sets `C i l` of strings of small weight, and
let `y` be a point which passes the arithmetical sets of finite weight. Then for almost all `i`
there are infinitely many `l` such that no initial segment of `y` belongs to `C i l`.

For the proof let `D j L` be the set of the points with an initial segment in `C i l` for all `l`
with `j ≤ l ≤ L`. If `L` is large then the measure of `D j L` is close to that of the intersection
`G j` of the sets `D j L'`, and the least number `L` with this property is defined
arithmetically. The sets `G j` increase with `j` and have small measure, so the sets `D j L`, for
these numbers `L`, have a union of small measure.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open MeasureTheory
open scoped ENNReal

variable {𝒩 : Set (Set ℕ)} {T : Set Str} {C : ℕ → Set Str}

/-! ### Weight and measure -/

private theorem coins_eq (s : Str) : coins {x | seg x s.length = s} = 2⁻¹ ^ s.length := by
  refine le_antisymm (coins_le s) ?_
  have he : Set.pi (Finset.range s.length : Finset ℕ) (fun i ↦ {s.getD i false}) ⊆
      {x : ℕ → Bool | seg x s.length = s} := by
    intro x hx
    refine List.ext_getElem? fun i ↦ ?_
    by_cases hi : i < s.length
    · have := hx i (by simpa using hi)
      simp only [Set.mem_singleton_iff] at this
      simp [seg, this, hi]
    · rw [List.getElem?_eq_none (by simpa using hi), List.getElem?_eq_none (by omega)]
  refine le_trans (le_of_eq ?_) (measure_mono he)
  rw [coins, Measure.infinitePi_pi _ fun _ _ ↦ (Set.toFinite _).measurableSet]
  have h1 (b : Bool) : coin {b} = 2⁻¹ := by
    rw [coin, Measure.uniformOfFinset_apply_singleton]
    simp
  simp [h1]

private theorem measurable_level (R : Str → Prop) (k : ℕ) :
    MeasurableSet {x : ℕ → Bool | R (seg x k)} := by
  have h1 (s : Str) : MeasurableSet {x : ℕ → Bool | seg x k = s} := by
    have : {x : ℕ → Bool | seg x k = s} = ⋂ i : ℕ, {x | (seg x k)[i]? = s[i]?} := by
      ext x
      simp only [Set.mem_ofPred_eq, Set.mem_iInter]
      exact ⟨fun h i ↦ by rw [h], List.ext_getElem?⟩
    rw [this]
    refine MeasurableSet.iInter fun i ↦ ?_
    by_cases hi : i < k
    · have : {x : ℕ → Bool | (seg x k)[i]? = s[i]?} = (fun x ↦ x i) ⁻¹' {b | some b = s[i]?} := by
        ext x
        simp [seg, List.getElem?_range hi]
      rw [this]
      exact measurable_pi_apply i (Set.toFinite _).measurableSet
    · have (x : ℕ → Bool) : (seg x k)[i]? = none := List.getElem?_eq_none (by simp; omega)
      simp [this]
  have : {x : ℕ → Bool | R (seg x k)} = ⋃ s : {s : Str // R s}, {x | seg x k = s} := by
    ext x
    simp
  rw [this]
  exact MeasurableSet.iUnion fun s ↦ h1 s

/-- The points with an initial segment in the set. -/
private def hits (T : Set Str) : Set (ℕ → Bool) := {x | ∃ k, seg x k ∈ T}

private theorem measurable_hits (T : Set Str) : MeasurableSet (hits T) := by
  have : hits T = ⋃ k, {x | seg x k ∈ T} := by
    ext x
    simp [hits]
  rw [this]
  exact MeasurableSet.iUnion fun k ↦ measurable_level (· ∈ T) k

private theorem coins_hits_le (T : Set Str) : coins (hits T) ≤ weight T := by
  have h1 : hits T ⊆ ⋃ s : Str, {x | s ∈ T ∧ seg x s.length = s} := by
    rintro x ⟨k, hk⟩
    exact Set.mem_iUnion.mpr ⟨_, hk, by simp⟩
  refine (measure_mono h1).trans ((measure_iUnion_le _).trans (tsum_le_tsum fun s ↦ ?_))
  by_cases hs : s ∈ T
  · rw [Set.indicator_of_mem hs]
    exact (measure_mono (Set.ofPred_subset_ofPred.mpr fun x hx ↦ hx.2)).trans (coins_le s)
  · rw [Set.indicator_of_notMem hs]
    simp [hs]

/-- The weight of a set of pairwise incomparable strings. -/
private theorem weight_eq (h : ∀ s ∈ T, ∀ t ∈ T, s <+: t → s = t) : weight T = coins (hits T) := by
  have h1 : hits T = ⋃ s : Str, {x | s ∈ T ∧ seg x s.length = s} := by
    ext x
    simp only [hits, Set.mem_ofPred_eq, Set.mem_iUnion]
    exact ⟨fun ⟨k, hk⟩ ↦ ⟨_, hk, by simp⟩, fun ⟨s, hs, h⟩ ↦ ⟨s.length, h.symm ▸ hs⟩⟩
  rw [h1, measure_iUnion]
  · unfold weight
    refine tsum_congr fun s ↦ ?_
    by_cases hs : s ∈ T
    · rw [Set.indicator_of_mem hs, ← coins_eq s]
      simp [hs]
    · rw [Set.indicator_of_notMem hs]
      simp [hs]
  · intro s t hst
    refine Set.disjoint_left.mpr fun x ⟨hs, hx⟩ ⟨ht, hx'⟩ ↦ hst ?_
    rcases le_total s.length t.length with hl | hl
    · exact h s hs t ht (hx ▸ hx' ▸ seg_prefix x (by simpa [hx, hx'] using hl))
    · exact (h t ht s hs (hx ▸ hx' ▸ seg_prefix x (by simpa [hx, hx'] using hl))).symm
  · exact fun s ↦ (measurable_level (fun t ↦ s ∈ T ∧ t = s) s.length)

/-! ### Intersections -/

/-- The strings with initial segments in `C l` for all `l` with `j ≤ l ≤ L`. -/
def Meets (C : ℕ → Set Str) (j L : ℕ) (s : Str) : Prop :=
  ∀ l : ℕ, j ≤ l → l ≤ L → ∃ t : Str, t <+: s ∧ t ∈ C l

/-- The number `L` is so large that the points meeting `C l` for `j ≤ l ≤ L`, but not for
`j ≤ l ≤ L'`, have measure at most `2⁻ⁿ`. -/
def Close (C : ℕ → Set Str) (n j L : ℕ) : Prop := ∀ L' : ℕ, ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M →
  Le {s | s.length = M ∧ Meets C j L s ∧ ¬ Meets C j L' s} n

/-- The union of the intersections up to the least close numbers. -/
def Cover (C : ℕ → Set Str) (n : ℕ) (s : Str) : Prop :=
  ∃ j L : ℕ, Close C (n + j) j L ∧ (∀ L' : ℕ, L' < L → ¬ Close C (n + j) j L') ∧ Meets C j L s

/-- The minimal members of the cover. -/
def cover (C : ℕ → Set Str) (n : ℕ) : Set Str :=
  {s | Cover C n s ∧ ∀ t : Str, t <+: s → Cover C n t → t = s}

private theorem Meets.mono {j L : ℕ} {s t : Str} (h : Meets C j L s) (hst : s <+: t) :
    Meets C j L t := fun l h1 h2 ↦
  let ⟨u, hu, hC⟩ := h l h1 h2
  ⟨u, hu.trans hst, hC⟩

private def D (C : ℕ → Set Str) (j L : ℕ) : Set (ℕ → Bool) :=
  {x | ∀ l : ℕ, j ≤ l → l ≤ L → x ∈ hits (C l)}

private theorem measurable_D (j L : ℕ) : MeasurableSet (D C j L) := by
  have : D C j L = ⋂ l : ℕ, ⋂ _ : j ≤ l, ⋂ _ : l ≤ L, hits (C l) := by
    ext x
    simp [D]
  rw [this]
  exact MeasurableSet.iInter fun l ↦ MeasurableSet.iInter fun _ ↦ MeasurableSet.iInter fun _ ↦
    measurable_hits _

private theorem meets_seg {j L : ℕ} {B : ℕ} (hB : ∀ l ≤ L, ∀ s ∈ C l, s.length ≤ B)
    (x : ℕ → Bool) {M : ℕ} (hM : B ≤ M) : Meets C j L (seg x M) ↔ x ∈ D C j L := by
  refine forall₃_congr fun l h1 h2 ↦ ⟨?_, ?_⟩
  · rintro ⟨t, ht, hC⟩
    exact ⟨t.length, (eq_seg ht) ▸ hC⟩
  · rintro ⟨k, hk⟩
    exact ⟨_, seg_prefix x (by simpa using (hB l h2 _ hk).trans hM), hk⟩

private theorem close_iff {n j L : ℕ} (hC : ∀ l, ∃ B, ∀ s ∈ C l, s.length ≤ B) :
    Close C n j L ↔ ∀ L', coins (D C j L \ D C j L') ≤ 2⁻¹ ^ n := by
  choose B hB using hC
  refine forall_congr' fun L' ↦ ?_
  have hb (K : ℕ) (hK : K ≤ L + L') : ∀ l ≤ K, ∀ s ∈ C l,
      s.length ≤ ∑ l ∈ Finset.range (L + L' + 1), B l := fun l hl s hs ↦
    (hB l s hs).trans (Finset.single_le_sum (f := B) (fun _ _ ↦ Nat.zero_le _)
      (Finset.mem_range.mpr (by omega)))
  have key (M : ℕ) (hM : ∑ l ∈ Finset.range (L + L' + 1), B l ≤ M) :
      weight {s | s.length = M ∧ Meets C j L s ∧ ¬ Meets C j L' s} =
        coins (D C j L \ D C j L') := by
    rw [weight_eq (by
      rintro s ⟨h1, -⟩ t ⟨h2, -⟩ hst
      exact hst.eq_of_length (h1.trans h2.symm))]
    congr 1
    ext x
    constructor
    · rintro ⟨k, hk, h1, h2⟩
      obtain rfl : k = M := by simpa using hk
      exact ⟨(meets_seg (hb L (by omega)) x hM).mp h1,
        fun h ↦ h2 ((meets_seg (hb L' (by omega)) x hM).mpr h)⟩
    · exact fun ⟨h1, h2⟩ ↦ ⟨M, by simp, (meets_seg (hb L (by omega)) x hM).mpr h1,
        fun h ↦ h2 ((meets_seg (hb L' (by omega)) x hM).mp h)⟩
  constructor
  · rintro ⟨M₀, h⟩
    rw [← key _ (le_max_right M₀ _)]
    exact le_iff.mp (h _ (le_max_left _ _))
  · exact fun h ↦ ⟨_, fun M hM ↦ le_iff.mpr ((key M hM).trans_le h)⟩

private theorem exists_close (hC : ∀ l, ∃ B, ∀ s ∈ C l, s.length ≤ B) (n j : ℕ) :
    ∃ L, Close C n j L := by
  have ha : Antitone (D C j) := fun L L' h x hx l h1 h2 ↦ hx l h1 (h2.trans h)
  have ht := tendsto_measure_iInter_atTop (μ := coins) (s := fun L ↦ D C j L \ ⋂ L', D C j L')
    (fun L ↦ ((measurable_D j L).diff (MeasurableSet.iInter fun L' ↦
      measurable_D j L')).nullMeasurableSet)
    (fun L L' h ↦ Set.sdiff_subset_sdiff_left (ha h)) ⟨0, measure_ne_top _ _⟩
  have h0 : ⋂ L, D C j L \ ⋂ L', D C j L' = ∅ := by
    refine Set.eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hx := Set.mem_iInter.mp hx
    exact (hx 0).2 (Set.mem_iInter.mpr fun L ↦ (hx L).1)
  rw [h0, measure_empty] at ht
  obtain ⟨L, hL⟩ := (ht.eventually (Iic_mem_nhds (ENNReal.pow_pos (a := 2⁻¹) (by simp) n))).exists
  refine ⟨L, (close_iff hC).mpr fun L' ↦ (measure_mono ?_).trans hL⟩
  exact Set.sdiff_subset_sdiff_right (Set.iInter_subset _ L')

/-- **The cover is light.** -/
private theorem weight_cover_le (hC : ∀ l, ∃ B, ∀ s ∈ C l, s.length ≤ B) {e : ℝ≥0∞}
    (he : ∀ l, weight (C l) ≤ e) (n : ℕ) : weight (cover C (n + 1)) ≤ e + 2⁻¹ ^ n := by
  rw [weight_eq (by
    rintro s ⟨h1, -⟩ t ⟨-, h2⟩ hst
    exact h2 s hst h1)]
  let G (j : ℕ) := ⋂ L, D C j L
  have hG : Monotone G := fun j j' h x hx ↦ Set.mem_iInter.mpr fun L l h1 h2 ↦
    Set.mem_iInter.mp hx L l (h.trans h1) h2
  have h1 : hits (cover C (n + 1)) ⊆ (⋃ j, G j) ∪ ⋃ j, {x | ∃ L, Close C (n + 1 + j) j L ∧
      (∀ L' : ℕ, L' < L → ¬ Close C (n + 1 + j) j L') ∧ x ∈ D C j L \ G j} := by
    rintro x ⟨k, ⟨j, L, h1, h2, h3⟩, -⟩
    by_cases hx : x ∈ G j
    · exact .inl (Set.mem_iUnion.mpr ⟨j, hx⟩)
    · refine .inr (Set.mem_iUnion.mpr ⟨j, L, h1, h2, fun l hl hL ↦ ?_, hx⟩)
      obtain ⟨t, ht, hC⟩ := h3 l hl hL
      exact ⟨t.length, eq_seg ht ▸ hC⟩
  refine (measure_mono h1).trans ((measure_union_le _ _).trans (add_le_add ?_ ?_))
  · rw [hG.measure_iUnion]
    refine iSup_le fun j ↦ (measure_mono fun x hx ↦ ?_).trans ((coins_hits_le (C j)).trans (he j))
    exact Set.mem_iInter.mp hx j j le_rfl le_rfl
  · refine (measure_iUnion_le _).trans ((tsum_le_tsum fun j ↦ ?_).trans (tsum_pow_add n).le)
    by_cases h : ∃ L, Close C (n + 1 + j) j L ∧ ∀ L' : ℕ, L' < L → ¬ Close C (n + 1 + j) j L'
    · obtain ⟨L, h2, h3⟩ := h
      have h4 : {x | ∃ L, Close C (n + 1 + j) j L ∧
          (∀ L' : ℕ, L' < L → ¬ Close C (n + 1 + j) j L') ∧ x ∈ D C j L \ G j} ⊆
            ⋃ L', D C j L \ D C j L' := by
        rintro x ⟨K, h4, h5, hx, hG⟩
        obtain rfl : K = L := by
          rcases Nat.lt_trichotomy K L with h | h | h
          · exact (h3 K h h4).elim
          · exact h
          · exact (h5 L h h2).elim
        by_contra hc
        refine hG (Set.mem_iInter.mpr fun L' ↦ ?_)
        by_contra hx'
        exact hc (Set.mem_iUnion.mpr ⟨L', hx, hx'⟩)
      have h5 : Monotone fun L' ↦ D C j L \ D C j L' := fun L₁ L₂ h ↦
        Set.sdiff_subset_sdiff_right fun x hx l h1 h2 ↦ hx l h1 (h2.trans h)
      refine (measure_mono h4).trans ?_
      rw [h5.measure_iUnion]
      refine iSup_le fun L' ↦ ((close_iff hC).mp h2 L').trans (le_of_eq ?_)
      congr 1
      omega
    · have : {x | ∃ L, Close C (n + 1 + j) j L ∧ (∀ L' : ℕ, L' < L → ¬ Close C (n + 1 + j) j L') ∧
          x ∈ D C j L \ G j} = ∅ :=
        Set.eq_empty_of_forall_notMem fun x ⟨L, h1, h2, _⟩ ↦ h ⟨L, h1, h2⟩
      rw [this, measure_empty]
      exact zero_le

/-- **The cover contains initial segments of the points which meet almost all sets.** -/
private theorem hits_cover (hC : ∀ l, ∃ B, ∀ s ∈ C l, s.length ≤ B) {n j : ℕ} {y : ℕ → Bool}
    (hy : ∀ l ≥ j, y ∈ hits (C l)) : ∃ k, seg y k ∈ cover C n := by
  classical
  have h1 := exists_close hC (n + j) j
  have h2 : ∃ k, Cover C n (seg y k) := by
    choose B hB using hC
    refine ⟨∑ l ∈ Finset.range (Nat.find h1 + 1), B l, j, Nat.find h1, Nat.find_spec h1,
      fun L' h ↦ Nat.find_min h1 h, (meets_seg (fun l hl s hs ↦ ?_) y le_rfl).mpr
        fun l hl _ ↦ hy l hl⟩
    exact (hB l s hs).trans (Finset.single_le_sum (f := B) (fun _ _ ↦ Nat.zero_le _)
      (Finset.mem_range.mpr (by omega)))
  refine ⟨Nat.find h2, Nat.find_spec h2, fun t ht htc ↦ ht.eq_of_length_le ?_⟩
  rw [length_seg]
  exact Nat.find_min' h2 (eq_seg ht ▸ htc)

/-- The covers are arithmetical, uniformly in a parameter. -/
theorem ar_cover (h𝒩 : ArithClosed 𝒩) {C : ℕ → ℕ → Set Str}
    (hC : Ar 𝒩 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ C p.1.1 p.1.2) :
    Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ cover (C p.1) p.1 := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar 𝒩 Q ∧ ∀ i l s, s ∈ C i l ↔ Q ((i, l), s) :=
    ⟨_, hC, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨P, hP, hP'⟩ : ∃ P : (ℕ × ℕ × ℕ) × Str → Prop, Ar 𝒩 P ∧
      ∀ i j L s, Meets (C i) j L s ↔ P ((i, j, L), s) := by
    refine ⟨fun p ↦ Meets (C p.1.1) p.1.2.1 p.1.2.2 p.2, ?_, fun _ _ _ _ ↦ Iff.rfl⟩
    simp only [Meets, h]
    arith h𝒩 [hQ]
  obtain ⟨K, hK, hK'⟩ : ∃ K : ℕ × ℕ × ℕ × ℕ → Prop, Ar 𝒩 K ∧
      ∀ i n j L, Close (C i) n j L ↔ K (i, n, j, L) := by
    refine ⟨fun p ↦ Close (C p.1) p.2.1 p.2.2.1 p.2.2.2, ?_, fun _ _ _ _ ↦ Iff.rfl⟩
    obtain ⟨E, hE, hE'⟩ : ∃ E : (ℕ × ℕ × ℕ × ℕ × ℕ) × ℕ → Prop, Ar 𝒩 E ∧ ∀ i j L L' M n,
        Le {s | s.length = M ∧ Meets (C i) j L s ∧ ¬ Meets (C i) j L' s} n ↔
          E ((i, j, L, L', M), n) := by
      refine ⟨_, ar_le h𝒩 (F := fun p : ℕ × ℕ × ℕ × ℕ × ℕ ↦ {s : Str | s.length = p.2.2.2.2 ∧
        Meets (C p.1) p.2.1 p.2.2.1 s ∧ ¬ Meets (C p.1) p.2.1 p.2.2.2.1 s}) ?_,
          fun _ _ _ _ _ _ ↦ Iff.rfl⟩
      simp only [Set.mem_ofPred_eq, hP']
      arith h𝒩 [hP]
    simp only [Close, hE']
    arith h𝒩 [hE]
  simp only [cover, Cover, Set.mem_ofPred_eq, hK', hP']
  arith h𝒩 [hK, hP]

/-- **Fatou's lemma.** Let the sets `A i l e m` with `e < c` have weight at most `2⁻ᵐ`. There is an
arithmetical set of finite weight such that, for every point `y` which passes it and for almost all
`i`, there are infinitely many `l` such that no initial segment of `y` belongs to one of the sets
`A i l e m` with `e < c` and `i ≤ m`. -/
theorem exists_fatou (h𝒩 : ArithClosed 𝒩) (c : ℕ) {A : ℕ → ℕ → ℕ → ℕ → Set Str}
    (hA : Ar 𝒩 fun p : (ℕ × ℕ × ℕ × ℕ) × Str ↦ p.2 ∈ A p.1.1 p.1.2.1 p.1.2.2.1 p.1.2.2.2)
    (hb : ∀ i l e m, ∃ B, ∀ s ∈ A i l e m, s.length ≤ B)
    (hw : ∀ i l e m, weight (A i l e m) ≤ 2⁻¹ ^ m) :
    ∃ E : Set Str, (Ar 𝒩 fun s ↦ s ∈ E) ∧ weight E ≠ ∞ ∧ ∀ y, Passes y E → ∃ k : ℕ, ∀ i ≥ k,
      ∀ j : ℕ, ∃ l ≥ j, ∀ e < c, ∀ m ≥ i, ∀ s ∈ A i l e m, s ≠ seg y s.length := by
  let C (i l : ℕ) : Set Str := {s | ∃ e m : ℕ, e < c ∧ i ≤ m ∧ m < i + l ∧ s ∈ A i l e m}
  let E₂ : Set Str := {s | ∃ e i l m : ℕ, e < c ∧ i + l ≤ m ∧ s ∈ A i l e m}
  have hCb (i l : ℕ) : ∃ B, ∀ s ∈ C i l, s.length ≤ B := by
    choose B hB using hb i l
    refine ⟨∑ e ∈ Finset.range c, ∑ m ∈ Finset.range (i + l), B e m, ?_⟩
    rintro s ⟨e, m, he, -, hm, hs⟩
    refine (hB e m s hs).trans (le_trans ?_ (Finset.single_le_sum
      (f := fun e ↦ ∑ m ∈ Finset.range (i + l), B e m) (fun _ _ ↦ Nat.zero_le _)
        (Finset.mem_range.mpr he)))
    exact Finset.single_le_sum (f := B e) (fun _ _ ↦ Nat.zero_le _) (Finset.mem_range.mpr hm)
  have hgeo (i : ℕ) : ∑' m : ℕ, (2⁻¹ : ℝ≥0∞) ^ (m + i) = 2 * 2⁻¹ ^ i := by
    rw [← tsum_pow_add i, ← ENNReal.tsum_mul_left]
    refine tsum_congr fun m ↦ ?_
    rw [← add_assoc, pow_succ, mul_comm, mul_assoc, ENNReal.inv_mul_cancel (by simp) (by simp),
      mul_one]
  have hCw (i l : ℕ) : weight (C i l) ≤ c * (2 * 2⁻¹ ^ i) := by
    have h1 : C i l ⊆ ⋃ e : Fin c, ⋃ m : ℕ, A i l e (m + i) := by
      rintro s ⟨e, m, he, hi, -, hs⟩
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hi
      exact Set.mem_iUnion.mpr ⟨⟨e, he⟩, Set.mem_iUnion.mpr ⟨m, hs⟩⟩
    have h2 (e : Fin c) : weight (⋃ m : ℕ, A i l e (m + i)) ≤ 2 * 2⁻¹ ^ i :=
      (weight_iUnion_le _).trans ((tsum_le_tsum fun m ↦ hw i l e (m + i)).trans (hgeo i).le)
    refine (weight_mono h1).trans ((weight_iUnion_le _).trans ((tsum_le_tsum h2).trans ?_))
    simp
  have hEw : weight E₂ ≠ ∞ := by
    have h1 : E₂ ⊆ ⋃ e : Fin c, ⋃ i : ℕ, ⋃ l : ℕ, ⋃ m : ℕ, A i l e (m + (l + i)) := by
      rintro s ⟨e, i, l, m, he, hi, hs⟩
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hi
      refine Set.mem_iUnion.mpr ⟨⟨e, he⟩, Set.mem_iUnion.mpr ⟨i, Set.mem_iUnion.mpr ⟨l,
        Set.mem_iUnion.mpr ⟨m, ?_⟩⟩⟩⟩
      rwa [add_comm l i]
    refine ne_top_of_le_ne_top (b := ∑' _ : Fin c, (8 : ℝ≥0∞)) (by simp [ENNReal.mul_eq_top])
      ((weight_mono h1).trans ((weight_iUnion_le _).trans (tsum_le_tsum fun e ↦ ?_)))
    calc weight (⋃ i : ℕ, ⋃ l : ℕ, ⋃ m : ℕ, A i l e (m + (l + i)))
        ≤ ∑' i : ℕ, ∑' l : ℕ, ∑' m : ℕ, (2⁻¹ : ℝ≥0∞) ^ (m + (l + i)) :=
          (weight_iUnion_le _).trans (tsum_le_tsum fun i ↦ (weight_iUnion_le _).trans
            (tsum_le_tsum fun l ↦ (weight_iUnion_le _).trans (tsum_le_tsum fun m ↦ hw _ _ _ _)))
      _ = 8 := by
        have h0 := hgeo 0
        simp only [add_zero, pow_zero, mul_one] at h0
        simp only [hgeo, ENNReal.tsum_mul_left, h0]
        norm_num
  have hcw (i : ℕ) : weight (cover (C (i + 1)) (i + 1)) ≤ (c + 1) * 2⁻¹ ^ i := by
    refine (weight_cover_le (hCb _) (hCw _) i).trans (le_of_eq ?_)
    rw [add_mul, one_mul, pow_succ', ← mul_assoc 2, ENNReal.mul_inv_cancel (by simp) (by simp),
      one_mul]
  have hEl {i l e m : ℕ} {s : Str} (hs : s ∈ A i l e m) : m ≤ s.length := le_length hs (hw i l e m)
  refine ⟨{s | ∃ i : ℕ, s ∈ cover (C (i + 1)) (i + 1)} ∪ E₂, ?_, ?_, fun y hy ↦ ?_⟩
  · obtain ⟨Q, hQ, h⟩ : ∃ Q : (ℕ × ℕ × ℕ × ℕ) × Str → Prop, Ar 𝒩 Q ∧
        ∀ i l e m s, s ∈ A i l e m ↔ Q ((i, l, e, m), s) := ⟨_, hA, fun _ _ _ _ _ ↦ Iff.rfl⟩
    have hC : Ar 𝒩 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ C p.1.1 p.1.2 := by
      simp only [C, Set.mem_ofPred_eq, h]
      arith h𝒩 [hQ]
    have h2 := ar_cover h𝒩 hC
    obtain ⟨P, hP, h'⟩ : ∃ P : ℕ × Str → Prop, Ar 𝒩 P ∧ ∀ i s, s ∈ cover (C i) i ↔ P (i, s) :=
      ⟨_, h2, fun _ _ ↦ Iff.rfl⟩
    simp only [E₂, Set.mem_union, Set.mem_ofPred_eq, h, h']
    arith h𝒩 [hQ, hP]
  · refine ne_top_of_le_ne_top (ENNReal.add_ne_top.mpr ⟨?_, hEw⟩) (weight_union_le _ _)
    have h1 : {s | ∃ i : ℕ, s ∈ cover (C (i + 1)) (i + 1)} ⊆
        ⋃ i : ℕ, cover (C (i + 1)) (i + 1) := fun s ⟨i, hi⟩ ↦ Set.mem_iUnion.mpr ⟨i, hi⟩
    refine ne_top_of_le_ne_top (b := (c + 1) * 2) (by simp [ENNReal.mul_eq_top])
      ((weight_mono h1).trans ((weight_iUnion_le _).trans ((tsum_le_tsum hcw).trans ?_)))
    have h0 := hgeo 0
    simp only [add_zero, pow_zero, mul_one] at h0
    rw [ENNReal.tsum_mul_left, h0]
  · obtain ⟨n, hn⟩ := hy
    refine ⟨n + c + 1, fun i hi j ↦ ?_⟩
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ i by omega)
    by_contra! hc
    have h1 (l : ℕ) (hl : l ≥ j) : y ∈ hits (C (i + 1) l) := by
      obtain ⟨e, he, m, hm, s, hs, hsy⟩ := hc l hl
      have h2 := hEl hs
      refine ⟨s.length, hsy ▸ ⟨e, m, he, hm, ?_, hs⟩⟩
      by_contra! hlt
      exact hn s.length (by omega) (hsy ▸ .inr ⟨e, i + 1, l, m, he, hlt, hs⟩)
    obtain ⟨K, hK⟩ := hits_cover (hCb _) (n := i + 1) h1
    have h2 : weight (cover (C (i + 1)) (i + 1)) ≤ 2⁻¹ ^ (i - c) := by
      refine (hcw i).trans ?_
      have h3 : ((c : ℝ≥0∞) + 1) ≤ 2 ^ c := by exact_mod_cast Nat.lt_two_pow_self
      refine (mul_le_mul_left h3 _).trans (le_of_eq ?_)
      obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le (show c ≤ i by omega)
      rw [pow_add, ← mul_assoc, ← mul_pow, ENNReal.mul_inv_cancel (by simp) (by simp), one_pow,
        one_mul, Nat.add_sub_cancel_left]
    have h3 := le_length hK h2
    rw [length_seg] at h3
    exact hn K (by omega) (.inl ⟨i, hK⟩)

/-- **Fatou's lemma holds for good submodels.** -/
theorem fatouAt {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {θ N d : ZFSet.{u}}
    {y : ℕ → Bool} {S : Set Str} (hm : ArithModel W θ N) (hT : (tests V y S d).Mem N)
    (hG : (tests V y S d).Good N) : FatouAt (tests V y S d) N := by
  intro h hh c hf hD
  -- all values are given by an arithmetical function
  have hval (i l e m : ℕ) : ∃ a : ℕ, apply (apply h (ZFSet.pair (zfNat i) (zfNat l)))
      (ZFSet.pair (zfNat e) (zfNat m)) = zfNat a ∧ weight (listSet a) ≤ 2⁻¹ ^ m := by
    have ha := apply_mem_codomain (hD i l).func (ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩)
    obtain ⟨a, ha⟩ := mem_omega_iff.mp (natSet_subset _ ha)
    exact ⟨a, ha, (mem_testsW.mp (ha ▸ (hD i l).small e m)).2⟩
  choose a ha haw using hval
  have hpair {p q : ZFSet.{u}} : ∃ c ∈ ZFSet.pair p q, p ∈ c ∧ q ∈ c :=
    ⟨{p, q}, by simp [ZFSet.pair], by simp, by simp⟩
  have hgr (i l e m b : ℕ) : (∃ v ∈ h, ∃ c ∈ v, ∃ p ∈ c, ∃ g ∈ c, v = ZFSet.pair p g ∧
      p = ZFSet.pair (zfNat i) (zfNat l) ∧ ∃ w ∈ g, ∃ c' ∈ w, ∃ p' ∈ c',
        w = ZFSet.pair p' (zfNat b) ∧ p' = ZFSet.pair (zfNat e) (zfNat m)) ↔ a i l e m = b := by
    have hgf := (hD i l).func
    have hgn := isFunction_of_isFunc hgf
    have hp := pair_apply_mem hgn (a := ZFSet.pair (zfNat e) (zfNat m)) (by
      rw [dom_eq_of_isFunc hgf]
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩)
    have hdom : ZFSet.pair (zfNat i) (zfNat l) ∈ dom h := by
      by_contra hc
      rw [apply_eq_empty_of_notMem_dom hc] at hp
      exact ZFSet.notMem_empty _ hp
    rw [ha] at hp
    constructor
    · rintro ⟨_, hv, _, -, _, -, g, -, rfl, rfl, w, hw, _, -, _, -, rfl, rfl⟩
      rw [apply_eq_of_mem hf hv] at hp hgn
      exact zfNat_injective (hgn.2 _ _ _ hp hw)
    · rintro rfl
      obtain ⟨c₁, hc₁, h1, h2⟩ := hpair (p := ZFSet.pair (zfNat i) (zfNat l))
        (q := apply h (ZFSet.pair (zfNat i) (zfNat l)))
      obtain ⟨c₂, hc₂, h3, -⟩ := hpair (p := ZFSet.pair (zfNat e) (zfNat m))
        (q := zfNat (a i l e m))
      exact ⟨_, pair_apply_mem hf hdom, c₁, hc₁, _, h1, _, h2, rfl, rfl, _, hp, c₂, hc₂, _, h3,
        rfl, rfl⟩
  have hne := hm.nonempty
  have hA := hm.arithClosed
  have h1 := ar_of_bdef hm (R := fun i l e m b ↦ ∃ v ∈ h, ∃ c ∈ v, ∃ p ∈ c, ∃ g ∈ c,
    v = ZFSet.pair p g ∧ p = ZFSet.pair i l ∧ ∃ w ∈ g, ∃ c' ∈ w, ∃ p' ∈ c',
      w = ZFSet.pair p' b ∧ p' = ZFSet.pair e m) (by bdef hne)
  simp only [hgr] at h1
  have h2 : Ar (reals N) fun p : (ℕ × ℕ × ℕ × ℕ) × Str ↦
      p.2 ∈ listSet (a p.1.1 p.1.2.1 p.1.2.2.1 p.1.2.2.2) := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ × ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧
      ∀ i l e m b, a i l e m = b ↔ Q (i, l, e, m, b) := ⟨_, h1, fun _ _ _ _ _ ↦ Iff.rfl⟩
    have : Ar (reals N) fun p : (ℕ × ℕ × ℕ × ℕ) × Str ↦ ∃ L : List Str,
      Q (p.1.1, p.1.2.1, p.1.2.2.1, p.1.2.2.2, encode L) ∧ p.2 ∈ L := by arith hA [hQ]
    refine this.of_iff fun p ↦ exists_congr fun L ↦ ?_
    rw [← h, eq_comm]
  obtain ⟨E, hE, hEw, H⟩ := exists_fatou hA c h2 (fun i l e m ↦ by
    by_cases hL : ∃ L : List Str, encode L = a i l e m
    · obtain ⟨L, hL⟩ := hL
      refine ⟨(L.map List.length).sum, ?_⟩
      rintro s ⟨L', hL', hs⟩
      obtain rfl := encode_injective (hL.trans hL'.symm)
      exact List.le_sum_of_mem (List.mem_map_of_mem hs)
    · exact ⟨0, fun s ⟨L, hs, _⟩ ↦ (hL ⟨L, hs⟩).elim⟩) (fun i l e m ↦ haw i l e m)
  obtain ⟨k, hk⟩ := H y (passes_of_good hm hT hG hE hEw)
  refine ⟨k, fun i hi j ↦ ?_⟩
  obtain ⟨l, hl, h3⟩ := hk i hi j
  refine ⟨l, hl, fun e he m hm' hb ↦ ?_⟩
  rw [ha] at hb
  obtain ⟨s, hs, hsy⟩ := mem_testsBad.mp hb
  exact h3 e he m hm' s hs hsy

/-- **Fatou's lemma for the systems of the ground model.** -/
theorem IsGround.fatouAt {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {U : ZFSet.{u} → Set ℕ} {θ N : ZFSet.{u}} (hm : Model W θ N) (hp : primSet ∈ N)
    {T : TestSystem.{u}} (hT : T ∈ systems V U) (hN : T.Mem N) (hG : T.Good N) : FatouAt T N := by
  obtain ⟨δ, -, rfl⟩ := hT
  exact RandomGuess.fatouAt ⟨hm, hp⟩ hN hG

end TopologyByExample.Forcing.RandomGuess
