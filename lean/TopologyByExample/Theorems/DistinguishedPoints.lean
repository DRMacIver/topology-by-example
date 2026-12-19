/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PiBases
import Mathlib.Tactic.TypeStar

/-!
# Distinguished points and fixed points of homeomorphisms

A generic point in a T_D space is isolated. A unique generic, focal, closed or isolated
point is fixed by every homeomorphism of the space to itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A generic singleton in a T_D space is open, since it is dense and locally closed. -/
theorem HasGenericPoint.isolated_of_td [TDSpace X] [h : HasGenericPoint X] :
    HasIsolatedPoint X := by
  obtain ⟨p, hp⟩ := h.out
  obtain ⟨U, Z, hU, hZ, he⟩ := TDSpace.isLocallyClosed_singleton p
  have hpZ : p ∈ Z := (show p ∈ U ∩ Z from he ▸ mem_singleton p).2
  have htop : Z = univ := eq_univ_of_forall fun x ↦ (hp x).mem_closed hZ hpZ
  refine ⟨p, ?_⟩
  rwa [he, htop, inter_univ]

/-- In a T₀ space every homeomorphism fixes the generic point, if there is one. -/
theorem HasGenericPoint.fixedPoint_of_t0 [T0Space X] [h : HasGenericPoint X] :
    HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := h.out
  refine ⟨fun e ↦ ⟨p, ?_⟩⟩
  have hep : e p ⤳ p := by
    simpa only [e.apply_symm_apply] using (hp (e.symm p)).map e.continuous
  exact (hep.antisymm (hp (e p))).eq

/-- In a T₀ space every homeomorphism fixes the focal point, if there is one. -/
theorem HasFocalPoint.fixedPoint_of_t0 [T0Space X] [h : HasFocalPoint X] :
    HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := h.out
  refine ⟨fun e ↦ ⟨p, ?_⟩⟩
  have hep : p ⤳ e p := by
    simpa only [e.apply_symm_apply] using (hp (e.symm p)).map e.continuous
  exact ((hp (e p)).antisymm hep).eq

/-- In an ultraconnected space a closed singleton meets its image under any homeomorphism. -/
theorem HasClosedPoint.fixedPoint_of_ultraconnected [UltraconnectedSpace X]
    [h : HasClosedPoint X] : HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := h.exists_isClosed
  refine ⟨fun e ↦ ⟨p, ?_⟩⟩
  have hep : IsClosed ({e p} : Set X) := by
    simpa only [image_singleton] using e.isClosedMap _ hp
  have hm := UltraconnectedSpace.closure_inter_closure_nonempty (e p) p
  rwa [hep.closure_eq, hp.closure_eq, singleton_inter_nonempty, mem_singleton_iff] at hm

/-- In a hyperconnected space an open singleton meets its image under any homeomorphism. -/
theorem HasIsolatedPoint.fixedPoint_of_hyperconnected [PreirreducibleSpace X]
    [h : HasIsolatedPoint X] : HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := h.exists_isOpen_singleton
  refine ⟨fun e ↦ ⟨p, ?_⟩⟩
  have hep : IsOpen ({e p} : Set X) := by
    simpa only [image_singleton] using e.isOpenMap _ hp
  exact singleton_inter_nonempty.mp
    (nonempty_preirreducible_inter hep hp (singleton_nonempty _) (singleton_nonempty _))

/-- An isolated point in a hyperconnected space gives a one-element π-base. -/
theorem HasIsolatedPoint.countablePiWeight_of_hyperconnected [PreirreducibleSpace X]
    [h : HasIsolatedPoint X] : CountablePiWeight X := by
  obtain ⟨p, hp⟩ := h.exists_isOpen_singleton
  refine CountablePiWeight.of_isolated (countable_singleton p) fun u hu hn ↦ ?_
  obtain ⟨x, hxp, hx⟩ := nonempty_preirreducible_inter hp hu (singleton_nonempty p) hn
  exact ⟨x, hxp, hx, (mem_singleton_iff.mp hxp).symm ▸ hp⟩

/-- With open orbits, every isolated singleton is closed. -/
theorem OpenOrbitsSpace.isClosed_of_isOpen_singleton [OpenOrbitsSpace X] {p : X}
    (hp : IsOpen ({p} : Set X)) : IsClosed ({p} : Set X) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  by_cases h : ∃ e : X ≃ₜ X, e y = p
  · obtain ⟨e, rfl⟩ := h
    refine ⟨{y}, singleton_subset_iff.mpr hy, ?_, rfl⟩
    simpa only [image_singleton, e.symm_apply_apply] using e.symm.isOpenMap _ hp
  · exact ⟨_, fun z hz he ↦ h ((mem_singleton_iff.mp he) ▸ hz), OpenOrbitsSpace.out y,
      Homeomorph.refl X, rfl⟩

/-- An isolated point is a closed point in a space with open orbits. -/
theorem OpenOrbitsSpace.hasClosedPoint_of_isolated [OpenOrbitsSpace X]
    [h : HasIsolatedPoint X] : HasClosedPoint X := by
  obtain ⟨p, hp⟩ := h.exists_isOpen_singleton
  exact ⟨p, isClosed_of_isOpen_singleton hp⟩

end TopologyByExample
