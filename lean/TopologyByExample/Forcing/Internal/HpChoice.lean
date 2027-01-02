/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Internal.Fan.Compact
public import TopologyByExample.Forcing.Internal.Fan.Selections
public import TopologyByExample.Forcing.Logic.MultipleChoice

/-!
# Hereditary paracompactness and Choice

The literal open-cover assertion Hp implies Choice over transitive ZF.
In particular it has a negative value in every symmetric model here
where Choice fails, regardless of its value in the ground model.
The witness uses a point-finite family of clopens, so the obstruction
is present even for this restricted class of Corson witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
  {x y U V A B : ZFSet.{u}}


/-- It suffices to test the punctured fans of nonempty sets. -/
theorem Fan.multipleChoice
    (h : ∀ A, ∀ ha : A ∈ M, (∀ E ∈ A, E ≠ ∅) →
      Paracompact M (Fan.total A) (Fan.punctured ha).traces) : MultipleChoiceIn M :=
  fun A ha hn ↦ Fan.multiple ha hn (h A ha hn)

theorem Hp.multipleChoice (h : Hp M) : MultipleChoiceIn M := by
  refine Fan.multipleChoice fun A ha _ ↦ ?_
  have hp := h _ (Fan.carrier_mem ha) _ (Fan.opens_mem ha) (Fan.topology ha)
    (Fan.compact ha) (Fan.hausdorff ha) (Fan.completelyNormal ha) (Fan.corson ha)
  exact hp _ (Fan.punctured ha).mem_power

/-- In a transitive model of ZF, Hp entails full Choice. -/
theorem Hp.choice (h : Hp M) : ChoiceIn M := h.multipleChoice.choice

theorem not_hp_of_not_choice (hn : ¬ ChoiceIn M) : ¬ Hp M := fun h ↦ hn h.choice

/-- A concrete negative test even without assuming that Hp holds in a larger model. -/
theorem Fan.counterexample (hn : ¬ ChoiceIn M) :
    ∃ A, ∃ ha : A ∈ M, (∀ E ∈ A, E ≠ ∅) ∧
      ¬ Paracompact M (Fan.total A) (Fan.punctured ha).traces := by
  by_contra! h
  exact hn (Fan.multipleChoice h).choice

end TopologyByExample.Forcing.Internal
