/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Resolved.SmallHitting
import TopologyByExample.OpenProblems.Resolved.BelowBounding
import TopologyByExample.OpenProblems.Resolved.Avoiding
import TopologyByExample.OpenProblems.Resolved.HurewiczAvoiding

/-!
# Selection principles for sets of reals in the Laver model

The Laver principles say that every ω-hitting family contains an ω-hitting subfamily of size at
most `ℵ₁` and that `𝔟 > ℵ₁`; they hold in Laver's model. Under them, every set of reals
satisfying `S₁(Γ, Γ)`, every set of reals whose space of continuous functions satisfies
`S₁(Γ₀, Γ₀)`, and every hereditarily Hurewicz set of reals has fewer than `𝔟` elements, and so
satisfies all the related selection principles.

For `S₁(Γ, Γ)` this is due to A. W. Miller and B. Tsaban, *Point-cofinite covers in the Laver
model*, Proc. Amer. Math. Soc. 138 (2010), 3313–3321, using A. Dow, *Two classes of
Fréchet–Urysohn spaces*, Proc. Amer. Math. Soc. 108 (1990), 241–247.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LaverSelections

open Alpha SelectionPrinciples

/-- Under the Laver principles, a set of reals that avoids sequences has fewer than `𝔟` elements. -/
theorem Avoids.card_lt (hp : LaverPrinciples) {X : Set ℝ} (h : Avoids X) :
    #X < CardinalCharacteristics.boundingNumber :=
  (h.card_le hp.1).trans_lt
    (lt_of_le_of_ne CardinalCharacteristics.aleph_one_le_boundingNumber (Ne.symm hp.2))

/-- Under the Laver principles, no set of reals of size `𝔟` satisfies `S₁(Γ, Γ)`. -/
theorem op0396 (hp : LaverPrinciples) : ¬ SelectionAndReals.S1GammaGammaSetOfRealsOfCardB := by
  rintro ⟨X, hX, h⟩
  exact ((avoids_of_hasDiagonal hp (hasDiagonal_of_selection h)).card_lt hp).ne hX

/-- Under the Laver principles, `C_p(X)` satisfies `S₁(Γ₀, Γ₀)` if and only if `X` satisfies
`S₁(Γ, Γ)`, for every set `X` of reals. -/
theorem op0577 (hp : LaverPrinciples) :
    SelectionAndReals.S1Gamma0Gamma0CpEquivS1GammaGamma := fun X ↦
  ⟨fun h ↦ s1_gamma_of_card_lt
    ((avoids_of_hasDiagonal hp (hasDiagonal_of_null (X := X) h)).card_lt hp),
    nullSelection_of_selection (X := X)⟩

/-- Under the Laver principles, every hereditarily Hurewicz set of reals satisfies the Borel
version of `S₁(Γ, Γ)`. -/
theorem op1005 (hp : LaverPrinciples) :
    SpmAndArxivSurveys.SpmHereditarilyHurewiczImpliesQN := fun _ h ↦
  s1_borel_of_card_lt ((avoids_of_hurewicz h).card_lt hp)

/-- Under the Laver principles, every hereditarily `S₁(Γ, Γ)` set of reals is a QN-space. -/
theorem op2629 (hp : LaverPrinciples) :
    SpmAndArxivSurveys.SpmHereditarilyS1GammaGammaImpliesQN := fun X h ↦
  qn_of_card_lt
    ((avoids_of_hasDiagonal hp (hasDiagonal_of_selection (h X Subset.rfl))).card_lt hp)

/-- Under the Laver principles, every hereditarily Hurewicz set of reals is hereditarily
`S₁(Γ, Γ)`. -/
theorem op2628 (hp : LaverPrinciples) :
    SpmAndArxivSurveys.SpmHereditarilyHurewiczImpliesHereditarilyS1GammaGamma := fun _ h _ hY ↦
  s1_gamma_of_card_lt (((avoids_of_hurewicz h).mono hY).card_lt hp)

end TopologyByExample.OpenProblems.Resolved.LaverSelections
