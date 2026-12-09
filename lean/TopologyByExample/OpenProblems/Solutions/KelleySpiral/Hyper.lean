/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.Defs

/-!
# A metric criterion for the property of Kelley

`hasPropertyOfKelley_of_metricKelleyAt`: for a compact metric continuum, the metric form
`MetricKelleyAt` of Kelley's condition at every point of every subcontinuum (points near `x` lie
in subcontinua `ε`-close to `K`) gives `HasPropertyOfKelley`, which is stated with Vietoris
neighbourhoods. This is the direction of the standard comparison that is needed to show that a
continuum has the property; it follows from `exists_closeTo_mem`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

variable {α : Type*} [MetricSpace α]

/-- The metric form of Kelley's condition at every point of every subcontinuum gives the
property of Kelley. -/
theorem hasPropertyOfKelley_of_metricKelleyAt [CompactSpace α] (hX : IsContinuum α)
    (h : ∀ (x : α) (K : Set α), IsClosed K → IsConnected K → x ∈ K → MetricKelleyAt x K) :
    HasPropertyOfKelley α := by
  refine ⟨hX, fun x K hxK 𝒰 h𝒰 hK𝒰 => ?_⟩
  obtain ⟨𝒰', h𝒰', rfl⟩ := isOpen_induced_iff.1 h𝒰
  obtain ⟨ε, hε, hε𝒰⟩ := exists_closeTo_mem h𝒰' K.val.property.1.isCompact hK𝒰
  obtain ⟨δ, hδ, hδL⟩ := h x K.val.val K.val.property.1 K.property hxK ε hε
  refine ⟨ball x δ, isOpen_ball, mem_ball_self hδ, fun y hy => ?_⟩
  obtain ⟨L, hLc, hLconn, hyL, hLK⟩ := hδL y (by rw [dist_comm]; exact hy)
  exact ⟨⟨⟨L, hLc, hLconn.nonempty⟩, hLconn⟩, hε𝒰 _ hLK, hyL⟩

end TopologyByExample.OpenProblems.Solutions.KelleySpiral
