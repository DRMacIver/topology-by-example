/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoAdjacentSelection

/-!
# A separable countably compact Fréchet Boolean group with α₂ but without α₁.₅

Under CH the diagonal plan gives a graph group with the Ramsey property.
The graph images of the basis rows witness failure of α₁.₅.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F)


open Cardinal

theorem exists_diagonal_system (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Nonempty (System diagonalPlan) := exists_run diagonal_runs hCH

/-- The graph data from the diagonal plan under CH. -/
def diagonalSystem (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : System diagonalPlan :=
  Classical.choice (exists_diagonal_system hCH)

/-- The graph group with countable corrections for the diagonal plan. -/
abbrev DiagonalCarrier (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) := ↥(diagonalSystem hCH).G

/-- The adjacent selection gap in a separable countably compact Fréchet group. -/
theorem diagonal_example_under_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (G : Type) (_ : TopologicalSpace G) (_ : AddCommGroup G), IsTopologicalAddGroup G ∧
      (∀ x : G, x + x = 0) ∧ T2Space G ∧ SeparableSpace G ∧ CountablyCompactSpace G ∧
      FrechetUrysohnSpace G ∧ Ramsey G ∧ Space .two G ∧ ¬Space .half G := by
  let s := diagonalSystem hCH
  exact ⟨s.G, inferInstance, inferInstance, inferInstance, s.boolean, inferInstance,
    s.separable, s.countably_compact, s.frechet, s.ramsey, s.alpha_two, s.not_alpha_half⟩

end TopologyByExample.Alpha.CompactRamsey
