/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Assembly
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Tests
import Mathlib.Basic.Denumerable

/-!
# The index and extraction tests on a countable subgroup

Enumerate the subgroup and transfer its nowhere dense sets, complements
of neighborhoods of the identity and convergent sets to the natural numbers.
Sequentiality in the ambient group and avoidance of nowhere dense sets
in the subgroup suffice for the two tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

open Nowhere

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  [SequentialSpace G] {H : Subgroup G} [Countable H]

namespace Avoidance

variable (ha : Avoidance H)

include ha

/-- The three families on the subgroup supply the obstruction. -/
theorem obstruction (hm : ¬ MetrizableSpace H) (e : ℕ ≃ H) {g : H} (hg : g ≠ 1) :
    StrongObstruction {X | IsNowhereDense (e '' X)} {d | (e '' d)ᶜ ∈ 𝓝 (1 : H)}
      {c | Converges 1 (e '' c)} (fun a b ↦ e.symm (twist g (e a) (e b))) := by
  refine IdealGroups.obstruction IsEmbedding.subtypeVal ?_ (Nowhere.split hm)
    ha.avoid_family e hg
  exact {
    proper := by simp [IsNowhereDense]
    small := fun _ h ↦ Nowhere.finite hm h
    lower := fun _ h _ hs ↦ h.mono hs
    union := fun _ h _ k ↦ h.union k
    closed := fun _ h ↦ h.closure
    right := fun _ h b ↦ (Homeomorph.mulRight b).isEmbedding.isInducing.isNowhereDense_image h
    tests := fun _ h ↦ ha.tests h }

/-- Under the stronger dichotomy a countable subgroup of a sequential group
is metrizable if it satisfies property (C). -/
theorem metrizable (h : StrongDichotomy) : MetrizableSpace H := by
  by_contra hn
  have : Infinite H := infinite_univ_iff.mp fun hf ↦ by
    simpa [IsNowhereDense] using Nowhere.finite hn hf
  obtain ⟨e⟩ : Nonempty (ℕ ≃ H) := inferInstance
  obtain ⟨g, hg⟩ := exists_ne (1 : H)
  exact h _ _ _ _ (ha.obstruction hn e hg)

end Avoidance

/-- The two-step witness supplies the required avoidance on a dense subgroup. -/
theorem Witness.metrizable (W : Witness H) (F : Coordinates G)
    (hs : HasFiniteSequentialOrderLe G 2) (hd : Dense (H : Set G)) (h : StrongDichotomy) :
    MetrizableSpace G := by
  have : MetrizableSpace H := (W.avoidance F hs hd).metrizable h
  exact metrizable_of_dense_subgroup H hd

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
