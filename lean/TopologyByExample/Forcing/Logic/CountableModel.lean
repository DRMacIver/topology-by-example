/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Completeness

/-!
# Countable models preserving every sentence

Passing to the whole theory of a membership structure keeps
every answer to an internal question, including all instances
of a schema. The new model need not be transitive or well-founded.
There is no assertion of an external isomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


namespace MembershipModel

/-- Agreement on every sentence in the membership language. -/
def Equivalent (N : MembershipModel.{v}) (M : MembershipModel.{u}) : Prop :=
  ∀ φ, φ.IsSentence → (N.Holds φ ↔ M.Holds φ)

variable {N : MembershipModel.{v}} {M : MembershipModel.{u}}

theorem Equivalent.models (h : N.Equivalent M) (T : AxiomSystem) :
    N.Models T.theory ↔ M.Models T.theory :=
  forall_congr' fun φ => forall_congr' fun hφ => h φ (T.isSentence hφ)

theorem Equivalent.profile (h : N.Equivalent M) (a : SetAxiom) :
    N.profile a ↔ M.profile a :=
  forall_congr' fun φ => forall_congr' fun hφ => h φ (a.closed hφ)

theorem countable_copy (M : MembershipModel.{u}) :
    ∃ N : MembershipModel.{0}, N.Enumerated ∧ N.Equivalent M := by
  let T := fun φ : ZFFormula => φ.IsSentence ∧ M.Holds φ
  have hm : M.Models T := fun _ h => h.2
  obtain ⟨N, he, hn, _⟩ := countermodel (fun _ h => h.1) hm.consistent
  refine ⟨N, he, fun φ hc => ⟨fun h => ?_, fun h => hn _ ⟨hc, h⟩⟩⟩
  apply Classical.byContradiction
  intro k
  exact (N.holds_not hc).mp (hn _ ⟨hc, (M.holds_not hc).mpr k⟩) h

end MembershipModel

end TopologyByExample.Forcing
