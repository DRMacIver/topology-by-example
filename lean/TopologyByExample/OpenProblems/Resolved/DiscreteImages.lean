/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeBlocks
public import Mathlib.Order.Filter.AtTopBot.Finite
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# A set with discrete image which meets a decreasing sequence in large sets

This file proves the lemma announced in the previous one: if `A 0 ⊇ A 1 ⊇ …` are large and `φ` is
an injective real function, then there is a set `B` such that every `B ∩ A k` is large and the
image of `B` under `φ` is discrete. There is a real number `a` all of whose neighbourhoods have
large preimages in all `A k`. Either one finds rich blocks in disjoint annuli around `a`, one
annulus for each `k`, or the rich blocks for each `k` can be taken convergent to `a`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.DiscreteNotT

open BlockSystem

/-- There is a point all of whose neighbourhoods have large preimages in all sets of the
sequence. -/
theorem exists_center {φ : ℕ → ℝ} {c : ℝ} (hc : ∀ x, |φ x| ≤ c) {A : ℕ → Set ℕ}
    (hA : Antitone A) (hL : ∀ k, Large (A k)) :
    ∃ a, ∀ ε > 0, ∀ k, Large (A k ∩ {x | |φ x - a| < ε}) := by
  classical
  by_contra! hcon
  choose ε hε k hk using hcon
  obtain ⟨t, -, ht⟩ := (isCompact_Icc (a := -c) (b := c)).elim_nhds_subcover
    (fun a ↦ Metric.ball a (ε a)) fun a _ ↦ Metric.ball_mem_nhds a (hε a)
  have h1 : A (t.sup k) ⊆ ⋃ a ∈ t, A (k a) ∩ {x | |φ x - a| < ε a} := fun x hx ↦ by
    obtain ⟨a, ha, h⟩ := mem_iUnion₂.1 (ht (abs_le.1 (hc x)))
    exact mem_iUnion₂.2 ⟨a, ha, hA (Finset.le_sup ha) hx, h⟩
  obtain ⟨a, -, h⟩ := (hL _).of_biUnion h1
  exact hk a h

/-- Sets of rich blocks for each `k` give large intersections. -/
private theorem large_iUnion_inter {A C : ℕ → Set ℕ} (hA : Antitone A) (hCA : ∀ k, C k ⊆ A k)
    (hC : ∀ k, ∃ m, ManyRich k m (C k)) (j : ℕ) : Large ((⋃ k, C k) ∩ A j) := fun K ↦ by
  obtain ⟨m, hm⟩ := hC (max j K)
  exact ⟨m, hm.mono (le_max_right _ _) (subset_inter (subset_iUnion C _)
    ((hCA _).trans (hA (le_max_left _ _))))⟩

/-- The first case: rich blocks in disjoint annuli. -/
private theorem exists_of_annuli {φ : ℕ → ℝ} (hφ : Function.Injective φ) {c : ℝ}
    (hc : ∀ x, |φ x| ≤ c) {A : ℕ → Set ℕ} (hA : Antitone A) {a : ℝ}
    (h : ∀ k, ∀ ε > 0, ∃ δ > 0, ∃ m, ManyRich k m (A k ∩ {x | δ ≤ |φ x - a| ∧ |φ x - a| < ε})) :
    ∃ B, LocFin φ B ∧ ∀ k, Large (B ∩ A k) := by
  choose! δ hδ m hm using h
  let e : ℕ → {ε : ℝ // 0 < ε} := fun k ↦ Nat.rec ⟨1, one_pos⟩
    (fun k ε ↦ ⟨min (δ k ε.val / 2) ε.val, lt_min (half_pos (hδ k _ ε.property)) ε.property⟩) k
  have he (k) : (e (k + 1)).val = min (δ k (e k).val / 2) (e k).val := rfl
  have hanti : Antitone fun k ↦ (e k).val := antitone_nat_of_succ_le fun k ↦ by
    rw [he]
    exact min_le_right _ _
  choose C hCA hC hCf using fun k ↦ (hm k (e k).val (e k).property).exists_locFin hφ hc
  refine ⟨⋃ k, C k, fun x hx ↦ ?_, large_iUnion_inter hA
    (fun k ↦ (hCA k).trans inter_subset_left) fun k ↦ ⟨_, hC k⟩⟩
  obtain ⟨k, hk⟩ := mem_iUnion.1 hx
  obtain ⟨η, hη, hfin⟩ := hCf k x hk
  have hxk := (hCA k hk).2
  have hd : 0 < δ k (e k).val := hδ k _ (e k).property
  have hxe : 0 < (e k).val - |φ x - a| := sub_pos.2 hxk.2
  refine ⟨min η (min (δ k (e k).val / 2) ((e k).val - |φ x - a|)),
    lt_min hη (lt_min (half_pos hd) hxe), hfin.subset ?_⟩
  rintro y ⟨hy, hyx⟩
  obtain ⟨l, hl⟩ := mem_iUnion.1 hy
  have hyl := (hCA l hl).2
  have h1 := lt_min_iff.1 hyx
  have h2 := lt_min_iff.1 h1.2
  have h3 : |φ x - a| ≤ |φ y - φ x| + |φ y - a| := by
    have := abs_sub_le (φ x) (φ y) a
    rwa [abs_sub_comm (φ x) (φ y)] at this
  have h4 := abs_sub_le (φ y) (φ x) a
  rcases lt_trichotomy l k with h | rfl | h
  · have h5 : (e k).val ≤ δ l (e l).val / 2 := by
      refine (hanti (Nat.succ_le_of_lt h)).trans ?_
      change (e (l + 1)).val ≤ _
      rw [he]
      exact min_le_left _ _
    have h6 : 0 < δ l (e l).val := hδ l _ (e l).property
    have h7 := hyl.1
    exact absurd h2.2 (not_lt.2 (by linarith))
  · exact ⟨hl, h1.1⟩
  · have h5 : (e l).val ≤ δ k (e k).val / 2 := by
      refine (hanti (Nat.succ_le_of_lt h)).trans ?_
      change (e (k + 1)).val ≤ _
      rw [he]
      exact min_le_left _ _
    have h7 := hyl.2
    have h8 := hxk.1
    exact absurd h2.1 (not_lt.2 (by linarith))

/-- The second case: rich blocks which converge to the centre. -/
private theorem exists_of_convergent {φ : ℕ → ℝ} {A : ℕ → Set ℕ} (hA : Antitone A) {a : ℝ}
    (h : ∀ k, ∃ m, ∀ ε > 0, ManyRich k m (A k ∩ {x | 0 < |φ x - a| ∧ |φ x - a| < ε})) :
    ∃ B, LocFin φ B ∧ ∀ k, Large (B ∩ A k) := by
  classical
  choose m hm using h
  obtain ⟨g, hg⟩ := exists_injective_nat Block
  have h1 (k) : ∃ i : ℕ → Block, Function.Injective i ∧ ∀ n, size (i n) = m k ∧
      Rich k (A k ∩ {x | 0 < |φ x - a| ∧ |φ x - a| < 1 / ((n : ℝ) + k + 1)}) (i n) := by
    obtain ⟨ψ, hψ, h2⟩ := extraction_forall_of_frequently (P := fun n l ↦ ∃ i, g i = l ∧
      size i = m k ∧ Rich k (A k ∩ {x | 0 < |φ x - a| ∧ |φ x - a| < 1 / ((n : ℝ) + k + 1)}) i)
      fun n ↦ by
        rw [Nat.frequently_atTop_iff_infinite]
        refine ((hm k (1 / ((n : ℝ) + k + 1)) (by positivity)).image hg.injOn).mono ?_
        rintro _ ⟨i, hi, rfl⟩
        exact ⟨i, rfl, hi⟩
    choose i hi hi' using h2
    exact ⟨i, fun x y hxy ↦ hψ.injective (by rw [← hi x, ← hi y, hxy]), hi'⟩
  choose i hinj hi using h1
  choose s hsk hs using fun k n ↦ (hi k n).2
  let C (k : ℕ) : Set ℕ := ⋃ n, (s k n : Set ℕ)
  refine ⟨⋃ k, C k, fun x hx ↦ ?_, large_iUnion_inter hA
    (fun k ↦ iUnion_subset fun n x hx ↦ (hs k n x hx).1.1) fun k ↦ ⟨m k, ?_⟩⟩
  · have hpos : 0 < |φ x - a| := by
      obtain ⟨k, hk⟩ := mem_iUnion.1 hx
      obtain ⟨n, hn⟩ := mem_iUnion.1 hk
      exact (hs k n x hn).1.2.1
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hpos)
    refine ⟨|φ x - a| / 2, half_pos hpos, ((finite_Iio N).biUnion fun k _ ↦
      (finite_Iio N).biUnion fun n _ ↦ (s k n).finite_toSet).subset ?_⟩
    rintro y ⟨hy, hyx⟩
    obtain ⟨k, hk⟩ := mem_iUnion.1 hy
    obtain ⟨n, hn⟩ := mem_iUnion.1 hk
    have h2 := (hs k n y hn).1.2.2
    have h3 : |φ x - a| ≤ |φ y - φ x| + |φ y - a| := by
      have := abs_sub_le (φ x) (φ y) a
      rwa [abs_sub_comm (φ x) (φ y)] at this
    have h4 : ¬ N ≤ n + k := fun hle ↦ by
      have h5 : 1 / ((n : ℝ) + k + 1) ≤ 1 / ((N : ℝ) + 1) := by
        refine one_div_le_one_div_of_le (by positivity) ?_
        have : (N : ℝ) ≤ n + k := by exact_mod_cast hle
        linarith
      linarith
    exact mem_iUnion₂.2 ⟨k, show k < N by omega, mem_iUnion₂.2 ⟨n, show n < N by omega, hn⟩⟩
  · refine infinite_of_injective_forall_mem (hinj k) fun n ↦ ⟨(hi k n).1, s k n, hsk k n,
      fun x hx ↦ ⟨mem_iUnion.2 ⟨n, hx⟩, (hs k n x hx).2⟩⟩

/-- The main lemma for a bounded function. -/
private theorem exists_of_bounded {φ : ℕ → ℝ} (hφ : Function.Injective φ) {c : ℝ}
    (hc : ∀ x, |φ x| ≤ c) {A : ℕ → Set ℕ} (hA : Antitone A) (hL : ∀ k, Large (A k)) :
    ∃ B, LocFin φ B ∧ ∀ k, Large (B ∩ A k) := by
  obtain ⟨a, ha⟩ := exists_center hc hA hL
  by_cases h1 : ∀ k, ∀ ε > 0, ∃ δ > 0, ∃ m,
      ManyRich k m (A k ∩ {x | δ ≤ |φ x - a| ∧ |φ x - a| < ε})
  · exact exists_of_annuli hφ hc hA h1
  refine exists_of_convergent (a := a) hA ?_
  push Not at h1
  obtain ⟨k₀, ε₀, hε₀, h1⟩ := h1
  have key (k) (hk : k₀ ≤ k) :
      ∃ m, ∀ ε > 0, ManyRich k m (A k ∩ {x | 0 < |φ x - a| ∧ |φ x - a| < ε}) := by
    have h2 : Large (A k ∩ {x | 0 < |φ x - a| ∧ |φ x - a| < ε₀}) := by
      have h3 : A k ∩ {x | |φ x - a| < ε₀} ⊆
          φ ⁻¹' {a} ∪ A k ∩ {x | 0 < |φ x - a| ∧ |φ x - a| < ε₀} := by
        rintro x ⟨hx, hxe⟩
        by_cases h : φ x = a
        · exact Or.inl h
        · exact Or.inr ⟨hx, abs_pos.2 (sub_ne_zero.2 h), hxe⟩
      exact ((ha ε₀ hε₀ k).mono h3).or_of_union.resolve_left
        (not_large_of_finite ((finite_singleton a).preimage hφ.injOn))
    obtain ⟨m, hm⟩ := h2 (k₀ + k)
    refine ⟨m, fun ε hε ↦ ?_⟩
    have h3 : A k ∩ {x | 0 < |φ x - a| ∧ |φ x - a| < ε₀} ⊆
        A k₀ ∩ {x | ε ≤ |φ x - a| ∧ |φ x - a| < ε₀} ∪
          A k ∩ {x | 0 < |φ x - a| ∧ |φ x - a| < ε} := by
      rintro x ⟨hx, hx0, hxe⟩
      rcases le_or_gt ε |φ x - a| with h | h
      · exact Or.inl ⟨hA hk hx, h, hxe⟩
      · exact Or.inr ⟨hx, hx0, h⟩
    exact (hm.mono le_rfl h3).or_of_union.resolve_left (h1 ε hε m)
  intro k
  obtain ⟨m, hm⟩ := key (max k₀ k) (le_max_left _ _)
  exact ⟨m, fun ε hε ↦ (hm ε hε).mono (le_max_right _ _)
    (inter_subset_inter_left _ (hA (le_max_right _ _)))⟩

/-- **Main lemma.** If the sets `A k` are large and decreasing and `φ` is injective, then there is
a set whose image under `φ` is locally finite and which meets every `A k` in a large set. -/
theorem exists_locFin_inter {φ : ℕ → ℝ} (hφ : Function.Injective φ) {A : ℕ → Set ℕ}
    (hA : Antitone A) (hL : ∀ k, Large (A k)) : ∃ B, LocFin φ B ∧ ∀ k, Large (B ∩ A k) := by
  obtain ⟨B, hB, h⟩ := exists_of_bounded (φ := Real.arctan ∘ φ) (c := Real.pi / 2)
    (Real.arctan_injective.comp hφ) (fun x ↦ abs_le.2 ⟨(Real.neg_pi_div_two_lt_arctan _).le,
      (Real.arctan_lt_pi_div_two _).le⟩) hA hL
  exact ⟨B, hB.of_comp Real.continuous_arctan, h⟩

end TopologyByExample.OpenProblems.Resolved.DiscreteNotT

end
