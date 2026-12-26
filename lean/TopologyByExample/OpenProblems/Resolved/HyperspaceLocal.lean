/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import TopologyByExample.OpenProblems.Resolved.SetFamilies
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Topology.Sets.VietorisTopology
import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Tactic

/-!
# Local connectedness of hyperspaces of subcontinua

If the hyperspace of subcontinua of a continuum is connected im kleinen at a one-point set, then the
continuum is connected im kleinen at this point. The hyperspace of a locally connected continuum is
connected im kleinen at each of its points. An open set at whose points a compact metrizable space
is connected im kleinen has small path-connected open sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

open Hyperspaces

/-- The point `x` has arbitrarily small connected neighbourhoods. -/
@[expose] public def ImKleinen {Z : Type*} [TopologicalSpace Z] (x : Z) : Prop :=
  ∀ U ∈ 𝓝 x, ∃ V ⊆ U, V ∈ 𝓝 x ∧ IsPreconnected V ∧ x ∈ V

public theorem ImKleinen.map {Z W : Type*} [TopologicalSpace Z] [TopologicalSpace W] {x : Z}
    (h : ImKleinen x) (e : Z ≃ₜ W) : ImKleinen (e x) := by
  intro U hU
  obtain ⟨V, h1, h2, h3, h4⟩ := h (e ⁻¹' U) (e.continuous.continuousAt hU)
  exact ⟨e '' V, image_subset_iff.2 h1, e.isOpenMap.image_mem_nhds h2,
    h3.image _ e.continuous.continuousOn, mem_image_of_mem _ h4⟩

public theorem locallyConnectedSpace_of_imKleinen {Z : Type*} [TopologicalSpace Z]
    (h : ∀ x : Z, ImKleinen x) : LocallyConnectedSpace Z := by
  refine locallyConnectedSpace_iff_connected_basis.2 fun x ↦ ⟨fun U ↦ ?_⟩
  constructor
  · intro hU
    obtain ⟨V, h1, h2, h3, -⟩ := h x U hU
    exact ⟨V, ⟨h2, h3⟩, h1⟩
  · rintro ⟨V, ⟨h1, -⟩, h2⟩
    exact mem_of_superset h1 h2

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y]

/-- A point as a subcontinuum. -/
@[expose] public def sing (y : Y) : SubcontinuumHyperspace Y :=
  ⟨⟨{y}, isClosed_singleton, singleton_nonempty y⟩, isConnected_singleton⟩

public theorem continuous_sing : Continuous (sing (Y := Y)) := by
  refine Continuous.subtype_mk (continuous_generateFrom_iff.2 ?_) _
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · convert! hU using 1
    ext y
    exact singleton_subset_iff
  · convert! hU using 1
    ext y
    exact singleton_inter_nonempty

public theorem sing_injective : Function.Injective (sing (Y := Y)) := fun _ _ h ↦
  singleton_injective (congrArg (fun K : SubcontinuumHyperspace Y ↦ K.val.val) h)

omit [T2Space Y] in
/-- The union of a connected set of continua is connected. -/
public theorem isPreconnected_union {C : Set (SubcontinuumHyperspace Y)} (hC : IsPreconnected C) :
    IsPreconnected (⋃ L ∈ C, L.val.val) := by
  rcases C.eq_empty_or_nonempty with rfl | ⟨L, hL⟩
  · simp only [mem_empty_iff_false, iUnion_of_empty, iUnion_empty]
    exact isPreconnected_empty
  let : TopologicalSpace (Set Y) := TopologicalSpace.vietoris Y
  have h1 : Continuous fun F : VietorisHyperspace Y ↦ F.val := by
    refine continuous_generateFrom_iff.2 ?_
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact isOpen_subset hU
    · exact isOpen_meets hU
  exact TopologicalSpace.vietoris.isPreconnected_biUnion hC
    (h1.comp continuous_subtypeVal).continuousOn ⟨L, hL, L.property.isPreconnected⟩

public theorem imKleinen_of_sing {y : Y} (h : ImKleinen (sing y)) : ImKleinen y := by
  intro U hU
  obtain ⟨O, hOU, hO, hyO⟩ := mem_nhds_iff.1 hU
  obtain ⟨C, h1, h2, h3, h4⟩ := h {L | L.val.val ⊆ O}
    (((isOpen_subset hO).preimage continuous_subtypeVal).mem_nhds (singleton_subset_iff.2 hyO))
  refine ⟨⋃ L ∈ C, L.val.val, (iUnion₂_subset h1).trans hOU, ?_, isPreconnected_union h3,
    mem_biUnion h4 rfl⟩
  filter_upwards [continuous_sing.continuousAt.preimage_mem_nhds h2] with z hz
  exact mem_biUnion hz rfl

omit [T2Space Y] in
/-- A neighbourhood in the hyperspace contains the sets which lie between a set close to the given
one and an open neighbourhood. -/
theorem exists_between_sets {𝒰 : Set (VietorisHyperspace Y)} (h𝒰 : IsOpen 𝒰)
    {L : VietorisHyperspace Y} (hL : L ∈ 𝒰) : ∃ 𝒩 ∈ 𝓝 L, ∃ O, IsOpen O ∧ L.val ⊆ O ∧
      ∀ K ∈ 𝒩, ∀ M : VietorisHyperspace Y, K.val ⊆ M.val → M.val ⊆ O → M ∈ 𝒰 := by
  induction h𝒰 with
  | basic s hs =>
    rcases hs with ⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩
    · exact ⟨univ, univ_mem, U, hU, hL, fun K _ M _ hM ↦ hM⟩
    · exact ⟨_, (isOpen_meets hU).mem_nhds hL, univ, isOpen_univ, subset_univ _,
        fun K hK M hKM _ ↦ hK.mono (inter_subset_inter_left _ hKM)⟩
  | univ => exact ⟨univ, univ_mem, univ, isOpen_univ, subset_univ _, fun _ _ _ _ _ ↦ mem_univ _⟩
  | inter s t _ _ hs ht =>
    obtain ⟨N, hN, O, hO, hLO, h1⟩ := hs hL.1
    obtain ⟨N', hN', O', hO', hLO', h2⟩ := ht hL.2
    exact ⟨N ∩ N', inter_mem hN hN', O ∩ O', hO.inter hO', subset_inter hLO hLO',
      fun K hK M hKM hM ↦ ⟨h1 K hK.1 M hKM (hM.trans inter_subset_left),
        h2 K hK.2 M hKM (hM.trans inter_subset_right)⟩⟩
  | sUnion S _ hS =>
    obtain ⟨s, hs, hLs⟩ := hL
    obtain ⟨N, hN, O, hO, hLO, h1⟩ := hS s hs hLs
    exact ⟨N, hN, O, hO, hLO, fun K hK M hKM hM ↦ ⟨s, hs, h1 K hK M hKM hM⟩⟩

public theorem imKleinen_hyperspace [CompactSpace Y] [LocallyConnectedSpace Y]
    (L : SubcontinuumHyperspace Y) : ImKleinen L := by
  intro 𝒰 h𝒰
  obtain ⟨t, ht, h3⟩ := (mem_nhds_induced Subtype.val L 𝒰).1 h𝒰
  obtain ⟨𝒱, hs, h𝒱, hL𝒱⟩ := mem_nhds_iff.1 ht
  have h1 : Subtype.val ⁻¹' 𝒱 ⊆ 𝒰 := (preimage_mono hs).trans h3
  obtain ⟨𝒩, h𝒩, O, hO, hLO, h2⟩ := exists_between_sets h𝒱 hL𝒱
  obtain ⟨O', hO', hLO', hO'O⟩ := normal_exists_closure_subset L.val.property.1 hO hLO
  obtain ⟨x, hx⟩ := L.property.nonempty
  let W := connectedComponentIn O' x
  have hW : IsOpen W := hO'.connectedComponentIn
  have hLW : L.val.val ⊆ W := L.property.isPreconnected.subset_connectedComponentIn hx hLO'
  let D : SubcontinuumHyperspace Y := ⟨⟨closure W, isClosed_closure, ⟨x, subset_closure (hLW hx)⟩⟩,
    (isConnected_connectedComponentIn_iff.2 (hLO' hx)).closure⟩
  have hDO : D.val.val ⊆ O := (closure_mono (connectedComponentIn_subset _ _)).trans hO'O
  let 𝒩' : Set (SubcontinuumHyperspace Y) := {K | K.val ∈ 𝒩 ∧ K.val.val ⊆ W}
  have h𝒩' : 𝒩' ∈ 𝓝 L := inter_mem (continuous_subtypeVal.continuousAt.preimage_mem_nhds h𝒩)
    (((isOpen_subset hW).preimage continuous_subtypeVal).mem_nhds hLW)
  refine ⟨⋃ K : 𝒩', {M | K.val.val.val ⊆ M.val.val ∧ M.val.val ⊆ D.val.val}, ?_, ?_, ?_, ?_⟩
  · refine iUnion_subset fun K M hM ↦ h1 ?_
    exact h2 K.val.val K.property.1 M.val hM.1 (hM.2.trans hDO)
  · exact mem_of_superset h𝒩' fun K hK ↦ mem_iUnion.2
      ⟨⟨K, hK⟩, Subset.rfl, hK.2.trans subset_closure⟩
  · exact isPreconnected_iUnion ⟨D, mem_iInter.2 fun K ↦
      ⟨K.property.2.trans subset_closure, Subset.rfl⟩⟩ fun K ↦
      (isConnected_between (K.property.2.trans subset_closure)).isPreconnected
  · exact mem_iUnion.2 ⟨⟨L, mem_of_mem_nhds h𝒩, hLW⟩, Subset.rfl, hLW.trans subset_closure⟩

/-- Small path-connected open sets. -/
public theorem exists_pathConnected {Y : Type} [TopologicalSpace Y] [CompactSpace Y]
    [TopologicalSpace.MetrizableSpace Y] {V : Set Y} (hV : IsOpen V) (h : ∀ y ∈ V, ImKleinen y)
    {y : Y} (hy : y ∈ V) {N : Set Y} (hN : N ∈ 𝓝 y) :
    ∃ W ⊆ N, W ⊆ V ∧ IsOpen W ∧ y ∈ W ∧ IsPathConnected W := by
  let := TopologicalSpace.metrizableSpaceMetric Y
  have h0 : TopologicalSpace.IsCompletelyMetrizableSpace Y := inferInstance
  have h1 : TopologicalSpace.IsCompletelyMetrizableSpace V := hV.isCompletelyMetrizableSpace
  have h2 : LocallyConnectedSpace V := by
    refine locallyConnectedSpace_of_imKleinen fun x U hU ↦ ?_
    obtain ⟨W, hW, hW1, hW2, hW3⟩ := h x x.property (Subtype.val '' U)
      (hV.isOpenMap_subtypeVal.image_mem_nhds hU)
    have hWV : W ⊆ V := hW.trans (Subtype.coe_image_subset _ _)
    refine ⟨Subtype.val ⁻¹' W, fun z hz ↦ ?_, continuous_subtypeVal.continuousAt hW1, ?_, hW3⟩
    · obtain ⟨z', hz', h3⟩ := hW hz
      exact Subtype.ext h3 ▸ hz'
    · refine IsInducing.subtypeVal.isPreconnected_image.1 ?_
      rwa [Subtype.image_preimage_coe, inter_eq_right.2 hWV]
  have h3 : LocallyPathConnectedSpace V :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  obtain ⟨N', hN', hNo, hyN⟩ := mem_nhds_iff.1 hN
  let O : Set V := Subtype.val ⁻¹' N'
  have hO : IsOpen O := hNo.preimage continuous_subtypeVal
  refine ⟨Subtype.val '' pathComponentIn O ⟨y, hy⟩, ?_, Subtype.coe_image_subset _ _,
    hV.isOpenMap_subtypeVal _ (hO.pathComponentIn _),
    ⟨⟨y, hy⟩, mem_pathComponentIn_self hyN, rfl⟩,
    (isPathConnected_pathComponentIn (F := O) (x := ⟨y, hy⟩) hyN).image continuous_subtypeVal⟩
  rintro _ ⟨z, hz, rfl⟩
  exact hN' (pathComponentIn_subset (F := O) (x := ⟨y, hy⟩) hz)

end TopologyByExample.OpenProblems.Resolved.SineLoop
