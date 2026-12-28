/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWWedgeSummands
public import TopologyByExample.Theorems.FixedPointFiniteOverlap

/-!
# Pointed contractions on the summands of a closed wedge

A connected set meeting both sides contains their common point. Thus
collapsing one summand onto that point preserves any connected set
meeting the other side, so pointed neighbourhood contractions descend.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.WedgeAt

open scoped unitInterval

variable {X : Type} [TopologicalSpace X] {A B : Set X} {x : X}

/-- Every point admits an open neighbourhood contracting to it relative
to that point. -/
@[expose] def HasPointedNeighborhoods (X : Type) [TopologicalSpace X] : Prop :=
  ∀ z : X, ∃ U : Set X, IsOpen U ∧ ∃ hz : z ∈ U, Nonempty (PointedContraction (⟨z, hz⟩ : U))

private theorem connected_of_contraction {U : Set X} {a : U} (c : PointedContraction a) :
    IsPreconnected U := by
  suffices IsPathConnected U from this.isConnected.isPreconnected
  refine ⟨a, a.property, ?_⟩
  intro y hy
  let z : U := ⟨y, hy⟩
  refine ⟨⟨⟨fun t ↦ (c.map (t, z)).val, by fun_prop⟩, ?_, ?_⟩, fun t ↦ (c.map (t, z)).property⟩
  · exact congrArg Subtype.val (c.start z)
  · exact congrArg Subtype.val (c.finish z)

/-- A closed summand inherits the fixed-point property and pointed
neighbourhood contractions. -/
theorem summand_neighborhoods [FixedPointProperty X] (h : HasPointedNeighborhoods X)
    (ha : IsClosed A) (hb : IsClosed B) (hu : A ∪ B = univ)
    (hx : x ∈ A) (hi : ∀ z ∈ A, z ∈ B → z = x) :
    FixedPointProperty A ∧ HasPointedNeighborhoods A := by
  classical
  let r : X → A := fun z ↦ if hz : z ∈ A then ⟨z, hz⟩ else ⟨x, hx⟩
  have ra (a : A) : r a = a := dite_eq_left a.property
  have rb (z : X) (hz : z ∈ B) : r z = ⟨x, hx⟩ := by
    by_cases h' : z ∈ A
    · exact (ra ⟨z, h'⟩).trans (Subtype.ext (hi z h' hz))
    exact dite_eq_right h'
  have cr : Continuous r := by
    rw [← continuousOn_univ, ← hu, continuousOn_union_iff_of_isClosed ha hb]
    constructor
    · rw [continuousOn_iff_continuous_domRestrict]
      have he : A.domRestrict r = id := funext ra
      rw [he]
      exact continuous_id
    exact continuousOn_const.congr (fun z hz ↦ rb z hz)
  refine ⟨FixedPointProperty.of_retraction ⟨r, cr⟩ ⟨Subtype.val, continuous_subtypeVal⟩ ra, ?_⟩
  intro a
  obtain ⟨U, ho, haU, ⟨c⟩⟩ := h a.val
  let V := (Subtype.val : A → X) ⁻¹' U
  have hr (y : U) : r y ∈ V := by
    change (r y).val ∈ U
    have hm : y.val ∈ A ∪ B := hu.symm ▸ mem_univ _
    rcases hm with h' | h'
    · exact (congrArg Subtype.val (ra ⟨y, h'⟩)).symm ▸ y.property
    rw [rb _ h']
    obtain ⟨z, hz, hzA, hzB⟩ := isPreconnected_closed_iff.mp (connected_of_contraction c)
      A B ha hb (hu.symm ▸ subset_univ U) ⟨a, haU, a.property⟩ ⟨y, y.property, h'⟩
    exact hi z hzA hzB ▸ hz
  let R : C(U, V) := ⟨fun z ↦ ⟨r z, hr z⟩, by fun_prop⟩
  let J : C(V, U) := ⟨fun z ↦ ⟨z.val.val, z.property⟩, by fun_prop⟩
  have hrj (z : V) : R (J z) = z := Subtype.ext (ra z.val)
  let v : V := ⟨a, haU⟩
  refine ⟨V, ho.preimage continuous_subtypeVal, haU,
    ⟨⟨⟨fun p ↦ R (c.map (p.1, J p.2)), by fun_prop⟩, ?_, ?_, ?_⟩⟩⟩
  · exact fun z ↦ (congrArg R (c.start (J z))).trans (hrj v)
  · exact fun z ↦ (congrArg R (c.finish (J z))).trans (hrj z)
  · exact fun t ↦ (congrArg R (c.fixed t)).trans (hrj v)

end TopologyByExample.WedgeAt
