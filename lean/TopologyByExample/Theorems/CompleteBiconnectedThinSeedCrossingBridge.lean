/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedCrossing

/-!
# The midpoint bridge in the thin-seed crossing argument

The two oriented limits of a completed row force each midpoint into the
closures of any closed sets occupying the generic regions above and below it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

/-- Intersecting an open set with a dense set does not lose any closure points. -/
theorem mem_closure_inter_dense {X : Type*} [TopologicalSpace X] {S G : Set X}
    (hS : IsOpen S) (hG : Dense G) {x : X} (hx : x ∈ closure S) :
    x ∈ closure (S ∩ G) := by
  have h := closure_mono (hG.open_subset_closure_inter hS) hx
  simpa only [closure_closure] using h

namespace StripData

variable (d : StripData)

/-- The left approach to a midpoint puts it in any closed set containing the
nearby generic region above its row. -/
theorem port_mem_of_upper_region {G U : Set Horizontal} (hG : Dense G) (hU : IsOpen U)
    {j : ℕ × ℕ} (hj : d.coordinate j ∈ U) {A : Set Ambient} (hA : IsClosed A)
    (hregion : ∀ c ∈ G, c ∈ U → d.upper j.1 c < d.midpoint j →
      (c, d.midpoint j) ∈ A) : d.port j ∈ A := by
  have : NeBot (𝓝[Iio (d.coordinate j)] (d.coordinate j)) :=
    mem_closure_iff_nhdsWithin_neBot.mp (d.left_accumulation j)
  let S : Set Horizontal := {c | d.upper j.1 c < d.midpoint j}
  have hS : IsOpen S := (d.upper_semicontinuous j.1).isOpen_preimage (d.midpoint j)
  have hcS : d.coordinate j ∈ closure S :=
    mem_closure_of_tendsto
      ((continuous_id.tendsto (d.coordinate j)).mono_left nhdsWithin_le_nhds)
      ((d.left_limit j).snd_nhds.eventually (Iio_mem_nhds (d.lower_lt_midpoint j)))
  have hcSU : d.coordinate j ∈ closure (S ∩ U) := hU.closure_inter ⟨hcS, hj⟩
  have hc : d.coordinate j ∈ closure ((S ∩ U) ∩ G) :=
    mem_closure_inter_dense (hS.inter hU) hG hcSU
  have hline : Continuous (fun c : Horizontal ↦ (c, d.midpoint j)) :=
    continuous_id.prodMk continuous_const
  have hsub : (S ∩ U) ∩ G ⊆ (fun c : Horizontal ↦ (c, d.midpoint j)) ⁻¹' A :=
    fun c hc ↦ hregion c hc.2 hc.1.2 hc.1.1
  exact (closure_minimal hsub (hA.preimage hline)) hc

/-- The right approach to a midpoint puts it in any closed set containing the
nearby generic region below its row. -/
theorem port_mem_of_lower_region {G U : Set Horizontal} (hG : Dense G) (hU : IsOpen U)
    {j : ℕ × ℕ} (hj : d.coordinate j ∈ U) {A : Set Ambient} (hA : IsClosed A)
    (hregion : ∀ c ∈ G, c ∈ U → d.midpoint j < d.lower j.1 c →
      (c, d.midpoint j) ∈ A) : d.port j ∈ A := by
  have : NeBot (𝓝[Ioi (d.coordinate j)] (d.coordinate j)) :=
    mem_closure_iff_nhdsWithin_neBot.mp (d.right_accumulation j)
  let S : Set Horizontal := {c | d.midpoint j < d.lower j.1 c}
  have hS : IsOpen S := (d.lower_semicontinuous j.1).isOpen_preimage (d.midpoint j)
  have hcS : d.coordinate j ∈ closure S :=
    mem_closure_of_tendsto
      ((continuous_id.tendsto (d.coordinate j)).mono_left nhdsWithin_le_nhds)
      ((d.right_limit j).fst_nhds.eventually (Ioi_mem_nhds (d.midpoint_lt_upper j)))
  have hcSU : d.coordinate j ∈ closure (S ∩ U) := hU.closure_inter ⟨hcS, hj⟩
  have hc : d.coordinate j ∈ closure ((S ∩ U) ∩ G) :=
    mem_closure_inter_dense (hS.inter hU) hG hcSU
  have hline : Continuous (fun c : Horizontal ↦ (c, d.midpoint j)) :=
    continuous_id.prodMk continuous_const
  have hsub : (S ∩ U) ∩ G ⊆ (fun c : Horizontal ↦ (c, d.midpoint j)) ⁻¹' A :=
    fun c hc ↦ hregion c hc.2 hc.1.2 hc.1.1
  exact (closure_minimal hsub (hA.preimage hline)) hc

end StripData

end TopologyByExample.Conj5ThinSeed
