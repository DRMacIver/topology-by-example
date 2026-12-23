/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Spaces.CodedFanSpace

/-!
# Fans coding their predecessors

Thin wrapper re-exporting `TopologyByExample.CodedFans`.

Codex (OpenAI GPT-6) wrote this file under the direction of Evgenii Pavlov,
adapting parts of TbeOp0640 written by Antigravity (Google Gemini 4 Neon) under
the same direction.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CodedFans

export TopologyByExample.CodedFans
  (Symbol Gamma label slot Compatible IsFan IsAdequateSet InIdeal inIdeal_mono)

/-- The coded fan space with one non-isolated point `none`. -/
abbrev XSpace : Type := TopologyByExample.CodedFans.XSpace

lemma isOpen_XSpace_iff {U : Set XSpace} :
    IsOpen U ↔ (⟨none⟩ ∈ U → InIdeal {α : Gamma | ⟨some α⟩ ∉ U}) :=
  TopologyByExample.CodedFans.isOpen_XSpace_iff

lemma isOpen_singleton_some (α : Gamma) : IsOpen ({⟨some α⟩} : Set XSpace) :=
  TopologyByExample.CodedFans.isOpen_singleton_some α

/-- Every countable cover has a member carrying an unbounded continuous function. -/
lemma not_isSigmaBounded_XSpace : ¬ IsSigmaBounded XSpace :=
  TopologyByExample.CodedFans.not_isSigmaBounded_XSpace

/-- The coded fan space is not σ-compact. -/
lemma not_sigmaCompactSpace_XSpace : ¬ SigmaCompactSpace XSpace :=
  TopologyByExample.CodedFans.not_sigmaCompactSpace_XSpace

end TopologyByExample.OpenProblems.Solutions.CodedFans
