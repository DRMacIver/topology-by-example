/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottRefinements
import TopologyByExample.Theorems.ClosedPointCovering
import TopologyByExample.Theorems.QuotientPointProperties
import TopologyByExample.Operators.KolmogorovQuotient
import Mathlib.Tactic.TypeStar

/-!
# Compact neighbourhoods in paracompact Scott spaces

In the Kolmogorov quotient every point lies above a closed point. The
principal upper sets of the closed points admit a locally finite family of
open supersets by paracompactness. Finite unions of these upper sets
supply compact neighbourhoods, so the results on locally relatively
compact Scott spaces apply.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.ScottTopologySpace

variable {X : Type*} [TopologicalSpace X] [ScottTopologySpace X] [ParacompactSpace X]

private theorem compact_neighbourhoods [T0Space X] : WeaklyLocallyCompactSpace X := by
  let D := {x : X | IsClosed ({x} : Set X)}
  let U (x : X) := (D \ {x})ᶜ
  have ho (x : X) : IsOpen (U x) :=
    (isClosed_of_closedPoints (s := D \ {x}) fun _ h ↦ h.1).isOpen_compl
  have hc : ⋃ x, U x = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, fun h ↦ h.2 rfl⟩
  obtain ⟨V, hv, hcov, hlf, hs⟩ := precise_refinement U ho hc
  have hd (d : X) (h : d ∈ D) : d ∈ V d := by
    obtain ⟨x, hx⟩ := iUnion_eq_univ_iff.mp hcov d
    have he : d = x := by_contra fun hne ↦ hs x hx ⟨h, hne⟩
    rwa [← he] at hx
  have : SubmetacompactSpace X := submeta_of_metacompact
  constructor
  intro y
  obtain ⟨W, hw, hf⟩ := hlf y
  refine ⟨_, hf.isCompact_biUnion (f := fun d ↦ saturation ({d} : Set X))
    (fun _ _ ↦ isCompact_saturation_singleton _), Filter.mem_of_superset hw ?_⟩
  intro z hz
  obtain ⟨d, hdz, hc⟩ := closedPoint_of_compact_closure_singleton z
    (isCompact_closure_singleton_of_submetacompact z)
  have he : z ∈ V d := specLE_iff_forall_isOpen.mp hdz _ (hv d) (hd d hc)
  exact mem_iUnion₂.mpr ⟨d, ⟨z, he, hz⟩, by rw [saturation_singleton_eq]; exact hdz⟩

/-- A paracompact space with the Scott topology has compact neighbourhoods. -/
public theorem weaklyLocallyCompact_of_paracompact : WeaklyLocallyCompactSpace X := by
  have : ScottTopologySpace (SeparationQuotient X) :=
    KolmogorovQuotient.scottTopologySpace_iff.mpr inferInstance
  have : ParacompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.paracompactSpace_iff.mpr inferInstance
  exact KolmogorovQuotient.weaklyLocallyCompactSpace_iff.mp compact_neighbourhoods

end TopologyByExample.ScottTopologySpace
