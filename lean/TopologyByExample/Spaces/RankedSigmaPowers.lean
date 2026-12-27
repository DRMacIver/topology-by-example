/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaArrays
public import TopologyByExample.Spaces.RankedSigmaDiagonal
public import TopologyByExample.Theorems.DowkerTransfers

/-!
# Covers by Gδ sets in countable powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A J : Type}

/-- Every cover by Gδ sets of a countable power has a subcover of size at most continuum. -/
theorem delta_bound (A J : Type) [Nonempty A] [Countable J] :
    ∀ {ι : Type} (U : ι → Set (J → Space A)), (∀ i, IsGδ (U i)) → (∀ x, ∃ i, x ∈ U i) →
      ∃ C : Set ι, #C ≤ 𝔠 ∧ ∀ x, ∃ i ∈ C, x ∈ U i := by
  intro ι U ho hc
  obtain ⟨B, hb, ht⟩ := array_bound A J (fun i ↦ readArray ⁻¹' U i)
    (fun i ↦ TopologyByExample.isOpen_of_isGδ ((ho i).preimage read_continuous))
    (fun x ↦ hc _)
  refine ⟨B, hb, fun x ↦ ?_⟩
  obtain ⟨y, rfl⟩ := read_surjective x
  exact ht y

theorem ordinary_bound (A J : Type) [Nonempty A] [Countable J] :
    CoverBound (J → Space A) 𝔠 := by
  intro ι U ho hc
  exact delta_bound A J U (fun i ↦ (ho i).isGδ) hc

/-- No nonempty ordinary power is a D-space. -/
theorem powers_not_d (A J : Type) [Nonempty A] [Nonempty J] :
    ¬VanDouwenDSpace (J → Space A) := by
  let j := Classical.arbitrary J
  have hr : Function.LeftInverse (fun x : J → Space A ↦ x j) (fun a _ ↦ a) :=
    fun _ ↦ rfl
  exact fun h ↦ not_d A (h.of_closedEmbedding
    (hr.isClosedEmbedding (continuous_apply j) (continuous_pi fun _ ↦ continuous_id)))

open OpenProblems

/-- Evaluation gives the lower bound on the degree of a nonempty power. -/
theorem power_lb [Nonempty J] :
    topLindelofDegree (Space A) ≤ topLindelofDegree (J → Space A) := by
  let j := Classical.arbitrary J
  apply coverBound_iff.mp
  intro ι U ho hc
  have h : CoverBound (J → Space A) (topLindelofDegree (J → Space A)) :=
    coverBound_iff.mpr le_rfl
  obtain ⟨D, hd, ht⟩ := h (fun i ↦ {x | x j ∈ U i})
    (fun i ↦ (ho i).preimage (continuous_apply j)) (fun x ↦ hc _)
  exact ⟨D, hd, fun y ↦ ht (fun _ ↦ y)⟩

end TopologyByExample.RankedSigma
