/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneContacts.Dust
import TopologyByExample.Theorems.FixedPointCancellation.Strip.Thin
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An affine frame carrying the source edge to the first axis

Use an automorphism of three-space to send the difference of
the endpoints to the first coordinate vector. Keep uniform
control of displacement under the inverse affine frame.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation

open Cancellation

variable {K : Set (E 2)} {a b : V 2}

theorem source_frame (hne : a ≠ b) (hs : K ⊆ base 2 '' segment ℝ a b) :
    ∃ W : E 2 ≃ₜ V 3, Rules univ W ∧ Rules univ W.symm ∧ UniformContinuous W.symm ∧
      ∀ z ∈ W '' K, z 1 = 0 ∧ z 2 = 0 := by
  let d := heightEquiv 2
  let v : V 3 := fun i ↦ if i = 0 then 1 else 0
  have hv : v ≠ 0 := fun he ↦ one_ne_zero (congrFun he 0 : (1 : ℝ) = 0)
  have hn : d.symm (base 2 b - base 2 a) ≠ 0 := by
    intro h
    have hz := d.symm.injective (h.trans (map_zero d.symm).symm)
    exact hne (congrArg Prod.fst (sub_eq_zero.mp hz).symm)
  obtain ⟨L, hl⟩ := send_vector hn hv
  let P := (d.symm.toLinearEquiv.trans L).toContinuousLinearEquiv
  let W := (Homeomorph.subRight (base 2 a)).trans P.toHomeomorph
  have hw (y) : W y = P (y - base 2 a) := rfl
  refine ⟨W, ?_, Rules.affine _ P.symm.toLinearEquiv.toLinearMap (base 2 a),
    ?_, ?_⟩
  · refine (Rules.affine _ P.toLinearEquiv.toLinearMap (-P (base 2 a))).congr ?_
    exact fun y _ ↦ (hw y).trans ((map_sub P _ _).trans (sub_eq_add_neg _ _))
  · change UniformContinuous fun z ↦ P.symm z + base 2 a
    exact P.symm.toContinuousLinearMap.uniformContinuous.add uniformContinuous_const
  rintro _ ⟨x, hx, rfl⟩
  have hz := hs hx
  rw [segment_eq_image'] at hz
  obtain ⟨_, ⟨t, -, rfl⟩, rfl⟩ := hz
  have hp : P (base 2 b - base 2 a) = v := hl
  rw [hw, map_add, add_sub_cancel_left, map_smul, map_sub, map_smul, hp]
  simp [v]

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
