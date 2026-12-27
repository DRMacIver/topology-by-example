/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle041
public import TopologyByExample.Spaces.IdealPointRound
public import TopologyByExample.Spaces.IdealPointAbsorb
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Circle factors force homology in every degree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.IdealPoint

/-- A nonempty space absorbing a circle has unbounded rational homology. -/
theorem homology_of_absorbs_circle {Z : Type} [TopologicalSpace Z] [Nonempty Z]
    (e : Z ≃ₜ (Circle × Z)) (n : ℕ) : Nontrivial (SingularHomology ℚ Z n) := by
  induction n with
  | zero => exact (singularHomologyZeroEquivFinsupp ℚ Z).toEquiv.nontrivial
  | succ n ih =>
    let h := homotopyEquivSingularHomologyEquiv ℚ e.toHomotopyEquiv (n + 1)
    exact (h.trans (singularHomologyCircleProdSuccEquiv ℚ Z n)).toEquiv.nontrivial

namespace Ranked

/-- Absorption of one coordinate forbids finite total rational homology. -/
theorem round_not_euler : ¬EulerCharacteristicZeroSpace (Cp Round) := by
  have : Nonempty (Cp Round) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  intro h
  obtain ⟨n, hn, -⟩ := h.out
  let e : Cp Round ≃ₜ Circle × Cp Round :=
    (family.absorb Round).trans (Homeomorph.prodComm _ _)
  exact not_nontrivial_iff_subsingleton.mpr (hn n le_rfl) (homology_of_absorbs_circle e n)

end Ranked

end TopologyByExample.IdealPoint
