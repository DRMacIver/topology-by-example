/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Sequences

/-!
# Sequential obstructions to connected metric resolutions

A continuous map from a preconnected sequential space into a T₁ space is constant
if its image contains a point to which only eventually constant sequences converge.
In particular, connected metric resolutions cannot map onto a nontrivial
sequentially discrete Hausdorff space. No quotient-map or completeness assumption
is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The fibre over a sequentially isolated point is clopen under a continuous map
from a sequential space into a T₁ space. -/
theorem isClopen_fiber_of_eventually_eq_of_tendsto [SequentialSpace X] [T1Space Y]
    {f : X → Y} (hf : Continuous f) {q : Y}
    (hq : ∀ u : ℕ → Y, Tendsto u atTop (𝓝 q) → ∀ᶠ n in atTop, u n = q) :
    IsClopen (f ⁻¹' {q}) := by
  have hc : IsClosed (f ⁻¹' {q}ᶜ) := by
    apply IsSeqClosed.isClosed
    intro u x hu hx
    change f x ≠ q
    intro hfx
    have hfu : Tendsto (f ∘ u) atTop (𝓝 q) := by
      simpa only [hfx] using (hf.tendsto x).comp hx
    obtain ⟨n, hn⟩ := (hq (f ∘ u) hfu).exists
    exact hu n hn
  exact ⟨isClosed_singleton.preimage hf, by simpa using hc.isOpen_compl⟩

/-- A continuous map from a preconnected sequential space is constant if its image
contains a sequentially isolated point of a T₁ target. -/
theorem eq_of_continuous_of_eventually_eq_of_tendsto [SequentialSpace X]
    [PreconnectedSpace X] [T1Space Y] {f : X → Y} (hf : Continuous f) {q : Y}
    (hq : ∀ u : ℕ → Y, Tendsto u atTop (𝓝 q) → ∀ᶠ n in atTop, u n = q)
    (hqf : q ∈ range f) (x : X) : f x = q := by
  obtain ⟨a, ha⟩ := hqf
  have heq : f ⁻¹' {q} = univ :=
    (isClopen_fiber_of_eventually_eq_of_tendsto hf hq).eq_univ ⟨a, ha⟩
  have hx : x ∈ f ⁻¹' {q} := heq ▸ mem_univ x
  exact hx

/-- A T₁ continuous image of a preconnected sequential space that contains a
sequentially isolated point is a singleton. -/
theorem subsingleton_of_surjective_continuous_of_eventually_eq_of_tendsto
    [SequentialSpace X] [PreconnectedSpace X] [T1Space Y]
    {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f) {q : Y}
    (hq : ∀ u : ℕ → Y, Tendsto u atTop (𝓝 q) → ∀ᶠ n in atTop, u n = q) :
    Subsingleton Y := by
  refine ⟨fun y z ↦ ?_⟩
  obtain ⟨a, rfl⟩ := hs y
  obtain ⟨b, rfl⟩ := hs z
  have hqf : q ∈ range f := hs q
  exact (eq_of_continuous_of_eventually_eq_of_tendsto hf hq hqf a).trans
    (eq_of_continuous_of_eventually_eq_of_tendsto hf hq hqf b).symm

end TopologyByExample
