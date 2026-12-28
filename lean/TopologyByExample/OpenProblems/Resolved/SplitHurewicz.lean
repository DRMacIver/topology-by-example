/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Resolved.MillerReaping
public import TopologyByExample.Theorems.HurewiczGroupable
import all TopologyByExample.Theorems.HurewiczGroupable
import TopologyByExample.OpenProblems.Resolved.TowerCH
import Mathlib.Analysis.Convex.PartitionOfUnity
import Mathlib.Topology.Algebra.Order.Floor

/-!
# Splitting large covers and the Hurewicz property

If every open large cover of a paracompact Hausdorff space splits into two large covers, then under
two of the combinatorial principles that hold in the Miller model countable open covers can be
bounded, as in the Hurewicz property. Otherwise a sequence of covers without a bound gives, by
continuous selections, an infinite set of natural numbers for every point, and a finite-to-one image
of this family is reaping. The points whose set contains `n` form an open set, and these open sets,
slightly modified, form a large cover that does not split.

The equivalence of the two properties for sets of reals under `𝔲 < 𝔤` is due to L. Zdomskyy,
*A semifilter approach to selection principles*, Comment. Math. Univ. Carolin. 46 (2005), 525–539.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MillerSplitting

open SelectionPrinciples SpmAndArxivSurveys

variable {X : Type*} [TopologicalSpace X]

section Tower

variable [NormalSpace X] [ParacompactSpace X] {U : ℕ → ℕ → Set X}

/-- A continuous function dominates the indices needed in the rows below a given continuous
function. -/
theorem exists_next (ho : ∀ m i, IsOpen (U m i)) (hc : ∀ m x, ∃ i, x ∈ U m i) (s : C(X, ℝ)) :
    ∃ t : C(X, ℝ), ∀ x, s x + 1 ≤ t x ∧ ∀ n : ℕ, (n : ℝ) ≤ s x → ∃ i : ℕ, (i : ℝ) ≤ t x ∧
      x ∈ U n i := by
  classical
  refine exists_continuous_forall_mem_convex_of_local_const
    (t := fun x ↦ {r : ℝ | s x + 1 ≤ r ∧ ∀ n : ℕ, (n : ℝ) ≤ s x → ∃ i : ℕ, (i : ℝ) ≤ r ∧
      x ∈ U n i}) (fun x ↦ ?_) fun x ↦ ?_
  · refine OrdConnected.convex ⟨fun r hr r' _ q hq ↦ ⟨hr.1.trans hq.1, fun n hn ↦ ?_⟩⟩
    obtain ⟨i, hi, hx⟩ := hr.2 n hn
    exact ⟨i, hi.trans hq.1, hx⟩
  choose i hi using fun n ↦ hc n x
  obtain ⟨N, hN⟩ := exists_nat_gt (s x + 1)
  refine ⟨max (s x + 2) ((Finset.range N).sup i : ℕ), ?_⟩
  have h1 : ∀ᶠ y in 𝓝 x, s y < s x + 1 :=
    s.continuous.continuousAt.eventually (gt_mem_nhds (lt_add_one _))
  have h2 : ∀ᶠ y in 𝓝 x, ∀ n ∈ Finset.range N, y ∈ U n (i n) :=
    (Finset.eventually_all _).mpr fun n _ ↦ (ho n _).mem_nhds (hi n)
  filter_upwards [h1, h2] with y hy hy2
  refine ⟨le_max_of_le_left (by linarith), fun n hn ↦ ⟨i n, le_max_of_le_right ?_, hy2 n ?_⟩⟩
  · refine Nat.cast_le.mpr (Finset.le_sup (f := i) (Finset.mem_range.mpr ?_))
    exact_mod_cast hn.trans_lt (hy.trans hN)
  · exact Finset.mem_range.mpr (by exact_mod_cast hn.trans_lt (hy.trans hN))

/-- An increasing sequence of continuous functions, each dominating the indices needed in the rows
below the previous one. -/
theorem exists_tower (ho : ∀ m i, IsOpen (U m i)) (hc : ∀ m x, ∃ i, x ∈ U m i) :
    ∃ s : ℕ → C(X, ℝ), (∀ x, s 0 x = 0) ∧ ∀ j x, s j x + 1 ≤ s (j + 1) x ∧
      ∀ n : ℕ, (n : ℝ) ≤ s j x → ∃ i : ℕ, (i : ℝ) ≤ s (j + 1) x ∧ x ∈ U n i := by
  choose next hnext using exists_next ho hc
  refine ⟨fun j ↦ next^[j] 0, fun x ↦ rfl, fun j x ↦ ?_⟩
  simp only [iterate_succ_apply']
  exact hnext _ x

end Tower

/-- The natural numbers at distance less than one from the terms of a sequence of functions. -/
def nearby (s : ℕ → C(X, ℝ)) (x : X) : Set ℕ := {n | ∃ j, |(n : ℝ) - s j x| < 1}

/-- The points close to a given number form an open set. -/
theorem isOpen_nearby (s : ℕ → C(X, ℝ)) (n : ℕ) : IsOpen {x | n ∈ nearby s x} := by
  have : {x | n ∈ nearby s x} = ⋃ j, {x | |(n : ℝ) - s j x| < 1} := by
    ext x
    simp [nearby]
  rw [this]
  exact isOpen_iUnion fun j ↦
    isOpen_lt (continuous_const.sub (s j).continuous).abs continuous_const

section Sequence

variable {s : ℕ → C(X, ℝ)} (h0 : ∀ x, s 0 x = 0) (h1 : ∀ j x, s j x + 1 ≤ s (j + 1) x)

include h0 h1 in
theorem le_tower (j : ℕ) (x : X) : (j : ℝ) ≤ s j x := by
  induction j with
  | zero => simp [h0]
  | succ j ih => push_cast; linarith [h1 j x]

include h1 in
theorem tower_mono (x : X) : StrictMono fun j ↦ s j x :=
  strictMono_nat_of_lt_succ fun j ↦ by linarith [h1 j x]

include h0 h1 in
theorem infinite_nearby (x : X) : (nearby s x).Infinite := by
  refine infinite_of_forall_exists_gt fun k ↦ ⟨⌊s (k + 1) x⌋₊, ⟨k + 1, ?_⟩, ?_⟩
  · have h2 := le_tower h0 h1 (k + 1) x
    have h3 : (0 : ℝ) ≤ s (k + 1) x := (Nat.cast_nonneg _).trans h2
    rw [abs_sub_lt_iff]
    constructor <;> linarith [Nat.floor_le h3, Nat.lt_floor_add_one (s (k + 1) x)]
  · exact Nat.lt_of_succ_le (Nat.le_floor (le_tower h0 h1 (k + 1) x))

include h1 in
/-- If the sets attached to the points meet almost all intervals of a partition, then the covers
are bounded. -/
theorem bound_of_meeting {U : ℕ → ℕ → Set X}
    (h2 : ∀ j x (n : ℕ), (n : ℝ) ≤ s j x → ∃ i : ℕ, (i : ℝ) ≤ s (j + 1) x ∧ x ∈ U n i)
    {i : ℕ → ℕ} (hi : StrictMono i)
    (h : ∀ x, ∀ᶠ k in atTop, ¬ Disjoint (nearby s x) (Ico (i k) (i (k + 1)))) (x : X) :
    ∀ᶠ n in atTop, ∃ l ≤ i (n + 4), x ∈ U n l := by
  obtain ⟨K, hK⟩ := eventually_atTop.mp (h x)
  filter_upwards [eventually_ge_atTop (i K)] with n hn
  have hex : ∃ k, n < i (k + 1) := ⟨n, (Nat.lt_succ_self n).trans_le (hi.le_apply)⟩
  obtain ⟨k, hk, hkmin⟩ : ∃ k, n < i (k + 1) ∧ ∀ l < k, i (l + 1) ≤ n :=
    ⟨Nat.find hex, Nat.find_spec hex, fun l hl ↦ not_lt.mp (Nat.find_min hex hl)⟩
  have hKk : K ≤ k := by
    by_contra! hlt
    exact absurd (hk.trans_le (hi.monotone hlt)) (not_lt.mpr hn)
  have hkn : k ≤ n := by
    rcases k with _ | k
    · exact Nat.zero_le _
    · exact (hi.le_apply).trans (hkmin k (Nat.lt_succ_self k))
  obtain ⟨m, ⟨j, hj⟩, hm⟩ := not_disjoint_iff.mp (hK (k + 1) (by lia))
  obtain ⟨m', ⟨j', hj'⟩, hm'⟩ := not_disjoint_iff.mp (hK (k + 3) (by lia))
  rw [abs_sub_lt_iff] at hj hj'
  have e1 : (n : ℝ) + 1 ≤ m := by exact_mod_cast hk.trans_le hm.1
  have e2 : (m : ℝ) + 1 ≤ i (k + 2) := by exact_mod_cast hm.2
  have e3 : (i (k + 2) : ℝ) + 1 ≤ i (k + 3) := by exact_mod_cast hi (Nat.lt_succ_self (k + 2))
  have e4 : (i (k + 3) : ℝ) ≤ m' := by exact_mod_cast hm'.1
  have e5 : (m' : ℝ) + 1 ≤ i (k + 4) := by exact_mod_cast hm'.2
  have e6 : s j x < s j' x := by linarith
  have e7 : s (j + 1) x ≤ s j' x :=
    (tower_mono h1 x).monotone ((tower_mono h1 x).lt_iff_lt.mp e6)
  obtain ⟨l, hl, hx⟩ := h2 j x n (by linarith)
  refine ⟨l, ?_, hx⟩
  have e8 : i (k + 4) ≤ i (n + 4) := hi.monotone (by lia)
  have e9 : (l : ℝ) ≤ i (k + 4) := by linarith
  exact (by exact_mod_cast e9 : l ≤ i (k + 4)).trans e8

end Sequence

omit [TopologicalSpace X] in
/-- Infinite sets can be made distinct and proper by removing one point from each, so that no
point is removed twice. -/
theorem exists_distinct {O : ℕ → Set X} (hO : ∀ n, (O n).Infinite) :
    ∃ p : ℕ → X, (∀ n, p n ∈ O n) ∧ Injective p ∧ Injective fun n ↦ O n \ {p n} := by
  have : Nonempty X := ⟨(hO 0).nonempty.some⟩
  obtain ⟨p, hp⟩ := TowerRecursion.exists_transfinite (ι := ℕ) (β := X)
    (fun n prev y ↦ y ∈ O n ∧ ∀ i : Iio n, y ≠ prev i ∧ O i \ {prev i} ≠ O n \ {y})
    fun n prev _ ↦ by
      have hfin : (⋃ i : Iio n, ({prev i} ∪ {y ∈ O n | O i \ {prev i} = O n \ {y}})).Finite := by
        refine finite_iUnion fun i ↦ (finite_singleton _).union (Subsingleton.finite ?_)
        rintro y ⟨hy, hy1⟩ z ⟨hz, hz1⟩
        by_contra hne
        have : y ∈ O n \ {z} := ⟨hy, hne⟩
        rw [← hz1, hy1] at this
        exact this.2 rfl
      obtain ⟨y, hy, hy'⟩ := ((hO n).sdiff hfin).nonempty
      refine ⟨y, hy, fun i ↦ ⟨fun h ↦ hy' ?_, fun h ↦ hy' ?_⟩⟩
      · exact mem_iUnion.mpr ⟨i, Or.inl h⟩
      · exact mem_iUnion.mpr ⟨i, Or.inr ⟨hy, h⟩⟩
  have hlt {i n : ℕ} (h : i < n) := (hp n).2 ⟨i, h⟩
  refine ⟨p, fun n ↦ (hp n).1, fun i n h ↦ ?_, fun i n h ↦ ?_⟩
  · by_contra hne
    rcases lt_or_gt_of_ne hne with hl | hl
    · exact (hlt hl).1 h.symm
    · exact (hlt hl).1 h
  · by_contra hne
    rcases lt_or_gt_of_ne hne with hl | hl
    · exact (hlt hl).2 h
    · exact (hlt hl).2 h.symm

/-- Under two principles that hold in the Miller model, in a paracompact Hausdorff space whose large
covers split all sequences of countable open covers are bounded. -/
theorem boundedCovers_of_split [T4Space X] [ParacompactSpace X] (hR : MillerReaping)
    (hG : MillerGrouping) (h : SplitCovers (largeCovers X) (largeCovers X)) : BoundedCovers X := by
  classical
  intro U ho hc
  by_contra hno
  have hX : Nonempty X := by
    by_contra hX
    exact hno ⟨0, fun x ↦ (hX ⟨x⟩).elim⟩
  obtain ⟨s, h0, hs⟩ := exists_tower ho hc
  have h1 (j x) := (hs j x).1
  obtain ⟨H, hH, hHr⟩ := exists_reaping_map hR hG (𝒜 := range (nearby s)) fun i hi ↦ by
    by_contra! hcon
    exact hno ⟨_, bound_of_meeting h1 (fun j x ↦ (hs j x).2) hi fun x ↦
      hcon _ (mem_range_self x)⟩
  obtain ⟨j, hj⟩ : ∃ j, ∀ c : ℕ, ∃ x, (c : ℝ) < s j x := by
    by_contra! hcon
    choose c hc' using hcon
    refine hno ⟨fun n ↦ c (n + 1), fun x ↦ Eventually.of_forall fun n ↦ ?_⟩
    obtain ⟨i, hi, hx⟩ := (hs n x).2 n (le_tower h0 h1 n x)
    exact ⟨i, by exact_mod_cast hi.trans (hc' _ x), hx⟩
  let O (n : ℕ) : Set X := {x | n ∈ H '' nearby s x} ∪ {x | (n : ℝ) < s j x}
  have hOo (n) : IsOpen (O n) := by
    refine IsOpen.union ?_ (isOpen_lt continuous_const (s j).continuous)
    have : {x | n ∈ H '' nearby s x} = ⋃ m ∈ H ⁻¹' {n}, {x | m ∈ nearby s x} := by
      ext x
      simp only [mem_ofPred_eq, mem_image, mem_iUnion₂, mem_preimage, mem_singleton_iff,
        exists_prop, and_comm]
    rw [this]
    exact isOpen_biUnion fun m _ ↦ isOpen_nearby s m
  have hOi (n) : (O n).Infinite := by
    refine Infinite.mono subset_union_right fun hfin ↦ ?_
    obtain ⟨C, hC⟩ := (hfin.image (s j)).bddAbove
    obtain ⟨c, hc⟩ := exists_nat_gt (max C n)
    obtain ⟨x, hx⟩ := hj c
    have h3 := hC (mem_image_of_mem (s j)
      (show x ∈ {x | (n : ℝ) < s j x} from ((le_max_right _ _).trans_lt hc).trans hx))
    exact absurd ((le_max_left _ _).trans_lt (hc.trans hx)) (not_lt.mpr h3)
  obtain ⟨p, hp, hpi, hVi⟩ := exists_distinct hOi
  let V (n : ℕ) : Set X := O n \ {p n}
  have hup (x : X) : ({n | x ∈ V n} \ H '' nearby s x).Finite := by
    obtain ⟨c, hc⟩ := exists_nat_ge (s j x)
    refine (finite_Iio c).subset fun n hn ↦ ?_
    have := hn.1.1.resolve_left hn.2
    exact mem_Iio.mpr (by exact_mod_cast (show (n : ℝ) < s j x from this).trans_le hc)
  have hinf (x : X) : {n | x ∈ V n}.Infinite := by
    have h2 : (H '' nearby s x).Infinite := fun hf ↦ infinite_nearby h0 h1 x
      ((hf.preimage' fun m _ ↦ hH m).subset (subset_preimage_image _ _))
    refine (h2.sdiff (Subsingleton.finite (s := {n | p n = x}) fun a ha b hb ↦
      hpi (Eq.trans ha hb.symm))).mono fun n (hn : n ∈ H '' nearby s x \ {n | p n = x}) ↦
        ⟨Or.inl hn.1, fun h ↦ hn.2 h.symm⟩
  have hlarge : range V ∈ largeCovers X := by
    have hi (x : X) : {u ∈ range V | x ∈ u}.Infinite := by
      refine ((hinf x).image hVi.injOn).mono ?_
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨mem_range_self n, hn⟩
    refine ⟨⟨⟨⟨_, mem_range_self 0⟩, fun x ↦ (hi x).nonempty, ?_⟩, ?_⟩, hi⟩
    · rintro ⟨n, hn⟩
      exact (hn.ge (mem_univ (p n))).2 rfl
    · rintro _ ⟨n, rfl⟩
      exact (hOo n).sdiff isClosed_singleton
  obtain ⟨𝒰₁, 𝒰₂, hd, hu, ⟨𝒱₁, hV₁, h₁⟩, 𝒱₂, hV₂, h₂⟩ := h _ hlarge
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hHr (V ⁻¹' 𝒰₁)
  have hpart {𝒱 : Set (Set X)} (h𝒱 : 𝒱 ∈ largeCovers X) (hsub : 𝒱 ⊆ range V)
      (hf : (H '' nearby s x ∩ V ⁻¹' 𝒱).Finite) : False := by
    refine h𝒱.2 x (((hf.union (hup x)).image V).subset ?_)
    rintro u ⟨hu, hxu⟩
    obtain ⟨n, rfl⟩ := hsub hu
    refine mem_image_of_mem _ ?_
    by_cases hn : n ∈ H '' nearby s x
    · exact Or.inl ⟨hn, hu⟩
    · exact Or.inr ⟨hxu, hn⟩
  rcases hx with hx | hx
  · refine hpart h₂ (hV₂.trans (hu ▸ subset_union_right)) (hx.subset fun n hn ↦ ⟨hn.1, fun h ↦ ?_⟩)
    exact disjoint_left.mp hd h (hV₂ hn.2)
  · exact hpart h₁ (hV₁.trans (hu ▸ subset_union_left))
      (hx.subset fun n hn ↦ ⟨hn.1, hV₁ hn.2⟩)

end TopologyByExample.OpenProblems.Resolved.MillerSplitting
