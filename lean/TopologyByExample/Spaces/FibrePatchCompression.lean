/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchExtent
public import TopologyByExample.Spaces.FibrePatchCollapse
public import TopologyByExample.Spaces.RealExtensions

/-!
# Submetrizability is detected by the labels

A continuous metric injection of the labels combines with the code.
In the reverse direction restrict a separable compression to one
full fibre where it is continuous on the original label topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.Carrier

open Set Function Topology TopologicalSpace

variable {Y : Type} [t : TopologicalSpace Y] (D : Carrier Y)

theorem combine {Z : Type*} [TopologicalSpace Z] [MetrizableSpace Z]
    {f : Y → Z} (hf : Continuous f) (hi : Injective f) : SubmetrizableSpace D.Space := by
  have hp := D.system.continuous_code.comp D.embedding.continuous
  have hq := hf.comp (D.system.continuous_label.comp D.embedding.continuous)
  apply RealExtension.submetrizableSpace_of_continuous_injective (hp.prodMk hq)
  intro x y h
  exact Subtype.ext (System.Space.ext (Prod.ext (Prod.mk.inj h).1 (hi (Prod.mk.inj h).2)))

theorem of_submetrizable (h : SubmetrizableSpace Y) : SubmetrizableSpace D.Space := by
  obtain ⟨τ, hτ, hm⟩ := h.exists_metrizable_le
  exact @combine _ t D Y τ hm id (continuous_id_of_le hτ) injective_id

variable [Countable Y] [FirstCountableTopology Y] [Nontrivial Y]

theorem reflect (h : D.system.Rich) {Z : Type*} [TopologicalSpace Z] [MetrizableSpace Z]
    [SeparableSpace Z] {f : D.Space → Z} (hf : Continuous f) (hi : Injective f) :
    SubmetrizableSpace Y := by
  classical
  let := pseudoMetrizableSpaceUniformity Z
  have := pseudoMetrizableSpaceUniformity_countably_generated Z
  have := UniformSpace.secondCountable_of_separable Z
  obtain ⟨b, hb, _⟩ := outside D.many countable_empty
  obtain ⟨w⟩ := (inferInstance : Nonempty Y)
  let g := fun x ↦ if hx : x ∈ D.region then f ⟨x, hx⟩ else f ⟨_, hb w⟩
  have hg : ContinuousOn g D.region := by
    rw [continuousOn_iff_continuous_domRestrict]
    have he : D.region.domRestrict g = f := funext fun x ↦ dite_eq_left x.property
    exact he.symm ▸ hf
  obtain ⟨a, ha, hn⟩ := outside D.many (h.discontinuities D.closed hg)
  have hc : Continuous fun y ↦ g (D.system.point (a, y)) :=
    Classical.byContradiction fun e ↦ hn ⟨ha, e⟩
  apply RealExtension.submetrizableSpace_of_continuous_injective hc
  intro x y e
  simp only [g, dite_eq_left (ha x), dite_eq_left (ha y)] at e
  exact congrArg Prod.snd (D.system.point.injective (congrArg Subtype.val (hi e)))

/-- The exact submetrizability criterion for rich systems. -/
theorem submetrizable_iff (h : D.system.Rich) :
    SubmetrizableSpace D.Space ↔ SubmetrizableSpace Y := by
  refine ⟨fun hm ↦ ?_, D.of_submetrizable⟩
  obtain ⟨τ, hτ, hm', hs⟩ := (D.compression h hm).exists_topology
  exact @reflect _ _ D _ _ _ h D.Space τ hm' hs id (continuous_id_of_le hτ) injective_id

end TopologyByExample.FibrePatches.Carrier
