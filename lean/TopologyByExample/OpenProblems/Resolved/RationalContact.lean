/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.ContactRigid.Groups.AffineProfile
import TopologyByExample.Spaces.ContactRigid.Action

/-!
# The rational affine group acting on a countable connected Hausdorff space

Use the action of the affine permutations of ℚ with the contact topology.
Translations witness failure of the homeomorphism fixed point property, and
the finiteness of compact subsets obstructs continuity of composition.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Resolved.AffineProfile

open TopologyByExample.AffineProfile

private theorem witness :
    ∃ (X : Type) (_ : TopologicalSpace X),
      CountableHomeomorphismGroup X ∧ FinitelyManyOrbitsSpace X ∧
      ¬ AbelianHomeomorphismGroup X ∧ ¬ TorsionHomeomorphismGroup X ∧
      ¬ CompactOpenHomeoGroup X ∧ ¬ HomeomorphismFixedPointProperty X ∧
      T2Space X ∧ PreconnectedSpace X ∧ StronglyTwoHomogeneousSpace X ∧
      ¬ FiniteHomeomorphismGroup X := by
  obtain ⟨t, ht, hp, hc, he, hf⟩ := ContactRigid.thin_action
    (affine ℚ) ℚ two finite_fixed
  obtain ⟨hcnt, hfo, hna, hnt, hnf, htwo, hinf⟩ := properties hc he
  exact ⟨ℚ, t, hcnt, hfo, hna, hnt, negative hc hf, hnf, ht, hp, htwo, hinf⟩

/-- TBE-OP-6383. Connected and doubly transitive with discontinuous composition. -/
public theorem op6383 : HomeomorphismProfile00100011101100001101000 := by
  obtain ⟨X, t, hcnt, hfo, hna, hnt, hnc, hnf, ht, hp, htwo, _⟩ := witness
  exact ⟨X, t, hcnt, hfo, hna, hnt, hnc, hnf, ht, hp, htwo⟩

/-- TBE-OP-11653. A countably infinite homeomorphism group can be doubly transitive
on a Hausdorff space. -/
public theorem op11653 : HomeomorphismObstructionRowMUA11653 := by
  obtain ⟨X, t, hcnt, _, _, _, _, _, ht, _, htwo, hinf⟩ := witness
  exact ⟨X, t, inferInstance, hinf, hcnt, htwo, ht⟩

end TopologyByExample.OpenProblems.Resolved.AffineProfile
