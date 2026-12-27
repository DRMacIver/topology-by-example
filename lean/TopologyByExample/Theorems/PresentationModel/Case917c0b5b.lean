/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationModel.Fundamental
public import TopologyByExample.Theorems.PresentationExamples.Poset917c0b5b
public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# The 84-point presentation model

The order of the 84-point example is exactly that of the two crowns
attached along CaabbaaCB and bbcabbbac. This identifies the fundamental
group of the code and transfers the independent-boundary result.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.PresentationModel

open PresentationHomology PresentationHomology.Peaks FiniteT0
open FinitePoset FinitePoset.PendingFPP.Case917c0b5b

namespace Case917c0b5b

theorem nonempty_words : ∀ j, 0 < (words sample917c0b5b j).length := by decide +kernel

/-- The presentation model with two length-nine words. -/
def model : Diagram (Fin 3) (Fin 2) := recipe sample917c0b5b nonempty_words

theorem length : ∀ j, (model.word j).length = 9 := by decide +kernel

theorem card : Fintype.card model.Point = 84 := by
  rw [model.card]
  simp [length]

/-- Arc underlying the indicated crown point. A crown has two tiers of
eighteen points, one point per half-step in each tier. -/
def arc (n : ℕ) : model.Arc :=
  let j : Fin 2 := ⟨n / 36 % 2, by omega⟩
  ⟨j, ⟨n / 2 % 9, by rw [length]; omega⟩, decide (n % 2 = 1)⟩

/-- The crown labels precede the base vertex, three graph circles and
the two cone tips. -/
def point (n : ℕ) : model.Point :=
  if n < 72 then
    if n % 36 < 18 then .low (arc n) else .high (arc n)
  else if n = 72 then .vertex none
  else if _hn : n < 82 then
    let i : Fin 3 := ⟨(n - 73) / 3, by omega⟩
    if (n - 73) % 3 = 0 then .vertex (some i) else .edge (i, decide ((n - 73) % 3 = 1))
  else .tip ⟨(n - 82) % 2, by omega⟩

private theorem rows : allIdx (fun j r ↦
    allIdx (fun i _ ↦ bit r i == decide (point i ≤ point j)) code.rows 0) code.rows 0 = true := by
  decide +kernel

theorem le_iff (x y : code.Space) : point x.val ≤ point y.val ↔ x ≤ y := by
  have he := allIdx_eq_true.mp rows y.val y.lt
  have h := allIdx_eq_true.mp he x.val x.lt
  simp only [Nat.zero_add, bit_eq_testBit, beq_iff_eq] at h
  rw [Code.le_iff_testBit, code.row_eq_getElem y.lt, h, decide_eq_true_eq]

/-- Identification of the exact down masks with the presentation model. -/
def orderIso : code.Space ≃o model.Point where
  toEquiv := Equiv.ofBijective (fun x : code.Space ↦ point x.val) (by
    refine (Fintype.bijective_iff_injective_and_card _).mpr ⟨?_, ?_⟩
    · intro x y h
      exact le_antisymm ((le_iff _ _).mp (le_of_eq h)) ((le_iff _ _).mp (le_of_eq h.symm))
    · rw [card, Code.card_space]
      rfl)
  map_rel_iff' := le_iff _ _

/-- The corresponding homeomorphism with the upper-set topology. -/
def homeomorph : code.Space ≃ₜ model.Point := orderIso.toHomeomorphOfIsUpperSet

theorem pathConnected : PathConnectedSpace code.Space :=
  homeomorph.symm.surjective.pathConnectedSpace homeomorph.symm.continuous

/-- The wedge point in the numeric code. -/
def base : code.Space := ⟨72, by decide⟩

/-- Fundamental group of the coded poset at the wedge point. -/
def fundamentalGroup : FundamentalGroup code.Space base ≃* sample917c0b5b.Group :=
  (Homeomorph.fundamentalGroupMulEquiv homeomorph base).trans
    (recipe.fundamentalGroup sample917c0b5b nonempty_words)

theorem group_coordinates :
    TorsionFreeFundamentalGroupSpace code.Space ∧ ¬ FiniteFundamentalGroupSpace code.Space ∧
    ¬ AbelianFundamentalGroupSpace code.Space ∧ ¬ SimplyConnectedSpace code.Space := by
  have := pathConnected
  exact verified917c0b5b.group_coordinates fundamentalGroup

theorem aspherical : AsphericalSpace code.Space :=
  (Homeomorph.asphericalSpace_iff homeomorph).mpr
    (recipe.aspherical sample917c0b5b nonempty_words verified917c0b5b.independent)

theorem height : HeightTwo code.Space := by
  intro x y z t h g k
  exact Diagram.height _ _ _ _ (orderIso.strictMono h) (orderIso.strictMono g)
    (orderIso.strictMono k)

theorem euler : eulerNumber code.Space = 0 := by
  have := pathConnected
  exact (verified917c0b5b.aspherical_iff fundamentalGroup height).mp aspherical

end Case917c0b5b

end TopologyByExample.PresentationModel
