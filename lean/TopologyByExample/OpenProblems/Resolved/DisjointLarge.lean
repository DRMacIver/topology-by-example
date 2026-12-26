/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SlidingHump
public import TopologyByExample.OpenProblems.Resolved.SignAverage

/-!
# Disjoint sets with large values

Let `φ i` be functionals of norm at most `M` on the space of bounded sequences such that each
finite sign pattern is attained by the functionals at a sequence bounded by `C`. For a finite set
`I` of indices there are pairwise disjoint sets `G i` such that the sum of the values `|φ i (G i)|`,
`i ∈ I`, is at least a fixed positive multiple of the size of `I`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


@[expose] public section

open Set
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.BetaNatOperators

theorem ind_biUnion {ι : Type} (E : ι → Set ℕ) (F : Finset ι)
    (hE : (F : Set ι).PairwiseDisjoint E) : ind (⋃ j ∈ F, E j) = ∑ j ∈ F, ind (E j) := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    have : ⋃ j ∈ (∅ : Finset ι), E j = ∅ := by simp
    rw [this, ind_empty, Finset.sum_empty]
  | insert a s ha ih =>
    have h1 : ⋃ j ∈ insert a s, E j = E a ∪ ⋃ j ∈ s, E j := by simp
    have h2 : Disjoint (E a) (⋃ j ∈ s, E j) :=
      disjoint_iUnion₂_right.2 fun j hj ↦ hE (Finset.mem_coe.2 (Finset.mem_insert_self a s))
        (Finset.mem_coe.2 (Finset.mem_insert_of_mem hj)) fun h ↦ ha (h ▸ hj)
    rw [h1, ind_union h2, ih (hE.subset (Finset.coe_subset.2 (Finset.subset_insert a s))),
      Finset.sum_insert ha]

/-- A finite family of reals has a subfamily whose sum has at least half of the total size. -/
theorem exists_half_sum {Ω : Type} (T : Finset Ω) (x : Ω → ℝ) :
    ∃ T' ⊆ T, ∑ ω ∈ T, |x ω| ≤ 2 * |∑ ω ∈ T', x ω| := by
  classical
  have h1 := Finset.sum_filter_add_sum_filter_not T (fun ω ↦ 0 ≤ x ω) (fun ω ↦ |x ω|)
  have h2 : ∑ ω ∈ T with 0 ≤ x ω, |x ω| = ∑ ω ∈ T with 0 ≤ x ω, x ω :=
    Finset.sum_congr rfl fun ω hω ↦ abs_of_nonneg (Finset.mem_filter.1 hω).2
  have h3 : ∑ ω ∈ T with ¬ 0 ≤ x ω, |x ω| = - ∑ ω ∈ T with ¬ 0 ≤ x ω, x ω := by
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun ω hω ↦ abs_of_neg (not_le.1 (Finset.mem_filter.1 hω).2)
  rw [h2, h3] at h1
  by_cases h : ∑ ω ∈ T with ¬ 0 ≤ x ω, |x ω| ≤ ∑ ω ∈ T with 0 ≤ x ω, x ω
  · refine ⟨_, Finset.filter_subset (fun ω ↦ 0 ≤ x ω) T, ?_⟩
    have := le_abs_self (∑ ω ∈ T with 0 ≤ x ω, x ω)
    rw [h3] at h
    linarith
  · refine ⟨_, Finset.filter_subset (fun ω ↦ ¬ 0 ≤ x ω) T, ?_⟩
    have := neg_le_abs (∑ ω ∈ T with ¬ 0 ≤ x ω, x ω)
    rw [h3] at h
    linarith

/-- Finitely many bounded sequences are almost constant on the cells of a finite partition. -/
theorem exists_partition {P : Type} [Finite P] (f : P → ℕ →ᵇ ℝ) {C L : ℝ} (hL : 0 < L)
    (hf : ∀ p k, |f p k| ≤ C) :
    ∃ (Ω : Type) (_ : Fintype Ω) (π : ℕ → Ω) (rep : Ω → ℕ),
      ∀ p k, |f p k - f p (rep (π k))| ≤ 1 / L := by
  let π (k : ℕ) (p : P) : ℤ := ⌊f p k * L⌋
  have hfin : (range π).Finite := by
    refine (Set.Finite.pi' fun _ : P ↦ finite_Icc ⌊-(C * L)⌋ ⌊C * L⌋).subset ?_
    rintro _ ⟨k, rfl⟩ p
    have h1 := abs_le.1 (hf p k)
    refine ⟨Int.floor_le_floor ?_, Int.floor_le_floor (mul_le_mul_of_nonneg_right h1.2 hL.le)⟩
    rw [← neg_mul]
    exact mul_le_mul_of_nonneg_right h1.1 hL.le
  have := hfin.to_subtype
  choose rep hrep using fun ω : range π ↦ ω.property
  refine ⟨range π, Fintype.ofFinite _, fun k ↦ ⟨π k, mem_range_self k⟩, rep, fun p k ↦ ?_⟩
  have h1 : ⌊f p k * L⌋ = ⌊f p (rep ⟨π k, mem_range_self k⟩) * L⌋ :=
    (congrFun (hrep ⟨π k, mem_range_self k⟩) p).symm
  have h2 := Int.abs_sub_lt_one_of_floor_eq_floor h1
  rw [← sub_mul, abs_mul, abs_of_pos hL] at h2
  exact ((lt_div_iff₀ hL).2 h2).le

/-- Functionals which attain all finite sign patterns have large values at disjoint sets. -/
theorem exists_disjoint_large {φ : ℕ → (ℕ →ᵇ ℝ) →L[ℝ] ℝ} {M C : ℝ} (hM : 0 < M) (hC : 0 < C)
    (hφ : ∀ n, ‖φ n‖ ≤ M) (hpat : ∀ ε : ℕ → Bool, ∀ I : Finset ℕ, ∃ f : ℕ →ᵇ ℝ,
      (∀ k, |f k| ≤ C) ∧ ∀ i ∈ I, φ i f = sg (ε i)) (I : Finset ℕ) :
    ∃ G : ℕ → Set ℕ, (I : Set ℕ).PairwiseDisjoint G ∧
      (I.card : ℝ) ≤ 8 * M * C ^ 2 * ∑ i ∈ I, |φ i (ind (G i))| := by
  classical
  rcases I.eq_empty_or_nonempty with rfl | hI
  · exact ⟨fun _ ↦ ∅, by simp, by simp⟩
  have : Nonempty I := hI.to_subtype
  choose f hfC hf using fun ε : I → Bool ↦
    hpat (fun n ↦ if h : n ∈ I then ε ⟨n, h⟩ else true) I
  have hf' (ε : I → Bool) (i : I) : φ i (f ε) = sg (ε i) := by
    rw [hf ε i i.property, dite_eq_left i.property]
  obtain ⟨Ω, hΩ, π, rep, hrep⟩ := exists_partition f (L := 2 * M) (by positivity) hfC
  let cell (ω : Ω) : Set ℕ := {k | π k = ω}
  have hcell (F : Set Ω) : F.PairwiseDisjoint cell := fun ω _ ω' _ h ↦
    disjoint_left.2 fun k hk hk' ↦ h (hk.symm.trans hk')
  let a (i : I) (ω : Ω) : ℝ := φ i (ind (cell ω))
  obtain ⟨c, hc⟩ := card_le_sum_max a hM hC
    (fun i ↦ (sum_abs_le_norm (φ i) Finset.univ cell (hcell _)).trans (hφ i)) fun ε ↦ by
      refine ⟨fun ω ↦ f ε (rep ω), fun ω ↦ hfC ε _, fun i ↦ ?_⟩
      let S : ℕ →ᵇ ℝ := ∑ ω, f ε (rep ω) • ind (cell ω)
      have h1 : ∑ ω, a i ω * f ε (rep ω) = φ i S := by
        simp only [S, map_sum, map_smul, smul_eq_mul, a]
        exact Finset.sum_congr rfl fun ω _ ↦ mul_comm _ _
      have h2 (k : ℕ) : S k = f ε (rep (π k)) := by
        rw [sum_apply, Finset.sum_eq_single_of_mem (π k) (Finset.mem_univ _) fun ω _ hω ↦ ?_]
        · rw [smul_apply, ind_of_mem (show k ∈ cell (π k) from rfl), smul_eq_mul, mul_one]
        · rw [smul_apply, ind_of_notMem (show k ∉ cell ω from fun h ↦ hω h.symm), smul_zero]
      have h3 : ‖f ε - S‖ ≤ 1 / (2 * M) :=
        (BoundedContinuousFunction.norm_le (by positivity)).2 fun k ↦ by
          rw [sub_apply, h2, Real.norm_eq_abs]
          exact hrep ε k
      have h4 : |φ i (f ε - S)| ≤ 1 / 2 := by
        rw [← Real.norm_eq_abs]
        refine ((φ i).le_opNorm _).trans
          ((mul_le_mul (hφ i) h3 (norm_nonneg _) hM.le).trans_eq ?_)
        field_simp
      have h5 : |sg (ε i) * φ i (f ε - S)| ≤ 1 / 2 := by rwa [abs_mul, abs_sg, one_mul]
      rw [map_sub, hf', mul_sub, sg_mul_self] at h5
      rw [h1]
      linarith [(abs_le.1 h5).2]
  choose T hT hT2 using fun i : I ↦ exists_half_sum (Finset.univ.filter fun ω ↦ c ω = i) (a i)
  let G (n : ℕ) : Set ℕ := if h : n ∈ I then ⋃ ω ∈ T ⟨n, h⟩, cell ω else ∅
  have hG (i : I) : G i = ⋃ ω ∈ T i, cell ω := dite_eq_left i.property
  refine ⟨G, fun i hi j hj hij ↦ ?_, ?_⟩
  · have h1 := hG ⟨i, hi⟩
    have h2 := hG ⟨j, hj⟩
    refine disjoint_left.2 fun k hk hk' ↦ hij ?_
    rw [h1] at hk
    rw [h2] at hk'
    obtain ⟨ω, hω, hkω⟩ := mem_iUnion₂.1 hk
    obtain ⟨ω', hω', hkω'⟩ := mem_iUnion₂.1 hk'
    have h3 : ω = ω' := hkω.symm.trans hkω'
    subst h3
    have h4 := (Finset.mem_filter.1 (hT _ hω)).2
    have h5 := (Finset.mem_filter.1 (hT _ hω')).2
    exact congrArg Subtype.val (h4.symm.trans h5)
  · have h1 : ∑ ω, |a (c ω) ω| = ∑ i : I, ∑ ω with c ω = i, |a i ω| := by
      rw [← Finset.sum_fiberwise Finset.univ c]
      exact Finset.sum_congr rfl fun i _ ↦ Finset.sum_congr rfl fun ω hω ↦ by
        rw [(Finset.mem_filter.1 hω).2]
    have h2 (i : I) : ∑ ω with c ω = i, |a i ω| ≤ 2 * |φ i (ind (G i))| := by
      rw [hG, ind_biUnion cell (T i) (hcell _), map_sum]
      exact hT2 i
    have h3 : ∑ ω, |a (c ω) ω| ≤ 2 * ∑ i ∈ I, |φ i (ind (G i))| := by
      rw [h1, ← Finset.sum_coe_sort I, Finset.mul_sum]
      exact Finset.sum_le_sum fun i _ ↦ h2 i
    rw [Fintype.card_coe] at hc
    have h4 := mul_le_mul_of_nonneg_left h3 (show 0 ≤ 4 * M * C ^ 2 by positivity)
    linarith

end TopologyByExample.OpenProblems.Resolved.BetaNatOperators

end
