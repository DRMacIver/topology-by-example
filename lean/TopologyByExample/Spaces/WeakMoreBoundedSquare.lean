/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreBounded
public import Mathlib.Logic.Equiv.Nat

/-!
# Even and odd coordinates of bounded sequences

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

/-- Partition a bounded sequence by the parity of the index. -/
def sequencesSquare : Sequences ≃ₜ Sequences × Sequences := by
  let S := (bounded : Set (ℕ → ℝ))
  let e := (Homeomorph.piCongrLeft (Y := fun _ : ℕ ↦ ℝ)
    Equiv.natSumNatEquivNat).symm.trans Homeomorph.sumArrowHomeomorphProdArrow
  apply Homeomorph.trans _ (Homeomorph.Set.prod S S)
  refine e.subtype ?_
  intro x
  constructor
  · rintro ⟨a, ha⟩
    exact ⟨⟨a, fun i ↦ ha (Equiv.natSumNatEquivNat (Sum.inl i))⟩,
      ⟨a, fun i ↦ ha (Equiv.natSumNatEquivNat (Sum.inr i))⟩⟩
  rintro ⟨⟨a, ha⟩, ⟨b, hb⟩⟩
  refine ⟨max a b, fun n ↦ ?_⟩
  obtain ⟨i | j, rfl⟩ := Equiv.natSumNatEquivNat.surjective n
  · exact (ha i).trans (le_max_left _ _)
  exact (hb j).trans (le_max_right _ _)

/-- The positive finite powers all have the same type. -/
def positivePower (n : ℕ) : (Fin (n + 1) → Sequences) ≃ₜ Sequences :=
  match n with
  | 0 => Homeomorph.funUnique (Fin 1) _
  | n + 1 =>
    ((Fin.appendHomeomorph (n + 1) 1).symm.trans
      ((positivePower n).prodCongr (Homeomorph.funUnique (Fin 1) _))).trans sequencesSquare.symm

end TopologyByExample.WeakProduct.Switch
