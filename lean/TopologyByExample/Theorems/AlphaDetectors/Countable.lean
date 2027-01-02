/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDetectors.Chain
public import TopologyByExample.Theorems.AlphaLabels.Outer
import TopologyByExample.Theorems.GDeltaProperties

/-!
# First countability in both directions

A closed surjection from a first countable space with compact
countable fibres preserves first countability. A countable-to-one
continuous map of a compact Hausdorff space into a first countable
T₁ space establishes first countability of its source.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

theorem first_countable_image [FirstCountableTopology X] (hf : Continuous f)
    (hc : IsClosedMap f) (hs : Surjective f) (hk : ∀ y, IsCompact (f ⁻¹' {y}))
    (hm : ∀ y, Countable (f ⁻¹' {y})) : FirstCountableTopology Y := by
  refine ⟨fun y ↦ ?_⟩
  have := Labels.countable_outer (hk y) (hm y)
  rw [← nhdsSet_singleton, ← map_comap_of_surjective hs (𝓝ˢ {y}), hc.comap_nhdsSet_eq hf]
  infer_instance

theorem FirstFibres.first_countable [FirstCountableTopology X] (hp : FirstFibres f)
    (hc : ∀ y, Countable (f ⁻¹' {y})) : FirstCountableTopology Y :=
  first_countable_image hp.proper.continuous hp.proper.isClosedMap hp.onto
    (fun _ ↦ hp.proper.isCompact_preimage isCompact_singleton) hc

theorem countable_one [FirstCountableTopology X] : CountableImages .one X := by
  intro Y _ f hp hc
  have := hp.first_countable hc
  exact firstCountable

theorem first_countable_source [CompactSpace X] [T2Space X] [FirstCountableTopology Y] [T1Space Y]
    (hf : Continuous f) (hc : ∀ y, (f ⁻¹' {y}).Countable) : FirstCountableTopology X := by
  apply firstCountable_of_countablyCompact_of_gdeltaPoints
  intro x
  let D := (f ⁻¹' {f x}) \ {x}
  have he : ({x} : Set X) = (f ⁻¹' {f x}) ∩ ⋂ a ∈ D, {a}ᶜ := by
    ext a
    constructor
    · rintro rfl
      exact ⟨rfl, mem_iInter₂.mpr fun b hb h ↦ hb.2 (Eq.symm h)⟩
    exact fun ha ↦ by_contra fun hn ↦ mem_iInter₂.mp ha.2 a ⟨ha.1, hn⟩ rfl
  rw [he]
  have hd : D.Countable := Set.Countable.mono sdiff_subset (hc (f x))
  exact ((IsGδ.singleton (f x)).preimage hf).inter
    (IsGδ.biInter_of_isOpen hd fun _ _ ↦ isClosed_singleton.isOpen_compl)

end TopologyByExample.Alpha
