/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphInvariance
public import Mathlib.Topology.AlexandrovDiscrete

/-!
# Sequential properties of products with Alexandrov spaces

Projecting over the least neighbourhood of the second coordinate
reduces the closure question to the first factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem closure_over_least [AlexandrovDiscrete Y] {A : Set (X × Y)} {x : X} {y : Y}
    (h : (x, y) ∈ closure A) :
    x ∈ closure {a : X | ∃ b ∈ nhdsKer {y}, (a, b) ∈ A} := by
  refine mem_closure_iff.mpr fun U ho hx ↦ ?_
  obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hab⟩ := mem_closure_iff.mp h _
    (ho.prod isOpen_nhdsKer) ⟨hx, subset_nhdsKer (mem_singleton y)⟩
  exact ⟨a, ha, b, hb, hab⟩

private theorem tendsto_of_least [AlexandrovDiscrete Y] {v : ℕ → Y} {y : Y}
    (h : ∀ n, v n ∈ nhdsKer {y}) : Tendsto v atTop (𝓝 y) :=
  tendsto_def.mpr fun _ hu ↦ Eventually.of_forall fun n ↦
    nhdsKer_singleton_subset_iff_mem_nhds.mpr hu (h n)

/-- An Alexandrov right factor preserves sequentiality. -/
theorem sequential_prod_alexandrov_right [SequentialSpace X] [AlexandrovDiscrete Y] :
    SequentialSpace (X × Y) := by
  constructor
  intro A ha
  apply isClosed_of_closure_subset
  rintro ⟨x, y⟩ hx
  have hc : IsClosed ((fun a : X ↦ (a, y)) ⁻¹' A) :=
    (ha.preimage (continuous_id.prodMk continuous_const).seqContinuous).isClosed
  refine hc.closure_subset (closure_mono ?_ (closure_over_least hx))
  rintro a ⟨b, hb, hab⟩
  exact ha (x := fun _ ↦ (a, b)) (fun _ ↦ hab) (tendsto_const_nhds.prodMk_nhds
    (tendsto_of_least (v := fun _ ↦ b) (fun _ ↦ hb)))

/-- An Alexandrov left factor preserves sequentiality. -/
theorem sequential_prod_alexandrov_left [AlexandrovDiscrete X] [SequentialSpace Y] :
    SequentialSpace (X × Y) :=
  (Homeomorph.sequentialSpace_iff (Homeomorph.prodComm X Y)).mpr sequential_prod_alexandrov_right

/-- An Alexandrov right factor preserves the Fréchet–Urysohn property. -/
theorem frechet_prod_alexandrov_right [FrechetUrysohnSpace X] [AlexandrovDiscrete Y] :
    FrechetUrysohnSpace (X × Y) := by
  constructor
  rintro A ⟨x, y⟩ hx
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp (closure_over_least hx)
  choose v hv ha using (show ∀ n, ∃ b ∈ nhdsKer {y}, (u n, b) ∈ A from hu)
  exact ⟨fun n ↦ (u n, v n), ha, ht.prodMk_nhds (tendsto_of_least hv)⟩

/-- An Alexandrov left factor preserves the Fréchet–Urysohn property. -/
theorem frechet_prod_alexandrov_left [AlexandrovDiscrete X] [FrechetUrysohnSpace Y] :
    FrechetUrysohnSpace (X × Y) :=
  (Homeomorph.frechetUrysohnSpace_iff (Homeomorph.prodComm X Y)).mpr frechet_prod_alexandrov_right

end TopologyByExample
