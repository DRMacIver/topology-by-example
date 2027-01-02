/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Internal.Reflection
public import TopologyByExample.Forcing.Internal.Compacta.Independent
import TopologyByExample.Forcing.Internal.BasicFormula
import TopologyByExample.Forcing.Internal.Cube.Models

/-!
# Independence of the catalogue properties T and V

The sentences in these certificates are the relativized topological statements
themselves, evaluated in a Cohen model and a Mathias model. Their interpretations in
the full universe recover the original catalogue assertions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.Internal

open InternalCube

/-- Independence of sequential compactness for all small compact Hausdorff spaces. -/
theorem T.independent : Nonempty (IndependentOfZFC UniverseProperty.T) :=
  independent_of_models T.exists_sentence T.univ_iff
    (let ⟨N, h, _⟩ := exists_ctm_T_and_not_V.{0}; ⟨N, h⟩)
    (let ⟨N, h, _⟩ := exists_ctm_not_T_and_V.{0}; ⟨N, h⟩)

/-- Independence of the continuum bound on separable sequentially compact compacta. -/
theorem V.independent : Nonempty (IndependentOfZFC UniverseProperty.V) :=
  independent_of_models V.exists_sentence V.univ_iff
    (let ⟨N, _, h⟩ := exists_ctm_not_T_and_V.{0}; ⟨N, h⟩)
    (let ⟨N, _, h⟩ := exists_ctm_T_and_not_V.{0}; ⟨N, h⟩)

/-- The Cohen model witnesses both signs in this conjunction. -/
theorem not_T_and_V_consistent :
    Nonempty (ConsistentWithZFC (¬ UniverseProperty.T ∧ UniverseProperty.V)) := by
  obtain ⟨N, ht, hv⟩ := exists_ctm_not_T_and_V.{0}
  have h₁ := CTM.Witnesses.of_sentence (M := N) T.exists_sentence.not (not_congr T.univ_iff) ht
  have h₂ := CTM.Witnesses.of_sentence (M := N) V.exists_sentence V.univ_iff hv
  exact (h₁.and h₂).consistent

/-- The Mathias model witnesses both signs in the opposite conjunction. -/
theorem T_and_not_V_consistent :
    Nonempty (ConsistentWithZFC (UniverseProperty.T ∧ ¬ UniverseProperty.V)) := by
  obtain ⟨N, ht, hv⟩ := exists_ctm_T_and_not_V.{0}
  have h₁ := CTM.Witnesses.of_sentence (M := N) T.exists_sentence T.univ_iff ht
  have h₂ := CTM.Witnesses.of_sentence (M := N) V.exists_sentence.not (not_congr V.univ_iff) hv
  exact (h₁.and h₂).consistent

end TopologyByExample.Forcing.Internal
