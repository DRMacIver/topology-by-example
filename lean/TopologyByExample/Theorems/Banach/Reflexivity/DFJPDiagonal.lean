/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.DFJPStage
public import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The interpolation space as a closed diagonal

Take the ℓ² sum of the stage norms of a bounded disk. Its closed
diagonal defines the interpolation space and the common coordinate
gives the injection into the original space. The original disk lifts
to a bounded subset of this diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Metric

namespace TopologyByExample.Banach.BoundedDisk

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (W : BoundedDisk E)

/-- The ℓ² sum of all stages. -/
abbrev StageSum : Type _ := lp W.Stage 2

/-- Read a coordinate of the sum in the original normed space. -/
def read (n : ℕ) : W.StageSum →L[ℝ] E :=
  (W.stage n).symm.toContinuousLinearMap.comp (lp.evalCLM ℝ W.Stage 2 n)

theorem read_apply (n : ℕ) (x : W.StageSum) : W.read n x = (W.stage n).symm (x n) := rfl

/-- The vectors of the ℓ² sum whose coordinates all come from a single vector. -/
def diagonal : Submodule ℝ W.StageSum where
  carrier := {x | ∀ n, W.read n x = W.read 0 x}
  zero_mem' _ := by rw [map_zero, map_zero]
  add_mem' {x y} hx hy n := by rw [map_add, map_add, hx n, hy n]
  smul_mem' a x hx n := by rw [map_smul, map_smul, hx n]

theorem isClosed_diagonal : IsClosed (W.diagonal : Set W.StageSum) := by
  change IsClosed {x | ∀ n, W.read n x = W.read 0 x}
  rw [ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_eq (W.read n).continuous (W.read 0).continuous

/-- The Davis–Figiel–Johnson–Pełczyński interpolation space. -/
abbrev Interpolation : Type _ := ↥W.diagonal

/-- The natural injection from the interpolation space to the ambient space. -/
def inclusion : W.Interpolation →L[ℝ] E := (W.read 0).comp W.diagonal.subtypeL

theorem stage_inclusion (x : W.Interpolation) (n : ℕ) : W.stage n (W.inclusion x) = x.val n := by
  change W.stage n (W.read 0 x.val) = _
  rw [← x.property n, read_apply, ContinuousLinearEquiv.apply_symm_apply]

theorem inclusion_injective : Function.Injective W.inclusion := by
  intro x y h
  apply Subtype.ext
  exact lp.ext (funext fun n ↦ by rw [← stage_inclusion, ← stage_inclusion, h])

/-- The upper bound on stage norms is square summable. -/
theorem hasSum_weight_sq : HasSum (fun n : ℕ ↦ ((1 / 2 : ℝ) ^ n) ^ 2) (4 / 3 : ℝ) := by
  have h := hasSum_geometric_of_lt_one
    (show (0 : ℝ) ≤ (1 / 2 : ℝ) ^ 2 by norm_num) (by norm_num)
  rw [show (1 - (1 / 2 : ℝ) ^ 2)⁻¹ = 4 / 3 by norm_num] at h
  simpa only [← pow_mul, mul_comm] using h

theorem mem_stageSum {x : E} (hx : x ∈ W.carrier) :
    Memℓp (fun n ↦ W.stage n x) 2 := by
  have hb : Memℓp (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n) 2 := by
    apply (memℓp_gen_iff (by simp)).mpr
    simpa using hasSum_weight_sq.summable
  exact hb.mono (W.norm_stage_le hx)

/-- The original disk viewed in its interpolation space. -/
def embed (x : W.carrier) : W.Interpolation :=
  ⟨⟨fun n ↦ W.stage n x.val, W.mem_stageSum x.property⟩, fun n ↦
    ((W.stage n).symm_apply_apply x.val).trans ((W.stage 0).symm_apply_apply x.val).symm⟩

theorem inclusion_embed (x : W.carrier) : W.inclusion (W.embed x) = x.val :=
  (W.stage 0).symm_apply_apply _

theorem norm_embed_le (x : W.carrier) : ‖W.embed x‖ ≤ 2 := by
  change ‖(W.embed x).val‖ ≤ 2
  apply lp.norm_le_of_forall_sum_le (by simp) zero_le_two
  intro s
  simp only [ENNReal.toReal_ofNat, Real.rpow_two]
  have hs := sum_le_hasSum s (fun _ _ ↦ sq_nonneg _) hasSum_weight_sq
  refine le_trans (Finset.sum_le_sum fun n _ ↦ ?_) (hs.trans (by norm_num))
  rw [← stage_inclusion, inclusion_embed]
  exact pow_le_pow_left₀ (norm_nonneg _) (W.norm_stage_le x.property n) 2

end TopologyByExample.Banach.BoundedDisk
