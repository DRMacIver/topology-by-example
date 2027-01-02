/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Theory

/-!
# Prescribing answers to a family of questions

Questions need not be decidable, finite or independent. Even incompatible
answers to two occurrences of the same sentence have their literal meaning.
A schema remains a family of axioms. Its failure cannot in general be
specified simply by negating every instance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace AxiomSystem

variable {ι : Type v} (S : AxiomSystem) (q : ι → ZFFormula)
  (closed : ∀ i, (q i).IsSentence) (answers : ι → Prop)

/-- Add each sentence or its negation according to the prescribed answer. -/
def prescribe : AxiomSystem where
  uses := S.uses
  extra φ := S.extra φ ∨ ∃ i, (answers i ∧ φ = q i) ∨ (¬ answers i ∧ φ = (q i).not)
  closed φ h := by
    rcases h with h | ⟨i, ⟨_, rfl⟩ | ⟨_, rfl⟩⟩
    · exact S.closed φ h
    · exact closed i
    · exact closed i

theorem prescribe_extends : (S.prescribe q closed answers).Extends S :=
  fun _ h => h.imp_right Or.inl

end AxiomSystem

theorem MembershipModel.models_prescribe {ι : Type v} (M : MembershipModel.{u})
    (S : AxiomSystem) (q : ι → ZFFormula) (closed : ∀ i, (q i).IsSentence) (answers : ι → Prop) :
    M.Models (S.prescribe q closed answers).theory ↔
      M.Models S.theory ∧ ∀ i, M.Holds (q i) ↔ answers i := by
  constructor
  · intro h
    refine ⟨h.restrict (S.prescribe_extends q closed answers), fun i => ⟨?_, ?_⟩⟩
    · intro hp
      exact Classical.byContradiction fun hn =>
        (M.holds_not (closed i)).mp (h _ (.inr (.inr ⟨i, .inr ⟨hn, rfl⟩⟩))) hp
    exact fun ha => h _ (.inr (.inr ⟨i, .inl ⟨ha, rfl⟩⟩))
  rintro ⟨h, he⟩ φ (ha | he' | ⟨i, ⟨ht, rfl⟩ | ⟨hf, rfl⟩⟩)
  · exact h _ (.inl ha)
  · exact h _ (.inr he')
  · exact (he i).mpr ht
  exact (M.holds_not (closed i)).mpr fun hp => hf ((he i).mp hp)

end TopologyByExample.Forcing
