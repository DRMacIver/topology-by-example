/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Logic.Statement
public import TopologyByExample.Forcing.FormulaMeta.Combinators

/-!
# Closed sentences that work without Choice

Keep the same sentence when specialising to ZFC. The theorem about ZF must
already hold in every transitive model of ZF, including those without
a well-order of the reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace HasSentenceZF

variable {Q R : ZFProperty.{u}}

/-- Close the unused environment slots of the uniform formula. -/
theorem of_uniform (h : TreePoset.UniformOver NoExtra fun M _ _ ↦ Q M) :
    HasSentenceZF Q := by
  obtain ⟨φ, hs, hφ⟩ := FormulaMeta.uniform_toSentence (P := fun M _ ↦ Q M) h
  refine ⟨φ, hs, fun M _ ↦ ?_⟩
  let := TransitiveZF.noExtra M
  exact hφ M _ fun _ ↦ TransitiveModel.empty_mem M

/-- Restrict to the models used in the ZFC forcing library. -/
theorem zfc (h : HasSentenceZF Q) : HasSentence fun M _ ↦ Q M :=
  h.imp fun _ hp ↦ ⟨hp.1, fun M _ ↦ hp.2 M⟩

/-- Negation keeps the same background theory. -/
protected theorem not (h : HasSentenceZF Q) : HasSentenceZF fun M _ ↦ ¬ Q M := by
  obtain ⟨φ, hs, hφ⟩ := h
  exact ⟨.not φ, hs, fun M _ ↦ not_congr (hφ M)⟩

/-- Interpret both predicates in the same model of ZF. -/
protected theorem and (h : HasSentenceZF Q) (k : HasSentenceZF R) :
    HasSentenceZF fun M _ ↦ Q M ∧ R M := by
  obtain ⟨φ, hs, hφ⟩ := h
  obtain ⟨ψ, ht, hψ⟩ := k
  refine ⟨.and φ ψ, ?_, fun M _ ↦ and_congr (hφ M) (hψ M)⟩
  change max φ.freeBound ψ.freeBound = 0
  rw [hs, ht]
  rfl

end HasSentenceZF

end TopologyByExample.Forcing
