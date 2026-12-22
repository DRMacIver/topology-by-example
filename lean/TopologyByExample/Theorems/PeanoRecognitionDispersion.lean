/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OneManifoldClassification
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.DispersionDensity
import TopologyByExample.Theorems.SparseTwin004
import TopologyByExample.Theorems.TinyBundle017
import TopologyByExample.Theorems.UniqueSequentialPaths
import all TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.LeafBundle029

/-!
# Homogeneous curves with a countable dispersion set

In a locally connected completely metrizable space without isolated points a countable
dispersion set forces a local cut point. Homogeneity makes every point a local cut point.
Refining the countable path cover argument of `sigmaCompact_of_locallyConnected_localCut`
by loop erasure gives a countable cover by arcs. One of them has interior by Baire category.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

private theorem exists_local_cut [IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X]
    [PerfectSpace X] [HasCountableDispersionSet X] (p : X) :
    ∃ (V : Set X) (x : X), IsOpen V ∧ IsPreconnected V ∧ x ∈ V ∧
      ¬IsPreconnected (V \ {x}) := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  let U := connectedComponent p
  have hu : IsClopen U := isClopen_connectedComponent
  have hp : p ∈ U := mem_connectedComponent
  let E := U ∩ Dᶜ
  have he : U ⊆ closure E :=
    (dense_compl_of_countable_of_baireSpace hd).open_subset_closure_inter hu.isOpen
  have hn : ¬IsPreconnected E := by
    intro h
    have hs : U ⊆ {p} := fun _ hz ↦ (ht E inter_subset_right h).closure (he hz) (he hp)
    have hu' : U = {p} := Subset.antisymm hs (singleton_subset_iff.mpr hp)
    exact hasIsolatedPoint_iff_not_perfectSpace.mp ⟨p, hu' ▸ hu.isOpen⟩ inferInstance
  simp only [isPreconnected_closed_iff, not_forall] at hn
  obtain ⟨A, C, ha, hc, hac, hpa, hpc, hdis⟩ := hn
  let P := E ∩ A
  let Q := E ∩ C
  have hcov : U ⊆ closure P ∪ closure Q := by
    rw [← closure_union]
    exact he.trans (closure_mono fun _ hx ↦ (hac hx).imp (fun h ↦ ⟨hx, h⟩) (fun h ↦ ⟨hx, h⟩))
  let B := U ∩ (closure P ∩ closure Q)
  have hne : B.Nonempty := by
    have hU : IsPreconnected U := isPreconnected_connectedComponent
    apply isPreconnected_closed_iff.mp hU
      _ _ isClosed_closure isClosed_closure hcov
    · obtain ⟨a, he', ha'⟩ := hpa
      exact ⟨a, he'.1, subset_closure ⟨he', ha'⟩⟩
    · obtain ⟨c, he', hc'⟩ := hpc
      exact ⟨c, he'.1, subset_closure ⟨he', hc'⟩⟩
  have hb : IsClosed B := hu.isClosed.inter (isClosed_closure.inter isClosed_closure)
  have hsubD : B ⊆ D := by
    refine fun x hx ↦ by_contra fun h ↦ hdis ⟨x, ⟨hx.1, h⟩, ?_, ?_⟩
    · exact closure_minimal (show P ⊆ A from inter_subset_right) ha hx.2.1
    · exact closure_minimal (show Q ⊆ C from inter_subset_right) hc hx.2.2
  obtain ⟨x, hx, W, hw, hxw, hwB⟩ := isolate_on_countable_closed hb (hd.mono hsubD) hne
  obtain ⟨V, hv, ho, hxv, hconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X› x
      (W ∩ U) ((hw.inter hu.isOpen).mem_nhds ⟨hxw, hx.1⟩)
  refine ⟨V, x, ho, hconn.isPreconnected, hxv, fun h ↦ ?_⟩
  have hmeet {R : Set X} (hr : R ⊆ E) (hxr : x ∈ closure R) :
      ((V \ {x}) ∩ closure R).Nonempty := by
    obtain ⟨y, hyv, hyr⟩ := mem_closure_iff.mp hxr V ho hxv
    refine ⟨y, ⟨hyv, ?_⟩, subset_closure hyr⟩
    rintro rfl
    exact (hr hyr).2 (hsubD hx)
  obtain ⟨y, hy, hp', hq'⟩ := isPreconnected_closed_iff.mp h _ _
    isClosed_closure isClosed_closure (fun y hy ↦ hcov (hv hy.1).2)
    (hmeet (show P ⊆ E from inter_subset_left) hx.2.1)
    (hmeet (show Q ⊆ E from inter_subset_left) hx.2.2)
  exact hy.2 (hwB ⟨(hv hy.1).1, (hv hy.1).2, hp', hq'⟩)

private theorem arc_with_interior [T2Space X] [BaireSpace X] [Nonempty X]
    [SecondCountableTopology X] [LocallyPathConnectedSpace X]
    (hcut : ∀ x : X, ∃ V : Set X, IsOpen V ∧ IsPreconnected V ∧ x ∈ V ∧
      ¬IsPreconnected (V \ {x})) :
    ∃ f : I → X, Continuous f ∧ Injective f ∧ (interior (range f)).Nonempty := by
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense X
  obtain ⟨B, hb, _, hbase⟩ := exists_countable_basis X
  have := hd.to_subtype
  have := hb.to_subtype
  have : KCSpace X := kcSpace_of_t2Space
  have : UniqueSequentialLimitsSpace X := uniqueSequentialLimitsSpace_of_kcSpace
  let J := {i : B × D × D // JoinedIn i.1.val i.2.1.val i.2.2.val ∧ i.2.1.val ≠ i.2.2.val}
  have arcs (i : J) : ∃ p : Path i.val.2.1.val i.val.2.2.val,
      Injective p ∧ range p ⊆ i.val.1.val := by
    obtain ⟨p, hp, hs⟩ :=
      path_contains_injective_of_uniqueSequentialLimitsSpace i.property.1.somePath i.property.2
    exact ⟨p, hp, hs.trans (range_subset_iff.mpr i.property.1.somePath_mem)⟩
  choose p hp hs using arcs
  suffices hcover : (⋃ i, range (p i)) = univ by
    obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed
      (fun i ↦ (isCompact_range (p i).continuous).isClosed) hcover
    exact ⟨p i, (p i).continuous, hp i, hi⟩
  apply eq_univ_of_forall
  intro x
  obtain ⟨V, hv, hconn, hx, hnot⟩ := hcut x
  unfold IsPreconnected at hnot
  push Not at hnot
  obtain ⟨A, C, ha, hc, hcov, hna, hnc, hdis⟩ := hnot
  rw [← not_nonempty_iff_eq_empty] at hdis
  obtain ⟨U, hu, hxu, huv⟩ := hbase.exists_subset_of_mem_open hx hv
  have hw := (hbase.isOpen hu).pathComponentIn x
  have hxw := mem_pathComponentIn_self hxu
  have hw' := hw.sdiff (isClosed_singleton (x := x))
  obtain ⟨a, had, ⟨haw, hax⟩, haa⟩ := hdense.exists_mem_open (hw'.inter ha)
    (meets_side hconn hx hw hxw ha hc hcov hna hdis)
  obtain ⟨c, hcd, ⟨hcw, _⟩, hcc⟩ := hdense.exists_mem_open (hw'.inter hc)
    (meets_side hconn hx hw hxw hc ha (by rwa [union_comm]) hnc
      (by rwa [inter_comm C A]))
  have hj : JoinedIn U a c := (show JoinedIn U x a from haw).symm.trans hcw
  have hac : a ≠ c := fun e ↦ hdis ⟨a, ⟨huv hj.source_mem, hax⟩, haa, e.symm ▸ hcc⟩
  let i : J := ⟨(⟨U, hu⟩, ⟨a, had⟩, ⟨c, hcd⟩), hj, hac⟩
  refine mem_iUnion.mpr ⟨i, ?_⟩
  by_contra hmiss
  have hsub : range (p i) ⊆ V \ {x} := fun _ hz ↦
    ⟨huv (hs i hz), fun e ↦ hmiss ((mem_singleton_iff.mp e) ▸ hz)⟩
  obtain ⟨z, hz, hzac⟩ := isPreconnected_range (p i).continuous A C ha hc
    (hsub.trans hcov) ⟨a, ⟨0, (p i).source⟩, haa⟩ ⟨c, ⟨1, (p i).target⟩, hcc⟩
  exact hdis ⟨z, hsub hz, hzac⟩

private theorem chart_of_arc [T2Space X] [PerfectSpace X] [BaireSpace X] {f : I → X}
    (hf : Continuous f) (hi : Injective f) (hu : (interior (range f)).Nonempty) :
    ∃ x : X, LocalModels.At x ℝ := by
  have he := (hf.isClosedEmbedding hi).isEmbedding
  have hd := dense_compl_of_countable_of_baireSpace
    (show ({f 0, f 1} : Set X).Countable by simp)
  obtain ⟨x, hx, hU⟩ := hd.exists_mem_open isOpen_interior hu
  obtain ⟨t, rfl⟩ := interior_subset hU
  have ht : t ∈ Ioo (0 : I) 1 := by
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, hi.eq_iff, not_or] at hx
    exact ⟨lt_of_le_of_ne bot_le (fun h ↦ hx.1 h.symm), lt_of_le_of_ne le_top hx.2⟩
  let e : Icc (0 : I) 1 ≃o Icc (0 : ℝ) 1 :=
    { toFun := fun z ↦ z.val
      invFun := fun z ↦ ⟨z, bot_le, le_top⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      map_rel_iff' := Iff.rfl }
  have hchart := LocalModels.interval_chart ht e
  let V := f ⁻¹' interior (range f)
  have hv : IsOpen V := isOpen_interior.preimage hf
  have hg : IsOpenEmbedding (fun z : V ↦ f z) := by
    refine ⟨he.comp IsEmbedding.subtypeVal, ?_⟩
    rw [show (fun z : V ↦ f z) = f ∘ Subtype.val from rfl, range_comp, Subtype.range_val,
      image_preimage_eq_of_subset (show interior (range f) ⊆ range f from interior_subset)]
    exact isOpen_interior
  let z : V := ⟨t, hU⟩
  exact ⟨f t, (LocalModels.At.pull (x := z) hv.isOpenEmbedding_subtypeVal hchart).push hg⟩


/-- A countable dispersion set forces a homogeneous, locally connected, completely metrizable
space without isolated points to be locally Euclidean of dimension one. -/
theorem charts_of_homogeneous_dispersion [IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X]
    [HomogeneousSpace X] [HasCountableDispersionSet X] (hn : ¬HasIsolatedPoint X) :
    LocalModels.Charts X ℝ := by
  constructor
  intro z
  have : Nonempty X := ⟨z⟩
  have : PerfectSpace X := by_contra fun h ↦ hn (hasIsolatedPoint_iff_not_perfectSpace.mpr h)
  have := separable_of_locallyConnected_dispersion_noIsolated hn
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  let := upgradeIsCompletelyMetrizable X
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  obtain ⟨V, x, ho, hc, hx, hcut⟩ := exists_local_cut z
  have hall (y : X) : ∃ W : Set X, IsOpen W ∧ IsPreconnected W ∧ y ∈ W ∧
      ¬IsPreconnected (W \ {y}) := by
    obtain ⟨e, rfl⟩ := HomogeneousSpace.out x y
    refine ⟨e '' V, e.isOpenMap _ ho, hc.image _ e.continuous.continuousOn,
      mem_image_of_mem _ hx, fun hpre ↦ hcut ?_⟩
    rw [← image_singleton, ← Set.image_sdiff e.injective] at hpre
    exact (Homeomorph.isPreconnected_image e).mp hpre
  obtain ⟨f, hf, hi, hu⟩ := arc_with_interior hall
  obtain ⟨w, hw⟩ := chart_of_arc hf hi hu
  obtain ⟨e, rfl⟩ := HomogeneousSpace.out w z
  exact hw.map e

/-- A homogeneous nondegenerate metrizable continuum with a countable dispersion set
is a circle. -/
theorem circle_of_homogeneous_dispersion [CompactSpace X] [PreconnectedSpace X]
    [MetrizableSpace X] [Nontrivial X] [HomogeneousSpace X] [HasCountableDispersionSet X] :
    Nonempty (X ≃ₜ Circle) := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have : ConnectedSpace X := ⟨inferInstance⟩
  have hp : ¬PunctiformSpace X := fun h ↦
    (not_subsingleton_iff_nontrivial.mpr inferInstance)
      (subsingleton_univ_iff.mp (h.out univ isCompact_univ isPreconnected_univ))
  have := locallyConnected_of_homogeneous_cds_not_punctiform hp
  have hn : ¬HasIsolatedPoint X := fun h ↦ hasIsolatedPoint_iff_not_perfectSpace.mp h inferInstance
  exact Characterisations.compact_connected_oneManifold
    (charts_of_homogeneous_dispersion hn) (not_isEmpty_of_nonempty X)

/-- The noncompact connected case gives the line. -/
theorem line_of_homogeneous_dispersion [IsCompletelyMetrizableSpace X] [PreconnectedSpace X]
    [LocallyConnectedSpace X] [HomogeneousSpace X] [HasCountableDispersionSet X]
    (hnc : ¬CompactSpace X) : Nonempty (X ≃ₜ ℝ) := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦
    hnc (@Finite.compactSpace X _ Finite.of_subsingleton)
  have : ConnectedSpace X := ⟨inferInstance⟩
  have hn : ¬HasIsolatedPoint X := fun h ↦ hasIsolatedPoint_iff_not_perfectSpace.mp h inferInstance
  have := separable_of_locallyConnected_dispersion_noIsolated hn
  let := upgradeIsCompletelyMetrizable X
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  exact Characterisations.noncompact_connected_oneManifold hnc
    (charts_of_homogeneous_dispersion hn)

end TopologyByExample.PolishSpaces
