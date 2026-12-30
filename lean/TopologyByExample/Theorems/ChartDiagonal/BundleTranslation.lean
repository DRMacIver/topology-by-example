/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Bundle
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Global translations of a bundle with a real translation coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChartDiagonal

noncomputable section

variable {X ι : Type*} [TopologicalSpace X]

namespace Bundle

/-- Translation does not depend on the chosen local origin. -/
def translate (r : ℝ) (p : Total X) : Total X := ⟨p.base, p.label + r⟩

variable (b : Bundle X ι) [t : TopologicalSpace (Total X)] (h : t = b.space)

include h

/-- In every local coordinate this is ordinary translation. -/
theorem continuous_translate (r : ℝ) : Continuous (translate (X := X) r) := by
  refine continuous_def.mpr fun V hv ↦ (b.open_iff h _).mpr fun i ↦ ?_
  let f (z : b.U i × ℝ) : b.U i × ℝ := (z.1, z.2 + r)
  have e : translate r ∘ b.read i = b.read i ∘ f := by
    funext z
    simp [translate, read, f, sub_add_eq_add_sub]
  rw [← preimage_comp, e, preimage_comp]
  exact ((b.open_iff h _).mp hv i).preimage (continuous_fst.prodMk
    (continuous_snd.add continuous_const))

/-- Translation by one has inverse translation by minus one. -/
theorem no_homeomorphism_fixed_point : ¬HomeomorphismFixedPointProperty (Total X) := by
  let e : Total X ≃ₜ Total X :=
    { toFun := translate 1
      invFun := translate (-1)
      left_inv := by rintro ⟨x, y⟩; simp [translate]
      right_inv := by rintro ⟨x, y⟩; simp [translate]
      continuous_toFun := b.continuous_translate h _
      continuous_invFun := b.continuous_translate h _ }
  intro hf
  obtain ⟨x, hx⟩ := hf.out e
  have eq : x.label + 1 = x.label := congrArg Total.label hx
  exact (lt_add_one x.label).ne eq.symm

end Bundle

end

end TopologyByExample.ChartDiagonal
