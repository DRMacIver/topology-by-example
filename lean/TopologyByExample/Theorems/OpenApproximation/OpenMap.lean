/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenApproximation.LimitProperties
import Mathlib.Topology.Maps.Proper.Basic

/-!
# A criterion for continuous open surjections by nested approximations

The limiting relation gives a continuous surjection by its closed graph. Its openness
follows from lower semicontinuity of the limiting inverse images, using saturation on
parameter fibres to descend through the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenApproximation

namespace Scheme

variable {X Y Z : Type} [MetricSpace X] [MetricSpace Y] [MetricSpace Z] (D : Scheme X Y Z)

/-- The parameter quotient restricted to the limiting parameter space. -/
def quotient : D.parameters → D.target := fun y ↦ ⟨D.q y.val, y.val, y.property, rfl⟩

/-- The parameter map on the limiting domains is quotient. -/
theorem isQuotientMap : IsQuotientMap D.quotient := by
  have : CompactSpace D.parameters := isCompact_iff_compactSpace.mp D.compact_parameters
  have hc : Continuous D.quotient :=
    (continuousOn_iff_continuous_domRestrict.mp
      (D.continuous_q.mono (D.parameters_subset 0))).subtype_mk _
  refine hc.isClosedMap.isQuotientMap hc ?_
  rintro ⟨_, y, hy, rfl⟩
  exact ⟨⟨y, hy⟩, rfl⟩

/-- The map determined by the limiting graph. -/
def map (x : D.source) : D.target :=
  D.quotient ⟨_, (D.domains (D.total_limit x.property).choose_spec).1⟩

/-- A limiting pair determines the value of the map. -/
theorem map_eq {x : D.source} {y : Y} (h : (y, x.val) ∈ D.limit) :
    (D.map x).val = D.q y :=
  D.unique (D.total_limit x.property).choose_spec h

/-- The limiting relation gives the entire inverse image of each quotient point. -/
theorem map_eq_iff (x : D.source) (y : D.parameters) :
    D.map x = D.quotient y ↔ (y.val, x.val) ∈ D.limit :=
  ⟨fun h ↦ D.saturation (D.total_limit x.property).choose_spec y.property
    (congrArg Subtype.val h), fun h ↦ Subtype.ext (D.map_eq h)⟩

/-- The limiting map inherits any stabilized values. -/
theorem map_of_eventually (x : D.source) {z : Z} (h : ∀ᶠ n in atTop, D.f n x.val = z) :
    (D.map x).val = z :=
  tendsto_nhds_unique (D.tends (D.total_limit x.property).choose_spec)
    (tendsto_const_nhds.congr' (h.mono fun _ he ↦ he.symm))

/-- The limiting map is onto. -/
theorem surjective : Surjective D.map := by
  rintro ⟨_, y, hy, rfl⟩
  obtain ⟨x, hx⟩ := D.nonempty_limit hy
  exact ⟨⟨x, (D.domains hx).2⟩, Subtype.ext (D.map_eq hx)⟩

/-- The limiting map is continuous by closed graph. -/
theorem continuous : Continuous D.map := by
  have : CompactSpace D.target := isCompact_iff_compactSpace.mp D.compact_target
  let g (p : Y × X) := (p.2, D.q p.1)
  have hg : ContinuousOn g D.limit := continuous_snd.continuousOn.prodMk
    (D.continuous_q.comp continuous_fst.continuousOn
      (fun p hp ↦ D.parameters_subset _ (D.domains hp).1))
  have hc := (D.compact_limit.image_of_continuousOn hg).isClosed
  let j (p : D.source × D.target) := (p.1.val, p.2.val)
  have hj : Continuous j := continuous_fst.subtypeVal.prodMk continuous_snd.subtypeVal
  apply continuous_of_isClosed_graph
  have he : D.map.graph = j ⁻¹' (g '' D.limit) := by
    ext ⟨x, z⟩
    change D.map x = z ↔ (x.val, z.val) ∈ g '' D.limit
    constructor
    · rintro rfl
      exact ⟨_, (D.total_limit x.property).choose_spec, rfl⟩
    · rintro ⟨⟨y, w⟩, h, e⟩
      change (w, D.q y) = (x.val, z.val) at e
      obtain ⟨rfl, he'⟩ := Prod.mk.inj e
      exact Subtype.ext ((D.map_eq h).trans he')
  rw [he]
  exact hc.preimage hj

/-- The limiting map is open. -/
theorem isOpenMap : IsOpenMap D.map := by
  intro U hU
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
  rw [← D.isQuotientMap.isOpen_preimage]
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro y ⟨x, hx, he⟩
  obtain ⟨V, hv, hy, hs⟩ := D.lower ((D.map_eq_iff x y).mp he) W hW hx
  refine ⟨Subtype.val ⁻¹' V, ?_, hv.preimage continuous_subtypeVal, hy⟩
  intro z hz
  obtain ⟨w, hw, hw'⟩ := hs z.val hz z.property
  exact ⟨⟨w, (D.domains hw').2⟩, hw, (D.map_eq_iff _ _).mpr hw'⟩

/-- Sufficiently separated initial witnesses give a nontrivial fibre. -/
theorem nontrivial_fibre (z : D.target)
    (hbig : ∀ y ∈ D.B 0, ∃ u ∈ (D.R 0).value y, ∃ v ∈ (D.R 0).value y, 1 / 8 < dist u v) :
    (D.map ⁻¹' {z}).Nontrivial := by
  obtain ⟨_, y, hy, rfl⟩ := z
  obtain ⟨u, hu, v, hv, hd⟩ := hbig y (D.parameters_subset _ hy)
  obtain ⟨x, hx, w, hw, hn⟩ := D.nontrivial hy hu hv hd
  exact ⟨⟨x, (D.domains hx).2⟩, Subtype.ext (D.map_eq hx),
    ⟨w, (D.domains hw).2⟩, Subtype.ext (D.map_eq hw),
    fun h ↦ hn (congrArg Subtype.val h)⟩

end Scheme

end TopologyByExample.OpenApproximation
