/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiSpace
public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Topology.Spectral.Prespectral
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# A Ψ-space without clopen separation of zero sets

Each candidate separation of two level sets has its own convergent
sequence of pairs of adjacent points that violates the separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LayerPsi

/-- A layer of index d has d+1 equal steps between the two distinguished heights. -/
def value (n : ℕ) : ℝ := (Nat.unpair n).2 / ((Nat.unpair n).1 + (1 : ℝ))

private theorem pair_value (d k : ℕ) : value (Nat.pair d k) = k / (d + (1 : ℝ)) := by
  simp [value]

/-- Binary colourings which put opposite colours at the two ends of each finite row. -/
def Colour := {f : ℕ → Bool // ∀ d, f (Nat.pair d 0) = true ∧
  f (Nat.pair d (d + 1)) = false}

private theorem step (f : Colour) (d : ℕ) : ∃ k ≤ d, f.val (Nat.pair d k) = true ∧
    f.val (Nat.pair d (k + 1)) = false := by
  by_contra hn
  have aux (k : ℕ) (hk : k ≤ d + 1) : f.val (Nat.pair d k) = true := by
    induction k with
    | zero => exact (f.property d).1
    | succ k ih =>
      cases he : f.val (Nat.pair d (k + 1)) with
      | true => rfl
      | false => exact (hn ⟨k, by omega, ih (by omega), he⟩).elim
  exact Bool.noConfusion ((aux _ le_rfl).symm.trans (f.property d).2)

/-- A sequence of pairs on the branch of a colouring, converging in height. -/
structure Track (f : Colour) where
  /-- Subsequence of prefix lengths. -/
  index : ℕ → ℕ
  /-- The lengths increase strictly. -/
  mono : StrictMono index
  /-- First points. -/
  red : ℕ → ℕ
  /-- Second points. -/
  blue : ℕ → ℕ
  /-- Both points are in their prescribed layer. -/
  row : ∀ n, (Nat.unpair (red n)).1 = Ellentuck.prefixCode f.val (index n) ∧
    (Nat.unpair (blue n)).1 = Ellentuck.prefixCode f.val (index n)
  /-- Consecutive positions in the finite row. -/
  adjacent : ∀ n, (Nat.unpair (red n)).2 ≤ (Nat.unpair (red n)).1 ∧
    (Nat.unpair (blue n)).2 = (Nat.unpair (red n)).2 + 1
  /-- The first point is red and the second blue. -/
  colours : ∀ n, f.val (red n) = true ∧ f.val (blue n) = false
  /-- Common limit of the two sequences of heights. -/
  level : ℝ
  /-- The red heights converge. -/
  red_limit : Tendsto (value ∘ red) atTop (𝓝 level)
  /-- The blue heights converge. -/
  blue_limit : Tendsto (value ∘ blue) atTop (𝓝 level)

/-- The two heights differ by a quantity tending to zero. Compactness yields a common limit. -/
theorem track_exists (f : Colour) : Nonempty (Track f) := by
  let d := Ellentuck.prefixCode f.val
  choose k hk hc using fun n ↦ step f (d n)
  let s (n : ℕ) := Nat.pair (d n) (k n)
  let t (n : ℕ) := Nat.pair (d n) (k n + 1)
  have hb (n : ℕ) : value (s n) ∈ Icc (0 : ℝ) 1 := by
    rw [show s n = _ from rfl, pair_value]
    refine ⟨by positivity, (div_le_one (by positivity : 0 < (d n : ℝ) + 1)).mpr ?_⟩
    exact_mod_cast (hk n).trans (Nat.le_succ _)
  obtain ⟨x, _, φ, hφ, hs⟩ := isCompact_Icc.tendsto_subseq hb
  have hd : Tendsto d atTop atTop := by
    rw [Nat.cofinite_eq_atTop.symm]
    exact (Ellentuck.prefixCode_injective f.val).tendsto_cofinite
  have ht : Tendsto (value ∘ (t ∘ φ)) atTop (𝓝 x) := by
    have h := hs.add ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp
      (hd.comp hφ.tendsto_atTop))
    rw [add_zero] at h
    exact h.congr fun n ↦ by simp [s, t, pair_value, add_div]
  exact ⟨φ, hφ, s ∘ φ, t ∘ φ, fun _ ↦ by simp [s, t, d],
    fun n ↦ by simpa [s, t] using hk (φ n), fun _ ↦ hc _, x, hs, ht⟩

/-- Fix one such sequence of pairs for each colouring. -/
def track (f : Colour) : Track f := Classical.choice (track_exists f)

/-- The subset of isolated points assigned to each colouring. -/
def points (f : Colour) : Set ℕ := range (track f).red ∪ range (track f).blue

private theorem layers_injective (f : Colour) :
    Function.Injective (Ellentuck.prefixCode f.val ∘ (track f).index) :=
  (Ellentuck.prefixCode_injective f.val).comp (track f).mono.injective

private theorem red_injective (f : Colour) : Function.Injective (track f).red := by
  intro n m h
  apply layers_injective f
  simpa only [Function.comp_apply, ← ((track f).row _).1] using
    congrArg (fun a ↦ (Nat.unpair a).1) h

private theorem blue_injective (f : Colour) : Function.Injective (track f).blue := by
  intro n m h
  apply layers_injective f
  simpa only [Function.comp_apply, ← ((track f).row _).2] using
    congrArg (fun a ↦ (Nat.unpair a).1) h

private theorem finite_exceptions (f : Colour) (U : Set ℕ)
    (hr : ∀ᶠ n in atTop, (track f).red n ∈ U)
    (hb : ∀ᶠ n in atTop, (track f).blue n ∈ U) : (points f \ U).Finite := by
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hr.and hb)
  refine (((finite_Iio k).image (track f).red).union ((finite_Iio k).image
    (track f).blue)).subset ?_
  rintro x ⟨(⟨n, rfl⟩ | ⟨n, rfl⟩), hn⟩
  · exact .inl ⟨n, lt_of_not_ge fun he ↦ hn (hk n he).1, rfl⟩
  exact .inr ⟨n, lt_of_not_ge fun he ↦ hn (hk n he).2, rfl⟩

private theorem finite_inter {f g : Colour} (hfg : f ≠ g) :
    (points f ∩ points g).Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.mp (show f.val ≠ g.val from fun h ↦ hfg (Subtype.ext h))
  have hn {n x : ℕ} (h : k < (track f).index n)
      (he : (Nat.unpair x).1 = Ellentuck.prefixCode f.val ((track f).index n)) :
      x ∉ points g := by
    rintro (⟨m, rfl⟩ | ⟨m, rfl⟩)
    · exact hk (Ellentuck.prefixCode_agree (he.symm.trans ((track g).row m).1) h)
    exact hk (Ellentuck.prefixCode_agree (he.symm.trans ((track g).row m).2) h)
  have hh := (track f).mono.tendsto_atTop.eventually (eventually_gt_atTop k)
  simpa using finite_exceptions f (points g)ᶜ
    (hh.mono fun n h ↦ hn h ((track f).row n).1)
    (hh.mono fun n h ↦ hn h ((track f).row n).2)

/-- The almost disjoint family of sets of pairs. -/
def family : Set (Set ℕ) := range points

/-- Each member is infinite and distinct members meet in a finite set. -/
theorem almost_disjoint : (∀ A ∈ family, A.Infinite) ∧
    family.Pairwise fun A B ↦ (A ∩ B).Finite := by
  constructor
  · rintro _ ⟨f, rfl⟩
    exact (infinite_range_of_injective (red_injective f)).mono subset_union_left
  rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hn
  exact finite_inter (fun h ↦ hn (congrArg points h))

/-- The Ψ-space obtained by attaching a point for each chosen set of pairs. -/
abbrev Space := PsiSpace family

open PsiSpace

instance : Nontrivial Space := ⟨nat 0, nat 1, by simp⟩

instance : T2Space Space := t2Space almost_disjoint.2

instance : ZeroDimensionalSpace Space := zeroDimensionalSpace almost_disjoint.2

instance : SeparableSpace Space := separableSpace almost_disjoint.1

instance : LocallyCountableSpace Space := by
  constructor
  rintro (n | A)
  · exact ⟨_, (isOpen_singleton_nat n).mem_nhds rfl, countable_singleton _⟩
  exact ⟨_, (isOpen_basic A ∅).mem_nhds (mem_basic A ∅), (countable_singleton _).union
    ((to_countable _).image _)⟩

instance : PrespectralSpace Space := by
  constructor
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
  rintro (n | A) U hx hu
  · exact ⟨_, ⟨isOpen_singleton_nat n, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨F, hf⟩ := exists_basic_subset hu hx
  exact ⟨_, ⟨isOpen_basic A F, isCompact_basic A F⟩, mem_basic A F, hf⟩

/-- The first derivative lies in the discrete subspace of added points. -/
theorem finite_rank : FiniteCantorBendixsonRankSpace Space := by
  have hn (n : ℕ) : nat n ∉ cbDerivedSet (univ : Set Space) := by
    intro h
    obtain ⟨_, hx, _, hx'⟩ := mem_closure_iff.mp h.2 _ (isOpen_singleton_nat n) rfl
    exact hx' hx
  refine ⟨2, eq_empty_iff_forall_notMem.mpr ?_⟩
  rintro (n | A) hx
  · exact hn n hx.1
  obtain ⟨(n | B), hm, hy, hy'⟩ :=
    mem_closure_iff.mp hx.2 _ (isOpen_basic A ∅) (mem_basic A ∅)
  · exact hn n hy
  exact hy' (congrArg PsiSpace.point (inr_mem_basic_iff.mp hm))

/-- The height on the isolated points extends to the limiting height on each added point. -/
def height : Space → ℝ
  | nat n => value n
  | point A => (track (Classical.choose A.property)).level

/-- Any neighbourhood of the assigned limiting height contains both tails. -/
theorem continuous_height : Continuous height := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr fun A ha ↦ ?_
  let f : Colour := Classical.choose A.property
  have he : points f = A.val := Classical.choose_spec A.property
  have ht := hu.mem_nhds (show (track f).level ∈ U from ha)
  rw [← he]
  exact finite_exceptions f _ ((track f).red_limit.eventually ht)
    ((track f).blue_limit.eventually ht)

/-- A putative clopen separator determines a colouring defeated by its own added point. -/
theorem not_strong : ¬ StronglyZeroDimensionalSpace Space := by
  classical
  intro h
  let A := height ⁻¹' {0}
  let B := (fun x ↦ height x - 1) ⁻¹' {0}
  have hd : Disjoint A B := disjoint_left.mpr fun _ ha hb ↦
    zero_ne_one ((show _ = (0 : ℝ) from ha).symm.trans (sub_eq_zero.mp hb))
  obtain ⟨U, hu, ha, hb⟩ := h.out A B ⟨_, continuous_height, rfl⟩
    ⟨_, continuous_height.sub continuous_const, rfl⟩ hd
  let f : Colour := ⟨fun n ↦ decide (nat n ∈ U), fun d ↦ by
    refine ⟨decide_eq_true (ha ?_), decide_eq_false (hb ?_)⟩
    · change value (Nat.pair d 0) = 0
      simp [pair_value]
    change value (Nat.pair d (d + 1)) - 1 = 0
    rw [pair_value, Nat.cast_add, Nat.cast_one, div_self (by positivity), sub_self]⟩
  let p : family := ⟨points f, f, rfl⟩
  by_cases hp : point p ∈ U
  · have ht : (range (track f).blue).Finite := (isOpen_iff.mp hu.isOpen p hp).subset (by
      rintro _ ⟨n, rfl⟩
      exact ⟨.inr ⟨n, rfl⟩, of_decide_eq_false ((track f).colours n).2⟩)
    exact infinite_range_of_injective (blue_injective f) ht
  have ht : (range (track f).red).Finite :=
    (isOpen_iff.mp hu.isClosed.isOpen_compl p hp).subset (by
      rintro _ ⟨n, rfl⟩
      exact ⟨.inl ⟨n, rfl⟩, fun hn ↦ hn (of_decide_eq_true ((track f).colours n).1)⟩)
  exact infinite_range_of_injective (red_injective f) ht

end TopologyByExample.LayerPsi
