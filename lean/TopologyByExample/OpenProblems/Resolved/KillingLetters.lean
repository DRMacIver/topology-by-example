/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.Separation.Hausdorff

/-!
# Paracompactness of spaces of words

Let `G` be a space whose elements are words with letters over the points of a metric space `M`. For
a set `B` in `M` let `r B g` be the word in which all letters that are not over `B` are deleted. The
map `r B` is not continuous in general, but for a Lipschitz function `l` on `M` the word
`r {m | t < l m} g` depends continuously on `g` up to a set of numbers `t` of small measure. So the
integral of `φ (r {m | t < l m} g)` over `t ∈ (0, 1)` is a continuous function of `g` for a
continuous bounded function `φ`. This makes it possible to construct locally finite families of open
sets that cover the words with letters over `k` points, by recursion on `k`.

The main result is `Letters.paracompactSpace`. It is applied to free topological groups and to free
topological linear spaces in other files.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology Filter MeasureTheory
open scoped NNReal ENNReal

namespace TopologyByExample.OpenProblems.Resolved.KillingLetters

/-! ### Countable unions of locally finite families of cozero sets -/

section Good

variable {G : Type} [TopologicalSpace G]

/-- The set `O` is covered by a sequence of locally finite families of cozero sets that are
contained in members of `𝒰`. -/
def Good (𝒰 : Set (Set G)) (O : Set G) : Prop :=
  ∃ (J : ℕ → Type) (v : ∀ j, J j → G → ℝ),
    (∀ j a, Continuous (v j a) ∧ (∀ g, 0 ≤ v j a g) ∧ ∃ U ∈ 𝒰, ∀ g, 0 < v j a g → g ∈ U) ∧
    (∀ j, LocallyFinite fun a ↦ support (v j a)) ∧ ∀ g ∈ O, ∃ j a, 0 < v j a g

theorem Good.mono {𝒰 : Set (Set G)} {O O' : Set G} (h : Good 𝒰 O) (hO : O' ⊆ O) : Good 𝒰 O' := by
  obtain ⟨J, v, h1, h2, h3⟩ := h
  exact ⟨J, v, h1, h2, fun g hg ↦ h3 g (hO hg)⟩

theorem Good.iUnion {𝒰 : Set (Set G)} {O : ℕ → Set G} (h : ∀ n, Good 𝒰 (O n)) :
    Good 𝒰 (⋃ n, O n) := by
  choose J v h1 h2 h3 using h
  refine ⟨fun j ↦ J (Nat.unpair j).1 (Nat.unpair j).2, fun j ↦ v (Nat.unpair j).1 (Nat.unpair j).2,
    fun j a ↦ h1 _ _ a, fun j ↦ h2 _ _, fun g hg ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 hg
  obtain ⟨j, a, ha⟩ := h3 n g hn
  have : ∀ p : ℕ × ℕ, p = (n, j) → ∃ a, 0 < v p.1 p.2 a g := by
    rintro _ rfl
    exact ⟨a, ha⟩
  exact ⟨Nat.pair n j, this _ (Nat.unpair_pair n j)⟩

theorem good_empty (𝒰 : Set (Set G)) : Good 𝒰 ∅ :=
  ⟨fun _ ↦ Empty, fun _ a ↦ a.elim, fun _ a ↦ a.elim, fun _ ↦ locallyFinite_of_finite _,
    fun _ hg ↦ hg.elim⟩

section Sum

variable {J : Type} {v : J → G → ℝ} (hv : ∀ a, Continuous (v a)) (h0 : ∀ a g, 0 ≤ v a g)
  (hl : LocallyFinite fun a ↦ support (v a))

include h0 hl in
theorem finsum_pos_iff (g : G) : 0 < ∑ᶠ a, v a g ↔ ∃ a, 0 < v a g := by
  have hf : (support fun a ↦ v a g).Finite := hl.point_finite g
  constructor
  · intro h
    by_contra! h'
    have : (fun a ↦ v a g) = fun _ ↦ 0 := funext fun a ↦ le_antisymm (h' a) (h0 a g)
    rw [this, finsum_zero] at h
    exact lt_irrefl _ h
  · rintro ⟨a, ha⟩
    rw [finsum_eq_sum _ hf]
    exact Finset.sum_pos' (fun a _ ↦ h0 a g) ⟨a, hf.mem_toFinset.2 ha.ne', ha⟩

end Sum

/-- The union of the members of the families contains a cozero set that contains `O`. -/
theorem Good.exists_continuous {𝒰 : Set (Set G)} {O : Set G} (h : Good 𝒰 O) :
    ∃ φ : G → ℝ, Continuous φ ∧ (∀ g, 0 ≤ φ g ∧ φ g ≤ 1) ∧ (∀ g ∈ O, 0 < φ g) ∧
      Good 𝒰 {g | 0 < φ g} := by
  obtain ⟨J, v, h1, h2, h3⟩ := h
  let s (j : ℕ) (g : G) : ℝ := min 1 (∑ᶠ a, v j a g)
  have hs (j) : Continuous (s j) :=
    continuous_const.min (continuous_finsum (fun a ↦ (h1 j a).1) (h2 j))
  have hs0 (j g) : 0 ≤ s j g := le_min zero_le_one (finsum_nonneg fun a ↦ (h1 j a).2.1 g)
  have hsp (j g) : 0 < s j g ↔ ∃ a, 0 < v j a g := by
    rw [lt_min_iff, and_iff_right one_pos]
    exact finsum_pos_iff (fun a ↦ (h1 j a).2.1) (h2 j) g
  have hb (j g) : ‖(1 / 2 : ℝ) ^ (j + 1) * s j g‖ ≤ (1 / 2 : ℝ) ^ (j + 1) := by
    rw [Real.norm_of_nonneg (mul_nonneg (by positivity) (hs0 j g))]
    exact mul_le_of_le_one_right (by positivity) (min_le_left _ _)
  have hsum : HasSum (fun j : ℕ ↦ (1 / 2 : ℝ) ^ (j + 1)) 1 := by
    convert hasSum_geometric_two' (1 : ℝ) using 2 with j
    rw [pow_succ, one_div_pow]
    ring
  have hsm (g) : Summable fun j ↦ (1 / 2 : ℝ) ^ (j + 1) * s j g :=
    Summable.of_norm_bounded hsum.summable fun j ↦ hb j g
  have hpos (g) : 0 < ∑' j, (1 / 2 : ℝ) ^ (j + 1) * s j g ↔ ∃ j a, 0 < v j a g := by
    constructor
    · intro h
      by_contra! h'
      have h'' (j : ℕ) : (1 / 2 : ℝ) ^ (j + 1) * s j g = 0 := by
        have : ¬ 0 < s j g := fun h ↦ by
          obtain ⟨a, ha⟩ := (hsp j g).1 h
          exact absurd ha (h' j a).not_gt
        rw [le_antisymm (not_lt.1 this) (hs0 j g), mul_zero]
      rw [tsum_congr h'', tsum_zero] at h
      exact lt_irrefl _ h
    · rintro ⟨j, a, ha⟩
      exact (hsm g).tsum_pos (fun j ↦ mul_nonneg (by positivity) (hs0 j g)) j
        (mul_pos (by positivity) ((hsp j g).2 ⟨a, ha⟩))
  refine ⟨fun g ↦ ∑' j, (1 / 2 : ℝ) ^ (j + 1) * s j g,
    continuous_tsum (fun j ↦ continuous_const.mul (hs j)) hsum.summable hb, fun g ↦ ⟨?_, ?_⟩,
    fun g hg ↦ (hpos g).2 (h3 g hg), J, v, h1, h2, fun g hg ↦ (hpos g).1 hg⟩
  · exact tsum_nonneg fun j ↦ mul_nonneg (by positivity) (hs0 j g)
  · exact ((hsm g).tsum_le_tsum (fun j ↦ (le_abs_self _).trans (hb j g)) hsum.summable).trans_eq
      hsum.tsum_eq

/-- A space is paracompact if every open cover is refined by a cover that consists of a sequence of
locally finite families of cozero sets. -/
theorem paracompactSpace_of_good (h : ∀ 𝒰 : Set (Set G), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    Good 𝒰 univ) : ParacompactSpace G := by
  refine ⟨fun α u hu hcov ↦ ?_⟩
  obtain ⟨J, v, h1, h2, h3⟩ := h (range u) (forall_mem_range.2 hu) (by rwa [sUnion_range])
  let s (j : ℕ) (g : G) : ℝ := ∑ᶠ a, v j a g
  have hs (j) : Continuous (s j) := continuous_finsum (fun a ↦ (h1 j a).1) (h2 j)
  have hsp (j g) : 0 < s j g ↔ ∃ a, 0 < v j a g :=
    finsum_pos_iff (fun a ↦ (h1 j a).2.1) (h2 j) g
  let t (b : Σ j, J j) : Set G :=
    {g | 0 < v b.1 b.2 g} ∩ ⋂ i ∈ Finset.range b.1, {g | s i g < 1 / (b.1 + 1 : ℝ)}
  refine ⟨Σ j, J j, t, fun b ↦ ?_, ?_, fun x ↦ ?_, fun b ↦ ?_⟩
  · exact (isOpen_lt continuous_const (h1 _ _).1).inter
      (isOpen_biInter_finset fun i _ ↦ isOpen_lt (hs i) continuous_const)
  · refine eq_univ_of_forall fun x ↦ ?_
    classical
    have hx := h3 x (mem_univ x)
    obtain ⟨a, ha⟩ := Nat.find_spec hx
    refine mem_iUnion.2 ⟨⟨Nat.find hx, a⟩, ha, mem_iInter₂.2 fun i hi ↦ ?_⟩
    have h4 : ¬ 0 < s i x := fun h ↦ Nat.find_min hx (Finset.mem_range.1 hi) ((hsp i x).1 h)
    exact (not_lt.1 h4).trans_lt (by positivity)
  · obtain ⟨i, hi⟩ : ∃ i, 0 < s i x := by
      obtain ⟨i, a, ha⟩ := h3 x (mem_univ x)
      exact ⟨i, (hsp i x).2 ⟨a, ha⟩⟩
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hi
    choose N hN hNf using fun j ↦ h2 j x
    refine ⟨{g | 1 / (n + 1 : ℝ) < s i g} ∩ ⋂ j ∈ Finset.range (max n i + 1), N j,
      inter_mem ((isOpen_lt continuous_const (hs i)).mem_nhds hn)
        ((biInter_finset_mem _).2 fun j _ ↦ hN j), ?_⟩
    refine ((Finset.range (max n i + 1)).finite_toSet.biUnion' (t := fun j _ ↦
      (Sigma.mk j) '' {a | (support (v j a) ∩ N j).Nonempty})
      fun j _ ↦ (hNf j).image _).subset ?_
    rintro ⟨j, a⟩ ⟨g, ⟨hg, hg'⟩, hg1, hg2⟩
    have hj : j < max n i + 1 := by
      by_contra! hj
      have h5 := mem_iInter₂.1 hg' i (Finset.mem_range.2 (by dsimp only; omega))
      have h6 : 1 / (j + 1 : ℝ) ≤ 1 / (n + 1 : ℝ) := by
        refine one_div_le_one_div_of_le (by positivity) ?_
        have : (n : ℝ) ≤ j := by exact_mod_cast (by omega : n ≤ j)
        linarith
      exact lt_irrefl _ ((hg1.trans h5).trans_le h6)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_coe.2 (Finset.mem_range.2 hj), a,
      ⟨g, (ne_of_gt hg), mem_iInter₂.1 hg2 j (Finset.mem_range.2 hj)⟩, rfl⟩
  · obtain ⟨_, ⟨a, rfl⟩, ha⟩ := (h1 b.1 b.2).2.2
    exact ⟨a, fun g hg ↦ ha g hg.1⟩

theorem locallyFinite_sigma {ι : Type} {β : ι → Type} {A : ι → G → ℝ} {w : ∀ i, β i → G → ℝ}
    (hA : LocallyFinite fun i ↦ support (A i))
    (hw : ∀ i, LocallyFinite fun b ↦ support (w i b)) :
    LocallyFinite fun x : Σ i, β i ↦ support fun g ↦ A x.1 g * w x.1 x.2 g := by
  intro x
  obtain ⟨U, hU, hUf⟩ := hA x
  choose N hN hNf using fun i ↦ hw i x
  refine ⟨U ∩ ⋂ i ∈ {i | (support (A i) ∩ U).Nonempty}, N i,
    inter_mem hU ((biInter_mem hUf).2 fun i _ ↦ hN i), ?_⟩
  refine (hUf.biUnion' (t := fun i _ ↦ (Sigma.mk i) '' {b | (support (w i b) ∩ N i).Nonempty})
    fun i _ ↦ (hNf i).image _).subset ?_
  rintro ⟨i, b⟩ ⟨g, hg, hgU, hgN⟩
  have hi : (support (A i) ∩ U).Nonempty := ⟨g, left_ne_zero_of_mul hg, hgU⟩
  exact mem_iUnion₂.2 ⟨i, hi, b, ⟨g, right_ne_zero_of_mul hg, mem_iInter₂.1 hgN i hi⟩, rfl⟩

end Good

/-! ### A base of a metric space -/

/-- A pseudometric space has a base that consists of countably many disjoint families of cozero sets
of Lipschitz functions. -/
theorem exists_base (M : Type) [PseudoMetricSpace M] : ∃ b : ℕ × M → M → ℝ,
    (∀ P, LipschitzWith 1 (b P)) ∧ (∀ P m, 0 ≤ b P m) ∧
    (∀ i s s' m, 0 < b (i, s) m → 0 < b (i, s') m → s = s') ∧
    ∀ m, ∀ V ∈ 𝓝 m, ∃ P, 0 < b P m ∧ ∀ m', 0 < b P m' → m' ∈ V := by
  classical
  have hwf : WellFounded (WellOrderingRel : M → M → Prop) :=
    WellOrderingRel.isWellOrder.wf
  let r (i : ℕ) : ℝ := 1 / ((Nat.unpair i).1 + 1)
  let δ (i : ℕ) : ℝ := 1 / ((Nat.unpair i).2 + 1)
  have hδ (i) : 0 < δ i := Nat.one_div_pos_of_nat
  let E (P : ℕ × M) : Set M := {x | (∀ s, WellOrderingRel s P.2 → r P.1 ≤ dist x s) ∧
    Metric.ball x (3 * δ P.1) ⊆ Metric.ball P.2 (r P.1)}
  let b (P : ℕ × M) (x : M) : ℝ :=
    if (E P).Nonempty then max 0 (δ P.1 - Metric.infDist x (E P)) else 0
  have hb {P x} (h : 0 < b P x) : ∃ y ∈ E P, dist x y < δ P.1 := by
    by_cases hE : (E P).Nonempty
    · simp only [b, ite_eq_left hE, lt_max_iff, lt_irrefl, false_or, sub_pos] at h
      exact (Metric.infDist_lt_iff hE).1 h
    · simp [b, hE] at h
  refine ⟨b, fun P ↦ ?_, fun P m ↦ ?_, fun i s s' m hs hs' ↦ ?_, fun m V hV ↦ ?_⟩
  · by_cases hE : (E P).Nonempty
    · simp only [b, ite_eq_left hE]
      have h1 : LipschitzWith 1 fun x ↦ δ P.1 - Metric.infDist x (E P) :=
        LipschitzWith.of_dist_le_mul fun x y ↦ by
          rw [dist_sub_left]
          exact (Metric.lipschitz_infDist_pt (E P)).dist_le_mul x y
      exact h1.const_max 0
    · simp only [b, ite_eq_right hE]
      exact LipschitzWith.const' 0
  · by_cases hE : (E P).Nonempty
    · simp only [b, ite_eq_left hE]
      exact le_max_left _ _
    · simp only [b, ite_eq_right hE, le_refl]
  · obtain ⟨y, hy, hmy⟩ := hb hs
    obtain ⟨y', hy', hmy'⟩ := hb hs'
    have hyy : dist y y' < 3 * δ i := by
      have := dist_triangle_left y y' m
      linarith [hδ i]
    rcases trichotomous_of WellOrderingRel s s' with h | h | h
    · refine absurd (hy'.1 s h) (not_le.2 (hy.2 ?_))
      rwa [Metric.mem_ball, dist_comm]
    · exact h
    · exact absurd (hy.1 s' h) (not_le.2 (hy'.2 hyy))
  · obtain ⟨ε, hε, hεV⟩ := Metric.mem_nhds_iff.1 hV
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (half_pos hε)
    have hne : {s | dist m s < 1 / (k + 1 : ℝ)}.Nonempty :=
      ⟨m, by rw [mem_ofPred_eq, dist_self]; positivity⟩
    let s := hwf.min _ hne
    have hs : dist m s < 1 / (k + 1 : ℝ) := hwf.min_mem _ hne
    obtain ⟨η, hη, hηs⟩ := Metric.isOpen_iff.1 Metric.isOpen_ball m
      (show m ∈ Metric.ball s (1 / (k + 1 : ℝ)) from hs)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < η / 3 by positivity)
    have hr : r (Nat.pair k n) = 1 / (k + 1 : ℝ) := by simp [r]
    have hd : δ (Nat.pair k n) = 1 / (n + 1 : ℝ) := by simp [δ]
    have hmE : m ∈ E (Nat.pair k n, s) := by
      refine ⟨fun s' hs' ↦ ?_, ?_⟩
      · rw [hr]
        by_contra! h
        exact hwf.not_lt_min _ h hs'
      · rw [hr, hd]
        exact (Metric.ball_subset_ball (by linarith)).trans hηs
    refine ⟨(Nat.pair k n, s), ?_, fun m' hm' ↦ hεV ?_⟩
    · simp only [b, Metric.infDist_zero_of_mem hmE, sub_zero]
      have hEne : (E (Nat.pair k n, s)).Nonempty := ⟨m, hmE⟩
      rw [ite_eq_left hEne]
      exact lt_max_of_lt_right (hδ _)
    · obtain ⟨y, hy, hy'⟩ := hb hm'
      have h1 : dist m' s < r (Nat.pair k n) := hy.2 (by
        rw [Metric.mem_ball]
        linarith [hδ (Nat.pair k n)])
      rw [hr] at h1
      have := dist_triangle_right m' m s
      rw [Metric.mem_ball]
      linarith

/-! ### Words -/

/-- A space of words with letters over the points of a metric space. -/
structure Letters (M G : Type) [PseudoMetricSpace M] [TopologicalSpace G] where
  /-- The word in which the letters that are not over a set are deleted. -/
  r : Set M → G → G
  /-- All letters of the word are over the finite set. -/
  Supp : Finset M → G → Prop
  exists_supp : ∀ g, ∃ S, Supp S g
  r_congr : ∀ {S g} {B B' : Set M}, Supp S g → (∀ m ∈ S, m ∈ B ↔ m ∈ B') → r B g = r B' g
  supp_r : ∀ {S S' : Finset M} {g} {B : Set M}, Supp S g → (∀ m ∈ S, m ∈ B → m ∈ S') →
    Supp S' (r B g)
  r_eq_self : ∀ {S g} {B : Set M}, Supp S g → (∀ m ∈ S, m ∈ B) → r B g = g
  close : ∀ (c : ℝ≥0) (g : G) (V : G → Set G), (∀ z, V z ∈ 𝓝 z) → ∀ ε : ℝ≥0∞, 0 < ε →
    ∃ N ∈ 𝓝 g, ∀ y ∈ N, ∀ l : M → ℝ, LipschitzWith c l →
      volume {t ∈ Ioo (0 : ℝ) 1 | r {m | t < l m} y ∉ V (r {m | t < l m} g)} < ε

namespace Letters

variable {M G : Type} [PseudoMetricSpace M] [TopologicalSpace G] (𝓛 : Letters M G)

/-- The mean value of `φ` on the words in which the letters over points with small values of `l` are
deleted. -/
noncomputable def mean (φ : G → ℝ) (l : M → ℝ) (g : G) : ℝ :=
  ∫ t in Ioo (0 : ℝ) 1, φ (𝓛.r {m | t < l m} g)

theorem measurableSet_r (l : M → ℝ) (g : G) (Z : Set G) :
    MeasurableSet {t : ℝ | 𝓛.r {m | t < l m} g ∈ Z} := by
  classical
  obtain ⟨S, hS⟩ := 𝓛.exists_supp g
  have : {t : ℝ | 𝓛.r {m | t < l m} g ∈ Z} =
      ⋃ S' ∈ S.powerset.filter (fun S' : Finset M ↦ 𝓛.r ↑S' g ∈ Z), ⋂ m ∈ S,
        {t | t < l m ↔ m ∈ S'} := by
    ext t
    simp only [mem_ofPred_eq, mem_iUnion, mem_iInter, exists_prop, Finset.mem_filter,
      Finset.mem_powerset]
    constructor
    · intro h
      have h1 : 𝓛.r {m | t < l m} g = 𝓛.r ↑{m ∈ S | t < l m} g :=
        𝓛.r_congr hS fun m hm ↦ by simp [hm]
      exact ⟨{m ∈ S | t < l m}, ⟨Finset.filter_subset _ _, h1 ▸ h⟩, fun m hm ↦ by simp [hm]⟩
    · rintro ⟨S', ⟨-, h⟩, h'⟩
      rwa [𝓛.r_congr hS (B' := ↑S') fun m hm ↦ (h' m hm)]
  rw [this]
  refine Finset.measurableSet_biUnion _ fun S' _ ↦ Finset.measurableSet_biInter _ fun m _ ↦ ?_
  by_cases hm : m ∈ S'
  · simp only [hm, iff_true]
    exact measurableSet_Iio
  · simp only [hm, iff_false, not_lt]
    exact measurableSet_Ici

section Mean

variable {φ : G → ℝ} (hφ : Continuous φ) (h01 : ∀ g, 0 ≤ φ g ∧ φ g ≤ 1)

include h01

theorem integrableOn_r (l : M → ℝ) (g : G) :
    IntegrableOn (fun t ↦ φ (𝓛.r {m | t < l m} g)) (Ioo 0 1) := by
  have hm : Measurable fun t ↦ φ (𝓛.r {m | t < l m} g) := fun s _ ↦
    𝓛.measurableSet_r l g (φ ⁻¹' s)
  refine Measure.integrableOn_of_bounded (M := 1) (by simp) hm.aestronglyMeasurable ?_
  refine Eventually.of_forall fun t ↦ ?_
  rw [Real.norm_of_nonneg (h01 _).1]
  exact (h01 _).2

theorem mean_nonneg (l : M → ℝ) (g : G) : 0 ≤ 𝓛.mean φ l g :=
  integral_nonneg fun _ ↦ (h01 _).1

omit h01 in
theorem mean_eq {l : M → ℝ} {g g' : G} (h : ∀ t ∈ Ioo (0 : ℝ) 1, 𝓛.r {m | t < l m} g = g') :
    𝓛.mean φ l g = φ g' := by
  rw [mean, setIntegral_congr_fun (g := fun _ ↦ φ g') measurableSet_Ioo fun t ht ↦ by
    simp only [h t ht]]
  simp

include hφ in
/-- The mean values are equicontinuous. -/
theorem exists_nhds_mean (c : ℝ≥0) (g : G) {ε : ℝ} (hε : 0 < ε) : ∃ N ∈ 𝓝 g, ∀ y ∈ N,
    ∀ l : M → ℝ, LipschitzWith c l → |𝓛.mean φ l y - 𝓛.mean φ l g| < ε := by
  obtain ⟨N, hN, h⟩ := 𝓛.close c g (fun z ↦ {w | |φ w - φ z| < ε / 2})
    (fun z ↦ (isOpen_lt (hφ.sub continuous_const).abs continuous_const).mem_nhds
      (by simpa using half_pos hε)) (ENNReal.ofReal (ε / 2)) (by simpa using half_pos hε)
  refine ⟨N, hN, fun y hy l hl ↦ ?_⟩
  let A : Set ℝ := {t ∈ Ioo (0 : ℝ) 1 |
    𝓛.r {m | t < l m} y ∉ {w | |φ w - φ (𝓛.r {m | t < l m} g)| < ε / 2}}
  have hA : volume A < ENNReal.ofReal (ε / 2) := h y hy l hl
  have h1 := 𝓛.integrableOn_r h01 l y
  have h2 := 𝓛.integrableOn_r h01 l g
  have hAm : MeasurableSet A := by
    have h3 : Measurable fun t ↦ |φ (𝓛.r {m | t < l m} y) - φ (𝓛.r {m | t < l m} g)| := by
      have h4 : Measurable fun t ↦ φ (𝓛.r {m | t < l m} y) := fun s _ ↦
        𝓛.measurableSet_r l y (φ ⁻¹' s)
      have h5 : Measurable fun t ↦ φ (𝓛.r {m | t < l m} g) := fun s _ ↦
        𝓛.measurableSet_r l g (φ ⁻¹' s)
      exact measurable_norm.comp (h4.sub h5)
    exact measurableSet_Ioo.inter (measurableSet_lt h3 measurable_const).compl
  have hAr : volume.real A < ε / 2 := by
    rw [Measure.real, ← ENNReal.toReal_ofReal (half_pos hε).le]
    exact (ENNReal.toReal_lt_toReal (ne_top_of_lt hA) ENNReal.ofReal_ne_top).2 hA
  have hAi : IntegrableOn (A.indicator fun _ ↦ (1 : ℝ)) (Ioo 0 1) :=
    ((integrable_indicator_iff hAm).2 (integrableOn_const (ne_top_of_lt hA))).integrableOn
  calc |𝓛.mean φ l y - 𝓛.mean φ l g|
      = |∫ t in Ioo (0 : ℝ) 1, (φ (𝓛.r {m | t < l m} y) - φ (𝓛.r {m | t < l m} g))| := by
        rw [integral_sub h1 h2]
        rfl
    _ ≤ ∫ t in Ioo (0 : ℝ) 1, |φ (𝓛.r {m | t < l m} y) - φ (𝓛.r {m | t < l m} g)| :=
        abs_integral_le_integral_abs
    _ ≤ ∫ t in Ioo (0 : ℝ) 1, (ε / 2 + A.indicator (fun _ ↦ (1 : ℝ)) t) := by
        refine setIntegral_mono_on (h1.sub h2).abs ((integrableOn_const (by simp)).add hAi)
          measurableSet_Ioo fun t ht ↦ ?_
        by_cases htA : t ∈ A
        · rw [indicator_of_mem htA]
          have h5 := h01 (𝓛.r {m | t < l m} y)
          have h6 := h01 (𝓛.r {m | t < l m} g)
          rw [abs_le]
          constructor <;> linarith [h5.1, h5.2, h6.1, h6.2]
        · rw [indicator_of_notMem htA, add_zero]
          have : ¬ ¬ _ := fun h ↦ htA ⟨ht, h⟩
          exact (not_not.1 this).le
    _ = ε / 2 + ∫ t in Ioo (0 : ℝ) 1, A.indicator (fun _ ↦ (1 : ℝ)) t := by
        rw [integral_add (integrableOn_const (by simp)) hAi]
        simp
    _ ≤ ε / 2 + volume.real A := by
        gcongr
        rw [setIntegral_indicator hAm, setIntegral_const, smul_eq_mul, mul_one]
        exact measureReal_mono inter_subset_right (ne_top_of_lt hA)
    _ < ε := by linarith

include hφ in
theorem continuous_mean {c : ℝ≥0} {l : M → ℝ} (hl : LipschitzWith c l) :
    Continuous (𝓛.mean φ l) := by
  refine continuous_iff_continuousAt.2 fun g ↦ Metric.tendsto_nhds.2 fun ε hε ↦ ?_
  obtain ⟨N, hN, h⟩ := 𝓛.exists_nhds_mean hφ h01 c g hε
  filter_upwards [hN] with y hy
  exact h y hy l hl

end Mean

end Letters

end TopologyByExample.OpenProblems.Resolved.KillingLetters
