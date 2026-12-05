/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCHCarrierConnected

/-!
# The constructed CH carrier with compact coloring witnesses

This module assembles the actual carrier and its properties under CH.
It is the planar ingredient of the complete metric counterexample, not yet
the complete metric space itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Conj5Carrier

open MillerPlane

namespace CantorPiece

variable {D : Set carrier} (C : CantorPiece D)

instance : Nonempty C.points := C.nonempty.to_subtype

instance : CompactSpace C.points := isCompact_iff_compactSpace.mp C.compact

instance : TotallyDisconnectedSpace C.points :=
  totallyDisconnectedSpace_subtype_iff.mpr C.disconnected

instance : PerfectSpace C.points := by
  constructor
  rw [preperfect_iff_nhds]
  intro x _ U hU
  obtain ⟨V, hV, hVU⟩ := (mem_nhds_subtype C.points x U).mp hU
  obtain ⟨y, ⟨hyV, hyC⟩, hyx⟩ :=
    preperfect_iff_nhds.mp C.perfect.preperfect x.val x.property V hV
  exact ⟨⟨y, hyC⟩, ⟨hVU hyV, mem_univ _⟩, fun he ↦ hyx (congrArg Subtype.val he)⟩

/-- The core points within the Cantor piece. -/
def coreTrace : Set C.points := (Subtype.val : C.points → carrier) ⁻¹' D

/-- The core trace is dense in the Cantor piece. -/
theorem dense_coreTrace : Dense C.coreTrace := by
  apply IsInducing.subtypeVal.dense_iff.mpr
  intro x
  have he : (Subtype.val : C.points → carrier) '' C.coreTrace = D ∩ C.points := by
    ext p
    constructor
    · rintro ⟨q, hq, rfl⟩
      exact ⟨hq, q.property⟩
    · intro hp
      exact ⟨⟨p, hp.2⟩, hp.1, rfl⟩
  rw [he]
  exact C.dense_trace x.property

/-- The core trace is countable whenever the core is countable. -/
theorem countable_coreTrace (hD : D.Countable) : C.coreTrace.Countable :=
  hD.preimage Subtype.val_injective

end CantorPiece

/-- A fixed actual choice of the countable dense independent core. -/
def core : Core := Classical.choice nonempty_core

/-- The coloring enumeration supplied by CH. -/
def colorEnumeration (hCH : continuum.{0} = aleph 1) : OmegaOne → Coloring core.points :=
  (exists_color_enumeration core hCH).choose

/-- The trace enumeration supplied by CH. -/
def traceEnumeration (hCH : continuum.{0} = aleph 1) : OmegaOne → GoodTrace core.points :=
  (exists_trace_enumeration core hCH).choose

/-- The actual planar carrier produced under CH. -/
def constructedSet (hCH : continuum.{0} = aleph 1) : Set carrier :=
  carrierSet core (colorEnumeration hCH) (traceEnumeration hCH)

/-- The fixed core is contained in the constructed carrier. -/
theorem core_subset_constructedSet (hCH : continuum.{0} = aleph 1) :
    core.points ⊆ constructedSet hCH := subset_union_left

/-- The constructed carrier is dense in the ambient continuum. -/
theorem dense_constructedSet (hCH : continuum.{0} = aleph 1) : Dense (constructedSet hCH) :=
  dense_carrierSet core _ _

/-- The constructed carrier meets every composant at most once. -/
theorem independent_constructedSet (hCH : continuum.{0} = aleph 1) :
    ComposantIndependent (constructedSet hCH) := independent_carrierSet core _ _

/-- The constructed carrier is connected. -/
theorem isPreconnected_constructedSet (hCH : continuum.{0} = aleph 1) :
    IsPreconnected (constructedSet hCH) :=
  isPreconnected_carrierSet core _ _ (exists_color_enumeration core hCH).choose_spec

/-- The constructed carrier remains connected after finite core deletion. -/
theorem isPreconnected_constructedSet_sdiff (hCH : continuum.{0} = aleph 1)
    {P : Set carrier} (hP : P.Finite) (hPD : P ⊆ core.points) :
    IsPreconnected (constructedSet hCH \ P) :=
  isPreconnected_carrier_sdiff core _ _ (exists_color_enumeration core hCH).choose_spec hP hPD

/-- Every nonconstant finite-puncture coloring has an actual compact witness in the carrier. -/
theorem exists_constructed_witness (hCH : continuum.{0} = aleph 1)
    (c : Coloring core.points) :
    ∃ C : CantorPiece core.points, C.points ⊆ constructedSet hCH ∧
      Disjoint C.points c.deleted ∧ ColorWitness c C.points :=
  exists_witness_in_carrier core _ _ (exists_color_enumeration core hCH).choose_spec c

/-- Connected nondegenerate subsets of the actual carrier meet in the core. -/
theorem constructed_core_intersection (hCH : continuum.{0} = aleph 1)
    (S T : Set (constructedSet hCH)) (hS : IsPreconnected S) (hT : IsPreconnected T)
    (hSn : ¬S.Subsingleton) (hTn : ¬T.Subsingleton) :
    (S ∩ T ∩ ((Subtype.val : constructedSet hCH → carrier) ⁻¹' core.points)).Nonempty :=
  subtype_connected_sets_intersect_core core _ _
    (exists_trace_enumeration core hCH).choose_spec S T hS hT hSn hTn

end TopologyByExample.Conj5Carrier
