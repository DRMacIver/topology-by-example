/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.AlephTwo
public import TopologyByExample.Forcing.Cohen.Tower
public import TopologyByExample.Forcing.Constructible.Consequences

/-!
# The Cohen model over `L`

The extension of a countable transitive model of the axiom of constructibility by `ℵ₂` Cohen reals
satisfies `𝔠 = ℵ₂ = 2^ℵ₁` and `𝔱 = ℵ₁`, and `♢` fails there.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- There is a `CTM` satisfying `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`,
`¬ CH`, `¬ ♢`, and `¬ (𝔱 = 𝔠)` (`𝔱 = ℵ₁ < 𝔠`). -/
theorem exists_ctm_cohen_aleph2 :
    ∃ M : CTM.{u}, ContinuumEqAleph2In M.carrier ∧ PowerAleph1EqContinuumIn M.carrier ∧
      ¬ CHIn M.carrier ∧ ¬ DiamondIn M.carrier ∧ ¬ TowerNumberEqContinuumIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  let poset := cohenPoset M₀.carrier (aleph2In M₀.carrier) aleph2In_mem
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let MG := (M₀.extend poset hG).carrier
  have : TransitiveModel MG := (M₀.extend poset hG).model
  obtain ⟨hC2, hP1, hNotCH, hNotD⟩ := cohenPoset_aleph2_cardinal_axioms M₀ hGCH hG
  obtain ⟨T, hTM, hTower⟩ := chIn_implies_towerNumberEqAleph1In (gchIn_implies_chIn hGCH)
  have hTowerMG : IsTowerIn MG (aleph1In MG) T :=
    cohenPoset_preserves_omega1_tower M₀ aleph2In_mem hG hTM hTower
  have hNotTC : ¬ TowerNumberEqContinuumIn MG := fun hTC =>
    hNotCH (hTC (aleph1In MG) (aleph1In_mem (M := MG)) isOrdinal_aleph1In
      ⟨T, subset_genericExtension poset hG.one_mem hTM, hTowerMG⟩)
  exact ⟨M₀.extend poset hG, hC2, hP1, hNotCH, hNotD, hNotTC⟩

/-- Model existence for `𝔠 = ℵ₂`. -/
theorem exists_ctm_continuumEqAleph2 : ∃ M : CTM.{u}, ContinuumEqAleph2In M.carrier :=
  let ⟨M, h, _, _, _, _⟩ := exists_ctm_cohen_aleph2.{u}; ⟨M, h⟩

/-- Model existence for `2^{ℵ₁} = 𝔠`. -/
theorem exists_ctm_powerAleph1EqContinuum : ∃ M : CTM.{u}, PowerAleph1EqContinuumIn M.carrier :=
  let ⟨M, _, h, _, _, _⟩ := exists_ctm_cohen_aleph2.{u}; ⟨M, h⟩

/-- Model existence for `¬ ♢`. -/
theorem exists_ctm_not_diamond : ∃ M : CTM.{u}, ¬ DiamondIn M.carrier :=
  let ⟨M, _, _, _, h, _⟩ := exists_ctm_cohen_aleph2.{u}; ⟨M, h⟩

/-- Model existence for `¬ (𝔱 = 𝔠)`. -/
theorem exists_ctm_not_towerNumberEqContinuum :
    ∃ M : CTM.{u}, ¬ TowerNumberEqContinuumIn M.carrier :=
  let ⟨M, _, _, _, _, h⟩ := exists_ctm_cohen_aleph2.{u}; ⟨M, h⟩

end TopologyByExample.Forcing
