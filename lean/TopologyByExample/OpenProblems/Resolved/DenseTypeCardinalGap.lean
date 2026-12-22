/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# Intermediate cardinalities and countable dense sets

Under CH an uncountable set cannot have size strictly below the continuum. This
rules out intermediate numbers of orbits of countable dense sets, and makes four
statements about powers vacuous. Tall's implication to CH holds in the same model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DenseTypeCardinalGap

open QagtPartQ3 RecentProgress3Part1 Opit1SetTheoretic

private theorem gap (h : (𝔠 : Cardinal.{0}) = ℵ₁) {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) :
    ¬ κ < 𝔠 :=
  (h.le.trans (aleph_one_le_iff.mpr hκ)).not_gt

/-- TBE-OP-1796. There cannot be an intermediate number of dense types in a Polish space. -/
theorem polish (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬ PolishSpaceIntermediateCountableDenseTypes := by
  rintro ⟨_, _, _, _, _, h₁, h₂, _⟩
  exact gap h (aleph_one_le_iff.mp h₁) h₂

/-- TBE-OP-2654. The same obstruction applies in the locally compact metric case. -/
theorem locallyCompact (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ LocallyCompactMetricIntermediateCountableDenseTypes := by
  rintro ⟨_, _, _, _, _, _, _, h₁, h₂, _⟩
  exact gap h (aleph_one_le_iff.mp h₁) h₂

/-- TBE-OP-1024. No exponent meets the cardinal bounds for powers of the real line. -/
theorem realPower (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ChatyrkoKarassevRealPowerBelowContinuumCdh :=
  fun _ hl hu => (gap h hl hu).elim

/-- TBE-OP-3800. No exponent meets the cardinal bounds for double arrow powers. -/
theorem doubleArrow (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ChatyrkoKarassevDoubleArrowPowerBelowContinuumCdh :=
  fun _ hl hu => (gap h hl hu).elim

/-- TBE-OP-3801. Here the cardinal bounds are imposed on the complement of the defining set. -/
theorem hattori (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ChatyrkoKarassevIntermediateDenseComplementHattoriPowersCdh := by
  intro _ _ _ _ _ _ hl hu
  exact (gap h hl hu).elim

/-- TBE-OP-3802. No exponent meets the cardinal bounds for powers of the irrationals. -/
theorem irrationals (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ChatyrkoKarassevIrrationalsPowerBelowContinuumCdh :=
  fun _ hl hu => (gap h hl hu).elim

/-- TBE-OP-4718. Tall's implication has CH as its conclusion. -/
theorem tall (h : (𝔠 : Cardinal.{0}) = ℵ₁) : TallSmallWitnessNormalityEquivCh :=
  fun _ => h

end TopologyByExample.OpenProblems.Resolved.DenseTypeCardinalGap
