/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DiscValues
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Tactic

/-!
# An open map of a curve onto the square with totally disconnected fibres

For a compact metrizable space `Y` we define a closed subset `X` of a product of `Y` and a countable
product of circles whose projection to `Y` is open and surjective, with totally disconnected fibres.
The space `X` consists of the pairs of a point `y` of `Y` and a sequence of points `z n` of the
circle such that `z n` is one of the finitely many points which are assigned to a point `g n (y, z)`
of the disc, where `g n` depends only on `y` and the first `n` points of the sequence.

Here the space `X` and its projection are constructed. The dimension of `X` is computed in the file
`CurveFactor`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter unitInterval TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OpenCurve

open DiscValues

variable {Y : Type}

/-- The sequence with only finitely many entries kept. -/
noncomputable def trunc (n : ℕ) (x : Y × (ℕ → Circle)) : Y × (ℕ → Circle) :=
  (x.1, fun i ↦ if i < n then x.2 i else 1)

theorem trunc_congr {n : ℕ} {y : Y} {z z' : ℕ → Circle} (h : ∀ i < n, z i = z' i) :
    trunc n (y, z) = trunc n (y, z') := by
  refine Prod.ext rfl (funext fun i ↦ ?_)
  change (if i < n then z i else 1) = if i < n then z' i else 1
  split_ifs with hi
  · exact h i hi
  · rfl

/-- The retraction to the unit disc. -/
noncomputable def ret (v : ℂ) : ℂ := ((max 1 ‖v‖)⁻¹ : ℝ) * v

theorem norm_ret_le (v : ℂ) : ‖ret v‖ ≤ 1 := by
  have h : 0 < max 1 ‖v‖ := lt_of_lt_of_le one_pos (le_max_left _ _)
  rw [ret, norm_mul, Complex.norm_real, Real.norm_of_nonneg (inv_nonneg.2 h.le),
    inv_mul_le_iff₀ h, mul_one]
  exact le_max_right _ _

theorem continuous_ret : Continuous ret := by
  have h : Continuous fun v : ℂ ↦ (max 1 ‖v‖)⁻¹ := Continuous.inv₀ (by fun_prop) fun v ↦
    (lt_of_lt_of_le one_pos (le_max_left _ _)).ne'
  unfold ret
  fun_prop

/-- The point near a given point which is given by an assigned point of the circle. -/
theorem norm_rel_sub_le {v : ℂ} {z : Circle} (h : Rel (ret v) z) :
    ‖((max 1 ‖v‖ : ℝ) : ℂ) * z - v‖ ≤ 2 := by
  rcases le_total 1 ‖v‖ with h1 | h1
  · have h2 : 0 < ‖v‖ := one_pos.trans_le h1
    have h3 : ‖ret v‖ = 1 := by
      rw [ret, max_eq_right h1, norm_mul, Complex.norm_real, Real.norm_of_nonneg
        (inv_nonneg.2 h2.le), inv_mul_cancel₀ h2.ne']
    rw [rel_boundary h3 h, ret, ← mul_assoc, ← Complex.ofReal_mul, max_eq_right h1,
      mul_inv_cancel₀ h2.ne', Complex.ofReal_one, one_mul, sub_self, norm_zero]
    exact zero_le_two
  · rw [max_eq_left h1, Complex.ofReal_one, one_mul]
    have h2 := norm_sub_le (z : ℂ) v
    rw [Circle.norm_coe] at h2
    linarith

variable [TopologicalSpace Y]

theorem continuous_trunc (n : ℕ) : Continuous (trunc (Y := Y) n) := by
  refine continuous_fst.prodMk (continuous_pi fun i ↦ ?_)
  by_cases h : i < n
  · simp only [h, ite_true]
    fun_prop
  · simp only [h, ite_false]
    fun_prop

/-- The points of the disc. -/
noncomputable def dsc (h : ℕ → C(Y × (ℕ → Circle), ℂ)) (n : ℕ) (x : Y × (ℕ → Circle)) : ℂ :=
  ret (h n.unpair.1 (trunc n x))

variable (h : ℕ → C(Y × (ℕ → Circle), ℂ))

theorem continuous_dsc (n : ℕ) : Continuous (dsc h n) :=
  continuous_ret.comp ((h _).continuous.comp (continuous_trunc n))

theorem dsc_congr {n : ℕ} {y : Y} {z z' : ℕ → Circle} (hz : ∀ i < n, z i = z' i) :
    dsc h n (y, z) = dsc h n (y, z') := by
  rw [dsc, trunc_congr hz, dsc]

/-- The points which satisfy the first conditions. -/
def Stage (n : ℕ) : Set (Y × (ℕ → Circle)) := {x | ∀ i < n, Rel (dsc h i x) (x.2 i)}

/-- The curve. -/
def Curve : Set (Y × (ℕ → Circle)) := {x | ∀ i, Rel (dsc h i x) (x.2 i)}

theorem isClosed_cond (i : ℕ) : IsClosed {x : Y × (ℕ → Circle) | Rel (dsc h i x) (x.2 i)} :=
  isClosed_rel.preimage ((continuous_dsc h i).prodMk (by fun_prop))

theorem isClosed_stage (n : ℕ) : IsClosed (Stage h n) := by
  simp only [Stage, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ isClosed_cond h i

theorem isClosed_curve : IsClosed (Curve h) := by
  simp only [Curve, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_cond h i

omit [TopologicalSpace Y] in
theorem update_below {z : ℕ → Circle} {n : ℕ} (w : Circle) {i : ℕ} (hi : i < n) :
    Function.update z n w i = z i := Function.update_of_ne hi.ne _ _

theorem stage_update {n : ℕ} {y : Y} {z : ℕ → Circle} (hz : (y, z) ∈ Stage h n) {w : Circle}
    (hw : Rel (dsc h n (y, z)) w) : (y, Function.update z n w) ∈ Stage h (n + 1) := by
  intro i hi
  rcases (Nat.lt_succ_iff.1 hi).eq_or_lt with rfl | hi
  · rw [dsc_congr h fun j hj ↦ update_below w hj]
    change Rel _ (Function.update z i w i)
    rwa [Function.update_self]
  · rw [dsc_congr h fun j hj ↦ update_below w (hj.trans hi)]
    change Rel _ (Function.update z n w i)
    rw [update_below w hi]
    exact hz i hi

theorem exists_stage {n : ℕ} {y : Y} {z : ℕ → Circle} (hz : (y, z) ∈ Stage h n) (m : ℕ) :
    ∃ z', (∀ i < n, z' i = z i) ∧ (y, z') ∈ Stage h (n + m) := by
  induction m with
  | zero => exact ⟨z, fun _ _ ↦ rfl, hz⟩
  | succ m ih =>
    obtain ⟨z', h1, h2⟩ := ih
    obtain ⟨w, hw⟩ := exists_rel (norm_ret_le (h (n + m).unpair.1 (trunc (n + m) (y, z'))))
    exact ⟨_, fun i hi ↦ (update_below w (hi.trans_le (Nat.le_add_right n m))).trans (h1 i hi),
      stage_update h h2 hw⟩

/-- Each sequence which satisfies the first conditions can be continued. -/
theorem exists_curve {n : ℕ} {y : Y} {z : ℕ → Circle} (hz : (y, z) ∈ Stage h n) :
    ∃ z', (∀ i < n, z' i = z i) ∧ (y, z') ∈ Curve h := by
  let K (m : ℕ) : Set (ℕ → Circle) := {z' | (∀ i < n, z' i = z i) ∧ (y, z') ∈ Stage h (n + m)}
  have hK (m) : IsClosed (K m) := by
    have h0 : K m = {z' | ∀ i < n, z' i = z i} ∩ {z' | (y, z') ∈ Stage h (n + m)} := rfl
    rw [h0]
    refine IsClosed.inter ?_ ?_
    · simp only [ofPred_forall]
      exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
        isClosed_eq (continuous_apply i) continuous_const
    · exact (isClosed_stage h _).preimage (Continuous.prodMk_right y)
  obtain ⟨z', hz'⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
    (fun m z' hz' ↦ ⟨hz'.1, fun i hi ↦ hz'.2 i (hi.trans (Nat.lt_succ_self _))⟩)
    (exists_stage h hz) (hK 0).isCompact hK
  rw [mem_iInter] at hz'
  exact ⟨z', (hz' 0).1, fun i ↦ (hz' (i + 1)).2 i (by omega)⟩

/-- Points of the curve can be moved together with their images. -/
theorem eventually_stage {x : Y × (ℕ → Circle)} (hx : x ∈ Curve h) (n : ℕ) :
    ∀ V ∈ 𝓝 x.2, ∀ᶠ y in 𝓝 x.1, ∃ z ∈ V, (y, z) ∈ Stage h n := by
  induction n with
  | zero => exact fun V hV ↦ .of_forall fun y ↦ ⟨x.2, mem_of_mem_nhds hV, fun _ hi ↦
      (Nat.not_lt_zero _ hi).elim⟩
  | succ n ih =>
    intro V hV
    have h1 : Tendsto (fun p : (ℕ → Circle) × Circle ↦ Function.update p.1 n p.2)
        (𝓝 (x.2, x.2 n)) (𝓝 x.2) := by
      have h2 : Continuous fun p : (ℕ → Circle) × Circle ↦ Function.update p.1 n p.2 :=
        continuous_fst.update n continuous_snd
      simpa using h2.tendsto (x.2, x.2 n)
    obtain ⟨V₁, hV₁, W, hW, hVW⟩ := mem_nhds_prod_iff.1 (h1 hV)
    obtain ⟨p, hp, V₂, hV₂, h3⟩ := eventually_prod_iff.1 (nhds_prod_eq (x := x.1) (y := x.2) ▸
      (continuous_dsc h n).continuousAt.eventually (eventually_rel (hx n) hW))
    filter_upwards [hp, ih _ (inter_mem hV₁ hV₂)] with y hy ⟨z, hz, hzs⟩
    obtain ⟨w, hw, hw'⟩ := h3 hy hz.2 (norm_ret_le _)
    exact ⟨_, hVW (show (z, w) ∈ V₁ ×ˢ W from ⟨hz.1, hw⟩), stage_update h hzs hw'⟩

/-- The projection of the curve. -/
def prj (x : Curve h) : Y := x.val.1

theorem continuous_prj : Continuous (prj h) := continuous_subtypeVal.fst

theorem surjective_prj : Function.Surjective (prj h) := fun y ↦ by
  obtain ⟨z, -, hz⟩ := exists_curve h (n := 0) (y := y) (z := 1) fun _ hi ↦
    (Nat.not_lt_zero _ hi).elim
  exact ⟨⟨_, hz⟩, rfl⟩

theorem isOpenMap_prj : IsOpenMap (prj h) := by
  refine isOpenMap_iff_nhds_le.2 fun x ↦ fun O hO ↦ ?_
  obtain ⟨O', hO', hOO⟩ := mem_nhds_subtype _ _ _ |>.1 (mem_map.1 hO)
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 hO'
  obtain ⟨J, u, hu, huV⟩ := isOpen_pi_iff.1 isOpen_interior x.val.2 (mem_interior_iff_mem_nhds.2 hV)
  have hJ : (J : Set ℕ).pi u ∈ 𝓝 x.val.2 :=
    set_pi_mem_nhds J.finite_toSet fun i hi ↦ (hu i hi).1.mem_nhds (hu i hi).2
  filter_upwards [hU, eventually_stage h x.property (J.sup id + 1) _ hJ] with y hy ⟨z, hz, hzs⟩
  obtain ⟨z', h1, h2⟩ := exists_curve h hzs
  refine hOO (show (⟨(y, z'), h2⟩ : Curve h) ∈ _ from hUV ⟨hy, interior_subset (huV ?_)⟩)
  intro i hi
  change z' i ∈ u i
  rw [h1 i (Nat.lt_succ_iff.2 (Finset.le_sup (f := id) hi))]
  exact hz i hi

theorem isTotallyDisconnected_fibre (y : Y) : IsTotallyDisconnected (prj h ⁻¹' {y}) := by
  intro T hT hTp
  have key (i : ℕ) : ∀ a ∈ T, ∀ b ∈ T, a.val.2 i = b.val.2 i := by
    induction i using Nat.strong_induction_on with
    | _ i ih =>
      intro a ha b hb
      have h1 : (fun a : Curve h ↦ a.val.2 i) '' T ⊆ {w | Rel (dsc h i a.val) w} := by
        rintro _ ⟨c, hc, rfl⟩
        have h2 : dsc h i a.val = dsc h i c.val := by
          have h3 : a.val.1 = c.val.1 := Eq.trans (hT ha) (Eq.symm (hT hc))
          have h4 := dsc_congr h (y := a.val.1) (z := a.val.2) (z' := c.val.2) (n := i)
            fun j hj ↦ ih j hj a ha c hc
          rw [show a.val = (a.val.1, a.val.2) from rfl, h4, h3]
        rw [mem_ofPred_eq, h2]
        exact c.property i
      exact (finite_rel _).countable.isTotallyDisconnected _ h1
        (hTp.image _ (Continuous.continuousOn (by fun_prop))) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
  intro a ha b hb
  exact Subtype.ext (Prod.ext (Eq.trans (hT ha) (Eq.symm (hT hb))) (funext fun i ↦ key i a ha b hb))

end TopologyByExample.OpenProblems.Resolved.OpenCurve
