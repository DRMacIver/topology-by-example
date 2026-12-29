/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Local.Puncture
public import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Tactic.TypeStar

/-!
# Pulling local links back along charts

An open partial homeomorphism restricts to a homeomorphism of punctured neighborhoods
when the neighborhood in the model lies in the target of the chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open ContinuousMap Filter Topology

namespace IsLocalLink

variable {X Y L : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace L]
  {x : X} (e : OpenPartialHomeomorph X Y) (hx : x ∈ e.source)

private theorem preimage_mem {U : Set Y} (h : U ∈ 𝓝 (e x)) (hp : x ∈ e.source) :
    e.source ∩ e ⁻¹' U ∈ 𝓝 x :=
  inter_mem (e.open_source.mem_nhds hp) ((e.continuousAt hp).preimage_mem_nhds h)

private def mapPuncture (U : Set Y) :
    C(Puncture x (e.source ∩ e ⁻¹' U), Puncture (e x) U) where
  toFun y := ⟨e y.val, y.property.1.2, fun h ↦ y.property.2 (e.injOn y.property.1.1 hx h)⟩
  continuous_toFun := (e.continuousOn.comp_continuous continuous_subtypeVal
    (fun y ↦ y.property.1.1)).subtype_mk _

private def punctureEquiv {U : Set Y} (h : U ⊆ e.target) :
    Puncture x (e.source ∩ e ⁻¹' U) ≃ₜ Puncture (e x) U where
  toFun := mapPuncture e hx U
  invFun y :=
    ⟨e.symm y.val, ⟨e.map_target (h y.property.1), by
      change e (e.symm y.val) ∈ U
      rw [e.right_inv (h y.property.1)]
      exact y.property.1⟩,
      fun hh ↦ y.property.2 ((e.right_inv (h y.property.1)).symm.trans (congrArg e hh))⟩
  left_inv y := Subtype.ext (e.left_inv y.property.1.1)
  right_inv y := Subtype.ext (e.right_inv (h y.property.1))
  continuous_toFun := (mapPuncture e hx U).continuous
  continuous_invFun := (e.symm.continuousOn.comp_continuous continuous_subtypeVal
    (fun y : Puncture (e x) U ↦ h y.property.1)).subtype_mk _

/-- A local link at the image of a point in a chart pulls back to a local link at that point. -/
theorem comap (h : IsLocalLink (e x) L) : x ∈ e.source → IsLocalLink x L := by
  intro hp
  obtain ⟨U, hU, d, hd⟩ := h
  refine ⟨_, preimage_mem e hU hp, d.comp (mapPuncture e hp U), fun O hO ↦ ?_⟩
  have hO' : e.target ∩ e.symm ⁻¹' O ∈ 𝓝 (e x) :=
    inter_mem (e.open_target.mem_nhds (e.map_source hp)) (e.tendsto_symm hp hO)
  obtain ⟨V, hV, iV, hv, f, hf⟩ := hd _ hO'
  have hvt : V ⊆ e.target := fun _ hy ↦ (hv hy).1
  refine ⟨_, preimage_mem e hV hp, fun _ hy ↦ ⟨hy.1, iV hy.2⟩, ?_,
    (punctureEquiv e hp hvt).toHomotopyEquiv.trans f, ?_⟩
  · intro y hy
    have hyo : e.symm (e y) ∈ O := (hv hy.2).2
    rwa [e.left_inv hy.1] at hyo
  · change f.toFun.comp _ = _
    rw [hf]
    rfl

end IsLocalLink

end TopologyByExample.PL
