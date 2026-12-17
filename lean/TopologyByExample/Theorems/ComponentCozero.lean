/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompleteProperties
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
public import TopologyByExample.Theorems.StronglyConnectedHomology

/-!
# Real functions on open components

A continuous real function is constant on connected sets if disjoint zero sets have
clopen separators. In an F-space it is constant on paths. When the corresponding components
are open, every cozero set is clopen.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A clopen separator of two distinct fibres would disconnect the given set. -/
theorem eq_on_preconnected_of_stronglyZeroDimensional [StronglyZeroDimensionalSpace X]
    {f : X → ℝ} (hf : Continuous f) {s : Set X} (hs : IsPreconnected s)
    {x y : X} (hx : x ∈ s) (hy : y ∈ s) : f x = f y := by
  by_contra h
  have hz (a : ℝ) : ZeroSets.IsZeroSet {z | f z = a} :=
    ⟨fun z ↦ f z - a, hf.sub continuous_const, by ext; simp [sub_eq_zero]⟩
  have hd : Disjoint {z | f z = f x} {z | f z = f y} :=
    disjoint_left.mpr fun _ h₁ h₂ ↦ h ((Eq.symm h₁).trans h₂)
  obtain ⟨u, hu, ha, hb⟩ := StronglyZeroDimensionalSpace.out _ _ (hz _) (hz _) hd
  obtain ⟨_, _, hz₁, hz₂⟩ := hs u uᶜ hu.isOpen hu.isClosed.isOpen_compl
    (by simp) ⟨x, hx, ha rfl⟩ ⟨y, hy, hb rfl⟩
  exact hz₂ hz₁

/-- Strong zero-dimensionality makes every cozero set clopen when components are open. -/
theorem basicallyDisconnected_of_openComponents [StronglyZeroDimensionalSpace X]
    (h : LocalHomotopy.OpenComponents X) : BasicallyDisconnectedSpace X := by
  apply SatF.basicallyDisconnected_of_locallyConstant
  intro f hf
  rw [IsLocallyConstant.iff_eventually_eq]
  intro x
  obtain ⟨s, hs, hc⟩ := h x
  filter_upwards [hs] with y hy
  exact eq_on_preconnected_of_stronglyZeroDimensional hf hc.isPreconnected hy (mem_of_mem_nhds hs)

/-- An F-space with open path components is basically disconnected. -/
theorem basicallyDisconnected_of_openPathComponents [FSpace X]
    (h : LocalHomotopy.OpenPathComponents X) : BasicallyDisconnectedSpace X := by
  apply SatF.basicallyDisconnected_of_locallyConstant
  intro f hf
  rw [IsLocallyConstant.iff_eventually_eq]
  intro x
  obtain ⟨s, hs, hc⟩ := h x
  filter_upwards [hs] with y hy
  have hj := (hc.joinedIn y hy x (mem_of_mem_nhds hs)).joined
  exact le_antisymm (le_of_not_gt fun hlt ↦ SatH.false_of_joined_lt ⟨f, hf⟩ hlt hj.symm)
    (le_of_not_gt fun hlt ↦ SatH.false_of_joined_lt ⟨f, hf⟩ hlt hj)

end TopologyByExample
