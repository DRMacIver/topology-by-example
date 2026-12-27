/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UniformSpace.UniformConvergenceTopology

/-!
# Splitting the first coordinate of a denumerable uniform power

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

variable {X : Type*} [UniformSpace X]

/-- Add a point in front of a sequence. -/
def prepend (p : X × UniformFun ℕ X) : UniformFun ℕ X :=
  UniformFun.ofFun fun
    | 0 => p.1
    | n + 1 => UniformFun.toFun p.2 n

theorem continuous_prepend : Continuous (prepend (X := X)) := by
  refine continuous_iff_continuousAt.mpr fun p ↦ ?_
  rw [ContinuousAt, tendsto_def]
  intro U hu
  obtain ⟨D, hd, hs⟩ := (UniformFun.hasBasis_nhds ℕ X _).mem_iff.mp hu
  have hD : {y : X | (p.1, y) ∈ D} ∈ 𝓝 p.1 := by
    rw [nhds_eq_comap_uniformity]
    exact preimage_mem_comap hd
  have ha := continuous_fst.continuousAt (x := p) |>.preimage_mem_nhds hD
  have hb := continuous_snd.continuousAt (x := p) |>.preimage_mem_nhds
    ((UniformFun.hasBasis_nhds ℕ X p.2).mem_of_mem hd)
  refine mem_of_superset (inter_mem ha hb) fun q h ↦ hs ?_
  rintro (_ | n)
  · exact h.1
  exact h.2 n

/-- Removing the first coordinate splits off one copy of the factor.
Uniform convergence controls the tail and the first coordinate separately. -/
def headTail (X : Type*) [UniformSpace X] : UniformFun ℕ X ≃ₜ X × UniformFun ℕ X where
  toFun x := (UniformFun.toFun x 0, UniformFun.ofFun (UniformFun.toFun x ∘ Nat.succ))
  invFun := prepend
  left_inv x := by
    apply UniformFun.toFun.injective
    funext n
    cases n <;> rfl
  right_inv _ := rfl
  continuous_toFun := (UniformFun.uniformContinuous_eval X 0).continuous.prodMk
    (UniformFun.precomp_uniformContinuous (f := Nat.succ)).continuous
  continuous_invFun := continuous_prepend

end TopologyByExample.BranchBox
