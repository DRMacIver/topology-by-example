/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Dichotomy
public import TopologyByExample.Theorems.PfaCompactness.Normal

/-!
# Open coloring and free sequences in hereditarily normal spaces

A free sequence and a countable dense set give a completely normal tower space.
The open coloring theorem of Nyikos, Soukup and Veličković rules this out. Combining
the result with the PFA dichotomy gives compactness and countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff

open FreeTower GammaNSpace

variable {X : Type*} [TopologicalSpace X] [CountablyCompactSpace X]
    [CompletelyNormalSpace X] [T2Space X] [SeparableSpace X]

/-- In a separable countably compact completely normal Hausdorff space, an uncountable
free sequence gives a completely normal γℕ-space. -/
theorem exists_completelyNormal_gammaN_of_free
    {x : OrdinalCombinatorics.OmegaOne → X} (h : IsFreeSeq x) :
    ∃ A : OmegaOne → Set ℕ, OrdinalCombinatorics.IsIncreasingOmega1Tower A ∧
      CompletelyNormalSpace (GammaN A) := by
  obtain ⟨B⟩ := Blocks.of_free h
  have : Nonempty X := ⟨B.point ⊥ 0⟩
  obtain ⟨d, hd⟩ := TopologicalSpace.exists_dense_seq X
  obtain ⟨A, ha⟩ := exists_tower B d hd
  exact ⟨A, ha.increasing, normal_gamma ha⟩

/-- Under OCA, separable countably compact completely normal Hausdorff spaces have
no uncountable free sequence. -/
theorem no_freeSeq_of_oca (ho : SetTheory.OCA)
    (x : OrdinalCombinatorics.OmegaOne → X) : ¬IsFreeSeq x := by
  intro h
  obtain ⟨A, ha, hn⟩ := exists_completelyNormal_gammaN_of_free h
  exact oca_not_completelyNormal_gammaN ho A ha hn

/-- Under OCA, every separable countably compact completely normal Hausdorff space
has countable tightness. -/
theorem tight_of_oca_countablyCompact (ho : SetTheory.OCA) : CountablyTightSpace X :=
  tight_of_countablyCompact_no_free (no_freeSeq_of_oca ho)

end TopologyByExample.CompactHausdorff
