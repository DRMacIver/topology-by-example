/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.EventualBounds

/-!
# `𝔟 = 𝔠` gives a P-point

Problem TBE-OP-0511 asks whether `𝔟 = 𝔠` implies that there is a P-point ultrafilter on `ℕ`.
It does, in ZFC, as an immediate corollary of a theorem of Ketonen: `𝔟 ≤ 𝔡 ≤ 𝔠`, so `𝔟 = 𝔠`
forces `𝔡 = 𝔠`, and `𝔡 = 𝔠` gives a P-point (J. Ketonen, *On the existence of P-points in the
Stone-Čech compactification of integers*, Fund. Math. 92 (1976) 91–94, Theorem 1.2). Ketonen's
theorem is already in the library as
`TopologyByExample.SetTheory.existsPPointUltrafilter_of_dominatingNumber_eq_continuum` (whose
proof follows Halbeisen's textbook); this file only identifies the bounding number used in the
problem statement with the library's.

Ketonen's paper was read directly. Blass's handbook chapter on combinatorial cardinal
characteristics, the source cited for the problem, was not read directly; a literature search
reports that it records Ketonen's theorem and does not pose the implication from `𝔟 = 𝔠` as a
question.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0511

/-- The bounding number of the problem statements is the library's bounding number. -/
theorem boundingNumber_eq :
    OpenProblems.boundingNumber = CardinalCharacteristics.boundingNumber := by
  have key : ∀ f g : ℕ → ℕ, OpenProblems.EventuallyLeNat f g ↔ f ≤ᶠ[atTop] g := fun f g ↦
    (eventually_atTop (p := fun n ↦ f n ≤ g n)).symm
  unfold OpenProblems.boundingNumber CardinalCharacteristics.boundingNumber
  congr 1
  ext κ
  simp only [Set.mem_ofPred_eq, CardinalCharacteristics.IsUnbounded,
    CardinalCharacteristics.IsEventuallyBounded, key]
  push Not
  exact ⟨fun ⟨F, hF, h⟩ ↦ ⟨F, h, hF⟩, fun ⟨F, h, hF⟩ ↦ ⟨F, hF, h⟩⟩

/-- **TBE-OP-0511** holds: `𝔟 = 𝔠` implies that there is a P-point (a corollary of Ketonen's
theorem that `𝔡 = 𝔠` implies that there is a P-point). -/
theorem proved : PorterWoodsMonkSetTheory.BoundingEqContinuumImpliesExistsPPoint := by
  intro hb
  rw [boundingNumber_eq] at hb
  refine SetTheory.existsPPointUltrafilter_of_dominatingNumber_eq_continuum ?_
  exact CardinalCharacteristics.dominatingNumber_le_continuum.antisymm
    (hb ▸ CardinalCharacteristics.boundingNumber_le_dominatingNumber)

end TopologyByExample.OpenProblems.Solutions.TbeOp0511
