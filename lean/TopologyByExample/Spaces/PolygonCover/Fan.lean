/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SmallCover.CubeCharts
import Mathlib.Data.Fin.Tuple.Basic

/-!
# Extending the vertex set of a cubical fan

An extra unused coordinate is fixed at zero. It can be omitted from
the fan by restriction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

open CubeManifold (Fan)

variable {n : ℕ} {old : Fin n → Fin n → Prop} {next : Fin (n + 1) → Fin (n + 1) → Prop}
  {S : Set (Fin n)} {T : Set (Fin (n + 1))}

/-- Restriction to all but the last coordinate on a fan not using the
last vertex. -/
def restrictFan (hl : Fin.last n ∉ T) (hs : ∀ i : Fin n, i.castSucc ∈ T ↔ i ∈ S)
    (he : ∀ i j : Fin n, next i.castSucc j.castSucc ↔ old i j) :
    Fan next T ≃ₜ Fan old S where
  toFun x := ⟨fun i ↦ x.val i.castSucc, fun i ↦ x.property.1 _, fun i hi ↦
    x.property.2.1 _ (mt (hs i).mp hi), fun i j hij hi hj ↦ (he i j).mp
    (x.property.2.2 _ _ (mt Fin.castSucc_inj.mp hij) hi hj)⟩
  invFun y := ⟨Fin.snoc y.val 0, by
    refine ⟨?_, ?_, ?_⟩
    · intro i
      cases i using Fin.lastCases with
      | last => simp
      | cast i => simpa using y.property.1 i
    · intro i hi
      cases i using Fin.lastCases with
      | last => simp
      | cast i => simpa using y.property.2.1 i (mt (hs i).mpr hi)
    · intro i j hij hi hj
      cases i using Fin.lastCases with
      | last => simp at hi
      | cast i =>
        cases j using Fin.lastCases with
        | last => simp at hj
        | cast j =>
          rw [Fin.snoc_castSucc] at hi hj
          exact (he i j).mpr (y.property.2.2 _ _ (mt Fin.castSucc_inj.mpr hij) hi hj)⟩
  left_inv x := by
    apply Subtype.ext
    funext i
    change Fin.snoc (α := fun _ ↦ ℝ) (fun j ↦ x.val j.castSucc) 0 i = x.val i
    cases i using Fin.lastCases with
    | last => rw [Fin.snoc_last, x.property.2.1 _ hl]
    | cast i => rw [Fin.snoc_castSucc]
  right_inv y := Subtype.ext (Fin.init_snoc (α := fun _ ↦ ℝ) 0 y.val)
  continuous_toFun := Continuous.subtype_mk (continuous_pi fun i ↦
    (continuous_apply i.castSucc).comp continuous_subtypeVal) _
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    cases i using Fin.lastCases with
    | last => simp only [Fin.snoc_last]; exact continuous_const
    | cast i =>
      simp only [Fin.snoc_castSucc]
      exact (continuous_apply i).comp continuous_subtypeVal

end TopologyByExample.PolygonCover
