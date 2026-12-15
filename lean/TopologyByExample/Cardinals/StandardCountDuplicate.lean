/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCountBranch
public import TopologyByExample.Cardinals.StandardCompact
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Operators.CofinitePoint
import all TopologyByExample.Operators.DuplicateTransfers
import TopologyByExample.Crosswalk.AssertDecl

/-!
# π-weight under duplication and cofinite-point extensions

Any nonempty open set in an Alexandroff duplicate contains a nonempty
finite open set. In the cofinite-point extension of an infinite space
a π-base lifts directly from the open dense original.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open AlexandroffDuplicate

theorem duplicate_piWeight_countable {X : Type} [TopologicalSpace X] [Countable X] :
    piWeight (AlexandroffDuplicate X) = ℵ₀ := by
  let : Countable (AlexandroffDuplicate X) := countable_iff.mpr inferInstance
  let B := {V : Set (AlexandroffDuplicate X) | IsOpen V ∧ V.Nonempty ∧ V.Finite}
  refine le_antisymm ((piWeight_le_iff le_rfl).mpr ⟨B,
    ⟨fun _ h ↦ ⟨h.1, h.2.1⟩, ?_⟩, ?_⟩) (aleph0_le_piWeight _)
  · intro V hv hn
    obtain ⟨A, hs, ho, ha, hf⟩ := finite_open hv hn
    exact ⟨A, ⟨ho, ha, hf⟩, hs⟩
  · refine (mk_le_mk_of_subset (show B ⊆ range (fun s : Finset (AlexandroffDuplicate X) ↦
        (s : Set (AlexandroffDuplicate X))) from ?_)).trans (mk_range_le.trans mk_le_aleph0)
    exact fun V hv ↦ ⟨hv.2.2.toFinset, hv.2.2.coe_toFinset⟩

open CofinitePoint in
theorem cofinitePoint_piWeight_le {X : Type} [TopologicalSpace X] [Infinite X] :
    piWeight (CofinitePoint X) ≤ piWeight X := by
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := exists_piBase_mk_le_piWeight X
  rw [piWeight_le_iff (aleph0_le_piWeight _)]
  refine ⟨Set.image base '' B, ⟨?_, ?_⟩, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨openEmbedding.isOpenMap V (hb _ hv).1, (hb _ hv).2.image base⟩
  intro V ho hn
  obtain ⟨U, hu, hs⟩ := hr _ ho.1 (trace_nonempty ho hn)
  exact ⟨_, mem_image_of_mem _ hu, image_subset_iff.mpr hs⟩

open CountableCoreExample

private theorem point_infinite : Infinite Point :=
  Infinite.of_injective (fun j : ℕ ↦ (⟨0, 0, j⟩ : Point)) (by simp [Function.Injective])

theorem duplicateBranch_piWeight : piWeight (AlexandroffDuplicate Point) = ℵ₀ :=
  duplicate_piWeight_countable

theorem duplicateBranch_weight : 𝔠 ≤ weight (AlexandroffDuplicate Point) :=
  branch_weight.trans (weight_le_of_embedding innerEmbedding)

theorem cofiniteBranch_piWeight : piWeight (CofinitePoint Point) = ℵ₀ := by
  let := point_infinite
  exact le_antisymm (cofinitePoint_piWeight_le.trans_eq branch_piWeight) (aleph0_le_piWeight _)

theorem cofiniteBranch_weight : 𝔠 ≤ weight (CofinitePoint Point) :=
  branch_weight.trans (weight_le_of_embedding CofinitePoint.openEmbedding.isEmbedding)

theorem cofiniteDuplicateBranch_piWeight :
    piWeight (CofinitePoint (AlexandroffDuplicate Point)) = ℵ₀ := by
  let := point_infinite
  let : Infinite (AlexandroffDuplicate Point) := Infinite.of_injective _ innerEmbedding.injective
  exact le_antisymm (cofinitePoint_piWeight_le.trans_eq duplicateBranch_piWeight)
    (aleph0_le_piWeight _)

theorem cofiniteDuplicateBranch_weight :
    𝔠 ≤ weight (CofinitePoint (AlexandroffDuplicate Point)) :=
  duplicateBranch_weight.trans (weight_le_of_embedding CofinitePoint.openEmbedding.isEmbedding)

assert_standard_axioms cofiniteDuplicateBranch_piWeight
assert_standard_axioms cofiniteDuplicateBranch_weight

end TopologyByExample.Cardinals.Standard
