/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierBasic
public import TopologyByExample.Theorems.PlaneTopology.FrontierUnicoherence
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.LocallyConvex.WithSeminorms
public import Mathlib.Analysis.Normed.Module.Convex

/-!
# Connectedness of two sides and their common frontier

In a proper real normed space, the frontier of an arbitrary subset is
locally connected exactly when both the subset and its complement have
locally connected closures. The local argument works in any Hausdorff
space with a basis of compact, locally path connected, simply connected
neighbourhoods. On each neighbourhood, unicoherence identifies components
in the common frontier with intersections of components of the two sides.

The analogous result for preconnectedness holds in all simply connected,
locally path connected, normal spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {A B : Set X}

/-- A frontier is preconnected precisely when the closures on both sides
are preconnected, for instance in any real normed space. -/
theorem isPreconnected_frontier_iff_closures [NormalSpace X]
    [LocallyPathConnectedSpace X] [SimplyConnectedSpace X] (S : Set X) :
    IsPreconnected (frontier S) ↔
      IsPreconnected (closure S) ∧ IsPreconnected (closure Sᶜ) := by
  constructor
  · intro h
    have hside (T : Set X) (ht : IsPreconnected (frontier T)) :
        IsPreconnected (closure T) :=
      isPreconnected_of_frontier_subset ht frontier_closure_subset frontier_subset_closure
    exact ⟨hside S h, hside Sᶜ (by rwa [frontier_compl])⟩
  · rintro ⟨h, h'⟩
    rw [frontier_eq_closure_inter_closure]
    exact isPreconnected_inter_of_isClosed_cover isClosed_closure isClosed_closure
      (by rw [← closure_union, union_compl_self, closure_univ]) h h'

/-- In a simply connected, locally path connected normal Hausdorff space,
a compact preconnected set with preconnected complement has preconnected
boundary. -/
theorem isPreconnected_frontier_of_isPreconnected_compl [NormalSpace X] [T2Space X]
    [LocallyPathConnectedSpace X] [SimplyConnectedSpace X] (hK : IsCompact A)
    (hc : IsPreconnected A) (hu : IsPreconnected Aᶜ) :
    IsPreconnected (frontier A) :=
  (isPreconnected_frontier_iff_closures A).mpr ⟨by rwa [hK.isClosed.closure_eq], hu.closure⟩

/-- A locally connected closed cover by two sets has locally connected
overlap if points of the overlap have a basis of compact, locally path
connected, simply connected neighbourhoods. -/
theorem locallyConnectedSpace_inter_of_isClosed_cover [T2Space X]
    (ha : IsClosed A) (hb : IsClosed B) (hab : A ∪ B = univ)
    [LocallyConnectedSpace A] [LocallyConnectedSpace B]
    (h : ∀ x ∈ A ∩ B, ∀ U ∈ 𝓝 x, ∃ D ∈ 𝓝 x, D ⊆ U ∧ IsCompact D ∧
      IsSimplyConnected D ∧ LocallyPathConnectedSpace D) :
    LocallyConnectedSpace ↥(A ∩ B) := by
  rw [locallyConnectedSpace_iff_ambient_nhds]
  intro x hx U hu
  obtain ⟨D, hd, hdu, hdk, hds, hdl⟩ := h x hx U hu
  let : CompactSpace D := isCompact_iff_compactSpace.mp hdk
  let : SimplyConnectedSpace D := hds.simplyConnectedSpace
  let x' : D := ⟨x, mem_of_mem_nhds hd⟩
  have piece (C : Set X) (hC : x ∈ C) [LocallyConnectedSpace C] :
      ∃ V ∈ 𝓝 x, ∀ y : D, (y : X) ∈ V → (y : X) ∈ C →
        y ∈ connectedComponentIn (Subtype.val ⁻¹' C) x' := by
    obtain ⟨V, hv, T, ht, hvt, hc⟩ := (locallyConnectedSpace_iff_ambient_nhds C).mp
      inferInstance x hC D hd
    have hp : IsPreconnected ((Subtype.val : D → X) ⁻¹' T) :=
      IsInducing.subtypeVal.isPreconnected_image.mp (by
        rwa [image_preimage_eq_of_subset (by
          rw [Subtype.range_val]
          exact ht.trans inter_subset_right)])
    exact ⟨V, hv, fun _ hy hyc ↦ hp.subset_connectedComponentIn
      (show x' ∈ _ from hvt ⟨mem_of_mem_nhds hv, hC⟩)
      (preimage_mono (ht.trans inter_subset_left)) (hvt ⟨hy, hyc⟩)⟩
  obtain ⟨V, hv, hvA⟩ := piece A hx.1
  obtain ⟨W, hw, hwB⟩ := piece B hx.2
  have ha' := ha.preimage (continuous_subtypeVal (p := (· ∈ D)))
  have hb' := hb.preimage (continuous_subtypeVal (p := (· ∈ D)))
  refine ⟨(V ∩ W) ∩ D, Filter.inter_mem (Filter.inter_mem hv hw) hd,
    Subtype.val '' connectedComponentIn (Subtype.val ⁻¹' A ∩ Subtype.val ⁻¹' B) x',
    image_subset_iff.mpr (fun y hy ↦
      ⟨connectedComponentIn_subset (Subtype.val ⁻¹' A ∩ Subtype.val ⁻¹' B) x' hy,
        hdu y.property⟩), ?_,
    isPreconnected_connectedComponentIn.image _ continuous_subtypeVal.continuousOn⟩
  rw [connectedComponentIn_inter_of_isClosed_cover ha' hb'
    (by rw [← preimage_union, hab, preimage_univ]) (ha'.inter hb').isCompact]
  exact fun y hy ↦ ⟨⟨y, hy.1.2⟩, ⟨hvA _ hy.1.1.1 hy.2.1, hwB _ hy.1.1.2 hy.2.2⟩, rfl⟩

/-- The frontier criterion for local connectedness applies to arbitrary
subsets of a proper real normed space, in every dimension. -/
theorem locallyConnectedSpace_frontier_iff_closures {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E] (S : Set E) :
    LocallyConnectedSpace (frontier S) ↔
      LocallyConnectedSpace (closure S) ∧ LocallyConnectedSpace (closure Sᶜ) := by
  constructor
  · intro h
    have hside (T : Set E) [LocallyConnectedSpace (frontier T)] :
        LocallyConnectedSpace (closure T) :=
      locallyConnectedSpace_of_frontier_subset frontier_closure_subset frontier_subset_closure
    have : LocallyConnectedSpace (frontier Sᶜ) := by rwa [frontier_compl]
    exact ⟨hside S, hside Sᶜ⟩
  · rintro ⟨h, h'⟩
    rw [frontier_eq_closure_inter_closure]
    apply locallyConnectedSpace_inter_of_isClosed_cover isClosed_closure isClosed_closure
      (by rw [← closure_union, union_compl_self, closure_univ])
    intro x _ U hu
    obtain ⟨r, hr, hsub⟩ := Metric.nhds_basis_closedBall.mem_iff.mp hu
    have : ContractibleSpace (Metric.closedBall x r) := Metric.contractibleSpace_closedBall hr.le
    exact ⟨Metric.closedBall x r, Metric.closedBall_mem_nhds x hr, hsub,
      isCompact_closedBall _ _, SimplyConnectedSpace.ofContractible _,
      (convex_closedBall _ _).locallyPathConnectedSpace⟩

end TopologyByExample
