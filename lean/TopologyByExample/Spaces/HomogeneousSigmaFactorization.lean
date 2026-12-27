/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaNormal

/-!
# Countable dependence of continuous maps

Reflect the closed complements of inverse images of a countable base.
The resulting retraction preserves every value of the given map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {X A Y : Type*} [TopologicalSpace X] [SecondCountableTopology X] {b : A → X}
  [TopologicalSpace Y] [SecondCountableTopology Y] [T1Space Y]

/-- A continuous map to a second countable T₁ space factors through
a projection onto countably many coordinates. -/
theorem factors (f : sigmaSet b → Y) (hf : Continuous f) :
    ∃ E : Set A, E.Countable ∧
      ∃ g : (E → X) → Y, Continuous g ∧ ∀ x, g (read E x) = f x := by
  let B := countableBasis Y
  have hb := isBasis_countableBasis Y
  have : Countable B := (countable_countableBasis Y).to_subtype
  obtain ⟨E, he, hr⟩ := preserves (fun U : B ↦ f ⁻¹' U.valᶜ)
    (fun U ↦ (hb.isOpen U.property).isClosed_compl.preimage hf)
  refine ⟨E, he, f ∘ fill b he, hf.comp (continuous_fill b he), fun x ↦ ?_⟩
  by_contra hn
  obtain ⟨U, hu, hx, hs⟩ := hb.exists_subset_of_mem_open
    (show f (fill b he (read E x)) ∈ {f x}ᶜ from hn) isClosed_singleton.isOpen_compl
  exact hr ⟨U, hu⟩ (show x ∈ f ⁻¹' Uᶜ from fun h ↦ hs h rfl) hx

/-- In particular the map extends continuously to the whole product. -/
theorem extend (f : sigmaSet b → Y) (hf : Continuous f) :
    ∃ g : (A → X) → Y, Continuous g ∧ ∀ x : sigmaSet b, g x.val = f x := by
  obtain ⟨E, _, g, hg, h⟩ := factors f hf
  exact ⟨fun x ↦ g (fun i ↦ x i.val), hg.comp
    (continuous_pi fun i ↦ continuous_apply i.val), h⟩

end TopologyByExample.HomogeneousSigma
