/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiOrdered
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocallyConnectedOrder
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.PolishSpacesCore
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Local properties of ordered spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.LocallyOrderableSpace

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem compact_of_connected [LocallyConnectedSpace X]
    (h : ∀ x : X, ∃ U ∈ 𝓝 x, GeneralizedOrderedSpace U) : LocallyCompactSpace X := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨U, hu, ho⟩ := h x
  obtain ⟨V, ⟨hv, hx, hc⟩, hsub⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (inter_mem hu hs)
  have : GeneralizedOrderedSpace V :=
    generalizedOrdered_of_embedding (IsEmbedding.inclusion (hsub.trans inter_subset_left : V ⊆ U))
  have := Subtype.preconnectedSpace hc.isPreconnected
  obtain ⟨o, htop⟩ := GeneralizedOrderedSpace.orderable_of_connected (X := V)
  have hl := locallyCompactSpace_of_preconnectedSpace_orderTopology (X := V)
  obtain ⟨K, hk, -, hcomp⟩ := hl.local_compact_nhds ⟨x, hx⟩ univ univ_mem
  exact ⟨Subtype.val '' K, hv.isOpenEmbedding_subtypeVal.image_mem_nhds.mpr hk,
    image_subset_iff.mpr fun w _ ↦ (hsub w.property).2, hcomp.image continuous_subtypeVal⟩

/-- Local connectedness gives compact neighbourhoods in a generalized ordered space. -/
theorem weak [GeneralizedOrderedSpace X] [LocallyConnectedSpace X] :
    WeaklyLocallyCompactSpace X := by
  have : LocallyCompactSpace X := compact_of_connected fun _ ↦
    ⟨univ, univ_mem, generalizedOrdered_of_embedding IsEmbedding.subtypeVal⟩
  infer_instance

/-- A locally connected locally orderable space is locally compact. -/
theorem localCompact [LocallyOrderableSpace X] [LocallyConnectedSpace X] :
    LocallyCompactSpace X := by
  apply compact_of_connected
  intro x
  obtain ⟨U, hu, ho⟩ := out x
  exact ⟨U, hu, generalizedOrdered_of_orderable ho⟩

/-- Shrink half-line charts to convex intervals. -/
theorem halfLine (h : LocalModels.Charts X (Ici (0 : ℝ))) : LocallyOrderableSpace X := by
  constructor
  intro x
  obtain ⟨e, he⟩ := h.out x
  let p : e.source := ⟨x, he⟩
  let g := e.toHomeomorphSourceTarget
  obtain ⟨V, ⟨⟨hv, hvc⟩, hxV⟩, hsub⟩ :=
    (nhds_basis_isOpen_ordConnected (g p).val).mem_iff.mp (e.open_target.mem_nhds (g p).property)
  have : LocallyOrderableSpace V := of_orderable ⟨inferInstance, inferInstance⟩
  have emb := e.open_source.isOpenEmbedding_subtypeVal.comp (g.symm.isOpenEmbedding.comp
    (IsOpenEmbedding.inclusion hsub (hv.preimage continuous_subtypeVal)))
  have hh := LocallyOrderableSpace.image (X := V) emb (⟨(g p).val, hxV⟩ : V)
  have eq : (g.symm (g p)).val = x := congrArg Subtype.val (g.symm_apply_apply p)
  rw [← eq]
  exact hh

/-- The countable part of an orderable neighbourhood is first countable. -/
theorem alphaOne [LocallyOrderableSpace X] : Alpha.Space .one X := by
  apply Alpha.of_countably_generated
  intro x s hc
  obtain ⟨U, hu, ho⟩ := out x
  have : GeneralizedOrderedSpace U := generalizedOrdered_of_orderable ho
  let V := U ∩ insert x s
  have hx : x ∈ V := ⟨mem_of_mem_nhds hu, Or.inl rfl⟩
  have : GeneralizedOrderedSpace V :=
    generalizedOrdered_of_embedding (IsEmbedding.inclusion (show V ⊆ U from inter_subset_left))
  have hcount : V.Countable := (hc.insert x).mono inter_subset_right
  have := hcount.to_subtype
  have : CountablyTightSpace V := ⟨fun A _ ha ↦ ⟨A, subset_rfl, Set.to_countable A, ha⟩⟩
  have := GeneralizedOrderedSpace.first_of_tight (X := V)
  have hv : (𝓝[V] x).IsCountablyGenerated := by
    rw [nhdsWithin_eq_map_subtypeVal hx]
    infer_instance
  have he : V ∩ s = U ∩ s := by rw [inter_assoc, inter_eq_self_of_subset_right (subset_insert x s)]
  rw [← nhdsWithin_inter_of_mem (mem_nhdsWithin_of_mem_nhds hu), ← he, nhdsWithin_inter']
  infer_instance

/-- Radiality can be checked in an orderable neighbourhood. -/
theorem radial [LocallyOrderableSpace X] : RadialSpace X := by
  apply RadialSpace.of_net.{u,u}
  intro A x hx
  obtain ⟨U, hu, ho⟩ := out x
  have : GeneralizedOrderedSpace U := generalizedOrdered_of_orderable ho
  let p : U := ⟨x, mem_of_mem_nhds hu⟩
  have hp : p ∈ closure ((Subtype.val : U → X) ⁻¹' A) := by
    rw [mem_closure_iff_nhdsWithin_neBot, ← map_neBot_iff (Subtype.val : U → X)]
    rw [mem_closure_iff_nhdsWithin_neBot,
      ← nhdsWithin_inter_of_mem (mem_nhdsWithin_of_mem_nhds hu), nhdsWithin_inter',
      nhdsWithin_eq_map_subtypeVal (mem_of_mem_nhds hu), ← map_inf_principal_preimage] at hx
    exact hx
  obtain ⟨S, hne, o, hw, hs, ht⟩ := (GeneralizedOrderedSpace.radial (X := U)).out _ p hp
  exact ⟨S, hne, o, hw, fun i ↦ i.val.val, fun i ↦ hs i.property,
    (continuous_subtypeVal.tendsto p).comp ht⟩

private theorem loop {U : Set X} [GeneralizedOrderedSpace U] {x : X} (p : Path x x)
    (hp : ∀ t, p t ∈ U) : p.Homotopic (Path.refl x) := by
  have : GeneralizedOrderedSpace (range p) :=
    generalizedOrdered_of_embedding (IsEmbedding.inclusion (show range p ⊆ U from
      range_subset_iff.mpr hp))
  have := Subtype.preconnectedSpace (isPreconnected_range p.continuous)
  have : SeparableSpace (range p) := by
    apply isSeparable_univ_iff.mp
    rw [← (rangeFactorization_surjective (f := ⇑p)).range_eq]
    exact isSeparable_range p.continuous.rangeFactorization
  have hc := PolishSpaces.connected_nonempty_linearlyOrderable_separable_contractible
    (X := range p) GeneralizedOrderedSpace.orderable_of_connected
  exact HomotopyMore.inside p hc (fun _ ↦ mem_range_self _)

/-- In a path connected orderable space all loops contract. -/
theorem unique (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    [PathPreconnectedSpace X] : IsEmpty X ∨ SimplyConnectedSpace X := by
  rcases isEmpty_or_nonempty X with he | hne
  · exact Or.inl he
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  have : GeneralizedOrderedSpace X := generalizedOrdered_of_orderable h
  have : GeneralizedOrderedSpace (univ : Set X) :=
    generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  exact Or.inr (simply_connected_iff_loops_nullhomotopic.mpr
    ⟨inferInstance, fun _ p ↦ loop (U := univ) p fun _ ↦ mem_univ _⟩)

/-- Loops inside an orderable neighbourhood contract. -/
theorem semi [LocallyOrderableSpace X] : LocalHomotopy.SemiSimple X := by
  intro x
  obtain ⟨U, hu, ho⟩ := out x
  have : GeneralizedOrderedSpace U := generalizedOrdered_of_orderable ho
  exact ⟨U, hu, fun p hp ↦ loop p hp⟩

/-- Every loop in a generalized ordered space contracts. -/
theorem semiGO [GeneralizedOrderedSpace X] : LocalHomotopy.SemiSimple X := by
  intro x
  have : GeneralizedOrderedSpace (univ : Set X) :=
    generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  exact ⟨univ, univ_mem, fun p hp ↦ loop p hp⟩

end TopologyByExample.LocallyOrderableSpace
