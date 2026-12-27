/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaReflection
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Sequences

/-!
# Normality and sequential closure

For second countable factors a single countable sector reflects
countably many closed sets exactly. For metrizable factors the sector
is normal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {X A J : Type*} [TopologicalSpace X] [SecondCountableTopology X] {b : A → X}

/-- On each closed set the retraction to a suitable countable sector
has image in that same set. -/
theorem preserves [Countable J] (D : J → Set (sigmaSet b)) (hd : ∀ j, IsClosed (D j)) :
    ∃ E : Set A, ∃ he : E.Countable, ∀ j,
      MapsTo (read E) (D j) (fill b he ⁻¹' D j) := by
  obtain ⟨E, he, _, hr⟩ := reflects D countable_empty
  refine ⟨E, he, fun j x hx ↦ ?_⟩
  rw [← ((hd j).preimage (continuous_fill b he)).closure_eq]
  exact hr j ⟨x, subset_closure hx, rfl⟩

/-- Separate after projecting to a countable sector. -/
theorem normal [MetrizableSpace X] : NormalSpace (sigmaSet b) := by
  constructor
  intro P Q hp hq h
  let D : Bool → Set (sigmaSet b) := fun i ↦ if i then P else Q
  have hd (i : Bool) : IsClosed (D i) := by
    cases i
    · exact hq
    exact hp
  obtain ⟨E, he, hr⟩ := preserves D hd
  have := he.to_subtype
  have h₁ := hp.preimage (continuous_fill b he)
  have h₂ := hq.preimage (continuous_fill b he)
  exact ((normal_separation h₁ h₂ (h.preimage _)).preimage
    (continuous_read E)).mono (hr true) (hr false)

/-- A closure point is already approximated in a first countable sector. -/
theorem frechet : FrechetUrysohnSpace (sigmaSet b) := by
  constructor
  intro D x hx
  have hs : (support b x.val).Countable := x.property
  obtain ⟨E, he, hs', hr⟩ := reflects (fun _ : Unit ↦ D) hs
  have := he.to_subtype
  have hxE : x ∈ sector b E := fun _ hi ↦ not_not.mp fun hn ↦ hi (hs' hn)
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp (hr () ⟨x, hx, rfl⟩)
  exact ⟨fill b he ∘ u, hu,
    (fill_read he hxE) ▸ (((continuous_fill b he).tendsto _).comp ht)⟩

end TopologyByExample.HomogeneousSigma
