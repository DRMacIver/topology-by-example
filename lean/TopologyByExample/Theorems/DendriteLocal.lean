/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteWeak
public import TopologyByExample.Theorems.PeanoRecognition
import TopologyByExample.Theorems.HomologyPairs
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PeanoRecognitionLocal
import TopologyByExample.Theorems.SparseTwin029
import TopologyByExample.Spaces.CWCircleBase

/-!
# Local simple connectivity in dimension one

A loop whose image contains no circle contracts inside that image. Conversely,
in a normal Hausdorff space of dimension at most one every embedded circle is
a retract. A neighbourhood in which paths with the same endpoints are
homotopic in the ambient space can contain no such circle. Local path
connectedness then supplies a basis of open path connected sets without circles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LocalHomotopy

variable {X : Type*} [TopologicalSpace X]

local instance : PathConnectedSpace unitInterval :=
  isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)

private theorem no_circle_subset {U V : Set X} (h : NoSimpleClosedCurve U) (hs : V ⊆ U) :
    NoSimpleClosedCurve V :=
  fun e he ↦ h ((ContinuousMap.inclusion hs).comp e) ((Set.inclusion_injective hs).comp he)

/-- Every loop in a Hausdorff space whose image contains no circle contracts. -/
theorem loop_contracts_of_no_circle [T2Space X] {x : X} (p : Path x x)
    (h : NoSimpleClosedCurve (range p)) : p.Homotopic (Path.refl x) := by
  have : PathConnectedSpace (range p) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_range p.continuous)
  have := simplyConnected_of_weak (PolishSpaces.weakContractible_of_no_circle h)
  let q := liftLoop p (show x ∈ range p from ⟨0, p.source⟩) (fun t ↦ mem_range_self t)
  exact loop_map q p ⟨Subtype.val, continuous_subtypeVal⟩ rfl
    (SimplyConnectedSpace.paths_homotopic _ _) (fun _ ↦ rfl)

/-- One neighbourhood containing no circle at each point suffices for
semilocal simple connectivity, without local path connectedness. -/
theorem semiSimple_of_local_no_circle [T2Space X]
    (h : ∀ x : X, ∃ U ∈ 𝓝 x, NoSimpleClosedCurve U) : SemiSimple X := by
  intro x
  obtain ⟨U, hu, hn⟩ := h x
  exact ⟨U, hu, fun p hp ↦ loop_contracts_of_no_circle p
    (no_circle_subset hn (range_subset_iff.mpr hp))⟩

section Local

variable [LocallyPathConnectedSpace X]

/-- Semilocal simple connectivity excludes circles from sufficiently small
neighbourhoods in covering dimension at most one. -/
theorem local_no_circle_of_semiSimple [T2Space X] [NormalSpace X] [DimAtMostOneSpace X]
    (h : SemiSimple X) : ∀ x : X, ∃ U ∈ 𝓝 x, NoSimpleClosedCurve U := by
  intro x
  obtain ⟨U, ho, hx, hpaths⟩ := PolishSpaces.trivial_paths h x
  refine ⟨U, ho.mem_nhds hx, fun e he ↦ ?_⟩
  let f : C(Circle, X) := ⟨fun z ↦ (e z).val, continuous_subtypeVal.comp e.continuous⟩
  have hf : Function.Injective f := Subtype.val_injective.comp he
  obtain ⟨r, hr⟩ := PolishSpaces.circle_extension (f.continuous.isClosedEmbedding hf)
    (ContinuousMap.id Circle)
  apply CWManifolds.circle_not_simplyConnected
  refine simply_connected_iff_loops_nullhomotopic.mpr ⟨?_, fun z p ↦ ?_⟩
  · exact Bouquet.surjective_unitToCircle.pathConnectedSpace Bouquet.continuous_unitToCircle
  · have ht := hpaths (p.map f.continuous) (Path.refl (f z))
      (fun t ↦ (e (p t)).property) (fun _ ↦ (e z).property)
    exact loop_map _ p r (hr z).symm ht (fun t ↦ (hr (p t)).symm)

private theorem basis_of_local_no_circle (h : ∀ x : X, ∃ U ∈ 𝓝 x, NoSimpleClosedCurve U) :
    Basis (fun V : Set X ↦ IsPathConnected V ∧ NoSimpleClosedCurve V) := by
  intro x W hw
  obtain ⟨U, hu, hn⟩ := h x
  obtain ⟨S, hs, ho, hx⟩ := mem_nhds_iff.mp (Filter.inter_mem hw hu)
  have hv : IsOpen (pathComponentIn S x) := ho.pathComponentIn x
  have hsub : pathComponentIn S x ⊆ W ∩ U := pathComponentIn_subset.trans hs
  exact ⟨_, hv.mem_nhds (mem_pathComponentIn_self hx), hv, hsub.trans inter_subset_left,
    isPathConnected_pathComponentIn hx, no_circle_subset hn (hsub.trans inter_subset_right)⟩

/-- Locally avoiding circles gives a basis of open simply connected neighbourhoods. -/
theorem localSimple_of_local_no_circle [T2Space X]
    (h : ∀ x : X, ∃ U ∈ 𝓝 x, NoSimpleClosedCurve U) : LocalSimple X := by
  intro x W hw
  obtain ⟨V, hv, ho, hs, hp, hn⟩ := basis_of_local_no_circle h x W hw
  have := isPathConnected_iff_pathConnectedSpace.mp hp
  exact ⟨V, hv, ho, hs, simplyConnected_of_weak (PolishSpaces.weakContractible_of_no_circle hn)⟩

/-- In dimension at most one semilocal simple connectivity implies local simple
connectivity for locally path connected normal Hausdorff spaces. -/
theorem localSimple_of_semiSimple [T2Space X] [NormalSpace X] [DimAtMostOneSpace X]
    (h : SemiSimple X) : LocalSimple X :=
  localSimple_of_local_no_circle (local_no_circle_of_semiSimple h)

/-- In the separable metrizable case the same open neighbourhoods are contractible. -/
theorem localContractible_of_local_no_circle [MetrizableSpace X] [SeparableSpace X]
    (h : ∀ x : X, ∃ U ∈ 𝓝 x, NoSimpleClosedCurve U) : LocalContractible X := by
  let := metrizableSpaceMetric X
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  intro x W hw
  obtain ⟨V, hv, ho, hs, hp, hn⟩ := basis_of_local_no_circle h x W hw
  have := isPathConnected_iff_pathConnectedSpace.mp hp
  have := ho.locallyPathConnectedSpace
  exact ⟨V, hv, ho, hs, hn.contractibleSpace⟩

/-- In dimension at most one semilocal simple connectivity implies local
contractibility for locally path connected separable metrizable spaces. -/
theorem localContractible_of_semiSimple [MetrizableSpace X] [SeparableSpace X]
    [DimAtMostOneSpace X] (h : SemiSimple X) : LocalContractible X :=
  localContractible_of_local_no_circle (local_no_circle_of_semiSimple h)

end Local

end TopologyByExample.LocalHomotopy
