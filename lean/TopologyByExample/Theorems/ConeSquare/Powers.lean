/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Cube
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Logic.Equiv.Nat
import Mathlib.Data.Nat.Pairing

/-!
# Higher powers of a square root of the Hilbert cube

Pairing coordinates makes the countable power a Hilbert cube. Removing
just one coordinate then shows that the original space is absorbed by
the Hilbert cube. Consequently every finite power from the square on is
also a Hilbert cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

variable {X : Type*} [TopologicalSpace X]

/-- The countable power of a space whose square is the Hilbert cube
is itself the Hilbert cube. -/
theorem countable_power (h : IsCube (X × X)) : IsCube (ℕ → X) := by
  obtain ⟨e⟩ := h
  let d : (ℕ → X) ≃ₜ (ℕ → X) × (ℕ → X) :=
    (Homeomorph.piCongrLeft (Y := fun _ ↦ X) Equiv.natSumNatEquivNat.symm).trans
      Homeomorph.sumArrowHomeomorphProdArrow
  let p : (ℕ → X) × (ℕ → X) ≃ₜ (ℕ → X × X) :=
    { toFun := fun z i ↦ (z.1 i, z.2 i)
      invFun := fun z ↦ (fun i ↦ (z i).1, fun i ↦ (z i).2)
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  let f : (ℕ → Q) ≃ₜ Q :=
    Homeomorph.piCurry.symm.trans (Homeomorph.piCongrLeft (Y := fun _ ↦ I) Nat.pairEquiv)
  exact ⟨((d.trans p).trans (Homeomorph.piCongrRight fun _ ↦ e)).trans f⟩

/-- Every square root of the Hilbert cube is a Hilbert cube factor. -/
theorem factor_of_square (h : IsCube (X × X)) : IsFactor X := by
  obtain ⟨e⟩ := countable_power h
  let d : (ℕ → X) ≃ₜ (Fin 1 → X) × (ℕ → X) :=
    (Homeomorph.piCongrLeft (Y := fun _ ↦ X) (finSumNatEquiv 1)).symm.trans
      Homeomorph.sumArrowHomeomorphProdArrow
  exact ⟨((Homeomorph.funUnique (Fin 1) X).symm.prodCongr e.symm).trans (d.symm.trans e)⟩

/-- Every finite power with at least two factors is again a Hilbert cube. -/
theorem finite_power (h : IsCube (X × X)) (n : ℕ) : IsCube (Fin (n + 2) → X) := by
  induction n with
  | zero => exact h.of_homeomorph Homeomorph.finTwoArrow
  | succ n ih =>
    obtain ⟨e⟩ := ih
    let d : (Fin (n + 2 + 1) → X) ≃ₜ (Fin (n + 2) → X) × (Fin 1 → X) :=
      (Homeomorph.piCongrLeft (Y := fun _ ↦ X) finSumFinEquiv).symm.trans
        Homeomorph.sumArrowHomeomorphProdArrow
    have hf : IsCube (X × Q) := factor_of_square h
    exact hf.of_homeomorph
      ((d.trans (e.prodCongr (Homeomorph.funUnique (Fin 1) X))).trans (Homeomorph.prodComm Q X))

end TopologyByExample.ConeSquare
