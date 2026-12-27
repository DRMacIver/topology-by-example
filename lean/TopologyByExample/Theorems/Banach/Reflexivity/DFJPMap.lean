/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.DFJPDiagonal

/-!
# Maps between interpolation spaces

A linear contraction that preserves the given disks induces a contraction
between their interpolation spaces. Its value is characterized uniquely by
the commutation relation with the two inclusions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.Banach.BoundedDisk

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] {W : BoundedDisk E} {D : BoundedDisk F}
  (L : E →ₗ[ℝ] F) (hL : ∀ x, ‖L x‖ ≤ ‖x‖) (h : MapsTo L W.carrier D.carrier)

include hL h in
theorem norm_map_stage_le (x : W.Interpolation) (n : ℕ) :
    ‖D.stage n (L (W.inclusion x))‖ ≤ ‖x.val n‖ := by
  rw [← stage_inclusion]
  exact norm_stage_map_le hL h _ _

/-- The image in the target diagonal of a point in the source diagonal. -/
def mapPoint (x : W.Interpolation) : D.Interpolation :=
  ⟨⟨fun n ↦ D.stage n (L (W.inclusion x)),
    (lp.memℓp x.val).mono' (norm_map_stage_le L hL h x)⟩, fun n ↦
    ((D.stage n).symm_apply_apply _).trans ((D.stage 0).symm_apply_apply _).symm⟩

theorem inclusion_mapPoint (x : W.Interpolation) :
    D.inclusion (mapPoint L hL h x) = L (W.inclusion x) :=
  (D.stage 0).symm_apply_apply _

theorem norm_mapPoint_le (x : W.Interpolation) : ‖mapPoint L hL h x‖ ≤ ‖x‖ :=
  lp.norm_mono (x := (mapPoint L hL h x).val) (y := x.val) (by simp)
    (norm_map_stage_le L hL h x)

/-- The contraction induced between interpolation spaces. -/
def map : W.Interpolation →L[ℝ] D.Interpolation :=
  LinearMap.mkContinuous
    { toFun := mapPoint L hL h
      map_add' := fun x y ↦ D.inclusion_injective (by simp only [inclusion_mapPoint, map_add])
      map_smul' := fun a x ↦ D.inclusion_injective
        (by simp only [inclusion_mapPoint, map_smul, RingHom.id_apply]) }
    1 fun x ↦ by rw [one_mul]; exact norm_mapPoint_le L hL h x

theorem inclusion_map (x : W.Interpolation) :
    D.inclusion (map L hL h x) = L (W.inclusion x) := inclusion_mapPoint L hL h x

theorem norm_map_le (x : W.Interpolation) : ‖map L hL h x‖ ≤ ‖x‖ :=
  norm_mapPoint_le L hL h x

end TopologyByExample.Banach.BoundedDisk
