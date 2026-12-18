/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.Sparse
public import TopologyByExample.Generated.StudyTheory.Core
import TopologyByExample.Generated.StudyTheory.Shard00
import TopologyByExample.Generated.StudyTheory.Shard01
import TopologyByExample.Generated.StudyTheory.Shard02
import TopologyByExample.Generated.StudyTheory.Shard03
import TopologyByExample.Generated.StudyTheory.Shard04
import TopologyByExample.Generated.StudyTheory.Shard05
import TopologyByExample.Generated.StudyTheory.Shard06
import TopologyByExample.Generated.StudyTheory.Shard07

/-!
# Shared Boolean theory for generated studies

Generated from the canonical implications and conditions by `tools/gen_study_bundles.py`.
Re-exports `proposition`, `topologyRow`, and `clauses` from `.Core` and dispatches
`topology_satisfies` across the parallel proof shards `.Shard00`..`.ShardNN`.

The generator was written by Codex (OpenAI's AI model), Claude (Anthropic's AI model),
and Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
-- Per-command style linters for hand-written source are a large share of this module's cost.
set_option linter.dupNamespace false
set_option linter.unnecessarySeqFocus false
set_option linter.style.docString false
set_option linter.style.nameCheck false
set_option linter.internalConstructors false
set_option linter.tacticAnalysis false
set_option linter.overlappingInstances false
set_option linter.concreteInstances false
set_option linter.unusedDecidableInType false
set_option linter.unusedFintypeInType false
set_option linter.style.whitespace false
open TopologyByExample.Slices TopologyByExample.Slices.Sparse
public section
namespace TopologyByExample.Generated.StudyTheory
universe u
@[expose] public section
/-- The topological proposition represented by each coordinate of the full Boolean theory. -/
def proposition (X : Type u) [TopologicalSpace X] (i : Fin 307) : Prop :=
  TopologyByExample.Generated.StudyTheory.Core.proposition X i
/-- The truth values of the full Boolean theory on a topological space. -/
noncomputable def topologyRow (X : Type u) [TopologicalSpace X] : Row 307 :=
  TopologyByExample.Generated.StudyTheory.Core.topologyRow X
/-- The canonical clause table of the shared Boolean theory. -/
noncomputable def clauses (i : Fin 2767) : List (Literal 307) :=
  TopologyByExample.Generated.StudyTheory.Core.clauses i
end
/-- Every topological space satisfies every clause of the shared canonical theory. -/
theorem topology_satisfies (X : Type u) [TopologicalSpace X] : ∀ i, Satisfies (clauses i) (topologyRow X) := fun i ↦
  if h0 : i.val < 1384 then if h1 : i.val < 692 then if h2 : i.val < 346 then TopologyByExample.Generated.StudyTheory.Shard00.satisfies_shard X i (Nat.zero_le _) h2 else TopologyByExample.Generated.StudyTheory.Shard01.satisfies_shard X i (Nat.not_lt.mp h2) h1 else if h2 : i.val < 1038 then TopologyByExample.Generated.StudyTheory.Shard02.satisfies_shard X i (Nat.not_lt.mp h1) h2 else TopologyByExample.Generated.StudyTheory.Shard03.satisfies_shard X i (Nat.not_lt.mp h2) h0 else if h1 : i.val < 2076 then if h2 : i.val < 1730 then TopologyByExample.Generated.StudyTheory.Shard04.satisfies_shard X i (Nat.not_lt.mp h0) h2 else TopologyByExample.Generated.StudyTheory.Shard05.satisfies_shard X i (Nat.not_lt.mp h2) h1 else if h2 : i.val < 2422 then TopologyByExample.Generated.StudyTheory.Shard06.satisfies_shard X i (Nat.not_lt.mp h1) h2 else TopologyByExample.Generated.StudyTheory.Shard07.satisfies_shard X i (Nat.not_lt.mp h2) i.isLt
end TopologyByExample.Generated.StudyTheory
