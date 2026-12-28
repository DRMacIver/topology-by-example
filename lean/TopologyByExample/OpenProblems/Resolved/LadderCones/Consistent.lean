/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Model.Countable
public import TopologyByExample.OpenProblems.Resolved.LadderCones.Poset
public import TopologyByExample.OpenProblems.Resolved.LadderCones.Transfer

/-!
# The ladder principle is consistent

The forcing statement of `LadderCones.Sentence` is a sentence which is true
in the universe. By the theorem of Löwenheim and Skolem and the Mostowski collapse there is a
countable transitive model satisfying the same sentences as the universe. A generic extension of
this model satisfies the ladder principle. Hence the ladder principle is consistent with ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.LadderCones

open Forcing

/-- The ladder principle in the universe. -/
def LadderPrinciple : Prop := LadderIn (univ : Set ZFSet.{0})

/-- The ladder principle is consistent with ZFC. -/
theorem nonempty_consistent_ladderPrinciple : Nonempty (ConsistentWithZFC LadderPrinciple) := by
  obtain ⟨φ, hφ, h⟩ := exists_ladder_sentence
  obtain ⟨ψ, hψ, h'⟩ := exists_forcing_sentence
  obtain ⟨M, hM⟩ := exists_ctm_equiv (univ : Set ZFSet.{0})
  have : TransitiveModel M.carrier := M.model
  obtain ⟨N, hN⟩ := exists_ladder_model M ((h' _).1 ((hM ψ hψ).2 ((h' _).2 forcingIn_univ)))
  have : TransitiveModel N.carrier := N.model
  exact ⟨⟨φ, hφ, h _, N, (h _).2 hN⟩⟩

/-- A certificate for the consistency of the ladder principle. -/
noncomputable def ladderPrincipleConsistentWithZFC : ConsistentWithZFC LadderPrinciple :=
  nonempty_consistent_ladderPrinciple.some

end TopologyByExample.LadderCones
