/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0752.Family
import all TopologyByExample.OpenProblems.Solutions.TbeOp1724
import all TopologyByExample.OpenProblems.Solutions.TbeOp0752.Operator
import all TopologyByExample.OpenProblems.Solutions.TbeOp0752.Copy

/-!
# Few operators on a Mrówka–Isbell compactum

We formalize the construction behind Theorem 2 of Koszmider and Laustsen,
*A Banach space induced by an almost disjoint family, admitting only few operators
and decompositions* (arXiv:2003.03832). A Borel matching argument supplies an almost
disjoint family controlling all matrices with uniformly bounded row sums. We use
the analysis of functionals on the one-point compactification from TBE-OP-1724.
After subtracting a scalar multiple of the identity, all outputs agree with their
value at infinity off a fixed countable set of branch points. Two coordinate maps
then give an explicit copy of the space of convergent sequences containing the range.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open OnePoint TbeOp1724 RecentProgress3Part2

/-- An uncountable almost disjoint family giving the required operator decomposition. -/
public theorem proved : KoszmiderZfcPsiCompactFewOperators := by
  obtain ⟨A, hA, ha, hF⟩ := exists_few
  refine ⟨A, OnePoint (Psi A), inferInstance, ∞, hA, ha, inferInstance,
    t2Space_onePoint_psi hA, nonempty_homeomorph_onePoint_psi A, ?_⟩
  intro T hT
  obtain ⟨c, s, hs, he⟩ := operator A hA hF T hT
  obtain ⟨i, hi, hb, hc⟩ := copy A hA s hs
  refine ⟨c, i, hi, hb, ?_⟩
  intro f
  obtain ⟨g, hg⟩ := hc ⟨fun x ↦ T f x - c * f x,
    (T f).continuous.sub (continuous_const.mul f.continuous)⟩ (he f)
  exact ⟨g, fun x ↦ sub_eq_iff_eq_add'.mp (hg x)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0752
