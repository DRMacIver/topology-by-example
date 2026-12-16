/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Interval.Set.OrdConnectedComponent
public import Mathlib.Topology.Order.IntermediateValue
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Theorems.BiconnectedFiniteRemoval
public import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.CutPoints`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.OrderTopologyIllustrations
section _Consolidated_001

/-!
# Convex components and connected ordered spaces

The convex-component description, bounded completeness forced by connectedness,
and the cut-point illustration from the general order-topology example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.BookOrderTopology

variable {X : Type*} [LinearOrder X]

/-- A convex component is the largest convex subset containing the specified point. -/
theorem convex_component_spec (s : Set X) {x : X} (hx : x ∈ s) :
    x ∈ ordConnectedComponent s x ∧ ordConnectedComponent s x ⊆ s ∧
    OrdConnected (ordConnectedComponent s x) ∧
    ∀ t : Set X, OrdConnected t → x ∈ t → t ⊆ s → t ⊆ ordConnectedComponent s x := by
  refine ⟨self_mem_ordConnectedComponent.mpr hx, ordConnectedComponent_subset,
    inferInstance, fun t ht hxt hts ↦ ?_⟩
  let := ht
  exact subset_ordConnectedComponent hxt hts

/-- Convex components which meet coincide. -/
theorem convex_components_eq_of_inter {s : Set X} {x y : X}
    (h : (ordConnectedComponent s x ∩ ordConnectedComponent s y).Nonempty) :
    ordConnectedComponent s x = ordConnectedComponent s y := by
  obtain ⟨z, hxz, hyz⟩ := h
  exact (ordConnectedComponent_eq hxz).trans (ordConnectedComponent_eq hyz).symm

variable [TopologicalSpace X] [OrderTopology X]

/-- In a connected order topology, every nonempty bounded-above set has a supremum. -/
theorem exists_isLUB_of_preconnected [PreconnectedSpace X] {s : Set X}
    (hs : s.Nonempty) (hb : BddAbove s) : ∃ x, IsLUB s x := by
  by_contra hno
  have hc : IsClosed (upperBounds s) := by
    convert (isClosed_biInter fun a (_ : a ∈ s) ↦ (isClosed_Ici : IsClosed (Ici a))) using 1
    ext x
    simp [upperBounds]
  have ho : IsOpen (upperBounds s) := by
    apply isOpen_iff_mem_nhds.mpr
    intro u hu
    obtain ⟨v, hv, hvu⟩ : ∃ v ∈ upperBounds s, v < u := by
      by_contra! h
      exact hno ⟨u, hu, h⟩
    exact mem_of_superset (Ioi_mem_nhds hvu) fun x hx a ha ↦ (hv ha).trans hx.le
  have he := (show IsClopen (upperBounds s) from ⟨hc, ho⟩).eq_univ hb
  obtain ⟨a, ha⟩ := hs
  exact hno ⟨a, he ▸ mem_univ a, fun u hu ↦ hu ha⟩

/-- The dual bounded completeness conclusion. -/
theorem exists_isGLB_of_preconnected [PreconnectedSpace X] {s : Set X}
    (hs : s.Nonempty) (hb : BddBelow s) : ∃ x, IsGLB s x := by
  let : PreconnectedSpace Xᵒᵈ := ‹PreconnectedSpace X›
  exact exists_isLUB_of_preconnected (X := Xᵒᵈ) hs hb

/-- Connected order topologies are dense and conditionally complete in the order sense. -/
theorem connected_order_conditions [PreconnectedSpace X] :
    DenselyOrdered X ∧
    (∀ s : Set X, s.Nonempty → BddAbove s → ∃ x, IsLUB s x) ∧
    (∀ s : Set X, s.Nonempty → BddBelow s → ∃ x, IsGLB s x) :=
  ⟨denselyOrdered_of_preconnectedSpace, fun _ ↦ exists_isLUB_of_preconnected,
    fun _ ↦ exists_isGLB_of_preconnected⟩

/-- Removing a point with points on both sides leaves a disconnected subspace. -/
theorem not_isPreconnected_punctured {a p b : X} (hap : a < p) (hpb : p < b) :
    ¬IsPreconnected ({p}ᶜ : Set X) := by
  intro h
  have ha : a ∈ ({p}ᶜ : Set X) := by simpa using hap.ne
  have hb : b ∈ ({p}ᶜ : Set X) := by simpa using hpb.ne'
  have hp := h.Icc_subset ha hb ⟨hap.le, hpb.le⟩
  exact hp (mem_singleton p)

end TopologyByExample.BookOrderTopology

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CutPoints
section _Consolidated_002

/-!
# Cut points

We use preconnectedness throughout, so a one-point space has no cut point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- A connected space with a point whose removal disconnects it. -/
class HasCutPoint (X : Type*) [TopologicalSpace X] : Prop extends PreconnectedSpace X where
  /-- Removing this point disconnects the space. -/
  exists_point : ∃ p : X, ¬IsPreconnected ({p}ᶜ : Set X)

/-- A nonempty connected space in which every point is a cut point. -/
class CutPointSpace (X : Type*) [TopologicalSpace X] : Prop extends ConnectedSpace X where
  /-- Removing any point disconnects the space. -/
  cut : ∀ p : X, ¬IsPreconnected ({p}ᶜ : Set X)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem cut_map (e : X ≃ₜ Y) {p : X} (hp : ¬IsPreconnected ({p}ᶜ : Set X)) :
    ¬IsPreconnected ({e p}ᶜ : Set Y) := by
  intro h
  apply hp
  have he : e ⁻¹' {e p} = {p} := by ext; simp
  simpa only [preimage_compl, he] using e.isPreconnected_preimage.mpr h

private theorem hasCutPoint_map (e : X ≃ₜ Y) [HasCutPoint X] : HasCutPoint Y where
  toPreconnectedSpace := (Homeomorph.preconnectedSpace_iff e).mp inferInstance
  exists_point := by
    obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
    exact ⟨e p, cut_map e hp⟩

/-- Having a cut point is invariant under homeomorphisms. -/
theorem Homeomorph.hasCutPoint_iff (e : X ≃ₜ Y) : HasCutPoint X ↔ HasCutPoint Y :=
  ⟨fun _ ↦ hasCutPoint_map e, fun _ ↦ hasCutPoint_map e.symm⟩

private theorem cutPointSpace_map (e : X ≃ₜ Y) [CutPointSpace X] : CutPointSpace Y where
  toConnectedSpace := { (Homeomorph.preconnectedSpace_iff e).mp inferInstance with
    toNonempty := Nonempty.map e inferInstance }
  cut y := by
    obtain ⟨x, rfl⟩ := e.surjective y
    exact cut_map e (CutPointSpace.cut x)

/-- Being a cut-point space is invariant under homeomorphisms. -/
theorem Homeomorph.cutPointSpace_iff (e : X ≃ₜ Y) : CutPointSpace X ↔ CutPointSpace Y :=
  ⟨fun _ ↦ cutPointSpace_map e, fun _ ↦ cutPointSpace_map e.symm⟩

/-- A cut-point space has a cut point by nonemptiness. -/
theorem CutPointSpace.hasCutPoint [CutPointSpace X] : HasCutPoint X where
  exists_point := ‹CutPointSpace X›.toConnectedSpace.toNonempty.elim fun x ↦ ⟨x, cut x⟩

/-- A homeomorphism carrying a cut point to an arbitrary point shows it too is a cut point. -/
theorem HasCutPoint.cutPointSpace [HasCutPoint X] [HomogeneousSpace X] : CutPointSpace X where
  toConnectedSpace := { ‹HasCutPoint X›.toPreconnectedSpace with
    toNonempty := HasCutPoint.exists_point.elim fun p _ ↦ ⟨p⟩ }
  cut y := by
    obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
    obtain ⟨f, rfl⟩ := HomogeneousSpace.out p y
    exact cut_map f hp

/-- Hereditary connectedness rules out a disconnected puncture. -/
theorem HereditarilyConnectedSpace.not_hasCutPoint [HereditarilyConnectedSpace X] :
    ¬HasCutPoint X := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (isPreconnected _)

/-- Every biconnected space with a cut point has a dispersion point. -/
theorem BiconnectedSpace.hasDispersionPoint_of_hasCutPoint [BiconnectedSpace X]
    [HasCutPoint X] : HasDispersionPoint X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  by_contra h
  exact hp (isPreconnected_compl_singleton_of_biconnected_not_dispersion h p)

/-- A nontrivial connected ordered space has a point strictly between two others. -/
theorem hasCutPoint_of_linearlyOrderable [PreconnectedSpace X] (hne : ¬Subsingleton X)
    (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) : HasCutPoint X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hne
  obtain ⟨o, ho⟩ := h
  have : DenselyOrdered X := denselyOrdered_of_preconnectedSpace
  obtain ⟨a, b, hab⟩ := exists_pair_lt X
  obtain ⟨p, hap, hpb⟩ := exists_between hab
  exact ⟨p, BookOrderTopology.not_isPreconnected_punctured hap hpb⟩

/-- A connected refinement of the usual real line is a cut-point space. -/
theorem cutPointSpace_of_continuous_equiv_real [PreconnectedSpace X] (e : X ≃ ℝ)
    (he : Continuous e) : CutPointSpace X where
  toConnectedSpace := { ‹PreconnectedSpace X› with toNonempty := ⟨e.symm 0⟩ }
  cut p hp := by
    have h := hp.image e he.continuousOn
    rw [e.image_eq_preimage_symm] at h
    have h' : IsPreconnected ({e p}ᶜ : Set ℝ) := by
      have he' : e.symm ⁻¹' {p} = {e p} := by ext; simp [e.symm_apply_eq]
      simpa only [preimage_compl, he'] using h
    exact BookOrderTopology.not_isPreconnected_punctured (sub_one_lt (e p))
      (lt_add_one (e p)) h'

/-- The usual real line is a cut-point space. -/
theorem real_cutPointSpace : CutPointSpace ℝ :=
  cutPointSpace_of_continuous_equiv_real (Equiv.refl ℝ) continuous_id

/-- Every point cuts the K-topology. -/
theorem KTopology.cutPointSpace : CutPointSpace KTopology :=
  @cutPointSpace_of_continuous_equiv_real _ _ KTopology.preconnectedSpace
    KTopology.toReal KTopology.continuous_toReal

/-- Every point cuts a connected indiscrete extension of the real line. -/
theorem IndiscreteExtension.cutPointSpace {D : Set ℝ} [PreconnectedSpace (IndiscreteExtension D)] :
    CutPointSpace (IndiscreteExtension D) :=
  cutPointSpace_of_continuous_equiv_real IndiscreteExtension.toReal
    IndiscreteExtension.continuous_toReal

/-- Every point cuts a connected pointed extension of the real line. -/
theorem PointedExtension.cutPointSpace {D : Set ℝ} [PreconnectedSpace (PointedExtension D)] :
    CutPointSpace (PointedExtension D) :=
  cutPointSpace_of_continuous_equiv_real PointedExtension.toReal PointedExtension.continuous_toReal

end TopologyByExample

end
end _Consolidated_002
