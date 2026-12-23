/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Theorems.UniverseProperties.TowerlessCompactum
import TopologyByExample.Axioms.Independence.CardinalCharacteristics

/-!
# Towers of length `ω₂` in a transitive model

We state for a transitive model of ZFC that there is no tower of length `ω₂` in the power set of
`ω`, we express this by a closed sentence of set theory, and we show that in the universe of all
sets the statement says that there is no tower of length `ω₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- In the model `M` there is no tower of length `ω₂`, that is, no strictly almost decreasing
sequence of length `ω₂` of infinite subsets of `ω` without an infinite pseudointersection. -/
@[expose] def NoTowerOfLengthOmegaTwoIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ¬ ∃ T ∈ M, IsTowerIn M (aleph2In M) T

open ZFFormula in
/-- A closed sentence expressing that there is no tower of length `ω₂`, in every transitive
model. -/
theorem NoTowerOfLengthOmegaTwoIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M],
      Satisfies M φ ↔ NoTowerOfLengthOmegaTwoIn M := by
  refine ⟨.not (.ex (.and (isOmega 0) (.ex (.and (isPowersetF 1 0) (.ex (.and (isCardSuccF 2 0)
    (.ex (.and (isCardSuccF 1 0) (.ex (isTowerF 4 3 1 0)))))))))), rfl, fun M _ ↦ not_congr ?_⟩
  have hT := trans (M := M)
  have hw : ZFSet.omega.{0} ∈ M := omega_mem
  have hP := powersetIn_mem hw
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  constructor
  · rintro ⟨w, hwM, h, P, hPM, hP', a, ha, ha', b, hb, hb', T, hTM, hTow⟩
    rw [realize_isOmega_iff hT hwM] at h
    obtain rfl : w = ZFSet.omega := h
    rw [realize_isPowersetF (by simpa using hw) hPM] at hP'
    obtain rfl : P = powersetIn M ZFSet.omega := hP'
    rw [realize_isCardSuccF_omega rfl ha] at ha'
    obtain rfl : a = aleph1In M := ha'
    rw [realize_isCardSuccF h1 hb] at hb'
    obtain rfl : b = aleph2In M := hb'
    exact ⟨T, hTM, (realize_isTowerF rfl rfl h2 hTM).mp hTow⟩
  · rintro ⟨T, hTM, hTow⟩
    exact ⟨_, hw, (realize_isOmega_iff hT hw).mpr rfl, _, hP,
      (realize_isPowersetF (by simpa using hw) hP).mpr rfl, _, h1,
      (realize_isCardSuccF_omega rfl h1).mpr rfl, _, h2, (realize_isCardSuccF h1 h2).mpr rfl,
      T, hTM, (realize_isTowerF rfl rfl h2 hTM).mpr hTow⟩

/-- In the universe of all sets the internal statement says that there is no tower of length
`ω₂`. -/
theorem noTowerOfLengthOmegaTwoIn_univ_iff :
    NoTowerOfLengthOmegaTwoIn (Set.univ : Set ZFSet.{0}) ↔
      ¬ ExistsTowerOfLength (Cardinal.aleph 2) := by
  rw [NoTowerOfLengthOmegaTwoIn, aleph2In_univ, ← Cardinal.ord_aleph,
    exists_isTowerIn_univ_iff, ExistsTowerOfLength]

end TopologyByExample.Forcing
