/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaIteratedLimits
public import TopologyByExample.Theorems.FrechetCompact
public import TopologyByExample.Theorems.SparseTwin008

/-!
# Selection at fibres of closed maps

Closed maps with countably compact fibres preserve strong
Fréchet–Urysohn selection. We will use this both on ordinary
compacta and on the maps collapsing a convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {y : Y}

/-- Decreasing sets whose images all accumulate at a point have
a common adherence point in the fibre. -/
theorem Fibres.lift_decreasing (hc : IsClosedMap f)
    (hk : IsCountablyCompact (f ⁻¹' {y})) {A : ℕ → Set X}
    (hd : Antitone A) (hy : ∀ n, y ∈ closure (f '' A n)) :
    ∃ x, f x = y ∧ ∀ n, x ∈ closure (A n) := by
  have hm (n) : y ∈ f '' closure (A n) :=
    closure_minimal (image_mono subset_closure) (hc _ isClosed_closure) (hy n)
  choose z hz he using hm
  obtain ⟨x, hx, ht⟩ := hk.seq_clusterPt z (Eventually.of_forall he)
  exact ⟨x, hx, fun n ↦ isClosed_closure.mem_of_mapClusterPt ht
    ((eventually_ge_atTop n).mono fun i hi ↦ closure_mono (hd hi) (hz i))⟩

end TopologyByExample.Alpha

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- Strong Fréchet–Urysohn selection descends through a continuous
closed surjection with countably compact fibres. -/
theorem StronglyFrechetUrysohn.closed_image (h : StronglyFrechetUrysohn X)
    (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f)
    (hk : ∀ y, IsCountablyCompact (f ⁻¹' {y})) : StronglyFrechetUrysohn Y := by
  intro A y hd hy
  have h' : Antitone (fun n ↦ f ⁻¹' A n) := fun _ _ he ↦ preimage_mono (hd he)
  obtain ⟨x, rfl, hx⟩ := Alpha.Fibres.lift_decreasing hc (hk y) h' fun n ↦ by
    rw [image_preimage_eq _ hs]
    exact hy n
  obtain ⟨a, ha, ht⟩ := h _ x h' hx
  exact ⟨f ∘ a, ha, (hf.tendsto x).comp ht⟩

/-- In particular strong selection passes to proper images. -/
theorem StronglyFrechetUrysohn.proper_image (h : StronglyFrechetUrysohn X)
    (hf : IsProperMap f) (hs : Surjective f) : StronglyFrechetUrysohn Y :=
  h.closed_image hf.continuous hf.isClosedMap hs fun _ ↦
    (hf.isCompact_preimage isCompact_singleton).isCountablyCompact

end TopologyByExample
