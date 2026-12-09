/-
Copyright (c) 2026 Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman.
All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.UniformKronecker

/-!
# A character with a prescribed half-turn value

The local fusion starts from a character taking a chosen nonzero element to the half-turn of the
circle.  Torsion-freeness makes this one-point prescription compatible with every integer
relation, and divisibility of the circle extends it to the ambient group.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/InitialCharacter.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
no other change was needed; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace

noncomputable section

universe u

/-- Every nonzero element of a torsion-free Abelian group can be sent exactly to `1/2` in the
unit additive circle. -/
theorem exists_character_apply_eq_half
    {G : Type u} [AddCommGroup G] [IsAddTorsionFree G]
    {x : G} (hx : x ≠ 0) :
    ∃ χ : G →+ UnitAddCircle, χ x = ((1 / 2 : ℝ) : UnitAddCircle) := by
  let z : Fin 1 → G := fun _ ↦ x
  let t : Fin 1 → UnitAddCircle := fun _ ↦ ((1 / 2 : ℝ) : UnitAddCircle)
  have hrel : RespectsRelations z t := by
    rw [respectsRelations_iff]
    intro a ha
    have ha0 : a 0 = 0 := by
      have : a 0 • x = 0 := by simpa [z] using ha
      exact (IsAddTorsionFree.zsmul_eq_zero_iff_left hx).mp this
    simp [t, ha0]
  obtain ⟨χ, hχ⟩ := exists_character_of_respectsRelations z t hrel
  exact ⟨χ, by simpa [z, t] using hχ 0⟩

/-- The half-turn is nonzero. -/
theorem half_ne_zero : (((1 / 2 : ℝ) : UnitAddCircle)) ≠ 0 := by
  intro hzero
  rw [AddCircle.coe_eq_zero_iff] at hzero
  obtain ⟨n, hn⟩ := hzero
  have hnR : (n : ℝ) = 1 / 2 := by simpa using hn
  have hn' : (2 : ℝ) * (n : ℝ) = 1 := by linarith
  have hnInt : (2 : ℤ) * n = 1 := by exact_mod_cast hn'
  omega

end

end TopologyByExample.Wallace
