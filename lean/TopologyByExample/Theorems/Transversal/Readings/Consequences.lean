/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Readings.Space
public import TopologyByExample.Theorems.Transversal.Hitting.StringModel
public import TopologyByExample.Theorems.Transversal.Directed.Random
public import TopologyByExample.Forcing.OldReals.ReadCertificate
public import TopologyByExample.Forcing.LaverHitting.Continuum
public import TopologyByExample.Theorems.DistributivityCompactum
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Three joint spectra at the same seven cardinal values

Use the splitting number to obtain the common lower values and
the continuum to bound the upper values. Each certificate pertains
to the hypotheses of one column of the comparison.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.Alpha

open CardinalCharacteristics Forcing

/-- Apply the small splitting hypothesis just to the full Cantor space. -/
theorem SmallNonmeagreSplitting.splitting (h : SmallNonmeagreSplitting) :
    splittingNumber = ℵ₁ := by
  have hn : ¬ IsMeagre (TallIdeal.codes Set.univ) :=
    not_isMeagre_of_isOpen isOpen_univ univ_nonempty
  obtain ⟨K, -, hc, hs⟩ := h _ hn
  have hK : IsSplitting K := by
    intro A hA
    obtain ⟨B, hb, he⟩ := hs (fun _ ↦ A) (fun _ ↦ hA)
    exact ⟨B, hb, he 0⟩
  exact (hK.splittingNumber_le.trans hc).antisymm aleph_one_le_splittingNumber

namespace Transversal.Profile

/-- Seven cardinals common to all three examples. -/
def CommonValues : Prop :=
  pseudoIntersectionNumber = ℵ₁ ∧ towerNumber = ℵ₁ ∧ distributivityNumber = ℵ₁ ∧
    splittingNumber = ℵ₁ ∧ boundingNumber = ℵ_ 2 ∧ dominatingNumber = ℵ_ 2 ∧
    (𝔠 : Cardinal.{0}) = ℵ_ 2

theorem common_values (hs : splittingNumber = ℵ₁) (hb : ℵ₁ < boundingNumber)
    (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) : CommonValues := by
  have hh := distributivityNumber_le_splittingNumber.trans_eq hs
  have ht := towerNumber_le_distributivityNumber.trans hh
  have ht' := aleph_one_le_pseudoIntersectionNumber.trans pseudoIntersectionNumber_le_towerNumber
  have hd := dominatingNumber_le_continuum.trans_eq hc
  have h₂ : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by rw [succ_aleph, one_add_one_eq_two]
  have hl := h₂.le.trans (Order.succ_le_of_lt hb)
  exact ⟨(pseudoIntersectionNumber_le_towerNumber.trans ht).antisymm
    aleph_one_le_pseudoIntersectionNumber, ht.antisymm ht',
    hh.antisymm (ht'.trans towerNumber_le_distributivityNumber), hs,
    (boundingNumber_le_dominatingNumber.trans hd).antisymm hl,
    hd.antisymm (hl.trans boundingNumber_le_dominatingNumber), hc⟩

/-- The random extension hypotheses are sufficient for the entire list. -/
theorem eleven_random (h : RandomPrinciples) (hr : OldReals.Readable) :
    spectrum = allowed ∧ spectrum.card = 11 := by
  obtain ⟨X, _, _, -, -, hh, hn⟩ := Readings.example_half hr h.bounding
  have h₁₁ := eleven_iff.mpr fun e ↦ hn (e X hh)
  exact ⟨spectrum_eq_eleven h₁₁, h₁₁⟩

/-- All three sets of profiles with the same values of 𝔭, 𝔱, 𝔥, 𝔰,
𝔟, 𝔡 and 𝔠. We separate consistency of the hypotheses from their
consequences in the ambient universe. -/
theorem matched :
    (Nonempty (ConsistentWithZFC (LaverPrinciples ∧ (𝔠 : Cardinal.{0}) = ℵ_ 2)) ∧
      (LaverPrinciples ∧ (𝔠 : Cardinal.{0}) = ℵ_ 2 →
        CommonValues ∧ spectrum = nine ∧ spectrum.card = 9)) ∧
    (Nonempty (ConsistentWithZFC StringPrinciples) ∧
      (StringPrinciples → CommonValues ∧ spectrum = ten ∧ spectrum.card = 10)) ∧
    (Nonempty (ConsistentWithZFC (RandomPrinciples ∧ OldReals.Readable ∧ splittingNumber = ℵ₁)) ∧
      (RandomPrinciples ∧ OldReals.Readable ∧ splittingNumber = ℵ₁ →
        CommonValues ∧ spectrum = allowed ∧ spectrum.card = 11)) := by
  refine ⟨⟨consistent_laver_continuum, fun ⟨h, hc⟩ ↦ ?_⟩,
    ⟨StringPrinciples.consistent, fun h ↦ ?_⟩, ⟨OldReals.consistent_read, fun ⟨h, hr, hs⟩ ↦ ?_⟩⟩
  · exact ⟨common_values (splitting_of_small_hitting h.1)
      (lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm h.2)) hc, nine_laver h⟩
  · exact ⟨common_values h.1.splitting h.2.2.2.1 h.2.2.1, ten_strings h⟩
  exact ⟨common_values hs h.2.2.1 h.2.1, eleven_random h hr⟩

assert_standard_axioms matched

end Transversal.Profile

end TopologyByExample.Alpha
