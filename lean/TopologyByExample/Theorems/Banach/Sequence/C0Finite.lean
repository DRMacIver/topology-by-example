/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.C0Map

/-!
# Finite coordinate inversion of the mass map

For prescribed nonnegative levels on a finite set of cardinality `n`, first
remove the minimum `m`. The residual problem has at least one zero level.
After deleting that index and solving the smaller problem, add `m / n` to
each original coordinate. Each pairwise minimum increases by exactly this
constant, so their sum has the required increase.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology NormedSpace
open scoped lp ZeroAtInfty

namespace TopologyByExample.Banach

open BanachCK

variable {ι V : Type*}

/-- Inversion of the finite system of sums of pairwise minima. -/
theorem exists_sum_min_eq (s : Finset ι) (a : ι → ℝ) (ha : ∀ i ∈ s, 0 ≤ a i) :
    ∃ b : ι → ℝ, (∀ i ∈ s, 0 ≤ b i) ∧ ∀ i ∈ s, (∑ j ∈ s, min (b i) (b j)) = a i := by
  classical
  induction s using Finset.strongInductionOn generalizing a with
  | _ s ih =>
    rcases s.eq_empty_or_nonempty with rfl | hs
    · exact ⟨a, ha, fun _ h ↦ False.elim (Finset.notMem_empty _ h)⟩
    obtain ⟨k, hk, hmin⟩ := s.exists_min_image a hs
    obtain ⟨b, hb, he⟩ := ih (s.erase k) (Finset.erase_ssubset hk)
      (fun i ↦ a i - a k) (fun i hi ↦ sub_nonneg.mpr (hmin i (Finset.mem_of_mem_erase hi)))
    let c (i : ι) := if i = k then 0 else b i
    have hc : ∀ i ∈ s, 0 ≤ c i := by
      intro i hi
      by_cases hik : i = k
      · exact le_of_eq (ite_eq_left hik).symm
      · exact (hb i (Finset.mem_erase.mpr ⟨hik, hi⟩)).trans_eq (ite_eq_right hik).symm
    have hsum (i : ι) (hi : i ∈ s) : (∑ j ∈ s, min (c i) (c j)) = a i - a k := by
      have hck : c k = 0 := ite_eq_left rfl
      by_cases hik : i = k
      · rw [hik, hck, sub_self]
        exact Finset.sum_eq_zero fun j hj ↦ min_eq_left (hc j hj)
      rw [← s.sum_erase_add _ hk, hck, min_eq_right (hc i hi), add_zero,
        ← he i (Finset.mem_erase.mpr ⟨hik, hi⟩)]
      apply Finset.sum_congr rfl
      intro j hj
      rw [show c i = b i from ite_eq_right hik,
        show c j = b j from ite_eq_right (Finset.mem_erase.mp hj).1]
    refine ⟨fun i ↦ c i + a k / s.card, fun i hi ↦
      add_nonneg (hc i hi) (div_nonneg (ha k hk) (Nat.cast_nonneg _)), ?_⟩
    intro i hi
    have hcard : (s.card : ℝ) ≠ 0 := by exact_mod_cast hs.card_pos.ne'
    simp only [min_add_add_right, Finset.sum_add_distrib, hsum i hi, Finset.sum_const, nsmul_eq_mul,
      mul_div_cancel₀ _ hcard, sub_add_cancel]

variable [TopologicalSpace ι] [DiscreteTopology ι] [NormedAddCommGroup V]

/-- Finite truncations are dense in every c₀ sum. -/
theorem dense_finiteSupport_c0 : Dense {y : C₀(ι, V) | {i | y i ≠ 0}.Finite} := by
  classical
  intro y
  refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  let s := {i | ε / 2 ≤ ‖y i‖}
  have hs : s.Finite := C0.finite_norm_ge y (half_pos hε)
  let z (i : ι) := if i ∈ s then y i else 0
  have hz : {i | z i ≠ 0}.Finite := hs.subset fun i hi ↦ by
    by_contra hin
    exact hi (ite_eq_right hin)
  have ht : Tendsto z cofinite (𝓝 0) :=
    tendsto_const_nhds.congr' (eventually_cofinite.mpr (by simpa [eq_comm] using hz))
  refine ⟨C0.ofCofinite z ht, hz, lt_of_le_of_lt ?_ (half_lt_self hε)⟩
  rw [dist_eq_norm]
  refine (C0.norm_le (half_pos hε).le).mpr fun i ↦ ?_
  change ‖y i - z i‖ ≤ ε / 2
  by_cases hi : i ∈ s
  · simpa only [z, ite_eq_left hi, sub_self, norm_zero] using (half_pos hε).le
  · rw [show z i = 0 from ite_eq_right hi, sub_zero]
    exact (lt_of_not_ge hi).le

variable [NormedSpace ℝ V]

/-- Every finitely supported vector in the c₀ sum is a mass-map image. -/
theorem mem_range_massMap_of_finite (y : C₀(ι, V)) (hy : {i | y i ≠ 0}.Finite) :
    y ∈ Set.range massMap := by
  classical
  let s := hy.toFinset
  have hs (i : ι) : i ∈ s ↔ y i ≠ 0 := hy.mem_toFinset
  obtain ⟨b, hb, he⟩ := exists_sum_min_eq s (fun i ↦ ‖y i‖) (fun _ _ ↦ norm_nonneg _)
  let f (i : ι) := if i ∈ s then b i • normalize (y i) else 0
  have hf : Memℓp f 1 := by
    refine (memℓp_zero ?_).of_exponent_ge zero_le
    refine s.finite_toSet.subset fun i hi ↦ ?_
    by_contra hin
    exact hi (ite_eq_right hin)
  let x : ℓ¹(ι, V) := ⟨f, hf⟩
  have hzero (i : ι) (hi : i ∉ s) : x i = 0 := ite_eq_right hi
  have hpos (i : ι) (hi : i ∈ s) : x i = b i • normalize (y i) := ite_eq_left hi
  have hnorm (i : ι) (hi : i ∈ s) : ‖x i‖ = b i := by
    rw [hpos i hi, norm_smul, Real.norm_of_nonneg (hb i hi), norm_normalize ((hs i).mp hi),
      mul_one]
  refine ⟨x, ZeroAtInftyContinuousMap.ext fun i ↦ ?_⟩
  by_cases hi : i ∈ s
  · have hlevel : levelMass x i = ‖y i‖ := by
      have hfin : HasSum (fun j ↦ min ‖x i‖ ‖x j‖) (∑ j ∈ s, min ‖x i‖ ‖x j‖) :=
        hasSum_sum_of_ne_finset_zero fun j hj ↦ by
          rw [hzero j hj, norm_zero, min_eq_right (norm_nonneg _)]
      rw [(hasSum_levelMass x i).unique hfin, ← he i hi]
      exact Finset.sum_congr rfl fun j hj ↦ by rw [hnorm i hi, hnorm j hj]
    have hbi : 0 < b i := by
      rw [← hnorm i hi, norm_pos_iff]
      apply (not_congr (levelMass_eq_zero_iff x i)).mp
      rw [hlevel]
      exact norm_ne_zero_iff.mpr ((hs i).mp hi)
    rw [massMap_apply, hlevel, hpos i hi, normalize_smul_of_pos hbi, normalize_normalize,
      norm_smul_normalize]
  have hyi : y i = 0 := by_contra fun h ↦ hi ((hs i).mpr h)
  rw [hyi, massMap_apply_eq_zero_iff]
  exact hzero i hi

/-- The mass-map images are dense for the supremum norm. -/
theorem denseRange_massMap : DenseRange (massMap (ι := ι) (V := V)) :=
  dense_finiteSupport_c0.mono fun y hy ↦ mem_range_massMap_of_finite y hy

end TopologyByExample.Banach
