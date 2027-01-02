/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLadders.Rank
public import TopologyByExample.Theorems.AlphaLadders.Traces
public import TopologyByExample.Theorems.AlphaMemory.Countable

/-!
# Full strategies at infinity on compactified ladder systems

The condition on infinite traces is exactly what is needed for
second countability on countable subspaces. In particular it gives
Fréchet–Urysohn closure and α₁. A full strategy for answering
offers then exists precisely when disjoint tails can be chosen
simultaneously for all the ladders.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace OnePoint

namespace TopologyByExample.LadderSystems.Data

open Space Alpha.Choice

variable {I N : Type} (A : Data I N)

/-- The countable trace condition gives the strongest α-property
and Fréchet–Urysohn closure. -/
theorem countable_profile (h : ∀ D : Set N, D.Countable → (A.active D).Countable) :
    (∀ P : Set (OnePoint A.Space), P.Countable → SecondCountableTopology P) ∧
    FrechetUrysohnSpace (OnePoint A.Space) ∧ Alpha.Space .one (OnePoint A.Space) := by
  have := A.tight_onePoint
  have hw := A.countable_w_iff.mpr h
  exact ⟨((WSpace.countable_tests _).out 1 3).mp hw, WSpace.frechet_of_countable hw,
    WSpace.one_of_countable hw⟩

/-- At a first countable ordinary point the responder can ignore
previous offers. -/
theorem markov_coe (p : A.Space) : Markov (↑p : OnePoint A.Space) := by
  obtain ⟨V, hv⟩ := (𝓝 p).exists_antitone_basis
  refine markov_iff.mpr ⟨fun n ↦ (↑) '' V n, fun n ↦ meets_of_mem_nhds
    (isOpenEmbedding_coe.isOpenMap.image_mem_nhds (hv.mem n)), fun U hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := hv.mem_iff.mp (continuous_coe.continuousAt.preimage_mem_nhds hu)
  exact ⟨n, image_subset_iff.mpr hn⟩

/-- At infinity in a Fréchet–Urysohn compactified ladder space, answering
offers with arbitrary memory is equivalent to disjointifying the ladders
by tail cuts. -/
theorem history_iff [FrechetUrysohnSpace (OnePoint A.Space)] :
    History (∞ : OnePoint A.Space) ↔ A.Separated Set.univ := by
  rw [← A.onePoint_w_iff, ← history_iff_w]
  refine ⟨fun h x ↦ ?_, fun h ↦ h _⟩
  induction x using OnePoint.rec with
  | infty => exact h
  | coe p => exact (A.markov_coe p).history

/-- The ordinary points never cause a failure of the W-property. If
the compactification is Fréchet–Urysohn, every restriction of the game
to a countable support has a winning response exactly when the family
has countably many infinite traces on each countable set of nodes. -/
theorem countable_replies [FrechetUrysohnSpace (OnePoint A.Space)] :
    (∀ P : Set (OnePoint A.Space), P.Countable → ∀ x : P, History x) ↔
      ∀ D : Set N, D.Countable → (A.active D).Countable := by
  rw [← A.countable_w_iff]
  refine forall_congr' fun P ↦ forall_congr' fun _ ↦ ?_
  have : FrechetUrysohnSpace P := IsInducing.subtypeVal.frechetUrysohnSpace
  exact history_iff_w

end TopologyByExample.LadderSystems.Data
