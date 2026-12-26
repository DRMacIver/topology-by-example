/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.JournalFollowUps
public import TopologyByExample.OpenProblems.Resolved.PlaneMatching
import TopologyByExample.OpenProblems.Resolved.CompactHereditaryCardinals
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer067
import TopologyByExample.Theorems.CountableSpread

/-!
# Squares of function spaces under the Continuum Hypothesis

Under the Continuum Hypothesis there is a nonempty Tychonoff space `X` such that `C_p(X)` is
hereditarily Lindelöf, hence of countable spread, while `C_p(X) × C_p(X)` contains an uncountable
discrete subspace. So the Continuum Hypothesis refutes the statements that countable hereditary
Lindelöf degree, or countable spread, of `C_p(X)` passes to its square. Under the Proper Forcing
Axiom both statements hold, see `TopologyByExample.OpenProblems.Resolved.ClosedSeparablePFA`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpSquareCH

open TkachukCpOpenProblems Solutions.CompactHereditaryCardinals

private theorem exists_example (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧ Nonempty X ∧
      HereditarilyLindelofSpace (CpSpace X) ∧
      ∃ D : Set (CpSpace X × CpSpace X), IsDiscrete D ∧ ¬ D.Countable := by
  obtain ⟨c, hc⟩ := PlaneColoring.exists_matrixColor hCH
  exact ⟨PlaneSpace.carrier c, inferInstance, inferInstance, ⟨PlaneSpace.point c ⊥ 0⟩,
    PlaneSpace.hereditarilyLindelof hc, PlaneSpace.exists_discrete_square c⟩

/-- **TBE-OP-11242**, negative answer under the Continuum Hypothesis. -/
theorem op11242 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ JournalFollowUps.CpSquareCountableHereditarilyLindelof := fun h ↦ by
  obtain ⟨X, _, hX, hn, hL, D, hD, hc⟩ := exists_example hCH
  have := topHereditaryLindelof_le_aleph0_iff.1 (h X hX hn
    (topHereditaryLindelof_le_aleph0_iff.2 hL))
  have := countableSpread_of_hereditarilyLindelof (X := CpSpace X × CpSpace X)
  exact hc (CountableSpread.out D hD)

/-- **TBE-OP-11243**, negative answer under the Continuum Hypothesis. -/
theorem op11243 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ JournalFollowUps.CpSquareCountableSpread := fun h ↦ by
  obtain ⟨X, _, hX, hn, hL, D, hD, hc⟩ := exists_example hCH
  have := countableSpread_of_hereditarilyLindelof (X := CpSpace X)
  refine hc (Solutions.TbeOp0179.countable_of_isDiscrete (h X hX hn (csSup_le' ?_)) hD)
  rintro _ ⟨E, hE, rfl⟩
  exact Cardinal.mk_le_aleph0_iff.2 (countable_coe_iff.2 (CountableSpread.out E hE))

end TopologyByExample.OpenProblems.Resolved.CpSquareCH

end
