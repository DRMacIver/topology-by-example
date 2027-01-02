/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Codes
public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Certificates.Sentence
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductSentence
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# A sentence for the singular open splitting model

This packages the two Cantor-space bounds and cofinality in one sentence.
The construction in `Answer` supplies a model of this hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open Forcing Forcing.TransitiveModel Forcing.FormulaMeta Forcing.ProductModel
open Forcing.TreePoset (Uniform)

private theorem uniform_changes :
    Uniform.{u} fun _ _ ρ ↦ Changes (ρ 0) (ρ 1) (ρ 2) := by
  unfold Changes
  uform_auto

private theorem uniform_avoids :
    Uniform.{u} fun _ _ ρ ↦ Avoids (ρ 0) (ρ 1) := by
  unfold Avoids
  uform_auto

private theorem uniform_quietAt :
    Uniform.{u} fun V _ ρ ↦ QuietAt V (ρ 0) (ρ 1) := by
  unfold QuietAt
  uform_auto [uniform_avoids, uniform_changes, term_cantor]

private theorem uniform_quiet :
    Uniform.{u} fun V _ ρ ↦ QuietIn V (ρ 0) := by
  unfold QuietIn
  uform_auto [uniform_quietAt, term_cantor]

private theorem uniform_cofinal :
    Uniform.{u} fun V _ ρ ↦ CountableCofinalityIn V (ρ 0) (ρ 1) := by
  unfold CountableCofinalityIn
  uform_auto

/-- One sentence expresses the desired model properties in every transitive model. -/
theorem hasSentence_model : HasSentence.{u} fun V _ ↦ HasSplitModel V := by
  refine HasSentence.of_uniform ?_
  unfold HasSplitModel
  uform_auto [uniform_cofinal, uniform_split, uniform_quiet]

/-- The cardinal and the splitting witnesses in the ambient universe. -/
def AmbientModel : Prop := HasSplitModel (Set.univ : Set ZFSet.{0})

/-- A transitive model with the three witnesses gives a certificate. -/
def consistentOfModel (h : ∃ M : CTM.{0}, HasSplitModel M.carrier) :
    ConsistentWithZFC AmbientModel where
  sentence := hasSentence_model.{0}.choose
  isSentence := hasSentence_model.{0}.choose_spec.1
  faithful := hasSentence_model.{0}.choose_spec.2 Set.univ
  model := by
    obtain ⟨M, hM⟩ := h
    exact ⟨M, (hasSentence_model.{0}.choose_spec.2 M.carrier).2 hM⟩

/-- The ambient sentence implies the catalogue proposition for the real line. -/
theorem of_ambient (h : AmbientModel) : OpenSplittingCountableCofinality := of_model h

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
