/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanAverage
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.DiscreteSubset
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# A countable space with a density filter at its only nonisolated point

Row n has n + 1 isolated points. A neighbourhood of the tip can omit a set whose
proportion in row n tends to zero. In particular a selector of one point in each
row is closed and discrete. Compact subsets can meet only finitely many rows,
so they fail to detect that the isolated points form a nonclosed set.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.FanDensity

/-- The cells of the finite rows. -/
abbrev Index := Σ n : ℕ, Fin (n + 1)

/-- The space of cells with an extra point. -/
inductive Space
  | tip
  | cell (i : Index)

open Space

/-- Row means of a real array. -/
def mean (a : Index → ℝ) (n : ℕ) : ℝ :=
  (∑ m : Fin (n + 1), a ⟨n, m⟩) / ((n : ℝ) + 1)

theorem mean_mono {a b : Index → ℝ} (h : ∀ i, a i ≤ b i) (n : ℕ) :
    mean a n ≤ mean b n :=
  div_le_div_of_nonneg_right (Finset.sum_le_sum fun _ _ ↦ h _) (by positivity)

theorem mean_add (a b : Index → ℝ) (n : ℕ) :
    mean (fun i ↦ a i + b i) n = mean a n + mean b n := by
  rw [mean, Finset.sum_add_distrib, add_div]
  rfl

theorem mean_const (c : ℝ) (n : ℕ) : mean (fun _ ↦ c) n = c := by
  rw [mean, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_add,
    Nat.cast_one, mul_comm]
  exact mul_div_cancel_right₀ _ (by positivity)

open Classical in
/-- Indicator of the cells belonging to a set. -/
def bit (s : Set Space) (i : Index) : ℝ := if cell i ∈ s then 1 else 0

/-- The row proportions in this set tend to zero. -/
def Small (s : Set Space) : Prop := Tendsto (mean (bit s)) atTop (𝓝 0)

theorem bit_nonneg (s : Set Space) (n : ℕ) : 0 ≤ mean (bit s) n := by
  rw [← mean_const 0 n]
  apply mean_mono
  intro i
  unfold bit
  split <;> simp

theorem Small.mono {s t : Set Space} (h : Small t) (hst : s ⊆ t) : Small s := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h (bit_nonneg s) ?_
  intro n
  apply mean_mono
  intro i
  by_cases hi : cell i ∈ s
  · simp [bit, hi, hst hi]
  · by_cases hj : cell i ∈ t <;> simp [bit, hi, hj]

theorem Small.union {s t : Set Space} (hs : Small s) (ht : Small t) : Small (s ∪ t) := by
  have h := Tendsto.add hs ht
  rw [zero_add] at h
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
    (bit_nonneg (s ∪ t)) ?_
  intro n
  change mean _ n ≤ mean _ n + mean _ n
  rw [← mean_add]
  apply mean_mono
  intro i
  by_cases a : cell i ∈ s <;> by_cases b : cell i ∈ t <;> simp [bit, a, b]

theorem small_of_bounded {s : Set Space} (N : ℕ)
    (h : ∀ i : Index, cell i ∈ s → i.1 ≤ N) : Small s := by
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop N] with n hn
  rw [← mean_const 0 n]
  apply le_antisymm
  · exact (mean_const 0 n).le.trans (bit_nonneg s n)
  · unfold mean
    apply div_le_div_of_nonneg_right _ (by positivity)
    exact Finset.sum_le_sum fun i _ ↦ by
      have hi : cell ⟨n, i⟩ ∉ s := fun hm ↦ hn.not_ge (h _ hm)
      exact le_of_eq (ite_eq_right hi)

instance : TopologicalSpace Space where
  IsOpen U := tip ∈ U → Small Uᶜ
  isOpen_univ := fun _ ↦ small_of_bounded 0 fun _ h ↦ (h trivial).elim
  isOpen_inter _ _ hu hv h := by
    rw [compl_inter]
    exact (hu h.1).union (hv h.2)
  isOpen_sUnion _ h := by
    rintro ⟨U, hu, ht⟩
    exact (h U hu ht).mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu))

theorem isOpen_iff (U : Set Space) : IsOpen U ↔ (tip ∈ U → Small Uᶜ) := Iff.rfl

private theorem closed_of_small {s : Set Space} (h : Small s) : IsClosed s := by
  refine ⟨fun _ ↦ ?_⟩
  rwa [compl_compl]

instance : T1Space Space where
  t1 x := by
    cases x with
    | tip => exact ⟨fun h ↦ (h rfl).elim⟩
    | cell i =>
      apply closed_of_small
      apply small_of_bounded i.1
      intro k hk
      have : k = i := Space.cell.inj hk
      rw [this]

private theorem open_cell (i : Index) : IsOpen ({cell i} : Set Space) :=
  fun h ↦ by cases (show tip = cell i from h)

instance : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
    (fun x U hx hu ↦ ?_)
  cases x with
  | cell i => exact ⟨{cell i}, ⟨isClosed_singleton, open_cell i⟩, rfl, singleton_subset_iff.mpr hx⟩
  | tip => exact ⟨U, ⟨⟨fun h ↦ (h hx).elim⟩, hu⟩, hx, Subset.rfl⟩

theorem t35 : T35Space Space := inferInstance

private def graph (r : ∀ n : ℕ, Fin (n + 1)) : Set Space :=
  {x | match x with
       | tip => False
       | cell i => i.2 = r i.1}

private theorem closed_graph (r : ∀ n : ℕ, Fin (n + 1)) : IsClosed (graph r) := by
  apply closed_of_small
  refine (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).congr ?_
  intro n
  unfold mean
  congr 1
  rw [Finset.sum_eq_single_of_mem (r n) (Finset.mem_univ _)]
  · exact (ite_eq_left (show cell ⟨n, r n⟩ ∈ graph r from rfl)).symm
  · intro m _ h
    exact ite_eq_right (show cell ⟨n, m⟩ ∉ graph r from h)

private theorem small_compact (K : Set Space) (hk : IsCompact K) : Small K := by
  classical
  let r (n : ℕ) : Fin (n + 1) :=
    if h : ∃ m, cell ⟨n, m⟩ ∈ K then h.choose else 0
  have hsel (i : Index) (hi : cell i ∈ K) : cell ⟨i.1, r i.1⟩ ∈ K := by
    have h : ∃ m, cell ⟨i.1, m⟩ ∈ K := ⟨i.2, hi⟩
    simpa only [r, dite_eq_left h] using h.choose_spec
  have hd : IsDiscrete (K ∩ graph r) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    intro x hx
    cases x with
    | tip => exact False.elim hx.2
    | cell i =>
      exact ⟨{cell i}, open_cell i, inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩
  let row : Space → ℕ
    | tip => 0
    | cell i => i.1
  obtain ⟨N, hN⟩ := (((hk.inter_right (closed_graph r)).finite hd).image row).bddAbove
  exact small_of_bounded N fun i hi ↦
    hN ⟨cell ⟨i.1, r i.1⟩, ⟨hsel i hi, rfl⟩, rfl⟩

/-- Closedness on compact subspaces does not detect the missing tip. -/
theorem not_kSpace : ¬ IsKSpace Space := by
  intro h
  have hc : IsClosed ({tip}ᶜ : Set Space) := by
    apply h
    intro K hk
    have ht := (closed_of_small ((small_compact K hk).mono
      (inter_subset_left (t := ({tip}ᶜ : Set Space))))).preimage
        (continuous_subtypeVal : Continuous (Subtype.val : K → Space))
    simpa only [preimage_inter, Subtype.coe_preimage_self, univ_inter] using ht
  have ho : IsOpen ({tip} : Set Space) := by
    simpa only [compl_compl] using hc.isOpen_compl
  have hs : Small ({tip}ᶜ : Set Space) := (isOpen_iff _).mp ho rfl
  have hb : bit ({tip}ᶜ : Set Space) = fun _ ↦ (1 : ℝ) := by
    funext i
    exact ite_eq_left (by simp)
  unfold Small at hs
  rw [hb, funext (mean_const 1)] at hs
  exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds hs)

end TopologyByExample.OpenProblems.Solutions.FanDensity
