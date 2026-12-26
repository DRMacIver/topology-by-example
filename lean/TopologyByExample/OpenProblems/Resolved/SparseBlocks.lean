/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.UniformSpace.Pi
public import Mathlib.Topology.UniformSpace.Real
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Data.Set.Card
import TopologyByExample.OpenProblems.Resolved.SparseShrink
import Mathlib.Tactic

/-!
# A uniform homeomorphism between two spaces of null families

The index set consists of blocks `t = 0, 1, …`; the block `t` has the levels `0, …, t`, and
each of them has `2 ^ t` members. We consider two filters. A set belongs to the fan filter if for
every `m` it contains the level `m` of almost all blocks. It belongs to the sparse filter if for
every `M` and almost all `t` it contains the levels `1, …, M - 1` of the block `t` and all but
at most `2 ^ (t - M)` members of the level `0`.

We define a uniform homeomorphism of the product of lines over the index set, such that a family
tends to zero along the sparse filter if and only if its image tends to zero along the fan filter.
In each block let `v m` be the sum of the levels `0, …, m`. The level `m` of the image is the
difference of `v m` and the retraction of `v (m + 1)` to the `2 ^ (t - m - 1)`-sparse vectors, and
the level `t` is `v t`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.SparseBlocks

open SparseShrink

/-- The index set: a block, a level of this block, and a member of the level. -/
abbrev Idx : Type := Σ t : ℕ, Fin (t + 1) × Fin (2 ^ t)

/-- The filter of the sets which contain each level of almost all blocks. -/
@[expose] def fan : Filter Idx where
  sets := {S | ∀ m, ∀ᶠ t in atTop, ∀ (h : m < t + 1) i, (⟨t, ⟨m, h⟩, i⟩ : Idx) ∈ S}
  univ_sets := fun _ ↦ .of_forall fun _ _ _ ↦ mem_univ _
  sets_of_superset := fun h hST m ↦ (h m).mono fun _ ht hm i ↦ hST (ht hm i)
  inter_sets := fun h h' m ↦ by
    filter_upwards [h m, h' m] with t ht ht' hm i using ⟨ht hm i, ht' hm i⟩

theorem mem_fan {S : Set Idx} :
    S ∈ fan ↔ ∀ m, ∀ᶠ t in atTop, ∀ (h : m < t + 1) i, (⟨t, ⟨m, h⟩, i⟩ : Idx) ∈ S := Iff.rfl

/-- The filter of the sets which contain, for every `M` and almost all `t`, the levels between `0`
and `M` of the block `t` and all but at most `2 ^ (t - M)` members of the level `0`. -/
@[expose] def sparse : Filter Idx where
  sets := {S | ∀ M, ∀ᶠ t in atTop, {i | (⟨t, 0, i⟩ : Idx) ∉ S}.encard ≤ (2 ^ (t - M) : ℕ) ∧
    ∀ m < M, m ≠ 0 → ∀ (h : m < t + 1) i, (⟨t, ⟨m, h⟩, i⟩ : Idx) ∈ S}
  univ_sets := fun M ↦ .of_forall fun t ↦ ⟨by simp, fun _ _ _ _ _ ↦ mem_univ _⟩
  sets_of_superset := fun {S T} h hST M ↦ (h M).mono fun t ht ↦
    ⟨(encard_le_encard (s := {i | (⟨t, 0, i⟩ : Idx) ∉ T}) (t := {i | (⟨t, 0, i⟩ : Idx) ∉ S})
      fun _ hi hS ↦ hi (hST hS)).trans ht.1,
      fun m hm h0 h i ↦ hST (ht.2 m hm h0 h i)⟩
  inter_sets := fun {S S'} h h' M ↦ by
    filter_upwards [h (M + 1), h' (M + 1), eventually_ge_atTop (M + 1)] with t ht ht' htM
    refine ⟨?_, fun m hm h0 h i ↦ ⟨ht.2 m (by omega) h0 h i, ht'.2 m (by omega) h0 h i⟩⟩
    have hsub : {i | (⟨t, 0, i⟩ : Idx) ∉ S ∩ S'} ⊆
        {i | (⟨t, 0, i⟩ : Idx) ∉ S} ∪ {i | (⟨t, 0, i⟩ : Idx) ∉ S'} := fun i hi ↦ by
      by_contra hc
      exact hi ⟨not_not.1 fun h ↦ hc (.inl h), not_not.1 fun h ↦ hc (.inr h)⟩
    refine (encard_le_encard hsub).trans ((encard_union_le _ _).trans
      ((add_le_add ht.1 ht'.1).trans_eq ?_))
    rw [← Nat.cast_add, ← two_mul, ← pow_succ', show t - (M + 1) + 1 = t - M by omega]

theorem mem_sparse {S : Set Idx} :
    S ∈ sparse ↔ ∀ M, ∀ᶠ t in atTop, {i | (⟨t, 0, i⟩ : Idx) ∉ S}.encard ≤ (2 ^ (t - M) : ℕ) ∧
      ∀ m < M, m ≠ 0 → ∀ (h : m < t + 1) i, (⟨t, ⟨m, h⟩, i⟩ : Idx) ∈ S := Iff.rfl

/-! ### The map -/

/-- A level of a family. -/
private def level (x : Idx → ℝ) (t m : ℕ) : Fin (2 ^ t) → ℝ :=
  fun i ↦ if h : m < t + 1 then x ⟨t, ⟨m, h⟩, i⟩ else 0

private theorem level_apply (x : Idx → ℝ) {t m : ℕ} (h : m < t + 1) (i : Fin (2 ^ t)) :
    level x t m i = x ⟨t, ⟨m, h⟩, i⟩ := dite_eq_left h

/-- The sum of the first levels. -/
private def psum (x : Idx → ℝ) (t : ℕ) : ℕ → Fin (2 ^ t) → ℝ
  | 0 => level x t 0
  | m + 1 => psum x t m + level x t (m + 1)

/-- The uniform homeomorphism. -/
noncomputable def toFan (x : Idx → ℝ) : Idx → ℝ := fun p ↦
  (psum x p.1 p.2.1 - if p.2.1.val < p.1 then
    shrink (2 ^ (p.1 - p.2.1 - 1)) (psum x p.1 (p.2.1 + 1)) else 0) p.2.2

/-- The sums of the first levels of the preimage, in the reversed order. -/
private noncomputable def solve (w : Idx → ℝ) (t : ℕ) : ℕ → Fin (2 ^ t) → ℝ
  | 0 => level w t t
  | k + 1 => level w t (t - (k + 1)) + shrink (2 ^ k) (solve w t k)

/-- The inverse of the uniform homeomorphism. -/
noncomputable def ofFan (w : Idx → ℝ) : Idx → ℝ := fun p ↦
  (solve w p.1 (p.1 - p.2.1) - if p.2.1.val = 0 then 0 else solve w p.1 (p.1 - p.2.1 + 1)) p.2.2

private theorem level_toFan (x : Idx → ℝ) {t m : ℕ} (h : m < t) :
    level (toFan x) t m = psum x t m - shrink (2 ^ (t - m - 1)) (psum x t (m + 1)) := by
  ext i
  rw [level_apply _ (by omega), toFan]
  simp only [h, ite_true]

private theorem level_toFan_self (x : Idx → ℝ) (t : ℕ) : level (toFan x) t t = psum x t t := by
  ext i
  rw [level_apply _ (by omega), toFan]
  simp only [lt_self_iff_false, ite_false, sub_zero]

private theorem solve_toFan (x : Idx → ℝ) (t : ℕ) :
    ∀ k ≤ t, solve (toFan x) t k = psum x t (t - k) := by
  intro k
  induction k with
  | zero => exact fun _ ↦ level_toFan_self x t
  | succ k ih =>
    intro hk
    rw [solve, ih (by omega), level_toFan x (by omega), show t - (t - (k + 1)) - 1 = k by omega,
      show t - (k + 1) + 1 = t - k by omega, sub_add_cancel]

private theorem ofFan_toFan (x : Idx → ℝ) : ofFan (toFan x) = x := by
  ext ⟨t, ⟨m, hm⟩, i⟩
  rw [ofFan]
  cases m with
  | zero =>
    simp only [ite_true, sub_zero]
    rw [Nat.sub_zero, solve_toFan x t t le_rfl, Nat.sub_self, psum, level_apply _ hm]
  | succ m =>
    simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false, ite_false]
    rw [solve_toFan x t _ (by omega), solve_toFan x t _ (by omega),
      show t - (t - (m + 1)) = m + 1 by omega, show t - (t - (m + 1) + 1) = m by omega, psum,
      add_sub_cancel_left, level_apply _ hm]

private theorem psum_ofFan (w : Idx → ℝ) (t : ℕ) :
    ∀ m ≤ t, psum (ofFan w) t m = solve w t (t - m) := by
  intro m
  induction m with
  | zero =>
    intro _
    ext i
    rw [psum, level_apply _ (by omega), ofFan]
    simp only [ite_true, sub_zero]
  | succ m ih =>
    intro hm
    ext i
    rw [psum, ih (by omega), Pi.add_apply, level_apply _ (by omega), ofFan]
    simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false, ite_false, Pi.sub_apply]
    rw [show t - (m + 1) + 1 = t - m by omega, add_sub_cancel]

private theorem toFan_ofFan (w : Idx → ℝ) : toFan (ofFan w) = w := by
  ext ⟨t, ⟨m, hm⟩, i⟩
  rw [toFan]
  by_cases h : m < t
  · simp only [h, ite_true]
    rw [psum_ofFan w t _ h.le, psum_ofFan w t _ h, show t - m = t - (m + 1) + 1 by omega, solve,
      Nat.add_sub_cancel, add_sub_cancel_right, show t - (t - (m + 1) + 1) = m by omega,
      level_apply _ hm]
  · obtain rfl : m = t := by omega
    simp only [lt_self_iff_false, ite_false, sub_zero]
    rw [psum_ofFan w m _ le_rfl, Nat.sub_self, solve, level_apply _ hm]

/-- The uniform homeomorphism as an equivalence. -/
noncomputable def fanEquiv : (Idx → ℝ) ≃ (Idx → ℝ) := ⟨toFan, ofFan, ofFan_toFan, toFan_ofFan⟩

/-! ### Uniform continuity -/

private theorem uniformContinuous_level (t m : ℕ) :
    UniformContinuous fun x : Idx → ℝ ↦ level x t m := by
  refine uniformContinuous_pi.2 fun i ↦ ?_
  by_cases h : m < t + 1
  · simp only [level, h, dite_true]
    exact Pi.uniformContinuous_proj (fun _ : Idx ↦ ℝ) _
  · simp only [level, h, dite_false]
    exact uniformContinuous_const

private theorem uniformContinuous_psum (t : ℕ) :
    ∀ m, UniformContinuous fun x : Idx → ℝ ↦ psum x t m
  | 0 => uniformContinuous_level t 0
  | m + 1 => (uniformContinuous_psum t m).add (uniformContinuous_level t (m + 1))

private theorem uniformContinuous_solve (t : ℕ) :
    ∀ k, UniformContinuous fun x : Idx → ℝ ↦ solve x t k
  | 0 => uniformContinuous_level t t
  | k + 1 => (uniformContinuous_level t _).add
      ((uniformContinuous_shrink _).comp (uniformContinuous_solve t k))

theorem uniformContinuous_fanEquiv : UniformContinuous fanEquiv := by
  refine uniformContinuous_pi.2 fun ⟨t, m, i⟩ ↦ ?_
  refine (Pi.uniformContinuous_proj (fun _ : Fin (2 ^ t) ↦ ℝ) i).comp
    (g := fun v ↦ v i) (f := fun x ↦ psum x t m - if m.val < t then
      shrink (2 ^ (t - m - 1)) (psum x t (m + 1)) else 0) ((uniformContinuous_psum t m).sub ?_)
  by_cases h : m.val < t
  · simp only [h, ite_true]
    exact (uniformContinuous_shrink _).comp (uniformContinuous_psum t _)
  · simp only [h, ite_false]
    exact uniformContinuous_const

theorem uniformContinuous_fanEquiv_symm : UniformContinuous fanEquiv.symm := by
  refine uniformContinuous_pi.2 fun ⟨t, m, i⟩ ↦ ?_
  refine (Pi.uniformContinuous_proj (fun _ : Fin (2 ^ t) ↦ ℝ) i).comp
    (g := fun v ↦ v i) (f := fun x ↦ solve x t (t - m) - if m.val = 0 then
      0 else solve x t (t - m + 1)) ((uniformContinuous_solve t _).sub ?_)
  by_cases h : m.val = 0
  · simp only [h, ite_true]
    exact uniformContinuous_const
  · simp only [h, ite_false]
    exact uniformContinuous_solve t _

/-! ### Null families -/

private theorem tendsto_zero_iff {A : Type} {l : Filter A} {x : A → ℝ} :
    Tendsto x l (𝓝 0) ↔ ∀ ε > 0, {a | |x a| ≤ ε} ∈ l := by
  refine Metric.tendsto_nhds.trans ⟨fun h ε hε ↦ ?_, fun h ε hε ↦ ?_⟩
  · filter_upwards [h ε hε] with a ha
    rw [dist_zero_right] at ha
    exact ha.le
  · filter_upwards [h (ε / 2) (by positivity)] with a ha
    have ha : |x a| ≤ ε / 2 := ha
    rw [dist_zero_right, Real.norm_eq_abs]
    linarith

private theorem norm_level_le {x : Idx → ℝ} {t m : ℕ} {ε : ℝ} (hε : 0 ≤ ε)
    (h : ∀ (h : m < t + 1) i, |x ⟨t, ⟨m, h⟩, i⟩| ≤ ε) : ‖level x t m‖ ≤ ε := by
  refine (pi_norm_le_iff_of_nonneg hε).2 fun i ↦ ?_
  by_cases hm : m < t + 1
  · rw [level_apply _ hm]
    exact h hm i
  · rw [level, dite_eq_right hm, norm_zero]
    exact hε

private theorem abs_le_norm_level (x : Idx → ℝ) {t m : ℕ} (h : m < t + 1) (i : Fin (2 ^ t)) :
    |x ⟨t, ⟨m, h⟩, i⟩| ≤ ‖level x t m‖ := by
  rw [← level_apply x h, ← Real.norm_eq_abs]
  exact norm_le_pi_norm (level x t m) i

private theorem monotone_two_pow : Monotone fun j ↦ 2 ^ j := fun _ _ h ↦
  Nat.pow_le_pow_right (by norm_num) h

/-- The homeomorphism maps the null families of the sparse filter onto those of the fan filter. -/
theorem tendsto_fanEquiv {x : Idx → ℝ} :
    Tendsto (fanEquiv x) fan (𝓝 0) ↔ Tendsto x sparse (𝓝 0) := by
  rw [tendsto_zero_iff, tendsto_zero_iff]
  refine ⟨fun h ε hε ↦ mem_sparse.2 fun M ↦ ?_,
    fun h ε hε ↦ mem_fan.2 fun m ↦ ?_⟩
  · set δ : ℝ := ε / (2 * 4 ^ M) with hδ
    have hδ0 : 0 < δ := by positivity
    have h1 : ∀ᶠ t in atTop, ∀ m ∈ Finset.range M, ∀ (h : m < t + 1) i,
        |toFan x ⟨t, ⟨m, h⟩, i⟩| ≤ δ :=
      (eventually_all_finset _).2 fun m _ ↦ mem_fan.1 (h δ hδ0) m
    filter_upwards [h1, eventually_ge_atTop M] with t ht hMt
    obtain ⟨z, hz, hvz⟩ := exists_sparse_near (d := fun j ↦ 2 ^ j) (v := psum x t)
      monotone_two_pow hMt (ε := δ) fun m hm ↦ by
        rw [← level_toFan x (by omega)]
        exact norm_level_le hδ0.le (ht m (Finset.mem_range.2 hm))
    have hδε : 4 ^ M * δ = ε / 2 := by
      rw [hδ]
      field_simp
    rw [hδε] at hvz
    refine ⟨?_, fun m hm h0 hmt i ↦ ?_⟩
    · rcases Nat.eq_zero_or_pos M with rfl | hM
      · refine encard_le_card.trans ?_
        simp
      · refine (encard_le_encard fun i hi ↦ ?_).trans
          (encard_lt_abs_le hz ((hvz 0 hM).trans (half_le_self hε.le)))
        exact not_le.1 hi
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero h0
      refine (abs_le_norm_level x hmt i).trans ?_
      have h2 : level x t (m + 1) = psum x t (m + 1) - psum x t m := by
        rw [psum, add_sub_cancel_left]
      rw [Nat.succ_eq_add_one, h2]
      have h3 := norm_sub_le_norm_sub_add_norm_sub (psum x t (m + 1)) z (psum x t m)
      rw [norm_sub_rev z] at h3
      linarith [hvz (m + 1) hm, hvz m (by omega)]
  · set δ : ℝ := ε / (4 * ((m + 1 : ℕ) + 1)) with hδ
    have hδ0 : 0 < δ := by positivity
    filter_upwards [mem_sparse.1 (h δ hδ0) (m + 2), eventually_ge_atTop (m + 2)] with t ht hMt hmt i
    obtain ⟨z, hz, h0z⟩ := exists_sparse hδ0.le (v := level x t 0) (d := 2 ^ (t - (m + 1))) (by
      refine (encard_le_encard fun i hi ↦ ?_).trans (ht.1.trans ?_)
      · have hi : δ < |level x t 0 i| := hi
        rw [level_apply x (Nat.succ_pos t)] at hi
        exact not_le.2 hi
      · exact_mod_cast monotone_two_pow (by omega))
    have h1 := norm_sub_shrink_le (d := fun j ↦ 2 ^ j) (v := psum x t) monotone_two_pow
      (show m + 1 ≤ t by omega) hz h0z (fun k hk ↦ by
        rw [psum, add_sub_cancel_left]
        exact norm_level_le hδ0.le (ht.2 (k + 1) (by omega) (by omega))) (Nat.lt_succ_self m)
    have h2 : 4 * (((m + 1 : ℕ) : ℝ) + 1) * δ = ε := by
      rw [hδ]
      field_simp
    rw [h2, ← level_toFan x (by omega)] at h1
    exact (abs_le_norm_level (toFan x) hmt i).trans h1

end TopologyByExample.OpenProblems.Resolved.SparseBlocks

end
