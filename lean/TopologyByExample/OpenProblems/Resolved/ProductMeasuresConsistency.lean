/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresSeparate
public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresSyntax
public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresFaithful
public import TopologyByExample.Axioms.Independence.PFA

/-!
# Consistency of finite control

In the extension of a model with a supercompact cardinal by supercompact many Cohen reals, every
set has finite control. This principle is a combinatorial form of the endowments of Dow, Tall and
Weiss. It implies that perfectly normal first countable spaces with a point-countable base are
collectionwise normal, and that first countable countably paracompact collectionwise Hausdorff
spaces are strongly collectionwise Hausdorff.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.FiniteControl

open Forcing

/-- Finite control of all sets is consistent relative to a supercompact cardinal. -/
@[expose] noncomputable def principleConsistent : ConsistentRelativeToSupercompact Principle where
  sentence := exists_sentence.choose
  isSentence := exists_sentence.choose_spec.1
  faithful := (exists_sentence.choose_spec.2 Set.univ).trans faithful
  model M _ h := by
    obtain ⟨N, hN⟩ := exists_model M h
    exact ⟨N, (exists_sentence.choose_spec.2 N.carrier).mpr hN⟩

end TopologyByExample.OpenProblems.Resolved.FiniteControl
