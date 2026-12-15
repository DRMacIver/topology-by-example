/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Theorems.BetaNatLEquivalence

/-!
# `βℕ` is not `l`-equivalent to a compactum with a convergent sequence

Open Problem 4.4.12 of Tkachuk's *A `C_p`-Theory Problem Book*, Volume 4 (as catalogued) asks
whether every infinite compact Hausdorff space is `l`-equivalent to a compact Hausdorff space
containing a nontrivial convergent sequence. The space `βℕ` is not: this is
`TopologyByExample.CpLinear.not_lEquivalent_betaNat`, which this file applies to the catalogue
statement.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0446

open TopologyByExample.OpenProblems.TkachukCpVol4

/-- **TBE-OP-0446** (Tkachuk, *A `C_p`-Theory Problem Book* Vol. 4, Open Problem 4.4.12, as
catalogued): not every infinite compact Hausdorff space is `l`-equivalent to a compact Hausdorff
space containing a nontrivial convergent sequence. The space `βℕ` is a counterexample. -/
theorem not_compactLEquivToCompactWithConvergentSeq :
    ¬ CompactLEquivToCompactWithConvergentSeq := by
  intro H
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective _ Ultrafilter.pure_injective
  obtain ⟨Y, _, -, _, _, hseq, hl⟩ :=
    H (Ultrafilter ℕ) inferInstance inferInstance inferInstance inferInstance
  exact CpLinear.not_lEquivalent_betaNat hseq hl

end TopologyByExample.OpenProblems.Solutions.TbeOp0446
