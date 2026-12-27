/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionCategory
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.Lemmas

/-!
# A criterion for openness of the homeomorphism orbits

Suppose a Baire space has Baire measurable orbits. Each nonmeagre orbit
is comeagre on a neighbourhood of each of its points. If this holds for
all orbits, those neighbourhoods must be contained in the orbits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

variable {X : Type*} [TopologicalSpace X]

/-- A nonmeagre orbit with the property of Baire is comeagre near each of
its points. -/
theorem orbit_comeagre {x : X} (hb : BaireMeasurableSet (orbit ⁻¹' {orbit x}))
    (hn : ¬IsMeagre (orbit ⁻¹' {orbit x})) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ᶠ z in residual X, z ∈ U → orbit z = orbit x := by
  obtain ⟨V, hv, he⟩ := hb.residualEq_isOpen
  rw [eventuallyEqSet_iff] at he
  have hm : ∃ y ∈ V, orbit y = orbit x := by
    by_contra h
    apply hn
    filter_upwards [he] with y hy
    exact fun hq ↦ h ⟨y, hy.mp hq, hq⟩
  obtain ⟨y, hy, hxy⟩ := hm
  obtain ⟨e, h⟩ := orbit_eq_iff.mp hxy.symm
  refine ⟨e ⁻¹' V, hv.preimage e.continuous, show e x ∈ V from h.symm ▸ hy, ?_⟩
  have ht := tendsto_residual_of_isOpenMap e.continuous e.isOpenMap
  filter_upwards [ht.eventually he] with z hz
  intro hzv
  exact (orbit_apply e z).symm.trans (hz.mpr hzv)

/-- In a Baire space with Baire measurable orbits, the orbits are open if
and only if none of them is meagre. -/
theorem openOrbits_iff_no_meagre_orbit [BaireSpace X]
    (hb : ∀ x : X, BaireMeasurableSet (orbit ⁻¹' {orbit x})) :
    OpenOrbitsSpace X ↔ ¬ HasMeagreOrbit X := by
  constructor
  · rintro h ⟨q, hq⟩
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    refine not_isMeagre_of_isOpen (h.out x) ⟨x, Homeomorph.refl X, rfl⟩ (hq.mono ?_)
    exact fun y hy ↦ (orbit_eq_iff.mpr hy).symm
  intro h
  choose U ho hu hr using fun x ↦ orbit_comeagre (hb x) (fun hm ↦ h ⟨orbit x, hm⟩)
  refine ⟨fun x ↦ isOpen_iff_mem_nhds.mpr ?_⟩
  intro y hy
  apply mem_of_superset ((ho y).mem_nhds (hu y))
  intro z hz
  have he : orbit y = orbit z := by
    by_contra hn
    apply not_isMeagre_of_isOpen ((ho y).inter (ho z)) ⟨z, hz, hu z⟩
    filter_upwards [hr y, hr z] with w hyw hzw
    exact fun hw ↦ hn ((hyw hw.1).symm.trans (hzw hw.2))
  exact orbit_eq_iff.mp ((orbit_eq_iff.mpr hy).trans he)

end TopologyByExample.OrbitRepetition
