/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Coordinates
public import Mathlib.Topology.Connected.LocallyPathConnected
import TopologyByExample.Spaces.Circle
import Mathlib.Tactic.Linarith

/-!
# Paths in the fibres of the thickened parameter space

Each coordinate has two possible fibres, a cylinder and its closed
embedded circle. At each point of the cylinder, nearby points can
be joined to it inside any prescribed neighbourhood. When the nearby
point lies on the circle, the joining path can stay on the circle as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.GateRigid

open Gate

local instance : LocallyPathConnectedSpace Circle := Circle.locallyPathConnectedSpace

/-- The rim is an embedded copy of the circle in the full cell. -/
theorem isClosedEmbedding_rim : IsClosedEmbedding rim :=
  continuous_rim.isClosedEmbedding fun _ _ h ↦ Subtype.ext (congrArg Prod.snd h)

/-- The rim is exactly the locus of the square relation. -/
theorem mem_range_rim (m : Cell) : m ∈ range rim ↔ (m.1 : ℂ) = m.2 ^ 2 := by
  constructor
  · rintro ⟨z, rfl⟩
    rfl
  intro h
  have hn : ‖m.2‖ ^ 2 = 1 := by
    rw [← norm_pow, ← h]
    exact Circle.norm_coe _
  have hn' : ‖m.2‖ = 1 := by
    rcases sq_eq_one_iff.mp hn with hm | hm
    · exact hm
    · linarith [norm_nonneg m.2]
  exact ⟨⟨m.2, mem_sphere_zero_iff_norm.mpr hn'⟩, Prod.ext (Subtype.ext h.symm) rfl⟩

/-- The possible values of one additional coordinate at a given parameter. -/
def fibre (j : Index) (x : Parameters) := {m : Cell | Allowed j x m}

theorem fibre_of_inside {j : Index} {x : Parameters} (h : Inside j x) : fibre j x = univ :=
  eq_univ_iff_forall.mpr fun _ ↦ Or.inl h

theorem fibre_of_outside {j : Index} {x : Parameters} (h : ¬Inside j x) :
    fibre j x = range rim := by
  ext m
  exact (or_iff_right h).trans (mem_range_rim m).symm

theorem isPathConnected_fibre (j : Index) (x : Parameters) : IsPathConnected (fibre j x) := by
  by_cases h : Inside j x
  · rw [fibre_of_inside h]
    exact isPathConnected_univ
  rw [fibre_of_outside h]
  exact isPathConnected_range continuous_rim

private theorem near_rim {m : Cell} {V : Set Cell} (hv : V ∈ 𝓝 m) :
    ∀ᶠ m' in 𝓝 m, m' ∈ range rim → JoinedIn (V ∩ range rim) m' m := by
  by_cases h : m ∈ range rim
  · obtain ⟨z, rfl⟩ := h
    have hp := pathComponentIn_mem_nhds (continuous_rim.continuousAt.preimage_mem_nhds hv)
    rw [isClosedEmbedding_rim.isEmbedding.isInducing.nhds_eq_comap, mem_comap] at hp
    obtain ⟨U, hu, hs⟩ := hp
    filter_upwards [hu] with m' hm' h
    obtain ⟨z', rfl⟩ := h
    have hj : JoinedIn (rim ⁻¹' V) z z' := hs hm'
    exact (hj.symm.map continuous_rim.continuousOn).mono <| by
      rintro _ ⟨z'', hz'', rfl⟩
      exact ⟨hz'', mem_range_self _⟩
  filter_upwards [isClosedEmbedding_rim.isClosed_range.isOpen_compl.mem_nhds h] with _ hm h'
  exact (hm h').elim

/-- Nearby points can be joined within their own allowed fibres to the
centre of the neighbourhood, even when the fibre size changes. -/
theorem near_fibre {m : Cell} {V : Set Cell} (hv : V ∈ 𝓝 m) :
    ∀ᶠ m' in 𝓝 m, ∀ j x, m' ∈ fibre j x → JoinedIn (V ∩ fibre j x) m' m := by
  filter_upwards [pathComponentIn_mem_nhds hv, near_rim hv] with m' h h' j x hx
  by_cases hi : Inside j x
  · rw [fibre_of_inside hi, inter_univ]
    exact (show JoinedIn V m m' from h).symm
  rw [fibre_of_outside hi] at hx ⊢
  exact h' hx

end TopologyByExample.GateRigid
