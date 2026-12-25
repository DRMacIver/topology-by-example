/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Tactic

/-!
# Paths of linear maps acting on a product of squares

A linear automorphism of the plane acts on the square with vertices `(± 1, ± 1)`: the image of
a point is multiplied by a positive number which restores the maximum norm. So a path of
linear automorphisms, parametrized by the unit interval, acts on the product of countably many
squares and the unit interval. A path of shears with parameter `θ` is the commutator of a path
of dilations with a path of shears, and both may be chosen to be trivial wherever `θ` vanishes
in a neighbourhood. The rotation by a right angle is a product of three constant shears.
Therefore a normal subgroup of the homeomorphism group which contains the commutators of
homeomorphisms supported in one of the slabs `σ ≤ 5 / 6` and `1 / 6 ≤ σ` contains the
homeomorphism which rotates all squares by a right angle.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Metric Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.PlaneAction

/-- The plane with the maximum norm. -/
abbrev Plane : Type := ℝ × ℝ

/-- The square. -/
abbrev Square : Type := closedBall (0 : Plane) 1

/-- The product of countably many squares and an interval. -/
abbrev Prism : Type := (ℕ → Square) × unitInterval

/-! ### The action on the square -/

/-- The image of a vector under a linear automorphism, rescaled to the norm of the vector. -/
private noncomputable def act (L : Plane ≃ₗ[ℝ] Plane) (w : Plane) : Plane :=
  (‖w‖ / ‖L w‖) • L w

private theorem norm_act (L : Plane ≃ₗ[ℝ] Plane) (w : Plane) : ‖act L w‖ = ‖w‖ := by
  rcases eq_or_ne w 0 with rfl | hw
  · simp [act]
  · have h : ‖L w‖ ≠ 0 := norm_ne_zero_iff.2 (L.map_ne_zero_iff.2 hw)
    rw [act, norm_smul, norm_div, norm_norm, norm_norm, div_mul_cancel₀ _ h]

private theorem act_act (L L' : Plane ≃ₗ[ℝ] Plane) (w : Plane) :
    act L (act L' w) = act (L * L') w := by
  rcases eq_or_ne w 0 with rfl | hw
  · simp [act]
  · have h : ‖L' w‖ ≠ 0 := norm_ne_zero_iff.2 (L'.map_ne_zero_iff.2 hw)
    have h1 : ‖L (L' w)‖ ≠ 0 :=
      norm_ne_zero_iff.2 (L.map_ne_zero_iff.2 (L'.map_ne_zero_iff.2 hw))
    have h2 : ‖w‖ ≠ 0 := norm_ne_zero_iff.2 hw
    rw [act, norm_act, act, map_smul, norm_smul, norm_div, norm_norm, norm_norm, smul_smul, act]
    change _ = (‖w‖ / ‖L (L' w)‖) • L (L' w)
    congr 1
    field_simp

private theorem act_of_norm_eq {L : Plane ≃ₗ[ℝ] Plane} {w : Plane} (h : ‖L w‖ = ‖w‖) :
    act L w = L w := by
  rcases eq_or_ne w 0 with rfl | hw
  · simp [act]
  · rw [act, h, div_self (norm_ne_zero_iff.2 hw), one_smul]

private theorem act_one (w : Plane) : act 1 w = w := act_of_norm_eq rfl

/-- Joint continuity along a continuous family of automorphisms. -/
private theorem continuous_act {L : unitInterval → Plane ≃ₗ[ℝ] Plane}
    (hL : Continuous fun p : unitInterval × Plane ↦ L p.1 p.2) :
    Continuous fun p : unitInterval × Plane ↦ act (L p.1) p.2 := by
  refine continuous_iff_continuousAt.2 fun ⟨σ, w⟩ ↦ ?_
  rcases eq_or_ne w 0 with rfl | hw
  · have h0 : act (L σ) 0 = 0 := by simp [act]
    rw [ContinuousAt, h0, tendsto_zero_iff_norm_tendsto_zero]
    simp only [norm_act]
    have : Tendsto (fun p : unitInterval × Plane ↦ ‖p.2‖) (𝓝 (σ, 0)) (𝓝 ‖(0 : Plane)‖) :=
      continuous_snd.norm.tendsto (σ, (0 : Plane))
    rwa [norm_zero] at this
  · have h : ‖L σ w‖ ≠ 0 := norm_ne_zero_iff.2 ((L σ).map_ne_zero_iff.2 hw)
    exact (continuous_snd.norm.continuousAt.div hL.norm.continuousAt h).smul hL.continuousAt

/-! ### The action on the prism -/

/-- A continuous path of linear automorphisms. -/
private structure IsPath (L : unitInterval → Plane ≃ₗ[ℝ] Plane) : Prop where
  cont : Continuous fun p : unitInterval × Plane ↦ L p.1 p.2
  cont_inv : Continuous fun p : unitInterval × Plane ↦ (L p.1)⁻¹ p.2

private theorem IsPath.inv {L : unitInterval → Plane ≃ₗ[ℝ] Plane} (h : IsPath L) : IsPath L⁻¹ :=
  ⟨h.cont_inv, by simpa only [Pi.inv_apply, inv_inv] using h.cont⟩

private theorem IsPath.mul {L L' : unitInterval → Plane ≃ₗ[ℝ] Plane} (h : IsPath L)
    (h' : IsPath L') : IsPath (L * L') := by
  refine ⟨h.cont.comp (continuous_fst.prodMk h'.cont), ?_⟩
  simp only [Pi.mul_apply, mul_inv_rev]
  exact h'.cont_inv.comp (continuous_fst.prodMk h.cont_inv)

/-- The action of a path. -/
private noncomputable def move (L : unitInterval → Plane ≃ₗ[ℝ] Plane) (m : Prism) : Prism :=
  (fun j ↦ ⟨act (L m.2) (m.1 j), by
    rw [mem_closedBall_zero_iff, norm_act]
    exact mem_closedBall_zero_iff.1 (m.1 j).property⟩, m.2)

private theorem continuous_move {L : unitInterval → Plane ≃ₗ[ℝ] Plane} (hL : IsPath L) :
    Continuous (move L) := by
  refine (continuous_pi fun j ↦ Continuous.subtype_mk ?_ _).prodMk continuous_snd
  exact (continuous_act hL.cont).comp (continuous_snd.prodMk
    (continuous_subtypeVal.comp ((continuous_apply j).comp continuous_fst)))

private theorem move_move (L L' : unitInterval → Plane ≃ₗ[ℝ] Plane) (m : Prism) :
    move L (move L' m) = move (L * L') m :=
  Prod.ext (funext fun _ ↦ Subtype.ext (act_act _ _ _)) rfl

private theorem move_of_eq_one {L : unitInterval → Plane ≃ₗ[ℝ] Plane} {m : Prism}
    (h : L m.2 = 1) : move L m = m :=
  Prod.ext (funext fun _ ↦ Subtype.ext (by simp only [move, h, act_one])) rfl

/-- The action of a path as a homeomorphism. -/
private noncomputable def hat {L : unitInterval → Plane ≃ₗ[ℝ] Plane} (hL : IsPath L) :
    Prism ≃ₜ Prism where
  toFun := move L
  invFun := move L⁻¹
  left_inv m := by rw [move_move, inv_mul_cancel]; exact move_of_eq_one rfl
  right_inv m := by rw [move_move, mul_inv_cancel]; exact move_of_eq_one rfl
  continuous_toFun := continuous_move hL
  continuous_invFun := continuous_move hL.inv

private theorem hat_mul {L L' : unitInterval → Plane ≃ₗ[ℝ] Plane} (hL : IsPath L)
    (hL' : IsPath L') : hat hL * hat hL' = hat (hL.mul hL') :=
  Homeomorph.ext fun m ↦ move_move L L' m

private theorem hat_inv {L : unitInterval → Plane ≃ₗ[ℝ] Plane} (hL : IsPath L) :
    (hat hL)⁻¹ = hat hL.inv := Homeomorph.ext fun _ ↦ rfl

private theorem hat_of_eq_one {L : unitInterval → Plane ≃ₗ[ℝ] Plane} (hL : IsPath L) {m : Prism}
    (h : L m.2 = 1) : hat hL m = m := move_of_eq_one h

private theorem hat_congr {L L' : unitInterval → Plane ≃ₗ[ℝ] Plane} (hL : IsPath L)
    (h : L = L') : hat hL = hat (h ▸ hL) := by
  subst h
  rfl

/-! ### Shears and dilations -/

/-- The shear `(u, v) ↦ (u + s v, v)`. -/
private def shear (s : ℝ) : Plane ≃ₗ[ℝ] Plane where
  toFun w := (w.1 + s * w.2, w.2)
  invFun w := (w.1 - s * w.2, w.2)
  map_add' w w' := Prod.ext (by simp only [Prod.fst_add, Prod.snd_add]; ring) rfl
  map_smul' r w := Prod.ext (by
    simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, RingHom.id_apply]
    ring) rfl
  left_inv w := Prod.ext (add_sub_cancel_right _ _) rfl
  right_inv w := Prod.ext (sub_add_cancel _ _) rfl

private theorem shear_apply (s : ℝ) (w : Plane) : shear s w = (w.1 + s * w.2, w.2) := rfl

private theorem shear_inv_apply (s : ℝ) (w : Plane) :
    (shear s)⁻¹ w = (w.1 - s * w.2, w.2) := rfl

/-- The dilation `(u, v) ↦ (exp t * u, v)`. -/
private noncomputable def dil (t : ℝ) : Plane ≃ₗ[ℝ] Plane where
  toFun w := (Real.exp t * w.1, w.2)
  invFun w := (Real.exp (-t) * w.1, w.2)
  map_add' w w' := Prod.ext (mul_add _ _ _) rfl
  map_smul' r w := Prod.ext (mul_left_comm _ _ _) rfl
  left_inv w := Prod.ext (by
    simp only [← mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, one_mul]) rfl
  right_inv w := Prod.ext (by
    simp only [← mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, one_mul]) rfl

private theorem dil_apply (t : ℝ) (w : Plane) : dil t w = (Real.exp t * w.1, w.2) := rfl

private theorem dil_inv_apply (t : ℝ) (w : Plane) :
    (dil t)⁻¹ w = (Real.exp (-t) * w.1, w.2) := rfl

/-- The exchange of the coordinates. -/
private def swap : Plane ≃ₗ[ℝ] Plane := LinearEquiv.prodComm ℝ ℝ ℝ

private theorem swap_apply (w : Plane) : swap w = (w.2, w.1) := rfl

private theorem swap_inv_apply (w : Plane) : swap⁻¹ w = (w.2, w.1) := rfl

private theorem isPath_shear {s : unitInterval → ℝ} (hs : Continuous s) :
    IsPath fun σ ↦ shear (s σ) := by
  constructor
  · simp only [shear_apply]
    fun_prop
  · simp only [shear_inv_apply]
    fun_prop

private theorem isPath_dil {s : unitInterval → ℝ} (hs : Continuous s) :
    IsPath fun σ ↦ dil (s σ) := by
  constructor
  · simp only [dil_apply]
    fun_prop
  · simp only [dil_inv_apply]
    fun_prop

private theorem isPath_swap : IsPath fun _ ↦ swap := by
  constructor
  · simp only [swap_apply]
    fun_prop
  · simp only [swap_inv_apply]
    fun_prop

private theorem shear_zero : shear 0 = 1 := by
  ext w <;> simp [shear_apply]

private theorem dil_zero : dil 0 = 1 := by
  ext w <;> simp [dil_apply]

/-- A shear is a commutator of a dilation and a shear. -/
private theorem commutator_eq (s : ℝ) :
    dil (Real.log 2) * shear s * (dil (Real.log 2))⁻¹ * (shear s)⁻¹ = shear s := by
  refine LinearEquiv.ext fun w ↦ ?_
  change dil (Real.log 2) (shear s ((dil (Real.log 2))⁻¹ ((shear s)⁻¹ w))) = shear s w
  rw [shear_inv_apply, dil_inv_apply, shear_apply, dil_apply, shear_apply, Real.exp_neg,
    Real.exp_log two_pos]
  refine Prod.ext ?_ rfl
  ring

/-- The rotation by a right angle. -/
private theorem rotation_eq (w : Plane) :
    ((shear 1)⁻¹ * (swap * shear 1 * swap⁻¹) * (shear 1)⁻¹) w = (-w.2, w.1) := by
  change (shear 1)⁻¹ (swap (shear 1 (swap⁻¹ ((shear 1)⁻¹ w)))) = _
  rw [shear_inv_apply, swap_inv_apply, shear_apply, swap_apply, shear_inv_apply]
  refine Prod.ext ?_ ?_ <;> simp

/-! ### Subgroups -/

/-- The path of shears with parameter `θ` is a commutator of paths which are trivial where `χ`
vanishes, provided that `χ` equals `1` where `θ` does not vanish. -/
private theorem shear_mem {N : Subgroup (Prism ≃ₜ Prism)} {S : Set Prism}
    (hN : ∀ a b : Prism ≃ₜ Prism, (∀ m ∉ S, a m = m) → (∀ m ∉ S, b m = m) →
      a * b * a⁻¹ * b⁻¹ ∈ N) {θ χ : unitInterval → ℝ} (hθ : Continuous θ) (hχ : Continuous χ)
    (hχθ : ∀ σ, χ σ = 1 ∨ θ σ = 0) (hθS : ∀ m : Prism, m ∉ S → θ m.2 = 0)
    (hχS : ∀ m : Prism, m ∉ S → χ m.2 = 0) : hat (isPath_shear hθ) ∈ N := by
  have hd : Continuous fun σ ↦ χ σ * Real.log 2 := hχ.mul continuous_const
  have h := hN (hat (isPath_dil hd)) (hat (isPath_shear hθ))
    (fun m hm ↦ hat_of_eq_one _ (by simp only [hχS m hm, zero_mul, dil_zero]))
    (fun m hm ↦ hat_of_eq_one _ (by simp only [hθS m hm, shear_zero]))
  rw [hat_inv, hat_inv, hat_mul, hat_mul, hat_mul] at h
  refine (hat_congr _ (funext fun σ ↦ ?_)) ▸ h
  change dil (χ σ * Real.log 2) * shear (θ σ) * (dil (χ σ * Real.log 2))⁻¹ * (shear (θ σ))⁻¹ =
    shear (θ σ)
  rcases hχθ σ with h1 | h1
  · rw [h1, one_mul, commutator_eq]
  · rw [h1, shear_zero, mul_one, mul_inv_cancel, one_mul, inv_one]

private theorem shear_one_mem {N : Subgroup (Prism ≃ₜ Prism)}
    (h₁ : ∀ a b : Prism ≃ₜ Prism, (∀ m : Prism, 5 / 6 < (m.2 : ℝ) → a m = m) →
      (∀ m : Prism, 5 / 6 < (m.2 : ℝ) → b m = m) → a * b * a⁻¹ * b⁻¹ ∈ N)
    (h₂ : ∀ a b : Prism ≃ₜ Prism, (∀ m : Prism, (m.2 : ℝ) < 1 / 6 → a m = m) →
      (∀ m : Prism, (m.2 : ℝ) < 1 / 6 → b m = m) → a * b * a⁻¹ * b⁻¹ ∈ N) :
    hat (isPath_shear (s := fun _ ↦ 1) continuous_const) ∈ N := by
  let θ : unitInterval → ℝ := fun σ ↦ max 0 (min 1 (2 - 3 * σ))
  have hθ : Continuous θ := by fun_prop
  have hθ0 {σ : unitInterval} (h : 2 / 3 ≤ (σ : ℝ)) : θ σ = 0 :=
    max_eq_left ((min_le_right _ _).trans (by linarith))
  have hθ1 {σ : unitInterval} (h : (σ : ℝ) ≤ 1 / 3) : θ σ = 1 := by
    simp only [θ]
    rw [min_eq_left (by linarith), max_eq_right zero_le_one]
  have hθ' : Continuous fun σ ↦ 1 - θ σ := continuous_const.sub hθ
  have h3 : hat (isPath_shear hθ) ∈ N := by
    refine shear_mem (S := {m | ¬ 5 / 6 < (m.2 : ℝ)}) (fun a b ha hb ↦ h₁ a b
      (fun m hm ↦ ha m (not_not.2 hm)) fun m hm ↦ hb m (not_not.2 hm)) hθ
      (χ := fun σ ↦ max 0 (min 1 (5 - 6 * σ))) (by fun_prop) (fun σ ↦ ?_) (fun m hm ↦ ?_)
      fun m hm ↦ ?_
    · rcases le_total (2 / 3) (σ : ℝ) with h | h
      · exact .inr (hθ0 h)
      · refine .inl ?_
        rw [min_eq_left (by linarith), max_eq_right zero_le_one]
    · have hm : 5 / 6 < (m.2 : ℝ) := not_not.1 hm
      exact hθ0 (by linarith)
    · have hm : 5 / 6 < (m.2 : ℝ) := not_not.1 hm
      exact max_eq_left ((min_le_right _ _).trans (by linarith))
  have h4 : hat (isPath_shear hθ') ∈ N := by
    refine shear_mem (S := {m | ¬ (m.2 : ℝ) < 1 / 6}) (fun a b ha hb ↦ h₂ a b
      (fun m hm ↦ ha m (not_not.2 hm)) fun m hm ↦ hb m (not_not.2 hm)) hθ'
      (χ := fun σ ↦ max 0 (min 1 (6 * σ - 1))) (by fun_prop) (fun σ ↦ ?_) (fun m hm ↦ ?_)
      fun m hm ↦ ?_
    · rcases le_total (σ : ℝ) (1 / 3) with h | h
      · exact .inr (by rw [hθ1 h, sub_self])
      · refine .inl ?_
        rw [min_eq_left (by linarith), max_eq_right zero_le_one]
    · have hm : (m.2 : ℝ) < 1 / 6 := not_not.1 hm
      rw [hθ1 (by linarith), sub_self]
    · have hm : (m.2 : ℝ) < 1 / 6 := not_not.1 hm
      exact max_eq_left ((min_le_right _ _).trans (by linarith))
  have h5 := N.mul_mem h3 h4
  rw [hat_mul] at h5
  refine (hat_congr _ (funext fun σ ↦ ?_)) ▸ h5
  refine LinearEquiv.ext fun w ↦ ?_
  change shear (θ σ) (shear (1 - θ σ) w) = shear 1 w
  rw [shear_apply, shear_apply, shear_apply]
  refine Prod.ext ?_ rfl
  ring

/-- A normal subgroup which contains the commutators of homeomorphisms supported in the two slabs
contains a rotation of all squares by a right angle. -/
theorem exists_rotation_mem {N : Subgroup (Prism ≃ₜ Prism)} (hN : N.Normal)
    (h₁ : ∀ a b : Prism ≃ₜ Prism, (∀ m : Prism, 5 / 6 < (m.2 : ℝ) → a m = m) →
      (∀ m : Prism, 5 / 6 < (m.2 : ℝ) → b m = m) → a * b * a⁻¹ * b⁻¹ ∈ N)
    (h₂ : ∀ a b : Prism ≃ₜ Prism, (∀ m : Prism, (m.2 : ℝ) < 1 / 6 → a m = m) →
      (∀ m : Prism, (m.2 : ℝ) < 1 / 6 → b m = m) → a * b * a⁻¹ * b⁻¹ ∈ N) :
    ∃ R ∈ N, ∀ m : Prism, (R m).2 = m.2 ∧
      ∀ j, ((R m).1 j).val = (-(m.1 j).val.2, (m.1 j).val.1) := by
  have h3 := shear_one_mem h₁ h₂
  have h4 := N.mul_mem (N.mul_mem (N.inv_mem h3) (hN.conj_mem _ h3 (hat isPath_swap)))
    (N.inv_mem h3)
  refine ⟨_, h4, fun m ↦ ⟨rfl, fun j ↦ ?_⟩⟩
  rw [hat_inv, hat_inv, hat_mul, hat_mul, hat_mul, hat_mul]
  change act ((shear 1)⁻¹ * (swap * shear 1 * swap⁻¹) * (shear 1)⁻¹) (m.1 j) = _
  rw [act_of_norm_eq, rotation_eq]
  rw [rotation_eq, Prod.norm_def, Prod.norm_def, norm_neg, max_comm]

end TopologyByExample.OpenProblems.Resolved.PlaneAction

end
