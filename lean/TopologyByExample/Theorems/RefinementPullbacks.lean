/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
import Mathlib.Tactic.TypeStar

/-!
# Pulling open refinements back to retracts

Given continuous maps `s : Y → X` and `r : X → Y`, pull an open cover of `Y` back
along `r`, refine it on `X`, then pull the refinement back along `s`. To refine the
original cover it suffices that `y` specialises to `r (s y)` for each `y`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {s : Y → X} {r : X → Y}

private def HasOpenRefinement (P : Set (Set X) → Prop) (U : Set (Set X)) : Prop :=
  ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧ P V ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u

private theorem pull_refinement (hs : Continuous s) (hr : Continuous r)
    (h : ∀ y, y ⤳ r (s y)) {P : Set (Set X) → Prop} {Q : Set (Set Y) → Prop}
    (hp : ∀ V, P V → Q (preimage s '' V))
    (U : Set (Set Y)) (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ)
    (href : (∀ u ∈ preimage r '' U, IsOpen u) → ⋃₀ (preimage r '' U) = univ →
      HasOpenRefinement P (preimage r '' U)) : HasOpenRefinement Q U := by
  obtain ⟨V, hv, hV, hpV, hVU⟩ := href
    (forall_mem_image.mpr fun u hu ↦ (ho u hu).preimage hr)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨preimage s '' V, forall_mem_image.mpr fun v hv' ↦ (hv v hv').preimage hs,
    by rw [sUnion_image, ← preimage_sUnion, hV, preimage_univ], hp V hpV, ?_⟩
  rintro _ ⟨v, hv', rfl⟩
  obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv'
  exact ⟨u, hu, fun y hy ↦ (h y).mem_open (ho u hu) (hvu hy)⟩

private theorem locallyFinite_pullback (hs : Continuous s) (V : Set (Set X))
    (h : LocallyFinite (fun v : V ↦ (v : Set X))) :
    LocallyFinite (fun w : preimage s '' V ↦ (w : Set Y)) := by
  rw [image_eq_range]
  exact (h.preimage_continuous hs).on_range

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem pointFinite_pullback (s : Y → X) (V : Set (Set X))
    (h : ∀ x, {v : V | x ∈ (v : Set X)}.Finite) (y : Y) :
    {w : preimage s '' V | y ∈ (w : Set Y)}.Finite := by
  refine ((h (s y)).image (fun v : V ↦ s ⁻¹' (v : Set X))).of_injOn
    (f := Subtype.val) ?_ Subtype.val_injective.injOn
  rintro ⟨_, v, hv, rfl⟩ hy
  exact ⟨⟨v, hv⟩, hy, rfl⟩

/-- Paracompactness transfers when each point specialises to its image under the composite. -/
theorem paracompactSpace_of_specializes [hX : ParacompactSpace X]
    (hs : Continuous s) (hr : Continuous r) (h : ∀ y, y ⤳ r (s y)) : ParacompactSpace Y :=
  paracompactSpace_iff_sets.mpr fun U ho hc ↦
    pull_refinement hs hr h (locallyFinite_pullback hs) U ho hc
      (paracompactSpace_iff_sets.mp hX _)

/-- Countable paracompactness transfers under the same specialisation hypothesis. -/
theorem countablyParacompactSpace_of_specializes [hX : CountablyParacompactSpace X]
    (hs : Continuous s) (hr : Continuous r) (h : ∀ y, y ⤳ r (s y)) :
    CountablyParacompactSpace Y :=
  ⟨fun U hu ho hc ↦ pull_refinement hs hr h (locallyFinite_pullback hs) U ho hc
    (hX.locallyFinite_refinement _ (hu.image _))⟩

/-- Metacompactness transfers when each point specialises to its image under the composite. -/
theorem metacompactSpace_of_specializes [hX : MetacompactSpace X]
    (hs : Continuous s) (hr : Continuous r) (h : ∀ y, y ⤳ r (s y)) : MetacompactSpace Y :=
  ⟨fun U ho hc ↦ pull_refinement hs hr h (pointFinite_pullback s) U ho hc
    (hX.pointFinite_refinement _)⟩

/-- Countable metacompactness transfers under the same specialisation hypothesis. -/
theorem countablyMetacompactSpace_of_specializes [hX : CountablyMetacompactSpace X]
    (hs : Continuous s) (hr : Continuous r) (h : ∀ y, y ⤳ r (s y)) :
    CountablyMetacompactSpace Y :=
  ⟨fun U hu ho hc ↦ pull_refinement hs hr h (pointFinite_pullback s) U ho hc
    (hX.pointFinite_refinement _ (hu.image _))⟩

/-- Paracompactness passes to a continuous retract. -/
theorem paracompactSpace_of_retract [ParacompactSpace X]
    (hs : Continuous s) (hr : Continuous r) (hrs : Function.LeftInverse r s) : ParacompactSpace Y :=
  paracompactSpace_of_specializes hs hr fun y ↦ specializes_of_eq (hrs y).symm

/-- Countable paracompactness passes to a continuous retract. -/
theorem countablyParacompactSpace_of_retract [CountablyParacompactSpace X]
    (hs : Continuous s) (hr : Continuous r) (hrs : Function.LeftInverse r s) :
    CountablyParacompactSpace Y :=
  countablyParacompactSpace_of_specializes hs hr fun y ↦ specializes_of_eq (hrs y).symm

/-- Metacompactness passes to a continuous retract. -/
theorem metacompactSpace_of_retract [h : MetacompactSpace X] {s : Y → X} {r : X → Y}
    (hs : Continuous s) (hr : Continuous r) (hrs : Function.LeftInverse r s) : MetacompactSpace Y :=
  metacompactSpace_of_specializes hs hr fun y ↦ specializes_of_eq (hrs y).symm

/-- Countable metacompactness passes to a continuous retract. -/
theorem countablyMetacompactSpace_of_retract [h : CountablyMetacompactSpace X]
    {s : Y → X} {r : X → Y} (hs : Continuous s) (hr : Continuous r)
    (hrs : Function.LeftInverse r s) : CountablyMetacompactSpace Y :=
  countablyMetacompactSpace_of_specializes hs hr fun y ↦ specializes_of_eq (hrs y).symm

end TopologyByExample
