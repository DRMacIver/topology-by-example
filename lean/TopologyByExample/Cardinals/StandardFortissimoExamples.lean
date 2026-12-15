/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardFortissimo
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.FortissimoTwoToC

/-!
# Four sizes of Fortissimo space

For ℵ₁ and ℵ₂ use cofinal families on initial segments. For the
continuum and its power set all countable sequences already fit
inside a family of the required cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open FortissimoCardinalities

theorem fortissimo_one_weight : weight (Fortissimo AlephOne) ≤ ℵ₁ := by
  have h : #AlephOne ≤ ℵ₁ := by rw [mk_toType, Ordinal.card_omega]
  exact fortissimo_weight aleph0_lt_aleph_one.le h (CountableCover.alephOne h)

theorem fortissimo_one_piCharacter : piCharacter (Fortissimo AlephOne) = ℵ₁ := by
  let : Uncountable AlephOne := alephOne_uncountable
  exact fortissimo_piCharacter

private theorem mk_two : #AlephTwo = aleph 2 := by rw [mk_toType, Ordinal.card_omega]

theorem fortissimo_two_weight : weight (Fortissimo AlephTwo) ≤ aleph 2 :=
  fortissimo_weight (aleph0_le_aleph _) mk_two.le (CountableCover.alephTwo mk_two.le)

theorem fortissimo_two_cellularity : aleph 2 ≤ cellularity (Fortissimo AlephTwo) :=
  mk_two.ge.trans (fortissimo_cellularity AlephTwo)

theorem fortissimo_two_pseudocharacter :
    #(Fortissimo AlephTwo) ≤ pseudocharacter (Fortissimo AlephTwo) :=
  fortissimo_pseudocharacter AlephTwo

theorem fortissimo_two_tightness : tightness (Fortissimo AlephTwo) ≤ ℵ₁ :=
  fortissimo_tightness _

theorem fortissimo_two_piCharacter : piCharacter (Fortissimo AlephTwo) = ℵ₁ := by
  let : Uncountable AlephTwo := alephTwo_uncountable
  exact fortissimo_piCharacter

theorem fortissimo_real_cellularity : (𝔠 : Cardinal.{0}) ≤ cellularity (Fortissimo ℝ) :=
  mk_real.ge.trans (fortissimo_cellularity ℝ)

theorem fortissimo_real_pseudocharacter : #(Fortissimo ℝ) ≤ pseudocharacter (Fortissimo ℝ) :=
  fortissimo_pseudocharacter ℝ

theorem fortissimo_real_tightness : tightness (Fortissimo ℝ) ≤ ℵ₁ :=
  fortissimo_tightness _

theorem fortissimo_real_piCharacter : piCharacter (Fortissimo ℝ) = ℵ₁ :=
  fortissimo_piCharacter

private theorem mk_power : #(Set ℝ) = 2 ^ 𝔠 := by rw [mk_set, mk_real]

theorem fortissimo_power_weight : weight (Fortissimo (Set ℝ)) ≤ 2 ^ 𝔠 := by
  apply fortissimo_weight (aleph0_le_continuum.trans (cantor 𝔠).le) mk_power.le
  apply CountableCover.of_power
  rw [mk_power, ← power_mul, mul_aleph0_eq aleph0_le_continuum]

theorem fortissimo_power_cellularity : 2 ^ 𝔠 ≤ cellularity (Fortissimo (Set ℝ)) :=
  mk_power.ge.trans (fortissimo_cellularity _)

theorem fortissimo_power_pseudocharacter :
    #(Fortissimo (Set ℝ)) ≤ pseudocharacter (Fortissimo (Set ℝ)) :=
  fortissimo_pseudocharacter _

theorem fortissimo_power_tightness : tightness (Fortissimo (Set ℝ)) ≤ ℵ₁ :=
  fortissimo_tightness _

theorem fortissimo_power_piCharacter : piCharacter (Fortissimo (Set ℝ)) = ℵ₁ := by
  let : Uncountable (Set ℝ) := FortissimoTwoToC.uncountable
  exact fortissimo_piCharacter

end TopologyByExample.Cardinals.Standard
