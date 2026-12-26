/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.JoinCoord
import Mathlib.Tactic

/-!
# Associativity of joins

For nonempty compact spaces, the join `N * (M * P)` is a retract of the join `(N * M) * P`. The maps
between the two joins are given by the change of the weights of the three coordinates. So the first
join is an absolute extensor for each space for which the second join is an absolute extensor.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.JoinAssoc

open QagtPartQ1 JoinCoord

/-- The projection of the real line to the unit interval. -/
noncomputable def pr (r : ℝ) : I := projIcc 0 1 zero_le_one r

theorem continuous_pr : Continuous pr :=
  continuous_projIcc (h := zero_le_one)

theorem coe_pr {r : ℝ} (h0 : 0 ≤ r) (h1 : r ≤ 1) : (pr r : ℝ) = r := by
  rw [pr, projIcc_of_mem _ ⟨h0, h1⟩]

theorem pr_zero : pr 0 = 0 := projIcc_left _
theorem pr_one : pr 1 = 1 := projIcc_right _
theorem pr_coe (t : I) : pr t = t := projIcc_val _ _

theorem ne_one {t : I} (h : t ≠ 1) : (t : ℝ) ≠ 1 := fun h' ↦ h (Subtype.ext h')
theorem ne_zero {t : I} (h : t ≠ 0) : (t : ℝ) ≠ 0 := fun h' ↦ h (Subtype.ext h')

/-- The product of a bounded function and a function which tends to zero. -/
theorem continuousAt_mul {Z : Type} [TopologicalSpace Z] {s t : Z → ℝ} {z : Z}
    (ht : ContinuousAt t z) (hs : ∀ w, |s w| ≤ 1) (h : t z ≠ 0 → ContinuousAt s z) :
    ContinuousAt (fun w ↦ s w * t w) z := by
  by_cases h0 : t z = 0
  · have h1 : Filter.Tendsto (fun w ↦ |t w|) (𝓝 z) (𝓝 0) := by
      have := ht.abs
      rwa [ContinuousAt, h0, abs_zero] at this
    rw [ContinuousAt, h0, mul_zero]
    refine squeeze_zero_norm (fun w ↦ ?_) h1
    rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs]
    exact mul_le_of_le_one_left (abs_nonneg _) (hs w)
  · exact (h h0).mul ht

theorem abs_coe_le (t : I) : |(t : ℝ)| ≤ 1 := by
  rw [abs_of_nonneg t.property.1]
  exact t.property.2

theorem abs_symm_le (t : I) : |1 - (t : ℝ)| ≤ 1 := by
  rw [abs_of_nonneg (sub_nonneg.2 t.property.2)]
  linarith [t.property.1]

variable {N M P : Type} [TopologicalSpace N] [TopologicalSpace M] [TopologicalSpace P]
  (n₀ : N) (m₀ : M) (p₀ : P)

/-- The weight of the last two coordinates. -/
def wt (s t : ℝ) : ℝ := 1 - (1 - s) * (1 - t)

/-- The change of brackets to the right. -/
noncomputable def toRight (z : TopJoin (TopJoin N M) P) : TopJoin N (TopJoin M P) :=
  let x := left (mk n₀ m₀ 0) z
  mk (left n₀ x) (mk (right m₀ x) (right p₀ z) (pr (par z / wt (par x) (par z))))
    (pr (wt (par x) (par z)))

/-- The change of brackets to the left. -/
noncomputable def toLeft (w : TopJoin N (TopJoin M P)) : TopJoin (TopJoin N M) P :=
  let y := right (mk m₀ p₀ 0) w
  mk (mk (left n₀ w) (left m₀ y) (pr (((1 - par y) * par w : ℝ) / (1 - par y * par w))))
    (right p₀ y) (pr (par y * par w))

theorem wt_mem (s t : I) : 0 ≤ wt s t ∧ wt s t ≤ 1 := by
  have h1 := mul_nonneg (sub_nonneg.2 s.property.2) (sub_nonneg.2 t.property.2)
  have h2 := (mul_le_of_le_one_left (sub_nonneg.2 t.property.2)
    (sub_le_self (1 : ℝ) s.property.1)).trans (sub_le_self (1 : ℝ) t.property.1)
  constructor <;> unfold wt <;> linarith

theorem le_wt (s t : I) : (t : ℝ) ≤ wt s t := by
  have h1 := mul_nonneg s.property.1 (sub_nonneg.2 t.property.2)
  unfold wt
  linarith

omit [TopologicalSpace N] [TopologicalSpace M] [TopologicalSpace P] in
theorem toRight_mk (n : N) (m : M) (p : P) (s t : I) :
    toRight n₀ m₀ p₀ (mk (mk n m s) p t) = mk n (mk m p (pr (t / wt s t))) (pr (wt s t)) := by
  unfold toRight
  by_cases h1 : t = 1
  · subst h1
    have h2 : ∀ s : ℝ, wt s 1 = 1 := fun s ↦ by simp [wt]
    simp only [par_mk, right_mk p₀ _ p one_ne_zero, Icc.coe_one, h2, pr_one, div_one]
    rw [mk_one _ n, mk_one _ m]
  rw [left_mk _ _ _ h1]
  simp only [par_mk]
  by_cases h2 : s = 1
  · subst h2
    have h3 : wt ((1 : I) : ℝ) t = 1 := by simp [wt]
    rw [right_mk m₀ _ m one_ne_zero, h3, pr_one, mk_one _ n, div_one, pr_coe]
    by_cases h4 : t = 0
    · subst h4
      rw [mk_zero m _ p]
    · rw [right_mk p₀ _ p h4]
  rw [left_mk n₀ n m h2]
  by_cases h3 : t = 0
  · subst h3
    by_cases h4 : s = 0
    · subst h4
      have h5 : wt ((0 : I) : ℝ) ((0 : I) : ℝ) = 0 := by simp [wt]
      rw [h5, pr_zero]
      exact mk_zero _ _ _
    · rw [right_mk m₀ _ m h4, Icc.coe_zero, zero_div, pr_zero, mk_zero m _ p]
  · rw [right_mk p₀ _ p h3]
    by_cases h4 : s = 0
    · subst h4
      have h5 : wt ((0 : I) : ℝ) t = t := by simp [wt]
      rw [h5, div_self (ne_zero h3), pr_one, mk_one _ m]
    · rw [right_mk m₀ _ m h4]

omit [TopologicalSpace N] [TopologicalSpace M] [TopologicalSpace P] in
theorem toLeft_mk (n : N) (m : M) (p : P) (s t : I) :
    toLeft n₀ m₀ p₀ (mk n (mk m p s) t) =
      mk (mk n m (pr (((1 - s) * t : ℝ) / (1 - s * t)))) p (pr (s * t)) := by
  unfold toLeft
  by_cases h0 : t = 0
  · subst h0
    simp only [par_mk, left_mk n₀ n _ zero_ne_one, Icc.coe_zero, mul_zero, zero_div, pr_zero]
    rw [mk_zero _ _ p, mk_zero n _ m]
  rw [right_mk _ _ _ h0]
  simp only [par_mk]
  by_cases h1 : s = 0
  · subst h1
    rw [left_mk m₀ m _ zero_ne_one, Icc.coe_zero, zero_mul, pr_zero, mk_zero _ _ p, sub_zero,
      one_mul, div_one, pr_coe]
    by_cases h2 : t = 1
    · subst h2
      rw [mk_one _ n]
    · rw [left_mk n₀ n _ h2]
  rw [right_mk p₀ _ p h1]
  by_cases h2 : t = 1
  · subst h2
    by_cases h3 : s = 1
    · subst h3
      rw [Icc.coe_one, mul_one, mul_one, pr_one]
      exact mk_one _ _ _
    · rw [left_mk m₀ m _ h3, Icc.coe_one, mul_one, mul_one,
        div_self (sub_ne_zero.2 (ne_one h3).symm), pr_one, mk_one _ n]
  · rw [left_mk n₀ n _ h2]
    by_cases h3 : s = 1
    · subst h3
      rw [Icc.coe_one, sub_self, zero_mul, zero_div, pr_zero, mk_zero n _ m]
    · rw [left_mk m₀ m _ h3]

omit [TopologicalSpace N] [TopologicalSpace M] [TopologicalSpace P] in
theorem toRight_toLeft (w : TopJoin N (TopJoin M P)) :
    toRight n₀ m₀ p₀ (toLeft n₀ m₀ p₀ w) = w := by
  obtain ⟨n, y, t, rfl⟩ := exists_mk w
  obtain ⟨m, p, s, rfl⟩ := exists_mk y
  have hst0 : 0 ≤ (s * t : ℝ) := mul_nonneg s.property.1 t.property.1
  have hst1 : (s * t : ℝ) ≤ t := mul_le_of_le_one_left t.property.1 s.property.2
  have hst2 : (s * t : ℝ) ≤ s := mul_le_of_le_one_right s.property.1 t.property.2
  have ht := t.property.2
  have h1 : (pr (s * t) : ℝ) = s * t := coe_pr hst0 (hst1.trans ht)
  have h2 : wt (pr (((1 - s) * t : ℝ) / (1 - s * t))) (pr (s * t)) = t := by
    rw [h1, wt]
    rcases (hst1.trans ht).eq_or_lt with h3 | h3
    · rw [h3, sub_self, mul_zero, sub_zero]
      linarith
    · have h4 : 0 < 1 - (s * t : ℝ) := by linarith
      rw [coe_pr (div_nonneg (mul_nonneg (sub_nonneg.2 s.property.2) t.property.1) h4.le)
        ((div_le_one h4).2 (by linarith)), sub_mul, div_mul_cancel₀ _ h4.ne']
      ring
  rw [toLeft_mk, toRight_mk, h2, h1, pr_coe]
  by_cases h3 : t = 0
  · subst h3
    exact mk_zero _ _ _
  · rw [mul_div_cancel_right₀ _ (ne_zero h3), pr_coe]

variable [CompactSpace N] [CompactSpace M] [CompactSpace P]

theorem continuous_toRight : Continuous (toRight n₀ m₀ p₀) := by
  have hx : ∀ z : TopJoin (TopJoin N M) P, par z ≠ 1 → ContinuousAt (left (mk n₀ m₀ 0)) z :=
    fun z hz ↦ (continuousOn_left _).continuousAt
      ((isOpen_ne.preimage continuous_par).mem_nhds hz)
  have hs : ∀ z : TopJoin (TopJoin N M) P, par z ≠ 1 →
      ContinuousAt (fun z ↦ (par (left (mk n₀ m₀ 0 : TopJoin N M) z) : ℝ)) z := fun z hz ↦
    (continuous_subtypeVal.comp continuous_par).continuousAt.comp (hx z hz)
  have ht : Continuous fun z : TopJoin (TopJoin N M) P ↦ (par z : ℝ) :=
    continuous_subtypeVal.comp continuous_par
  have hw : Continuous fun z : TopJoin (TopJoin N M) P ↦
      wt (par (left (mk n₀ m₀ 0 : TopJoin N M) z)) (par z) := by
    refine continuous_iff_continuousAt.2 fun z ↦ continuousAt_const.sub ?_
    refine continuousAt_mul (continuous_const.sub ht).continuousAt (fun _ ↦ abs_symm_le _)
      fun h ↦ continuousAt_const.sub (hs z fun h1 ↦ h ?_)
    rw [h1]
    simp
  rw [← continuousOn_univ]
  refine continuousOn_mk (continuous_pr.comp hw).continuousOn (fun z _ h ↦ ?_) fun z _ h ↦ ?_
  · have h1 : par z ≠ 1 := fun h1 ↦ h (by rw [h1]; simp [wt, pr_one])
    have h2 : par (left (mk n₀ m₀ 0 : TopJoin N M) z) ≠ 1 := fun h2 ↦
      h (by rw [h2]; simp [wt, pr_one])
    exact (((continuousOn_left n₀).continuousAt ((isOpen_ne.preimage continuous_par).mem_nhds
      h2)).comp (hx z h1)).continuousWithinAt
  · let S : Set (TopJoin (TopJoin N M) P) :=
      {z | wt (par (left (mk n₀ m₀ 0 : TopJoin N M) z)) (par z) ≠ 0}
    have hS : IsOpen S := isOpen_ne.preimage hw
    have hzS : z ∈ S := fun h1 ↦ h (by rw [h1, pr_zero])
    refine ContinuousAt.continuousWithinAt (ContinuousOn.continuousAt (s := S) ?_
      (hS.mem_nhds hzS))
    refine continuousOn_mk (continuous_pr.comp_continuousOn
      (ht.continuousOn.div hw.continuousOn fun w hw ↦ hw)) (fun w hwS h ↦ ?_) fun w _ h ↦ ?_
    · have h1 : par w ≠ 1 := fun h1 ↦ h (by rw [h1]; simp [wt, pr_one])
      have h2 : par (left (mk n₀ m₀ 0 : TopJoin N M) w) ≠ 0 := fun h2 ↦ h (by
        have h3 : wt (par (left (mk n₀ m₀ 0 : TopJoin N M) w)) (par w) = par w := by
          rw [h2]
          simp [wt]
        have h4 : (par w : ℝ) ≠ 0 := fun h4 ↦ hwS (h3.trans h4)
        rw [h3, div_self h4, pr_one])
      exact (((continuousOn_right m₀).continuousAt ((isOpen_ne.preimage continuous_par).mem_nhds
        h2)).comp (hx w h1)).continuousWithinAt
    · have h1 : par w ≠ 0 := fun h1 ↦ h (by rw [h1]; simp [pr_zero])
      exact ((continuousOn_right p₀).continuousAt
        ((isOpen_ne.preimage continuous_par).mem_nhds h1)).continuousWithinAt

theorem continuous_toLeft : Continuous (toLeft n₀ m₀ p₀) := by
  have hy : ∀ z : TopJoin N (TopJoin M P), par z ≠ 0 → ContinuousAt (right (mk m₀ p₀ 0)) z :=
    fun z hz ↦ (continuousOn_right _).continuousAt
      ((isOpen_ne.preimage continuous_par).mem_nhds hz)
  have hs : ∀ z : TopJoin N (TopJoin M P), par z ≠ 0 →
      ContinuousAt (fun z ↦ (par (right (mk m₀ p₀ 0 : TopJoin M P) z) : ℝ)) z := fun z hz ↦
    (continuous_subtypeVal.comp continuous_par).continuousAt.comp (hy z hz)
  have ht : Continuous fun z : TopJoin N (TopJoin M P) ↦ (par z : ℝ) :=
    continuous_subtypeVal.comp continuous_par
  have hw : Continuous fun z : TopJoin N (TopJoin M P) ↦
      (par (right (mk m₀ p₀ 0 : TopJoin M P) z) * par z : ℝ) :=
    continuous_iff_continuousAt.2 fun z ↦ continuousAt_mul ht.continuousAt (fun _ ↦ abs_coe_le _)
      fun h ↦ hs z fun h1 ↦ h (by rw [h1]; rfl)
  have hw' : Continuous fun z : TopJoin N (TopJoin M P) ↦
      ((1 - par (right (mk m₀ p₀ 0 : TopJoin M P) z)) * par z : ℝ) :=
    continuous_iff_continuousAt.2 fun z ↦ continuousAt_mul ht.continuousAt (fun _ ↦ abs_symm_le _)
      fun h ↦ continuousAt_const.sub (hs z fun h1 ↦ h (by rw [h1]; rfl))
  rw [← continuousOn_univ]
  refine continuousOn_mk (continuous_pr.comp hw).continuousOn (fun z _ h ↦ ?_) fun z _ h ↦ ?_
  · let S : Set (TopJoin N (TopJoin M P)) :=
      {z | (par (right (mk m₀ p₀ 0 : TopJoin M P) z) * par z : ℝ) ≠ 1}
    have hS : IsOpen S := isOpen_ne.preimage hw
    have hzS : z ∈ S := fun h1 ↦ h (by rw [h1, pr_one])
    refine ContinuousAt.continuousWithinAt (ContinuousOn.continuousAt (s := S) ?_
      (hS.mem_nhds hzS))
    refine continuousOn_mk (continuous_pr.comp_continuousOn (hw'.continuousOn.div
      (continuous_const.sub hw).continuousOn fun w hw ↦ sub_ne_zero.2 (Ne.symm hw)))
      (fun w hwS h ↦ ?_) fun w _ h ↦ ?_
    · have h1 : par w ≠ 1 := fun h1 ↦ h (by
        have h2 : (par (right (mk m₀ p₀ 0 : TopJoin M P) w) * par w : ℝ) ≠ 1 := hwS
        rw [h1, Icc.coe_one, mul_one] at h2
        rw [h1, Icc.coe_one, mul_one, mul_one, div_self (sub_ne_zero.2 h2.symm), pr_one])
      exact ((continuousOn_left n₀).continuousAt
        ((isOpen_ne.preimage continuous_par).mem_nhds h1)).continuousWithinAt
    · have h1 : par w ≠ 0 := fun h1 ↦ h (by rw [h1]; simp [pr_zero])
      have h2 : par (right (mk m₀ p₀ 0 : TopJoin M P) w) ≠ 1 := fun h2 ↦
        h (by rw [h2]; simp [pr_zero])
      exact (((continuousOn_left m₀).continuousAt ((isOpen_ne.preimage continuous_par).mem_nhds
        h2)).comp (hy w h1)).continuousWithinAt
  · have h1 : par z ≠ 0 := fun h1 ↦ h (by rw [h1]; simp [pr_zero])
    have h2 : par (right (mk m₀ p₀ 0 : TopJoin M P) z) ≠ 0 := fun h2 ↦
      h (by rw [h2]; simp [pr_zero])
    exact (((continuousOn_right p₀).continuousAt ((isOpen_ne.preimage continuous_par).mem_nhds
      h2)).comp (hy z h1)).continuousWithinAt

/-- The space `B` is a retract of the space `A`. -/
@[expose] public def IsRetractOf (B A : Type) [TopologicalSpace B] [TopologicalSpace A] : Prop :=
  ∃ (r : A → B) (s : B → A), Continuous r ∧ Continuous s ∧ ∀ b, r (s b) = b

/-- One bracketing of a join is a retract of the other. -/
public theorem isRetractOf_assoc [Nonempty N] [Nonempty M] [Nonempty P] :
    IsRetractOf (TopJoin N (TopJoin M P)) (TopJoin (TopJoin N M) P) :=
  ⟨_, _, continuous_toRight (Classical.arbitrary N) (Classical.arbitrary M)
    (Classical.arbitrary P), continuous_toLeft _ _ _, toRight_toLeft _ _ _⟩

omit [CompactSpace N] in
/-- Retracts and joins. -/
public theorem IsRetractOf.join {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (h : IsRetractOf B A) : IsRetractOf (TopJoin N B) (TopJoin N A) := by
  obtain ⟨r, s, hr, hs, hrs⟩ := h
  have key : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B] {g : A → B},
      Continuous g → ∃ G : TopJoin N A → TopJoin N B, Continuous G ∧
        ∀ n a t, G (mk n a t) = mk n (g a) t := fun {A B} _ _ g hg ↦ by
    refine ⟨Quot.lift (fun p ↦ mk p.1 (g p.2.1) p.2.2) ?_, ?_, fun _ _ _ ↦ rfl⟩
    · rintro ⟨n, a, t⟩ ⟨n', a', t'⟩ (⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩)
      · dsimp only at h1 h2 h3 ⊢
        rw [h1, h2, h3]
        exact mk_zero _ _ _
      · dsimp only at h1 h2 h3 ⊢
        rw [h1, h2, h3]
        exact mk_one _ _ _
    · exact isQuotientMap_mk.continuous_iff.2 (continuous_mk.comp
        (f := fun p : N × A × I ↦ (p.1, g p.2.1, p.2.2)) (by fun_prop))
  obtain ⟨R, hR, hR'⟩ := key hr
  obtain ⟨S, hS, hS'⟩ := key hs
  refine ⟨R, S, hR, hS, fun z ↦ ?_⟩
  obtain ⟨n, b, t, rfl⟩ := exists_mk z
  rw [hS', hR', hrs]

/-- A retract of an absolute extensor is an absolute extensor. -/
public theorem IsRetractOf.isAbsExtensor {A B X : Type} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace X] (h : IsRetractOf B A) (hA : IsAbsExtensor X A) : IsAbsExtensor X B := by
  obtain ⟨r, s, hr, hs, hrs⟩ := h
  intro F hF f hf
  obtain ⟨g, hg, hgf⟩ := hA F hF (s ∘ f) (hs.comp hf)
  exact ⟨r ∘ g, hr.comp hg, fun x ↦ (congrArg r (hgf x)).trans (hrs _)⟩

end TopologyByExample.OpenProblems.Resolved.JoinAssoc
