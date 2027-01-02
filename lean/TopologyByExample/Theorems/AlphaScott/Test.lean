/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.Model
public import TopologyByExample.Theorems.AlphaScott.Order
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.CoherentLimits

/-!
# A single compact Scott space for all five local α-tests

The empty stage is a focal point. Coherence follows by computing joins of
limits. The existence of these binary joins leaves room for a failure of
directed completeness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Alpha.ScottModel

open Point

variable {X J : Type*} {V : J → Set X}

instance : HasFocalPoint (Point V) where
  out := ⟨stage ∅, fun _ ↦ specLE_iff_specializes.mp (stage_le.mpr
    (fun _ hj ↦ (Finset.notMem_empty _ hj).elim))⟩

/-- Each ultrafilter has a directed set of limits. -/
theorem ultrafilter_limits (V : J → Set X) : DirectedUltrafilterLimits (Point V) :=
  fun f x y hx hy ↦ directed_limits f.toFilter x hx y hy

instance : CoherentSpace (Point V) := (ultrafilter_limits V).coherentSpace

/-- The model also satisfies the weak Hausdorff condition of Keimel and Lawson. -/
theorem keimelLawson (V : J → Set X) : KeimelLawsonSpace (Point V) :=
  (ultrafilter_limits V).keimelLawsonSpace

/-- Every local α-profile occurs globally in a compact coherent Scott B-space
with a focal point and binary joins of pairs with an upper bound. The
specialisation order fails directed completeness. -/
theorem local_model [TopologicalSpace X] (x : X) :
    T0Space (Model x) ∧ BSpace (Model x) ∧ ScottTopologySpace (Model x) ∧
    HasFocalPoint (Model x) ∧ CompactSpace (Model x) ∧ CoherentSpace (Model x) ∧
    (∀ a b c : Model x, SpecLE a c → SpecLE b c → ∃ d, IsSpecLUB {a, b} d) ∧
    ¬DSpace (Model x) ∧ ¬WellFilteredSpace (Model x) ∧ ¬SoberSpace (Model x) ∧
    ∀ k, Space k (Model x) ↔ Selects k x :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, compatible_joins _, not_dSpace _, not_wellFiltered _, not_sober _,
    model_iff x⟩

end TopologyByExample.Alpha.ScottModel
