/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Internal.MpReflection
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Internal.Reals.MpModels

/-!
# Independence of Menger productivity on sets of reals

We interpret the same sentence in the universe, in a model of CH, and in
its Miller extension. In the universe we use the equivalence of productivity
for subspaces of Cantor space and of the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

/-- ZFC neither proves nor refutes Menger productivity on sets of reals. -/
noncomputable def independent : IndependentOfZFC UniverseProperty.Mp where
  sentence := exists_sentence.{0}.choose
  isSentence := exists_sentence.{0}.choose_spec.1
  faithful := (exists_sentence.{0}.choose_spec.2 _).trans univ_iff
  model := by
    obtain ⟨M, G, hG, -, hp⟩ := exists_change.{0}
    exact ⟨M.extend _ hG, (exists_sentence.choose_spec.2 _).mpr hp⟩
  model_not := by
    obtain ⟨M, -, -, hn, -⟩ := exists_change.{0}
    exact ⟨M, mt (exists_sentence.choose_spec.2 _).mp hn⟩

assert_standard_axioms independent

end TopologyByExample.Forcing.Internal.Mp
