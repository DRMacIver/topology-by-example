/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormAmalgam
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Data.Finsupp.Encodable

/-!
# A generic norm on the free abelian group with countable basis

The norms on the free abelian group `F` with the basis `ℕ` are a Polish space. By the theorem of
Baire there is a norm `ν` with the following property. If `u 0, …, u (n - 1)` are elements such that
`ν` on their combinations is close to a norm `ρ` on `F`, then there are elements `w 0, …, w n` such
that `ν` on their combinations is as close to `ρ` as we wish and `w i` is near to `u i` for `i < n`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClassNorm

/-- The norm on the combinations of `u i` with `i < n` is close to `ρ`. -/
def Near {A : Type*} [AddCommGroup A] (n : ℕ) (ε : ℝ) (ν : A → C(ℕ∞, ℝ)) (u : ℕ → A)
    (ρ : F → C(ℕ∞, ℝ)) : Prop :=
  ∀ b, Below n b → ‖ν (lin u b) - ρ b‖ ≤ ε * size b

theorem norm_sub_le_one {A B : Type*} [AddCommGroup A] [AddCommGroup B] {ν : A → C(ℕ∞, ℝ)}
    {ρ : B → C(ℕ∞, ℝ)} (hν : IsNorm ν) (hρ : IsNorm ρ) (x : A) (y : B) : ‖ν x - ρ y‖ ≤ 1 := by
  refine (ContinuousMap.norm_le _ zero_le_one).2 fun t ↦ ?_
  rw [ContinuousMap.sub_apply, Real.norm_eq_abs, abs_le]
  constructor <;> linarith [hν.nonneg x t, hν.le_one x t, hρ.nonneg y t, hρ.le_one y t]

/-- It suffices to consider finitely many combinations. -/
theorem exists_finite_near (n : ℕ) {ε : ℝ} (hε : 0 < ε) : ∃ S : Finset F,
    ∀ {A : Type*} [AddCommGroup A] {ν : A → C(ℕ∞, ℝ)} {ρ : F → C(ℕ∞, ℝ)} {u : ℕ → A}, IsNorm ν →
      IsNorm ρ → (∀ b ∈ S, ‖ν (lin u b) - ρ b‖ ≤ ε) → Near n ε ν u ρ := by
  obtain ⟨M, hM⟩ := exists_nat_gt ε⁻¹
  refine ⟨(finite_size n M).toFinset, fun {A _ ν ρ u} hν hρ h b hb ↦ ?_⟩
  by_cases hbM : size b ≤ M
  · by_cases hb0 : b = 0
    · subst hb0
      simp [hν.zero, hρ.zero, size_zero]
    · refine (h b (by simp [hb, hbM])).trans ?_
      have h1 : (1 : ℝ) ≤ size b := by exact_mod_cast one_le_size hb0
      exact le_mul_of_one_le_right hε.le h1
  · refine (norm_sub_le_one hν hρ _ _).trans ?_
    have h1 : ε⁻¹ < size b := hM.trans (by exact_mod_cast not_le.1 hbM)
    rw [inv_lt_iff_one_lt_mul₀ hε, mul_comm] at h1
    exact h1.le

/-- The space of norms on the free abelian group. -/
abbrev Norms : Type := {ν : F → C(ℕ∞, ℝ) // IsNorm ν}

theorem isClosed_norms : IsClosed {ν : F → C(ℕ∞, ℝ) | IsNorm ν} := by
  have hc (x : F) (t : ℕ∞) : Continuous fun ν : F → C(ℕ∞, ℝ) ↦ ν x t :=
    (continuous_eval_const (F := C(ℕ∞, ℝ)) t).comp (continuous_apply x)
  have h : {ν : F → C(ℕ∞, ℝ) | IsNorm ν} =
      (⋂ (x) (t), {ν | 0 ≤ ν x t}) ∩ (⋂ (x) (t), {ν | ν x t ≤ 1}) ∩ {ν | ν 0 = 0} ∩
      (⋂ (x) (y) (t), {ν | ν (x + y) t ≤ ν x t + ν y t}) ∩
      (⋂ (x) (k : ℕ), {ν | ν (-x) k ≤ 2 ^ k * ν x k}) ∩ (⋂ (x) (t), {ν | ν x t ≤ ν x ⊤}) := by
    ext ν
    simp only [mem_inter_iff, mem_iInter, mem_ofPred_eq]
    exact ⟨fun h ↦ ⟨⟨⟨⟨⟨h.nonneg, h.le_one⟩, h.zero⟩, h.add⟩, h.neg⟩,
      h.le_top⟩,
      fun ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ ↦ ⟨h1, h2, h3, h4, h5, h6⟩⟩
  rw [h]
  refine ((((?_ : IsClosed _).inter ?_).inter ?_).inter ?_).inter ?_ |>.inter ?_
  · exact isClosed_iInter fun x ↦ isClosed_iInter fun t ↦ isClosed_le continuous_const (hc x t)
  · exact isClosed_iInter fun x ↦ isClosed_iInter fun t ↦ isClosed_le (hc x t) continuous_const
  · exact isClosed_eq (continuous_apply _) continuous_const
  · exact isClosed_iInter fun x ↦ isClosed_iInter fun y ↦ isClosed_iInter fun t ↦
      isClosed_le (hc _ t) ((hc x t).add (hc y t))
  · exact isClosed_iInter fun x ↦ isClosed_iInter fun k ↦
      isClosed_le (hc _ _) (continuous_const.mul (hc x _))
  · exact isClosed_iInter fun x ↦ isClosed_iInter fun t ↦ isClosed_le (hc x t) (hc x _)

instance : PolishSpace Norms :=
  have : PolishSpace (F → C(ℕ∞, ℝ)) :=
    { toSecondCountableTopology := inferInstance
      toIsCompletelyMetrizableSpace := inferInstance }
  isClosed_norms.polishSpace

instance : BaireSpace Norms :=
  letI := upgradeIsCompletelyMetrizable Norms
  inferInstance

instance : Nonempty Norms := ⟨⟨fun _ ↦ 0, by constructor <;> simp⟩⟩

/-- Every norm is changed outside of finitely many places such that a given norm occurs. -/
theorem exists_extension {ν ρ : F → C(ℕ∞, ℝ)} (hν : IsNorm ν) (hρ : IsNorm ρ) {n : ℕ} {u : ℕ → F}
    {ε : ℝ} (hε : 0 < ε) (h : Near n ε ν u ρ) (T : Finset F) :
    ∃ ν' : F → C(ℕ∞, ℝ), IsNorm ν' ∧ (∀ b ∈ T, ν' b = ν b) ∧ ∃ w : ℕ → F,
      (∀ b, ν' (lin w b) = ρ b) ∧ ∀ i < n, len ν' (w i - u i) ≤ ε := by
  classical
  obtain ⟨J, hJ, hJν, hJρ, hJu⟩ := exists_amalgam hν hρ hε h
  obtain ⟨m, hm⟩ := exists_below (T ∪ (Finset.range n).image u)
  let φ : F →+ F × F := lin fun i ↦ if i < m then (gen i, 0) else (0, gen (i - m))
  have hφ (b : F) (hb : Below m b) : φ b = (b, 0) := by
    have h1 : φ b = lin (fun i ↦ (gen i, (0 : F))) b :=
      lin_congr (fun i hi ↦ by simp only [ite_eq_left hi]) hb
    rw [h1]
    exact (lin_eq (AddMonoidHom.inl F F) b).symm
  have hφg (i : ℕ) : φ (gen (m + i)) = (0, gen i) := by
    rw [lin_gen, ite_eq_right (by omega), Nat.add_sub_cancel_left]
  refine ⟨J ∘ φ, hJ.comp φ, fun b hb ↦ ?_, fun i ↦ gen (m + i), fun b ↦ ?_, fun i hi ↦ ?_⟩
  · rw [Function.comp_apply, hφ b (hm b (Finset.mem_union_left _ hb)), hJν]
  · have h1 : φ (lin (fun i ↦ gen (m + i)) b) = (0, b) := by
      rw [map_lin]
      exact (lin_congr (n := b.support.sup id + 1) (fun i _ ↦ hφg i) fun i hi ↦ by
        by_contra hc
        have := Finset.le_sup (f := id) (Finsupp.mem_support_iff.2 hc)
        simp only [id] at this
        omega).trans (lin_eq (AddMonoidHom.inr F F) b).symm
    rw [Function.comp_apply, h1, hJρ]
  · have h1 : φ (gen (m + i) - u i) = -(u i, -gen i) := by
      rw [map_sub, hφg, hφ _ (hm _ (Finset.mem_union_right _
        (Finset.mem_image_of_mem _ (Finset.mem_range.2 hi))))]
      ext <;> simp
    have h2 : len (J ∘ φ) (gen (m + i) - u i) = len J (φ (gen (m + i) - u i)) := by
      rw [len, len, Function.comp_apply, Function.comp_apply, map_neg]
    rw [h2, h1, IsNorm.len_neg]
    exact hJu i hi

/-- The dense open sets of the category argument. -/
def good (n : ℕ) (ε ε' δ : ℝ) (S : Finset F) (u : ℕ → F) (ρ : F → C(ℕ∞, ℝ)) : Set Norms :=
  {ν | Near n ε ν.val u ρ → ∃ w : ℕ → F, (∀ b ∈ S, ‖ν.val (lin w b) - ρ b‖ < δ) ∧
    ∀ i < n, len ν.val (w i - u i) < ε'}

theorem continuous_eval (x : F) : Continuous fun ν : Norms ↦ ν.val x :=
  (continuous_apply x).comp continuous_subtypeVal

theorem continuous_len (x : F) : Continuous fun ν : Norms ↦ len ν.val x :=
  ((continuous_eval_const (F := C(ℕ∞, ℝ)) _).comp (continuous_eval x)).max
    ((continuous_eval_const (F := C(ℕ∞, ℝ)) _).comp (continuous_eval (-x)))

theorem isOpen_good (n : ℕ) (ε ε' δ : ℝ) (S : Finset F) (u : ℕ → F) (ρ : F → C(ℕ∞, ℝ)) :
    IsOpen (good n ε ε' δ S u ρ) := by
  have h1 : good n ε ε' δ S u ρ = {ν | Near n ε ν.val u ρ}ᶜ ∪ ⋃ w : ℕ → F,
      (⋂ b ∈ S, {ν | ‖ν.val (lin w b) - ρ b‖ < δ}) ∩
        ⋂ i ∈ Finset.range n, {ν | len ν.val (w i - u i) < ε'} := by
    ext ν
    simp only [good, mem_union, mem_compl_iff, mem_iUnion, mem_inter_iff, mem_iInter, mem_ofPred_eq,
      Finset.mem_range, imp_iff_not_or]
  rw [h1]
  refine IsOpen.union ?_ (isOpen_iUnion fun w ↦ IsOpen.inter ?_ ?_)
  · rw [isOpen_compl_iff]
    simp only [Near, ofPred_forall]
    exact isClosed_iInter fun b ↦ isClosed_iInter fun _ ↦
      isClosed_le ((continuous_eval _).sub continuous_const).norm continuous_const
  · exact isOpen_biInter_finset fun b _ ↦
      isOpen_lt ((continuous_eval _).sub continuous_const).norm continuous_const
  · exact isOpen_biInter_finset fun i _ ↦ isOpen_lt (continuous_len _) continuous_const

theorem dense_good (n : ℕ) {ε ε' δ : ℝ} (hε : 0 < ε) (hε' : ε < ε') (hδ : 0 < δ) (S : Finset F)
    (u : ℕ → F) {ρ : F → C(ℕ∞, ℝ)} (hρ : IsNorm ρ) : Dense (good n ε ε' δ S u ρ) := by
  refine dense_iff_inter_open.2 fun U hU ⟨ν, hνU⟩ ↦ ?_
  by_cases h : Near n ε ν.val u ρ
  · obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨T, W, hW, hWV⟩ := isOpen_pi_iff.1 hV ν.val hνU
    obtain ⟨ν', hν', hT, w, hw, hwu⟩ := exists_extension ν.property hρ hε h T
    refine ⟨⟨ν', hν'⟩, hWV fun b hb ↦ ?_, fun _ ↦ ⟨w, fun b _ ↦ ?_, fun i hi ↦
      (hwu i hi).trans_lt hε'⟩⟩
    · change ν' b ∈ W b
      rw [hT b hb]
      exact (hW b hb).2
    · change ‖ν' (lin w b) - ρ b‖ < δ
      rw [hw, sub_self, norm_zero]
      exact hδ
  · exact ⟨ν, hνU, fun h' ↦ (h h').elim⟩

/-- The generic norm. -/
theorem exists_generic : ∃ ν : F → C(ℕ∞, ℝ), IsNorm ν ∧ ∀ ρ, IsNorm ρ → ∀ (n p : ℕ) (u : ℕ → F),
    Near n ((1 / 2) ^ p) ν u ρ → ∀ δ > 0, ∃ w : ℕ → F, Near (n + 1) δ ν w ρ ∧
      ∀ i < n, len ν (w i - u i) < 3 * (1 / 2) ^ p := by
  have hpow (p : ℕ) : (0 : ℝ) < (1 / 2) ^ p := by positivity
  choose S hS using fun q n : ℕ ↦ exists_finite_near.{0} n (hpow q)
  let ρ : ℕ → Norms := denseSeq Norms
  have hd : Dense (⋂ x : (ℕ × ℕ) × (ℕ × ℕ) × (ℕ →₀ F),
      good x.1.1 (2 * (1 / 2) ^ x.1.2) (3 * (1 / 2) ^ x.1.2) ((1 / 2) ^ x.2.1.1)
        (S x.2.1.1 (x.1.1 + 1)) x.2.2 (ρ x.2.1.2).val) := by
    refine dense_iInter_of_isOpen (fun x ↦ isOpen_good ..) fun x ↦ ?_
    have := hpow x.1.2
    exact dense_good _ (by linarith) (by linarith) (hpow _) _ _ (ρ x.2.1.2).property
  obtain ⟨ν, hν⟩ := hd.nonempty
  refine ⟨ν.val, ν.property, fun σ hσ n p u hu δ hδ ↦ ?_⟩
  obtain ⟨q, hq⟩ := exists_pow_lt_of_lt_one (half_pos hδ) (one_half_lt_one (α := ℝ))
  have hopen : IsOpen {τ : Norms | (∀ b ∈ S p n, ‖τ.val b - σ b‖ < (1 / 2) ^ p) ∧
      ∀ b ∈ S q (n + 1), ‖τ.val b - σ b‖ < (1 / 2) ^ q} := by
    have h1 (T : Finset F) (r : ℝ) : IsOpen {τ : Norms | ∀ b ∈ T, ‖τ.val b - σ b‖ < r} := by
      simp only [ofPred_forall]
      exact isOpen_biInter_finset fun b _ ↦
        isOpen_lt ((continuous_eval _).sub continuous_const).norm continuous_const
    exact (h1 _ _).inter (h1 _ _)
  obtain ⟨j, hj1, hj2⟩ := (denseRange_denseSeq Norms).exists_mem_open hopen
    ⟨⟨σ, hσ⟩, fun b _ ↦ by simp, fun b _ ↦ by simp⟩
  have hid (b : F) : lin gen b = b := (lin_eq (AddMonoidHom.id F) b).symm
  have hn1 : Near n ((1 / 2) ^ p) (ρ j).val gen σ := hS p n (ρ j).property hσ fun b hb ↦ by
    rw [hid]
    exact (hj1 b hb).le
  have hn2 : Near (n + 1) ((1 / 2) ^ q) (ρ j).val gen σ :=
    hS q (n + 1) (ρ j).property hσ fun b hb ↦ by
    rw [hid]
    exact (hj2 b hb).le
  let u' : ℕ →₀ F := Finsupp.onFinset (Finset.range n) (fun i ↦ if i < n then u i else 0) fun i ↦ by
    simp +contextual
  have hu' (i : ℕ) (hi : i < n) : u' i = u i := by simp [u', hi]
  have hh : Near n (2 * (1 / 2) ^ p) ν.val u' (ρ j).val := fun b hb ↦ by
    have h1 := hu b hb
    have h2 := hn1 b hb
    rw [hid] at h2
    rw [lin_congr hu' hb]
    have h3 := norm_sub_le_norm_sub_add_norm_sub (ν.val (lin u b)) (σ b) ((ρ j).val b)
    rw [norm_sub_rev (σ b)] at h3
    linarith
  obtain ⟨w, hw1, hw2⟩ := mem_iInter.1 hν ((n, p), (q, j), u') hh
  have hw3 : Near (n + 1) ((1 / 2) ^ q) ν.val w (ρ j).val :=
    hS q (n + 1) ν.property (ρ j).property fun b hb ↦ (hw1 b hb).le
  refine ⟨w, fun b hb ↦ ?_, fun i hi ↦ hu' i hi ▸ hw2 i hi⟩
  have h1 := hw3 b hb
  have h2 := hn2 b hb
  rw [hid] at h2
  have h3 := norm_sub_le_norm_sub_add_norm_sub (ν.val (lin w b)) ((ρ j).val b) (σ b)
  have h4 : (1 / 2 : ℝ) ^ q * size b ≤ δ / 2 * size b :=
    mul_le_mul_of_nonneg_right hq.le (Nat.cast_nonneg _)
  linarith

end TopologyByExample.OpenProblems.Resolved.ClassNorm
