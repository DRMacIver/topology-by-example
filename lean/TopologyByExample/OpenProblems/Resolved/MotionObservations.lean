/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.WideColor
public import TopologyByExample.OpenProblems.Resolved.MotionPeriod
public import Mathlib.Topology.MetricSpace.ProperSpace
public import Mathlib.Topology.Bases

/-!
# Countably many observations of the uncountable direct sum

The axis indexed by (n,0) has its own measurement. On odd indices this
measurement also sums the coefficients on a basic open set of labels at a
single level. Each such test recurs infinitely often. Applied beyond the
finite support, it can detect any one nonzero coefficient off the axes.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

/-- The filter of arbitrarily high levels, with unrestricted labels. -/
def high : Filter I := comap Prod.fst atTop

theorem high_tendsto (a : ℝ) : Tendsto (fun n : ℕ ↦ (n, a)) atTop high :=
  tendsto_comap_iff.mpr tendsto_id

instance : high.NeBot := (high_tendsto 0).neBot

/-- A countable basis for the label space. -/
def window := (exists_seq_basis I).choose
/-- Enumeration repeating each pair of level and basic open set. -/
def code := (exists_surjective_nat (ℕ × ℕ × ℕ)).choose

/-- The labels tested by observation m. -/
def reads (m : ℕ) (i : I) : Prop :=
  i = (m, 0) ∨ (m % 2 = 1 ∧ i.2 ≠ 0 ∧ i.1 = (code (m / 2)).1 ∧
    i ∈ window (code (m / 2)).2.1)

variable {K : Type} [Field K]

open scoped Classical in
/-- The m-th observation. -/
def measure (m : ℕ) : V I K →ₗ[K] K :=
  Finsupp.linearCombination K fun i ↦ if reads m i then 1 else 0

open scoped Classical in
private theorem measure_basis (m : ℕ) (i : I) :
    measure m (basis K i) = if reads m i then 1 else 0 := by
  simp [measure, basis]

theorem axis (m n : ℕ) :
    measure m (basis K (n, (0 : ℝ))) = if n = m then 1 else 0 := by
  rw [measure_basis]
  simp [reads]

theorem even_measure (n : ℕ) (x : V I K) :
    measure (2 * n) x = x (2 * n, 0) := by
  have h : measure (K := K) (2 * n) = Finsupp.lapply (2 * n, 0) := by
    ext i
    simp [measure, reads, Finsupp.single_apply, eq_comm]
  exact DFunLike.congr_fun h x

theorem fresh (x : V I K) : ∀ᶠ n in atTop, measure (2 * n) x = 0 := by
  filter_upwards [eventually_gt_atTop (x.support.sup Prod.fst)] with n hn
  rw [even_measure]
  exact Finsupp.notMem_support_iff.mp fun h ↦
    (not_le_of_gt hn) ((show n ≤ 2 * n by omega).trans (Finset.le_sup (f := Prod.fst) h))

theorem observe {x : V I K} (hx : x ≠ 0) : ∃ m, measure m x ≠ 0 := by
  classical
  by_cases h : ∃ i ∈ x.support, i.2 ≠ 0
  · obtain ⟨i, hi, hi'⟩ := h
    let s := (x.support : Set I) \ {i}
    have hs : IsOpen sᶜ :=
      (show s.Finite from x.support.finite_toSet.subset sdiff_subset).isClosed.isOpen_compl
    have hw : IsTopologicalBasis (range window) := (exists_seq_basis I).choose_spec
    obtain ⟨_, ⟨b, rfl⟩, hb, hu⟩ := hw.exists_subset_of_mem_open
      (show i ∈ sᶜ from fun e ↦ e.2 rfl) hs
    let N := x.support.sup Prod.fst
    have hcode : Function.Surjective code := (exists_surjective_nat _).choose_spec
    have enough : ∃ n, N < n ∧ (code n).1 = i.1 ∧ (code n).2.1 = b := by
      choose f hf using fun j : ℕ ↦ hcode (i.1, b, j)
      have inj : Function.Injective f := by
        intro a b e
        exact (Prod.mk.inj (Prod.mk.inj ((hf a).symm.trans ((congrArg code e).trans
          (hf b)))).2).2
      obtain ⟨n, ⟨j, rfl⟩, hn⟩ := (infinite_range_of_injective inj).exists_notMem_finite
        (finite_Iic N)
      exact ⟨_, lt_of_not_ge hn, by rw [hf], by rw [hf]⟩
    obtain ⟨n, hn, h1, h2⟩ := enough
    let m := 2 * n + 1
    have hm : m / 2 = n := by unfold m; omega
    refine ⟨m, ?_⟩
    have he : measure m x = x i := by
      conv_lhs => rw [expansion x]
      rw [map_sum, Finset.sum_eq_single_of_mem i hi]
      · have hr : reads m i := .inr ⟨by unfold m; omega, hi',
          by rw [hm, h1], by rw [hm, h2]; exact hb⟩
        rw [map_smul, measure_basis, ite_eq_left hr, smul_eq_mul, mul_one]
      · intro j hj hj'
        have hr : ¬ reads m j := by
          rintro (e | he)
          · have h : j.1 ≤ N := Finset.le_sup (f := Prod.fst) hj
            rw [e] at h
            change m ≤ N at h
            unfold m at h
            omega
          · have hu' := he.2.2.2
            rw [hm, h2] at hu'
            exact hu hu' ⟨hj, hj'⟩
        rw [map_smul, measure_basis, ite_eq_right hr, smul_zero]
    exact he.trans_ne (Finsupp.mem_support_iff.mp hi)
  push Not at h
  obtain ⟨i, hi⟩ := Finsupp.support_nonempty_iff.mpr hx
  refine ⟨i.1, ?_⟩
  have e : measure i.1 x = x i := by
    conv_lhs => rw [expansion x]
    rw [map_sum, Finset.sum_eq_single_of_mem i hi]
    · have hr : reads i.1 i := .inl (Prod.ext rfl (h i hi))
      rw [map_smul, measure_basis, ite_eq_left hr, smul_eq_mul, mul_one]
    · intro j hj hj'
      have hr : ¬ reads i.1 j := by
        rintro (e | he)
        · exact hj' (e.trans (Prod.ext rfl (h i hi).symm))
        exact he.2.1 (h j hj)
      rw [map_smul, measure_basis, ite_eq_right hr, smul_zero]
  exact e.trans_ne (Finsupp.mem_support_iff.mp hi)

theorem measure_finite (m : ℕ) : (range fun i ↦ measure m (basis K i)).Finite := by
  classical
  refine ((finite_singleton (1 : K)).insert 0).subset ?_
  rintro _ ⟨i, rfl⟩
  dsimp only
  rw [measure_basis]
  split <;> simp

theorem measure_high (m : ℕ) : ∀ᶠ i in high, measure m (basis K i) = 0 := by
  have h : Tendsto Prod.fst high atTop := tendsto_comap
  filter_upwards [h.eventually (eventually_gt_atTop m),
    h.eventually (eventually_gt_atTop (code (m / 2)).1)] with i hi hj
  rw [measure_basis, ite_eq_right]
  rintro (e | he)
  · exact hi.ne' (congrArg Prod.fst e)
  exact hj.ne' he.2.2.1

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
