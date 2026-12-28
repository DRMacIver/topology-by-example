/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Space
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lindelöf cones from slaloms

A slalom is a sequence of finite sets `S n` of natural numbers with at most `n + 1` members. The
*slalom property* says that there are `ℵ₁` slaloms such that each function `f` satisfies
`f n ∈ S n` for almost all `n`, for one of these slaloms `S`. By a theorem of Bartoszyński it is
equivalent to `cof(𝒩) = ℵ₁`.

The slalom property gives `ℵ₁` sequences of small open sets which capture all others, for each
probability measure on a product of countably many two-point spaces. Hence it gives Lindelöf cones
with finite selections, and together with an uncountable `Q`-set it gives a completely normal Corson
compactum which is not hereditarily paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology MeasureTheory Filter
open scoped ENNReal

namespace TopologyByExample.ConeSpaces

/-- There are `ℵ₁` slaloms, sequences of sets `S n` with at most `n + 1` members, such that each
function from the natural numbers to the natural numbers is captured by one of them at almost all
places. -/
def SlalomProperty : Prop :=
  ∃ S : OmegaOne → ℕ → Finset ℕ, (∀ a n, (S a n).card ≤ n + 1) ∧
    ∀ f : ℕ → ℕ, ∃ a, ∀ᶠ n in atTop, f n ∈ S a n

/-- An open set with small measure is a union of sets with prescribed bounds on their measures,
where each of these sets depends on finitely many coordinates. -/
theorem exists_pieces (μ : Measure Pt) [IsFiniteMeasure μ] {s : Set OmegaOne} (hs : s.Countable)
    {A : Set Pt} (hA : IsOpen A) (hd : Det s A) {δ : ℕ → ℝ≥0∞} (hδ : ∀ i, 0 < δ i)
    (h : μ A < δ 0) :
    ∃ d : ℕ → Set Pt, (∀ i, d i ∈ Clop s) ∧ (∀ i, μ (d i) < δ i) ∧ ⋃ i, d i = A := by
  obtain ⟨L, hLm, hL, hLA⟩ := exists_exhaustion hs hA hd
  have ht : Tendsto (fun k ↦ μ (A \ L k)) atTop (𝓝 0) := by
    have := tendsto_measure_iInter_atTop (μ := μ) (s := fun k ↦ A \ L k)
      (fun k ↦ ((measurableSet_of_isOpen hs hA hd).diff
        (measurableSet_of_mem_clop (hL k))).nullMeasurableSet)
      (fun i j hij ↦ sdiff_subset_sdiff_right (hLm hij)) ⟨0, measure_ne_top _ _⟩
    rwa [← sdiff_iUnion, hLA, Set.sdiff_self, measure_empty] at this
  have hm (i : ℕ) : ∃ m ≥ i, μ (A \ L m) < δ (i + 1) :=
    let ⟨m, hm, hi⟩ := ((ht.eventually_lt_const (hδ (i + 1))).and (eventually_ge_atTop i)).exists
    ⟨m, hi, hm⟩
  choose m hmi hm using hm
  have hsub (k : ℕ) : L k ⊆ A := hLA ▸ subset_iUnion L k
  let d : ℕ → Set Pt
    | 0 => L (m 0)
    | i + 1 => L (m (i + 1)) \ L (m i)
  refine ⟨d, fun i ↦ ?_, fun i ↦ ?_, (iUnion_subset fun i ↦ ?_).antisymm fun x hx ↦ ?_⟩
  · cases i with
    | zero => exact hL _
    | succ i => exact Clop.diff (hL _) (hL _)
  · cases i with
    | zero => exact (measure_mono (hsub _)).trans_lt h
    | succ i => exact (measure_mono (sdiff_subset_sdiff_left (hsub _))).trans_lt (hm i)
  · cases i with
    | zero => exact hsub _
    | succ i => exact sdiff_subset.trans (hsub _)
  · classical
    have he : ∃ i, x ∈ L (m i) :=
      let ⟨k, hk⟩ := mem_iUnion.1 (hLA.superset hx)
      ⟨k, hLm (hmi k) hk⟩
    refine mem_iUnion.2 ⟨Nat.find he, ?_⟩
    have h1 := Nat.find_spec he
    have h2 := fun i ↦ Nat.find_min (H := he) (m := i)
    revert h1 h2
    generalize Nat.find he = i
    intro h1 h2
    cases i with
    | zero => exact h1
    | succ i => exact ⟨h1, h2 i (Nat.lt_succ_self i)⟩

/-- The slalom property gives `ℵ₁` sequences of small open sets which capture all others. -/
theorem SlalomProperty.smallCovers (h : SlalomProperty) : SmallCovers := by
  obtain ⟨S, hS, hSf⟩ := h
  intro μ s _ hs
  obtain ⟨c, hc⟩ := (countable_clop hs).exists_eq_range ⟨∅, empty_mem_clop⟩
  have hc' (i : ℕ) : c i ∈ Clop s := hc.superset (mem_range_self i)
  obtain ⟨ε, hε, hε1⟩ := ENNReal.exists_pos_sum_of_countable' one_ne_zero ℕ
  let δ (p : ℕ) : ℝ≥0∞ := ε p / (p + 1 : ℕ)
  have hδ (p : ℕ) : 0 < δ p := ENNReal.div_pos (hε p).ne' (ENNReal.natCast_ne_top _)
  let W (ξ : OmegaOne) (p : ℕ) : Set Pt := ⋃ i ∈ {i | i ∈ S ξ p ∧ μ (c i) < δ p}, c i
  have hW (ξ : OmegaOne) (p : ℕ) : μ (W ξ p) ≤ ε p := by
    classical
    have he : W ξ p = ⋃ i ∈ (S ξ p).filter fun i ↦ μ (c i) < δ p, c i := by
      simp only [W, mem_ofPred_eq, Finset.mem_filter]
    rw [he]
    refine (measure_biUnion_finset_le _ _).trans ((Finset.sum_le_card_nsmul _ _ (δ p) fun i hi ↦
      (Finset.mem_filter.1 hi).2.le).trans ?_)
    rw [nsmul_eq_mul]
    refine (mul_le_mul_left (Nat.cast_le.2 ((Finset.card_filter_le _ _).trans (hS ξ p))) _).trans ?_
    exact ENNReal.mul_div_le
  have hWo (ξ : OmegaOne) (p : ℕ) : IsOpen (W ξ p) :=
    isOpen_biUnion fun i _ ↦ (isClopen_of_mem_clop (hc' i)).isOpen
  have hWd (ξ : OmegaOne) (p : ℕ) : Det s (W ξ p) :=
    .iUnion fun i ↦ .iUnion fun _ ↦ Clop.det (hc' i)
  refine ⟨fun ξ j ↦ ⋃ n, W ξ (n + j), fun ξ j ↦ isOpen_iUnion fun n ↦ hWo ξ _,
    fun ξ j ↦ .iUnion fun n ↦ hWd ξ _, fun ξ ↦ ?_, fun U hU hUd hU0 ↦ ?_⟩
  · exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      (ENNReal.tendsto_sum_nat_add ε (hε1.trans ENNReal.one_lt_top).ne) (fun _ ↦ zero_le)
      fun k ↦ (measure_iUnion_le _).trans (tsum_le_tsum fun n ↦ hW ξ _)
  · choose k hk using fun n ↦ (hU0.eventually_lt_const (hδ (Nat.pair n 0))).exists
    choose d hd hdδ hdU using fun n ↦ exists_pieces μ hs (hU (k n)) (hUd (k n))
      (δ := fun i ↦ δ (Nat.pair n i)) (fun i ↦ hδ _) (hk n)
    choose f hf using fun p : ℕ ↦ hc.subset (hd p.unpair.1 p.unpair.2)
    obtain ⟨ξ, hξ⟩ := hSf f
    obtain ⟨p₀, hp₀⟩ := eventually_atTop.1 hξ
    refine ⟨ξ, fun j ↦ ⟨k (max j p₀), ?_⟩⟩
    rw [← hdU]
    refine iUnion_subset fun i x hx ↦ mem_iUnion.2 ⟨Nat.pair (max j p₀) i - j, ?_⟩
    have hle := Nat.left_le_pair (max j p₀) i
    have hfp := hf (Nat.pair (max j p₀) i)
    simp only [Nat.unpair_pair] at hfp
    rw [Nat.sub_add_cancel ((le_max_left _ _).trans hle)]
    refine mem_iUnion₂.2 ⟨f (Nat.pair (max j p₀) i), ⟨hp₀ _ ((le_max_right _ _).trans hle), ?_⟩, ?_⟩
    · rw [hfp]
      exact hdδ _ i
    · rwa [hfp]

/-- The slalom property gives Lindelöf cones with finite selections. -/
theorem SlalomProperty.strongLindelofCones (h : SlalomProperty) : StrongLindelofCones :=
  h.smallCovers.strongLindelofCones

/-- If the slalom property holds and there is an uncountable `Q`-set, then there is a completely
normal Corson compactum which is not hereditarily paracompact. -/
theorem SlalomProperty.exists_corsonCompactum (h : SlalomProperty)
    (hQ : ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) :
    OpenProblems.FrontierMined.ChFrontier24NotHparAndT5AndCorson :=
  h.strongLindelofCones.exists_corsonCompactum hQ

assert_standard_axioms SlalomProperty.exists_corsonCompactum

end TopologyByExample.ConeSpaces
