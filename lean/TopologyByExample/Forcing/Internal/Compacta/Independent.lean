/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence

/-!
# Independence from a faithful interpretation with opposite models

One uniform sentence is used in both models. Its interpretation in the full universe
identifies the Lean proposition certified by the two models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.Internal


/-- Opposite models of an interpreted property certify independence of its ambient form. -/
theorem independent_of_models {Q : (M : Set ZFSet.{0}) → [TransitiveModel M] → Prop}
    {P : Prop} (hs : HasSentence Q) (hu : Q Set.univ ↔ P)
    (hp : ∃ M : CTM.{0}, Q M.carrier) (hn : ∃ N : CTM.{0}, ¬ Q N.carrier) :
    Nonempty (IndependentOfZFC P) := by
  obtain ⟨φ, hφ, he⟩ := hs
  obtain ⟨M, hm⟩ := hp
  obtain ⟨N, hn⟩ := hn
  exact ⟨⟨⟨φ, hφ, (he _).trans hu, M, (he _).mpr hm⟩, N, fun h ↦ hn ((he _).mp h)⟩⟩

end TopologyByExample.Forcing.Internal
