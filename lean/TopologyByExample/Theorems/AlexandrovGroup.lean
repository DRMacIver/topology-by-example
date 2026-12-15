/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Alexandrov-discrete topological groups are extremally disconnected

In any Alexandrov-discrete topological group `G`, the intersection `H` of all open neighbourhoods
of `1` is an open subgroup of `G`, hence clopen. Every open set is a union of left cosets of `H`,
so every open set is also closed; in particular, the closure of every open set is open, so `G` is
extremally disconnected.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- In an Alexandrov-discrete topological group, every open set is closed. -/
theorem isClosed_of_isOpen_of_alexandrovDiscrete_isTopologicalGroup
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [AlexandrovDiscrete G]
    {U : Set G} (hUo : IsOpen U) : IsClosed U := by
  let H : Set G := ⋂₀ {V : Set G | IsOpen V ∧ (1 : G) ∈ V}
  have hHo : IsOpen H := isOpen_sInter fun _ h ↦ h.1
  have h1H : (1 : G) ∈ H := mem_sInter.mpr fun _ h ↦ h.2
  have hHsub : ∀ V : Set G, IsOpen V → (1 : G) ∈ V → H ⊆ V := fun V hVo h1V ↦
    sInter_subset_of_mem ⟨hVo, h1V⟩
  have hHinv : ∀ x ∈ H, x⁻¹ ∈ H := by
    intro x hx
    have hV : IsOpen (Inv.inv ⁻¹' H) := hHo.preimage continuous_inv
    have h1V : (1 : G) ∈ Inv.inv ⁻¹' H := by simpa using h1H
    exact hHsub _ hV h1V hx
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro g hg
  let C : Set G := (fun x ↦ g⁻¹ * x) ⁻¹' H
  have hCo : IsOpen C := hHo.preimage (continuous_const.mul continuous_id)
  have hgC : g ∈ C := by simpa [C] using h1H
  refine mem_of_superset (hCo.mem_nhds hgC) fun y hy hyU ↦ ?_
  have hU'o : IsOpen ((fun x ↦ y * x) ⁻¹' U) := hUo.preimage (continuous_const.mul continuous_id)
  have h1U' : (1 : G) ∈ (fun x ↦ y * x) ⁻¹' U := by simpa using hyU
  have hinv_mem : y⁻¹ * g ∈ H := by
    have h1 : (g⁻¹ * y)⁻¹ ∈ H := hHinv _ hy
    simpa [mul_inv_rev] using h1
  have hgU : y * (y⁻¹ * g) ∈ U := hHsub _ hU'o h1U' hinv_mem
  simp only [mul_inv_cancel_left] at hgU
  exact hg hgU

/-- Every Alexandrov-discrete topological group is extremally disconnected. -/
theorem extremallyDisconnected_of_alexandrovDiscrete_isTopologicalGroup
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [AlexandrovDiscrete G] :
    ExtremallyDisconnected G where
  open_closure U hUo := by
    rw [(isClosed_of_isOpen_of_alexandrovDiscrete_isTopologicalGroup hUo).closure_eq]
    exact hUo

end TopologyByExample
