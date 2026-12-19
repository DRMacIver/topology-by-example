/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishTreesAvoidance
public import TopologyByExample.Theorems.ArcDimension
public import TopologyByExample.Theorems.ArcDispersion
import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.DendriteContraction
import TopologyByExample.Theorems.DendriteRecognition
import TopologyByExample.Theorems.DispersionPathDensity
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.SparseTwin007

/-!
# Tree tests under the fixed point property

In a locally connected completely metrizable fixed point space, a countable
dispersion set yields a single separating point for every pair outside the
set. Hence the space contains no circle. It follows that the space is
contractible and has dimension at most one, even without an initial assumption
of separability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.FixedPointProperty

variable {X : Type*} [TopologicalSpace X] [IsCompletelyMetrizableSpace X]
  [LocallyConnectedSpace X] [FixedPointProperty X]

omit [IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X] in
private theorem connected : ConnectedSpace X where
  toPreconnectedSpace := PolishSpaces.fixedPointProperty_preconnected
  toNonempty := PolishSpaces.nonempty_of_fixedPointProperty

/-- If the complement of a countable set is totally disconnected, two different
points of the complement are separated by deleting just one point of the set. -/
public theorem exists_separating_point {D : Set X} (hc : D.Countable)
    (hd : IsTotallyDisconnected Dᶜ) {a b : X} (hne : a ≠ b) :
    ∃ z ∈ D, ¬JoinedIn {z}ᶜ a b := by
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have : ConnectedSpace X := connected
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  by_contra! hn
  obtain ⟨K, -, hK, ha, hb, hs⟩ := exists_continuum_avoiding_countable isOpen_univ
    (joinedIn_univ.mpr (PathConnectedSpace.joined a b)) hc hn
  exact hne (hd K (fun _ hx ↦ (hs hx).2) hK.isPreconnected ha hb)

omit [IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X] [FixedPointProperty X] in
private theorem bypass_circle {f : C(Circle, X)} (hf : Function.Injective f)
    {a b : Circle} {z : X} (ha : f a ≠ z) (hb : f b ≠ z) :
    JoinedIn {z}ᶜ (f a) (f b) := by
  by_cases hz : z ∈ range f
  · obtain ⟨c, rfl⟩ := hz
    obtain ⟨e, he⟩ := circle_chart_at_infinity c
    have hchart : e ⁻¹' {c}ᶜ = range ((↑) : ℝ → OnePoint ℝ) := by
      rw [preimage_compl, show e ⁻¹' {c} = {∞} by rw [← he]; ext; simp,
        OnePoint.compl_infty]
    have hp : IsPathConnected ({c}ᶜ : Set Circle) :=
      e.isPathConnected_preimage.mp (hchart.symm ▸ isPathConnected_range OnePoint.continuous_coe)
    have hj := hp.joinedIn a (fun h ↦ ha (congrArg f h)) b (fun h ↦ hb (congrArg f h))
    exact ⟨hj.somePath.map f.continuous, fun t h ↦ hj.somePath_mem t (hf h)⟩
  · obtain ⟨p⟩ := Circle.pathPreconnectedSpace.joined a b
    exact ⟨p.map f.continuous, fun t h ↦ hz ⟨p t, h⟩⟩

/-- A countable dispersion set rules out a simple closed curve in a locally connected
completely metrizable space with the fixed point property. -/
public theorem noSimpleClosedCurve_of_cds [HasCountableDispersionSet X] :
    NoSimpleClosedCurve X := by
  intro f hf
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  have hnt : (range f \ D).Nontrivial := by
    by_contra! hs
    have hm : (range f).Countable :=
      (hs.countable.union hc).mono (fun x hx ↦ or_iff_not_imp_right.mpr fun h ↦ ⟨hx, h⟩)
    have hpc := hm.isTotallyDisconnected _ Subset.rfl (isPreconnected_range f.continuous)
    exact Circle.one_ne_neg_one (hf (hpc (mem_range_self _) (mem_range_self _)))
  obtain ⟨_, ⟨⟨a, rfl⟩, ha⟩, _, ⟨⟨b, rfl⟩, hb⟩, hne⟩ := hnt
  obtain ⟨z, hz, hn⟩ := exists_separating_point hc hd hne
  exact hn (bypass_circle hf (fun e ↦ ha (e.symm ▸ hz)) (fun e ↦ hb (e.symm ▸ hz)))

/-- A locally connected completely metrizable fixed point space with a countable
dispersion set is contractible. -/
public theorem contractible_of_cds [HasCountableDispersionSet X] : ContractibleSpace X := by
  have : ConnectedSpace X := connected
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  have : SeparableSpace X := DispersionPathDensity.separable_path
  exact NoSimpleClosedCurve.contractibleSpace noSimpleClosedCurve_of_cds

/-- A locally connected completely metrizable fixed point space with a countable
dispersion set has covering dimension at most one. -/
public theorem dimAtMostOne_of_cds [HasCountableDispersionSet X] : DimAtMostOneSpace X := by
  have : ContractibleSpace X := contractible_of_cds
  have : SeparableSpace X := DispersionPathDensity.separable_path
  exact DendriteTheory.dimAtMostOne_of_contractible_cds

/-- A locally connected Polish fixed point space of dimension at most one
has a countable dispersion set. -/
public theorem cds_of_dimAtMostOne [SeparableSpace X] [DimAtMostOneSpace X] :
    HasCountableDispersionSet X := by
  have : ConnectedSpace X := connected
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have : ContractibleSpace X :=
    NoSimpleClosedCurve.contractibleSpace PolishSpaces.no_circle_of_fpp
  exact DendriteTheory.hasCountableDispersionSet_of_contractible_dimAtMostOne

end TopologyByExample.FixedPointProperty

namespace TopologyByExample.DendriteTheory

/-- In a locally connected Polish space which is contractible or has the fixed
point property, absence of circles is equivalent both to dimension at most one
and to countable dispersion. Each condition ensures contractibility. -/
public theorem polish_tree_tests {X : Type*} [TopologicalSpace X]
    [IsCompletelyMetrizableSpace X] [SeparableSpace X] [LocallyConnectedSpace X]
    (h : ContractibleSpace X ∨ FixedPointProperty X) :
    (NoSimpleClosedCurve X ↔ DimAtMostOneSpace X) ∧
    (NoSimpleClosedCurve X ↔ HasCountableDispersionSet X) ∧
    (NoSimpleClosedCurve X → ContractibleSpace X) := by
  let := upgradeIsCompletelyMetrizable X
  have : ConnectedSpace X := by
    rcases h with h | h
    · infer_instance
    · exact FixedPointProperty.connected
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  have : InjectivelyPathConnectedSpace X := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  obtain ⟨r⟩ := (inferInstance : Nonempty X)
  refine ⟨⟨fun hn ↦ dimAtMostOne_of_noSimpleClosedCurve hn r, ?_⟩,
    ⟨hasCountableDispersionSet_of_noSimpleClosedCurve, ?_⟩, NoSimpleClosedCurve.contractibleSpace⟩
  · intro hd
    rcases h with h | h
    · exact noSimpleClosedCurve_of_contractible_dimAtMostOne
    · exact PolishSpaces.no_circle_of_fpp
  · intro hd
    rcases h with h | h
    · exact noSimpleClosedCurve_of_contractible_cds
    · exact FixedPointProperty.noSimpleClosedCurve_of_cds

end TopologyByExample.DendriteTheory
