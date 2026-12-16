/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Connectedness.Bundle08
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# Local properties of Euclidean and half-space charts

The arguments use compact sets inside the chart domains, without requiring
those sets to be closed in the ambient space. The cardinal obstruction
uses total path disconnectedness below the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.LocalModels TopologyByExample.LocalHomotopy

namespace TopologyByExample.ForbiddenTriples

universe u

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem normed_local (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :
    LocalContractible E := by
  intro x u hu
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hu
  exact ⟨_, Metric.ball_mem_nhds x hr, Metric.isOpen_ball, hs,
    (convex_ball x r).contractibleSpace ⟨x, Metric.mem_ball_self hr⟩⟩

private theorem ray_local : LocalContractible (Ici (0 : ℝ)) := by
  intro x u hu
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hu
  refine ⟨_, Metric.ball_mem_nhds x hr, Metric.isOpen_ball, hs, ?_⟩
  apply (IsEmbedding.subtypeVal.homeomorphImage (Metric.ball x r)).contractibleSpace_iff.mpr
  change ContractibleSpace (Subtype.val '' (Subtype.val ⁻¹' Metric.ball x.val r :
    Set (Ici (0 : ℝ))))
  rw [image_preimage_eq_inter_range, Subtype.range_coe]
  exact ((convex_ball x.val r).inter (convex_Ici _)).contractibleSpace
    ⟨x.val, Metric.mem_ball_self hr, x.property⟩

private theorem prod_local (hX : LocalContractible X) (hY : LocalContractible Y) :
    LocalContractible (X × Y) := by
  rintro ⟨x, y⟩ u hu
  rw [nhds_prod_eq] at hu
  obtain ⟨s, hs, t, ht, hst⟩ := Filter.mem_prod_iff.mp hu
  obtain ⟨a, ha, hao, has, hac⟩ := hX x s hs
  obtain ⟨b, hb, hbo, hbt, hbc⟩ := hY y t ht
  exact ⟨a ×ˢ b, prod_mem_nhds ha hb, hao.prod hbo,
    (prod_mono has hbt).trans hst, (Homeomorph.Set.prod a b).contractibleSpace⟩

private theorem chart_local {x : X} (hx : At x Y) (hy : LocalContractible Y)
    {u : Set X} (hu : u ∈ 𝓝 x) :
    ∃ s ∈ 𝓝 x, IsOpen s ∧ s ⊆ u ∧ ContractibleSpace s := by
  obtain ⟨e, he⟩ := hx
  obtain ⟨t, ht, ho, hsub, hc⟩ := hy (e x) (e.target ∩ e.symm ⁻¹' u)
    (inter_mem (e.open_target.mem_nhds (e.map_source he)) (e.tendsto_symm he hu))
  have hte : t ⊆ e.symm.source := hsub.trans inter_subset_left
  have hnhds := e.symm.image_mem_nhds (e.map_source he) ht
  rw [e.left_inv he] at hnhds
  exact ⟨_, hnhds, e.symm.isOpen_image_of_subset_source ho hte,
    image_subset_iff.mpr (hsub.trans inter_subset_right),
    (e.symm.homeomorphOfImageSubsetSource hte rfl).contractibleSpace_iff.mp hc⟩

private theorem chart_compact [LocallyCompactSpace Y] {x : X} (hx : At x Y) :
    ∃ s, IsCompact s ∧ s ∈ 𝓝 x := by
  obtain ⟨e, he⟩ := hx
  obtain ⟨s, hs, hst, hc⟩ := local_compact_nhds (e.open_target.mem_nhds (e.map_source he))
  refine ⟨_, hc.image_of_continuousOn (e.continuousOn_symm.mono hst), ?_⟩
  simpa only [e.left_inv he] using e.symm.image_mem_nhds (e.map_source he) hs

/-- Open contractible sets form a base in every Euclidean or half-space chart. -/
theorem local_of_charts {b : Bool} (h : Variable b X) : LocalContractible X := by
  intro x u hu
  obtain ⟨n, hn⟩ := h.out x
  cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn
  · exact chart_local hn (normed_local _) hu
  · exact chart_local hn (normed_local _) hu
  · exact chart_local hn (normed_local _) hu
  · exact chart_local hn (prod_local (normed_local _) ray_local) hu

/-- A chart into either kind of Euclidean model gives a compact neighbourhood. -/
theorem compact_neighbourhood_of_charts {b : Bool} (h : Variable b X) :
    WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨n, hn⟩ := h.out x
  have : LocallyCompactSpace (Ici (0 : ℝ)) := isClosed_Ici.locallyCompactSpace
  cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn <;>
    exact chart_compact hn

/-- Half-space charts give a contractible open basis. -/
theorem a11_1 (X : Type u) [TopologicalSpace X] (h : Variable true X)
    (hn : ¬LocalContractible X) : False :=
  hn (local_of_charts h)

/-- Half-space charts give compact neighbourhoods. -/
theorem a11_2 (X : Type u) [TopologicalSpace X] (h : Variable true X)
    (hn : ¬WeaklyLocallyCompactSpace X) : False :=
  hn (compact_neighbourhood_of_charts h)

/-- Euclidean charts give a contractible open basis. -/
theorem a11_3 (X : Type u) [TopologicalSpace X] (h : Variable false X)
    (hn : ¬LocalContractible X) : False :=
  hn (local_of_charts h)

/-- Euclidean charts give compact neighbourhoods. -/
theorem a11_4 (X : Type u) [TopologicalSpace X] (h : Variable false X)
    (hn : ¬WeaklyLocallyCompactSpace X) : False :=
  hn (compact_neighbourhood_of_charts h)

private theorem manifold_discrete (h : Manifold true X) [TotallyPathDisconnectedSpace X] :
    DiscreteTopology X := by
  have : LocallyPathConnectedSpace X :=
    local_of_one (one_of_simple (simple_of_local (local_of_charts h.1.variable)))
  exact TotallyPathDisconnectedSpace.discreteTopology

private theorem manifold_countable (h : Manifold true X) [TotallyPathDisconnectedSpace X] :
    Countable X := by
  have : SecondCountableTopology X := h.2.2
  have : DiscreteTopology X := manifold_discrete h
  exact separableSpace_iff_countable.mp inferInstance

/-- A totally disconnected manifold with boundary is countable. -/
theorem m1_1 (X : Type u) [TopologicalSpace X] (h : Manifold true X)
    (hd : TotallyDisconnectedSpace X) (hn : ¬Countable X) : False :=
  hn (manifold_countable h)

/-- A totally disconnected manifold with boundary is discrete. -/
theorem m1_2 (X : Type u) [TopologicalSpace X] (h : Manifold true X)
    (hd : TotallyDisconnectedSpace X) (hn : ¬DiscreteTopology X) : False :=
  hn (manifold_discrete h)

/-- Under failure of CH a manifold with boundary cannot have cardinality aleph one. -/
theorem m2_1 (X : Type u) [TopologicalSpace X] (h : ¬continuum.{0} = aleph 1)
    (hm : Manifold true X) (hc : #X = aleph 1) : False := by
  have hlt : aleph 1 < continuum.{0} := lt_of_le_of_ne aleph_one_le_continuum (Ne.symm h)
  have hl : lift.{u, 0} (aleph 1) < lift.{u, 0} continuum := lift_lt.mpr hlt
  rw [lift_aleph, lift_continuum, Ordinal.lift_one] at hl
  have : T2Space X := hm.2.1
  have : TotallyPathDisconnectedSpace X :=
    totallyPathDisconnectedSpace_of_mk_lt_continuum (hc.trans_lt hl)
  have : Countable X := manifold_countable hm
  exact aleph0_lt_aleph_one.not_ge (hc ▸ (mk_le_aleph0 (α := X)))

/-- The one-point manifold with boundary uses the zero-dimensional chart. -/
theorem point_manifold : Manifold true Unit :=
  manifold ⟨0, fun x ↦ (LocalModels.self x).change (Homeomorph.homeomorphOfUnique _ _)⟩

/-- The real line charts into the open ray in the half-line model. -/
theorem real_manifold : Manifold true ℝ := by
  have hi := IsOpenEmbedding.inclusion (Ioi_subset_Ici_self (a := (0 : ℝ)))
    (isOpen_Ioi.preimage continuous_subtypeVal)
  have he := hi.comp Real.expOrderIso.toHomeomorph.isOpenEmbedding
  exact manifold (half_fixed ⟨fun x ↦ At.pull he (LocalModels.self _)⟩)

/-- The unit interval has a half-line chart at each endpoint. -/
theorem interval_manifold : Manifold true unitInterval :=
  manifold (half_fixed LocalModels.interval)

/-- The unit interval has aleph-one cardinality under CH. -/
theorem interval_aleph_one (h : continuum.{0} = aleph 1) : #unitInterval = aleph 1 :=
  mk_unitInterval.trans h

/-- The LocalContractible property of `Unit`. -/
theorem point_local : LocalContractible Unit :=
  local_of_charts (dimension point_manifold).variable

/-- The LocalSimple property of `Unit`. -/
theorem point_simple : LocalSimple Unit :=
  simple_of_local point_local

/-- The LCOne property of `Unit`. -/
theorem point_one : LCOne Unit :=
  one_of_simple point_simple

/-- The LocalContractible property of `ℝ`. -/
theorem real_local : LocalContractible ℝ :=
  local_of_charts (dimension real_manifold).variable

/-- The LocalSimple property of `ℝ`. -/
theorem real_simple : LocalSimple ℝ :=
  simple_of_local real_local

/-- The LCOne property of `ℝ`. -/
theorem real_one : LCOne ℝ :=
  one_of_simple real_simple

/-- The LocalContractible property of `unitInterval`. -/
theorem interval_local : LocalContractible unitInterval :=
  local_of_charts (dimension interval_manifold).variable

/-- The LocalSimple property of `unitInterval`. -/
theorem interval_simple : LocalSimple unitInterval :=
  simple_of_local interval_local

/-- The LCOne property of `unitInterval`. -/
theorem interval_one : LCOne unitInterval :=
  one_of_simple interval_simple

end TopologyByExample.ForbiddenTriples
