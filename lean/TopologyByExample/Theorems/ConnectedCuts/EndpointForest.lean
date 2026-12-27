/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.SelectedCuts

/-!
# Finite-component obstruction for the endpoint cut map

Quasicomponents may be used as vertices without any topology on their
quotient. Continuous binary potentials automatically respect these
identifications. The edge labels are all the nonzero vectors, with their
usual test subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {X : Type*}

variable [TopologicalSpace X]

/-- Points with the same values for all continuous binary potentials. -/
def SameVertex (x y : X) : Prop :=
  ∀ g : X → Scalar, Continuous g → g x = g y

theorem sameVertex_iff {x y : X} :
    SameVertex x y ↔ ∀ U : Set X, IsClopen U → (x ∈ U ↔ y ∈ U) := by
  classical
  constructor
  · intro h U hu
    have he := h _ (label_continuous hu)
    rw [label_apply, label_apply] at he
    by_cases hx : x ∈ U <;> by_cases hy : y ∈ U <;> simp_all
  · intro h g hg
    obtain ⟨U, hu, rfl⟩ := label_repr hg
    rw [label_apply, label_apply]
    simp only [h U hu]

/-- The network on the quasicomponents of a labelled endpoint space. -/
def endpointNetwork (p q : Coordinate → X) : Network X Coordinate where
  p := p
  q := q
  tag := Subtype.val
  inj := Subtype.val_injective
  tie := SameVertex

variable {p q : Coordinate → X}

theorem carries_iff : (endpointNetwork p q).Carries ↔ (subgroup : Set Bits) ⊆ cutSet p q := by
  constructor
  · rintro h _ ⟨u, hu, rfl⟩
    obtain ⟨g, hg, _, he⟩ := h u hu
    exact ⟨g, hg, funext he⟩
  intro h u hu
  obtain ⟨g, hg, he⟩ := h (show restriction u ∈ subgroup from ⟨u, hu, rfl⟩)
  exact ⟨g, hg, (fun _ _ h ↦ h _ hg), fun i ↦ congrFun he i⟩

theorem kernel_iff : (endpointNetwork p q).Kernel ↔ ConstantKernel p q :=
  ⟨fun h g hg ↦ h g hg (fun _ _ h ↦ h _ hg), fun h g hg _ ↦ h g hg⟩

theorem endpoint_small_cut {R : Set X} (h : (endpointNetwork p q).SmallCut R) :
    ∃ g ∈ cutSet p q, g ≠ 0 ∧ (support g).encard ≤ 2 ∧
      support g ⊆ p ⁻¹' (endpointNetwork p q).selected R := by
  obtain ⟨u, hu, _, h₁, h₂, h₃⟩ := h
  exact ⟨delta p q u, ⟨u, hu, rfl⟩, h₁, h₂, h₃⟩

variable [FrechetUrysohnSpace X]

/-- The finite-selection theorem for the usual cut map. -/
theorem finite_selection_cut (hh : (subgroup : Set Bits) ⊆ cutSet p q)
    (hk : ConstantKernel p q) {R : Set X} (hf : R.Finite)
    (hd : Dense ((endpointNetwork p q).selected R)) :
    ∃ g ∈ cutSet p q, g ≠ 0 ∧ (support g).encard ≤ 2 ∧
      support g ⊆ p ⁻¹' (endpointNetwork p q).selected R :=
  endpoint_small_cut ((carries_iff.mpr hh).selected_cut (kernel_iff.mpr hk) hf hd)

/-- A dense single component suffices even without a constant kernel. -/
theorem dense_component_cut (hh : (subgroup : Set Bits) ⊆ cutSet p q)
    {r : X} (hd : Dense ((endpointNetwork p q).part r)) :
    ∃ g ∈ cutSet p q, g ≠ 0 ∧ (support g).encard ≤ 2 ∧
      support g ⊆ p ⁻¹' (endpointNetwork p q).selected {r} :=
  endpoint_small_cut ((carries_iff.mpr hh).dense_component_cut hd)

/-- No finite selection can be dense when the cut image is free of finite supports. -/
theorem no_dense_finite_selection (hh : (subgroup : Set Bits) ⊆ cutSet p q)
    (hk : ConstantKernel p q) (hc : ∀ g ∈ cutSet p q, (support g).Finite → g = 0)
    {R : Set X} (hf : R.Finite) : ¬ Dense ((endpointNetwork p q).selected R) := by
  intro hd
  obtain ⟨g, hg, hn, he, _⟩ := finite_selection_cut hh hk hf hd
  exact hn (hc _ hg ((encard_le_coe_iff (k := 2)).mp (by simpa using he)).1)

end TopologyByExample.ConnectedCuts.Boolean
