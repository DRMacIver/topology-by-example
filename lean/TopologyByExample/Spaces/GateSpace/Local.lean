/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Target

/-!
# Local path connectivity of the gate space

Around the apex use the radial contraction. Along the positive trunk
all nearby points move to a common point of the trunk. Elsewhere nearby
points first move to the prescribed radius, height and labels. Their
endpoints can then be joined by varying only the base coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateSpace

open Gate Motion

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  [Nonempty B] {π : C(B, Parameters)} {x : X π} {U : Set (X π)}

theorem near_apex (hu : U ∈ 𝓝 (apex π)) : pathComponentIn U (apex π) ∈ 𝓝 (apex π) := by
  obtain ⟨δ, hd, h⟩ := nhds_apex π hu
  have ho := (continuous_radius π).continuousAt.eventually
    (gt_mem_nhds ((radius_apex π).trans_lt hd))
  filter_upwards [ho] with y hy
  exact ⟨⟨⟨fun t ↦ scale y t, (continuous_scale π).comp
    (continuous_const.prodMk continuous_id)⟩, scale_zero y, scale_one y⟩,
    fun t ↦ h _ ((scale_le y t).trans_lt hy)⟩

theorem near_trunk (hx : x ≠ apex π) (hh : height x = 1) (ho : IsOpen U) (hu : x ∈ U) :
    pathComponentIn U x ∈ 𝓝 x := by
  obtain ⟨u, -, h⟩ := small_walk hx ho hu
  obtain ⟨e, he⟩ := h.self_of_nhds
  have hp := joined_walk ⟨x, e⟩ he
  rw [walk_end_trunk e hh] at hp
  filter_upwards [h] with y hy
  obtain ⟨e', he'⟩ := hy
  have hq := joined_walk ⟨y, e'⟩ he'
  rw [walk_end_trunk e' hh] at hq
  exact hp.trans hq.symm

variable [LocallyPathConnectedSpace B]

theorem near_base (hx : x ≠ apex π) (hh : height x < 1) (ho : IsOpen U) (hu : x ∈ U) :
    pathComponentIn U x ∈ 𝓝 x := by
  obtain ⟨u, h', h⟩ := small_walk hx ho hu
  obtain ⟨e, he⟩ := h.self_of_nhds
  have hc := mem_of_mem_nhds (compatible_mem hx h')
  have hp := joined_walk ⟨x, e⟩ he
  rw [walk_end e hc, target_self hc] at hp
  have hf := pathComponentIn_mem_nhds (good_mem hx h' (ho.mem_nhds hp.target_mem))
  filter_upwards [h, (continuousAt_base hx hh).preimage_mem_nhds hf] with y hy hb
  obtain ⟨e', he'⟩ := hy
  exact (hp.trans (joined_targets e' hb)).trans (joined_walk ⟨y, e'⟩ he').symm

/-- Local path connectivity passes from the parameter space to the entire gate space. -/
theorem locallyPathConnectedSpace (π : C(B, Parameters)) : LocallyPathConnectedSpace (X π) := by
  refine locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr fun x U ho hu ↦ ?_
  by_cases hx : x = apex π
  · subst x
    exact near_apex (ho.mem_nhds hu)
  rcases (height_mem x).2.lt_or_eq with hh | hh
  · exact near_base hx hh ho hu
  exact near_trunk hx hh ho hu

/-- The open puncture inherits local path connectivity. -/
theorem puncture_locallyPathConnectedSpace (π : C(B, Parameters)) :
    LocallyPathConnectedSpace ↥({apex π}ᶜ : Set (X π)) := by
  have := locallyPathConnectedSpace π
  exact isClosed_singleton.isOpen_compl.locallyPathConnectedSpace

end TopologyByExample.GateSpace
