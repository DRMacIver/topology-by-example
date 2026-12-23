/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.OpenProblems.Resolved.DuplicateCp
import TopologyByExample.OpenProblems.Resolved.DuplicateK
import TopologyByExample.OpenProblems.Resolved.PuncturedBetaNat

/-!
# Failure of k-separability under linear equivalence

Tkachuk, *A Cp-Theory Problem Book*, vol. 4, Problems 4.4.3 and 4.2.7.
The punctured Stone–Čech compactification of the naturals is countably compact,
separable and noncompact. Adding the one-point compactification of a discrete
copy preserves a dense countable union of compact sets. In the linearly equivalent
duplicate with one extra isolated point, density forces every outer point into
the union. Projection would then make the original space σ-compact.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.DuplicateK

open TkachukCpVol4

private theorem counterexample :
    ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      T35Space X ∧ T35Space Y ∧ AreLEquivalent X Y ∧ IsKSeparable X ∧ ¬ IsKSeparable Y := by
  let X := PuncturedBetaNat.Space
  have : T35Space X := PuncturedBetaNat.t35Space
  have : CountablyCompactSpace X := PuncturedBetaNat.countablyCompactSpace
  exact ⟨_, _, _, _, left_t35 X, right_t35 X, DuplicateCp.duplicate_equivalent X,
    left_kSeparable PuncturedBetaNat.kSeparable, right_not_kSeparable
      PuncturedBetaNat.not_compactSpace⟩

/-- TBE-OP-3546. Linear equivalence can destroy a dense σ-compact subspace. -/
theorem tbeOp3546 : ¬ LEquivPreservesKSeparable := by
  obtain ⟨X, Y, _, _, hX, hY, e, hk, hn⟩ := counterexample
  exact fun h ↦ hn (h X Y hX hY e hk)

/-- TBE-OP-3917. The same pair witnesses failure for t-equivalence. -/
theorem tbeOp3917 : ¬ TEquivPreservesKSeparable := by
  obtain ⟨X, Y, _, _, hX, hY, ⟨e, _, _⟩, hk, hn⟩ := counterexample
  exact fun h ↦ hn (h X Y hX hY ⟨e⟩ hk)

end TopologyByExample.OpenProblems.Solutions.DuplicateK
