/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Rays
public import TopologyByExample.Theorems.SpecialTwo.Paths

/-!
# Paths in a positive-ray stabilizer

Divide a stabilizing operator by its positive eigenvalue, join the
result to the identity through operators fixing the vector, and restore
the eigenvalue along a segment of positive scalars.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo.General

open NormedSpace Metric CWGBundle

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]
  [NormedSpace ℝ V] [IsScalarTower ℝ ℂ V]
  [FiniteDimensional ℂ V]

attribute [local instance] rays

/-- Multiplication of an invertible operator by a positive real. -/
def rescale (r : ℝ) (hr : 0 < r) (g : General V) : General V :=
  ofLinear ((r : ℂ) • g.val.toLinearMap) (fun _ _ h ↦
    injective g (smul_right_injective _ (Complex.ofReal_ne_zero.mpr hr.ne') h))

theorem rescale_apply (r : ℝ) (hr : 0 < r) (g : General V) (x : V) :
    (rescale r hr g).val x = r • g.val x :=
  (RCLike.real_smul_eq_coe_smul (K := ℂ) r _).symm

theorem joined_stabilizer (u : S V) (g : MulAction.stabilizer (General V) u) :
    Joined (1 : MulAction.stabilizer (General V) u) g := by
  let c := ‖g.val.val u.val‖
  have hc : 0 < c := norm_pos g.val u
  let h := rescale c⁻¹ (inv_pos.mpr hc) g.val
  have he : h.val u.val = u.val := by
    unfold h
    rw [rescale_apply, fixes_ray (MulAction.mem_stabilizer_iff.mp g.property)]
    exact inv_smul_smul₀ hc.ne' _
  obtain ⟨γ, hγ⟩ := path h
  let r := fun t : unitInterval ↦ t.val * c + (1 - t.val)
  have hr (t : unitInterval) : 0 < r t := by
    unfold r
    rcases t.property.1.eq_or_lt with h₀ | hp
    · rw [← h₀, zero_mul, zero_add, sub_zero]
      exact zero_lt_one
    exact add_pos_of_pos_of_nonneg (mul_pos hp hc) (sub_nonneg.mpr t.property.2)
  let f := fun t ↦ rescale (r t) (hr t) (γ t)
  have hf (t x) : (f t).val x = r t • (γ t).val x := rescale_apply _ _ _ _
  have hfix (t) : f t ∈ MulAction.stabilizer (General V) u := by
    apply MulAction.mem_stabilizer_iff.mpr
    apply Subtype.ext
    rw [rays_apply, hf, normalize_smul_of_pos (hr t), hγ _ he,
      normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp u.property)]
  have hcont : Continuous f := by
    apply continuous_iff.mpr
    intro x
    simp only [hf]
    have : Continuous r := by unfold r; fun_prop
    exact this.smul ((continuous_apply x).comp γ.continuous)
  have h₀ : f 0 = 1 := ext fun x ↦ by rw [hf, γ.source]; simp [r]
  have h₁ : f 1 = g.val := by
    apply ext
    intro x
    rw [hf, γ.target, show r 1 = c by simp [r]]
    unfold h
    rw [rescale_apply, smul_inv_smul₀ hc.ne']
  exact ⟨⟨⟨fun t ↦ ⟨f t, hfix t⟩, hcont.subtype_mk _⟩, Subtype.ext h₀, Subtype.ext h₁⟩⟩

theorem stabilizer_connected (u : S V) :
    PathConnectedSpace (MulAction.stabilizer (General V) u) where
  nonempty := ⟨1⟩
  joined g h := (joined_stabilizer u g).symm.trans (joined_stabilizer u h)

end TopologyByExample.SpecialTwo.General
