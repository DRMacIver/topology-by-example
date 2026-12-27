/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Triples.Together
public import TopologyByExample.OpenProblems.Resolved.BetaNatPseudoradial

/-!
# Pseudoradial spaces containing a copy of βℕ

The chain space containing βℕ embeds in a homogeneous pseudoradial space.
A further extension gives a common witness for three triples.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.CubeBeta

open RadialMore

/-- A homogeneous pseudoradial space containing an embedded copy of βℕ. -/
theorem homogeneous_beta :
    ∃ (X : Type) (_ : TopologicalSpace X), ContainsBetaNat X ∧ Pseudo X ∧ HomogeneousSpace X := by
  obtain ⟨X, _, _, hb, hp⟩ := OpenProblems.Resolved.BetaNatPseudoradial.op11337
  obtain ⟨_, hf⟩ := hb.out
  exact ⟨Hull X, inferInstance, ⟨_, Hull.embedding.comp hf⟩, Hull.pseudo hp, Hull.homogeneous⟩

/-- One ZFC example realising all three triples with pseudoradiality and
an embedded copy of βℕ. -/
theorem triples :
    ∃ (X : Type) (_ : TopologicalSpace X), ContainsBetaNat X ∧ Pseudo X ∧
      FinitelyManyOrbitsSpace X ∧ SemiregularSpace X ∧ ¬AdmitsHSpaceStructure X := by
  obtain ⟨X, _, _, hb, hp⟩ := OpenProblems.Resolved.BetaNatPseudoradial.op11337
  exact ⟨Together X, inferInstance, together hb hp⟩

end TopologyByExample.CubeBeta
