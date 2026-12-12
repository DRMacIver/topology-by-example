/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Fixed points of homeomorphisms on function spaces

Postcompose by a homeomorphism of the target and evaluate any fixed map at a given point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A fixed point of a diagonal homeomorphism gives a fixed point in any coordinate. -/
theorem power_hfpp_reflects {ι : Type*} [Nonempty ι] (h : HomeomorphismFixedPointProperty (ι → X)) :
    HomeomorphismFixedPointProperty X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨p, hp⟩ := h.out (Homeomorph.piCongrRight fun _ ↦ f)
  let i := Classical.arbitrary ι
  exact ⟨p i, congrFun hp i⟩

namespace PointwiseFunctionSpace

private def post (e : Y ≃ₜ Y) (f : PointwiseFunctionSpace X Y) : PointwiseFunctionSpace X Y :=
  ⟨e.toContinuousMap.comp f.toContinuousMap⟩

private theorem continuous_post (e : Y ≃ₜ Y) :
    Continuous (post (X := X) e) :=
  continuous_induced_rng.mpr (continuous_pi fun i ↦
    e.continuous.comp ((continuous_apply i).comp isEmbedding_toFun.continuous))

private theorem undo (e : Y ≃ₜ Y) (f : PointwiseFunctionSpace X Y) :
    post e.symm (post e f) = f :=
  isEmbedding_toFun.injective (funext fun i ↦ e.symm_apply_apply (f.toFun i))

/-- With a nonempty domain, the homeomorphism fixed-point property passes to the codomain. -/
theorem reflectHFPP [Nonempty X]
    (h : HomeomorphismFixedPointProperty (PointwiseFunctionSpace X Y)) :
    HomeomorphismFixedPointProperty Y := by
  refine ⟨fun e ↦ ?_⟩
  let g : PointwiseFunctionSpace X Y ≃ₜ PointwiseFunctionSpace X Y :=
    ⟨⟨post e, post e.symm, undo e, undo e.symm⟩, continuous_post e, continuous_post e.symm⟩
  obtain ⟨p, hp⟩ := h.out g
  let x := Classical.arbitrary X
  exact ⟨p.toFun x, congrArg (fun f : PointwiseFunctionSpace X Y ↦ f.toFun x) hp⟩

end PointwiseFunctionSpace

end TopologyByExample
