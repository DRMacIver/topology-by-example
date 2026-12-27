/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.CondensationLemma
public import TopologyByExample.Forcing.Constructible.Reflection
import TopologyByExample.Forcing.Model.Countable

/-!
# A countable transitive model of the axiom of constructibility

There is a countable transitive model of ZFC and the axiom of constructibility, because the
constructible universe is a transitive model of both.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- There is a countable transitive model `M : CTM.{u}` of ZFC and the axiom of constructibility.
Hence Gödel's condensation lemma, GCH, `♢*` and `♢` hold in `M`. -/
theorem exists_ctm_axL : ∃ M : CTM.{u}, Satisfies M.carrier axL.{u} :=
  (exists_ctm_equiv constructibleClass.{u}).imp fun _ h =>
    (h _ isSentence_axL).mpr satisfies_axL_constructibleClass

end TopologyByExample.Forcing
