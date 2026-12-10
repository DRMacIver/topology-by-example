/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Profile
public import TopologyByExample.Slices.FiniteT0.Decide

/-!
# The cheap tests as coordinates of the finite T₀ profile

`Code.cheapCheck` dispatches the seventeen tests of `Slices.FiniteT0.Decide` by the property
coordinates of the finite T₀ classification, and `Code.holds_iff_of_cheapCheck` turns a computed
value into the truth value of the coordinate for the space of the code.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

/-- The value of a property coordinate computed by a test of `Slices.FiniteT0.Decide`, or `none` for
the coordinates decided by other means. -/
def cheapCheck (c : Code) : Property → Option Bool
  | .discrete => some c.checkDiscrete
  | .indiscrete => some c.checkIndiscrete
  | .empty => some c.checkEmpty
  | .sizeOne => some c.checkSizeOne
  | .almostDiscrete => some c.checkAlmostDiscrete
  | .uniquelyHomogeneous => some c.checkUniquelyHomogeneous
  | .normal => some c.checkNormal
  | .completelyNormal => some c.checkCompletelyNormal
  | .semiregular => some c.checkSemiregular
  | .extremallyDisconnected => some c.checkExtremallyDisconnected
  | .dimAtMostOne => some c.checkDimAtMostOne
  | .connected => some c.checkConnected
  | .hereditarilyConnected => some c.checkHereditarilyConnected
  | .hyperconnected => some c.checkHyperconnected
  | .ultraconnected => some c.checkUltraconnected
  | .biconnected => some c.checkBiconnected
  | .hasDispersionPoint => some c.checkDispersionPoint
  | _ => none

/-- Soundness of `cheapCheck`: a computed value is the truth value of the coordinate. -/
theorem holds_iff_of_cheapCheck {c : Code} {p : Property} {b : Bool}
    (h : c.cheapCheck p = some b) : p.holds c.Space ↔ b = true := by
  cases p <;> simp only [cheapCheck, Option.some.injEq, reduceCtorEq] at h <;> subst h <;>
    simp only [Property.holds]
  exacts [checkDiscrete_eq_true_iff.symm, checkIndiscrete_eq_true_iff.symm,
    checkEmpty_eq_true_iff.symm, checkSizeOne_eq_true_iff.symm,
    checkAlmostDiscrete_eq_true_iff.symm, checkUniquelyHomogeneous_eq_true_iff.symm,
    checkNormal_eq_true_iff.symm, checkCompletelyNormal_eq_true_iff.symm,
    checkSemiregular_eq_true_iff.symm, checkExtremallyDisconnected_eq_true_iff.symm,
    checkDimAtMostOne_eq_true_iff.symm, checkConnected_eq_true_iff.symm,
    checkHereditarilyConnected_eq_true_iff.symm, checkHyperconnected_eq_true_iff.symm,
    checkUltraconnected_eq_true_iff.symm, checkBiconnected_eq_true_iff.symm,
    checkDispersionPoint_eq_true_iff.symm]

/-- A coordinate computed `true` holds. -/
theorem holds_of_cheapCheck {c : Code} {p : Property} (h : c.cheapCheck p = some true) :
    p.holds c.Space :=
  (holds_iff_of_cheapCheck h).mpr rfl

/-- A coordinate computed `false` fails. -/
theorem not_holds_of_cheapCheck {c : Code} {p : Property} (h : c.cheapCheck p = some false) :
    ¬p.holds c.Space :=
  fun hp ↦ Bool.false_ne_true ((holds_iff_of_cheapCheck h).mp hp)

/-- Every coordinate that `cheapCheck` decides agrees with a row of the profile. -/
theorem holds_iff_of_cheapCheck_agrees {c : Code} {row : Profile}
    (h : ∀ p, ∀ b, c.cheapCheck p = some b → row p = b) (p : Property)
    (hp : (c.cheapCheck p).isSome) :
    p.holds c.Space ↔ row p = true := by
  obtain ⟨b, hb⟩ := Option.isSome_iff_exists.mp hp
  rw [holds_iff_of_cheapCheck hb, h p b hb]

end TopologyByExample.FinitePoset.Code
