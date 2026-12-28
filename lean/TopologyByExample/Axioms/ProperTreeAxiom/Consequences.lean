/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ProperTreeAxiom.Principle
import TopologyByExample.Axioms.PseudoIntersectionAlephOne

/-!
# Cardinal invariants under the proper forcing axiom for a Souslin tree

The axiom implies `ℵ₁ < 𝔱`, so that the continuum hypothesis fails. If `𝔠 = ℵ₂`, then Martin's
axiom for `σ`-centred posets holds in full.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.SetTheory

/-- The axiom implies `ℵ₁ < 𝔱`. -/
theorem ProperTreeAxiom.aleph_one_lt_towerNumber (h : ProperTreeAxiom) : ℵ₁ < towerNumber := by
  refine lt_of_lt_of_le ?_ pseudoIntersectionNumber_le_towerNumber
  obtain ⟨F, hs, hn, hF⟩ := pseudoIntersectionNumber_exists_witness
  by_contra hle
  exact hn (hasPseudoIntersection_of_maSigmaCentred (aleph0_le_aleph 1) h.martinsAxiomSigmaCentred
    hs (hF ▸ not_lt.mp hle))

/-- The axiom refutes the continuum hypothesis. -/
theorem ProperTreeAxiom.continuum_ne (h : ProperTreeAxiom) : (𝔠 : Cardinal.{0}) ≠ ℵ₁ :=
  (h.aleph_one_lt_towerNumber.trans_le towerNumber_le_continuum).ne'

/-- The axiom and `𝔠 = ℵ₂` imply Martin's axiom for `σ`-centred posets. -/
theorem ProperTreeAxiom.martinsAxiomSigmaCentredFull (h : ProperTreeAxiom)
    (hc : (𝔠 : Cardinal.{0}) = aleph 2) : MartinsAxiomSigmaCentredFull := by
  intro κ hκ P _ _ hP D hD hle
  refine h.martinsAxiomSigmaCentred P hP D hD (hle.trans ?_)
  rw [hc, show (2 : Ordinal) = 1 + 1 from one_add_one_eq_two.symm, ← Cardinal.succ_aleph] at hκ
  exact Order.lt_succ_iff.mp hκ

end TopologyByExample.SetTheory
