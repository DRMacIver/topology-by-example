/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRamseyCodes
public import TopologyByExample.Theorems.AlphaOpenCodes
public import Mathlib.Tactic.TFAE
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaReflection

/-!
# The two tiers of the α-hierarchy on analytic spaces

For countable spaces with analytic topology there is only one possible
gap, between α₂ and α₃. In Fréchet–Urysohn spaces the upper tier amounts
to second countability and the lower tier to the Ramsey property.
Neither assertion requires separation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {f : ℕ → X} {x : X}

/-- At a single point a positive or negative analytic presentation leaves
at most one gap. The stronger tier gives countable control of convergence. -/
theorem analytic_point (hf : Surjective f)
    (ha : AnalyticSet (codes (convergingFamily x f)) ∨ AnalyticSet (codes (avoidingFamily x f))) :
    List.TFAE [Selects .one x, Selects .half x, Selects .two x, CountablyTested x univ] ∧
      (Selects .three x ↔ Selects .four x) := by
  constructor
  · tfae_have 1 → 2 := fun h ↦ h.weaken (by decide)
    tfae_have 2 → 3 := fun h ↦ h.weaken (by decide)
    tfae_have 3 → 4 := fun h ↦ by
      have hc := (h.on _).countablyTested_of_analytic ha
      rwa [hf.range_eq] at hc
    tfae_have 4 → 1 := CountablyTested.one
    tfae_finish
  exact ⟨fun h ↦ h.weaken (by decide), fun h ↦ h.three_of_pairColor fun _ _ _ ↦
    baireMeasurableSet_pairColor (analytic_sequences_or_compl ha) fun _ _ ↦ hf _⟩

/-- A countable space with an analytic topology has at most one gap,
even without any closure or separation hypotheses. -/
theorem analytic_openCodes_profile (hf : Surjective f) (ha : AnalyticSet (openCodes f)) :
    (Space .two X → Space .one X) ∧ (Space .four X → Space .three X) := by
  have hp (x) := analytic_point hf (Or.inr (analytic_avoidingFamily_of_openCodes (hf x) ha))
  exact ⟨fun h ↦ ⟨fun x ↦ ((hp x).1.out 3 1).mp (h.out x)⟩,
    fun h ↦ ⟨fun x ↦ (hp x).2.mpr (h.out x)⟩⟩

/-- The exact Ramsey criterion for countable spaces with analytic topologies. -/
theorem analytic_openCodes_ramsey_iff (hf : Surjective f) (ha : AnalyticSet (openCodes f)) :
    Ramsey X ↔ Space .four X ∧ ∀ A : Set X, IsSeqClosed (seqClosure A) :=
  ramsey_iff_of_pairColor fun x _ ↦ baireMeasurableSet_pairColor
    (Or.inr (analytic_compl_sequences_of_analytic_avoidance
      (analytic_avoidingFamily_of_openCodes (hf x) ha))) fun _ _ ↦ hf _

/-- For a Fréchet–Urysohn space we can identify both tiers intrinsically.
The analytic description may be chosen separately at each point. -/
theorem analytic_frechet [FrechetUrysohnSpace X] (hf : Surjective f)
    (ha : ∀ x : X, AnalyticSet (codes (convergingFamily x f)) ∨
      AnalyticSet (codes (avoidingFamily x f))) :
    List.TFAE [Space .one X, Space .half X, Space .two X, StrictlyFrechetUrysohn X,
      FirstCountableTopology X, SecondCountableTopology X] ∧
    List.TFAE [Space .three X, Space .four X, StronglyFrechetUrysohn X, Ramsey X] := by
  have : Countable X := hf.countable
  constructor
  · tfae_have 1 → 2 := one_half
    tfae_have 2 → 3 := half_two
    tfae_have 3 ↔ 4 := ⟨fun _ ↦ StrictlyFrechetUrysohn.of_alphaTwo,
      StrictlyFrechetUrysohn.alphaTwo⟩
    tfae_have 3 → 5 := fun h ↦
      ⟨fun x ↦ countable_first_iff_countablyTested.mpr
        (((analytic_point hf (ha x)).1.out 3 4).mp (h.out x))⟩
    tfae_have 5 → 6 := fun _ ↦ inferInstance
    tfae_have 6 → 1 := fun _ ↦ ⟨fun _ ↦ (countablyTested_of_first (by infer_instance)).one⟩
    tfae_finish
  tfae_have 1 → 2 := three_four
  tfae_have 2 → 3 := fun _ ↦ StronglyFrechetUrysohn.of_alphaFour
  tfae_have 3 → 4 := fun h ↦ h.ramsey_of_pairColor fun x _ ↦
    baireMeasurableSet_pairColor (analytic_sequences_or_compl (ha x)) fun _ _ ↦ hf _
  tfae_have 4 → 1 := Ramsey.three
  tfae_finish

/-- For the two equivalence lists it suffices that the topology be analytic. -/
theorem analytic_openCodes_frechet [FrechetUrysohnSpace X]
    (hf : Surjective f) (ha : AnalyticSet (openCodes f)) :
    List.TFAE [Space .one X, Space .half X, Space .two X, StrictlyFrechetUrysohn X,
      FirstCountableTopology X, SecondCountableTopology X] ∧
    List.TFAE [Space .three X, Space .four X, StronglyFrechetUrysohn X, Ramsey X] :=
  analytic_frechet hf fun x ↦ Or.inr (analytic_avoidingFamily_of_openCodes (hf x) ha)

end TopologyByExample.Alpha
