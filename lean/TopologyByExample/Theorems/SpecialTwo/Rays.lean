/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.General
public import TopologyByExample.Spaces.CWGBundleBase
public import Mathlib.Analysis.Normed.Module.Normalize

/-!
# The general linear action on positive rays

Represent each ray by its unit vector and normalize after applying
the linear transformation. This gives a continuous action on the
sphere, with stabilizer characterized by a positive eigenvalue.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo.General

open NormedSpace Metric CWGBundle

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]
  [NormedSpace ℝ V] [IsScalarTower ℝ ℂ V]

omit [NormedSpace ℝ V] [IsScalarTower ℝ ℂ V] in
theorem norm_pos (g : General V) (x : S V) : 0 < ‖g.val x.val‖ :=
  norm_pos_iff.mpr (nonzero g (norm_ne_zero_iff.mp
    ((mem_sphere_zero_iff_norm.mp x.property).symm ▸ one_ne_zero)))

theorem map_real (g : General V) (r : ℝ) (x : V) :
    g.val (r • x) = r • g.val x :=
  g.val.toLinearMap.map_smul_of_tower r x

/-- The action by linear transformations followed by normalization. -/
@[instance_reducible]
def rays : MulAction (General V) (S V) where
  smul g x := ⟨normalize (g.val x.val), mem_sphere_zero_iff_norm.mpr
    (norm_normalize (norm_pos_iff.mp (norm_pos g x)))⟩
  one_smul x := Subtype.ext (normalize_eq_self_of_norm_eq_one
    (mem_sphere_zero_iff_norm.mp x.property))
  mul_smul g h x := by
    apply Subtype.ext
    change normalize ((g * h).val x.val) = normalize (g.val (‖h.val x.val‖⁻¹ • h.val x.val))
    rw [mul_apply, map_real, normalize_smul_of_pos (inv_pos.mpr (norm_pos h x))]

attribute [local instance] rays

theorem rays_apply (g : General V) (x : S V) : (g • x).val = normalize (g.val x.val) := rfl

/-- Normalized linear action is continuous. -/
theorem continuous_rays : ContinuousSMul (General V) (S V) := by
  constructor
  have hc : Continuous fun p : General V × S V ↦ p.1.val p.2.val :=
    (Units.continuous_val.comp continuous_fst).clm_apply
      (continuous_subtypeVal.comp continuous_snd)
  exact ((hc.norm.inv₀ (fun p ↦ (norm_pos p.1 p.2).ne')).smul hc).subtype_mk _

theorem fixes {g : General V} {u : S V} (h : g.val u.val = u.val) : g • u = u := by
  apply Subtype.ext
  rw [rays_apply, h, normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp u.property)]

theorem fixes_ray {g : General V} {u : S V} (h : g • u = u) :
    g.val u.val = ‖g.val u.val‖ • u.val := by
  have he := congrArg Subtype.val h
  rw [rays_apply] at he
  exact (norm_smul_normalize _).symm.trans (congrArg (‖g.val u.val‖ • ·) he)

end TopologyByExample.SpecialTwo.General
