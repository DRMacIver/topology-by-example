/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointExamples
import all TopologyByExample.Theorems.CutPointExamples

/-!
# Sequentiality of spaces with attached lines

Sequential closedness can be tested after taking preimages on each line
and on the zero section. Conversely the base is a quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AttachedLines

/-- Attaching a line at each point preserves and reflects sequentiality. -/
theorem sequentialSpace_iff {X : Type*} [TopologicalSpace X] :
    SequentialSpace (AttachedLines X) ↔ SequentialSpace X := by
  constructor
  · intro _
    exact (IsQuotientMap.of_inverse continuous_zeroSection continuous_base
      (fun _ ↦ rfl)).sequentialSpace
  intro _
  refine ⟨fun F h ↦ isOpen_compl_iff.mp (open_iff.mpr ⟨?_, fun x ↦ ?_⟩)⟩
  · exact (h.preimage continuous_zeroSection.seqContinuous).isClosed.isOpen_compl
  exact (h.preimage (continuous_line x).seqContinuous).isClosed.isOpen_compl

end TopologyByExample.AttachedLines
