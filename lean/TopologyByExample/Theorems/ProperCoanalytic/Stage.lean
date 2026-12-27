/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProperCoanalytic.Tracks

/-!
# A coanalytic relation for omitting sections

At the stage indexed by a parameter, mark a point of the corresponding section
which has not been chosen at any earlier stage. Avoid this and every earlier
marked point when making the current choice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ProperCoanalytic

open DescriptiveSetTheory MeasureTheory

/-- A vertical section of a binary relation. -/
def row {X : Type*} (U : Set (X × X)) (x : X) : Set X := {y | (x, y) ∈ U}

/-- The history, parameter and output of one stage. -/
abbrev Stage := History × Cantor × Cantor

/-- Require the parameter to be coded by the new point and the choices so far to
avoid all the forbidden points accumulated up to and including the current stage. -/
def comparison : Set Stage :=
  {w | read w.2.2 = w.2.1 ∧ w.2.2 ≠ reserve w.2.2 ∧ ∀ n, (w.1 n).1 = true →
    reserve w.2.2 ≠ (w.1 n).2 ∧ w.2.2 ≠ reserve (w.1 n).2}

/-- The full requirement also asks that the new forbidden point belong to
the section at the given parameter. -/
def step (U : Set (Cantor × Cantor)) : Set Stage :=
  comparison ∩ (fun w : Stage ↦ (w.2.1, reserve w.2.2)) ⁻¹' U

theorem measurableSet_comparison : MeasurableSet comparison := by
  have hp : Continuous (fun w : Stage ↦ w.2.1) := continuous_snd.fst
  have ha : Continuous (fun w : Stage ↦ w.2.2) := continuous_snd.snd
  have hb := continuous_reserve.comp ha
  simp only [comparison, imp_iff_not_or, ofPred_and, ofPred_forall, ofPred_or]
  refine ((isClosed_eq (continuous_read.comp ha) hp).measurableSet.inter
    ((isClosed_eq ha hb).measurableSet.compl.inter (MeasurableSet.iInter fun n ↦ ?_)))
  have hn : Continuous (fun w : Stage ↦ w.1 n) := (continuous_apply n).comp continuous_fst
  exact (isClosed_eq hn.fst continuous_const).measurableSet.compl.union
    ((isClosed_eq hb hn.snd).measurableSet.compl.inter
      (isClosed_eq ha (continuous_reserve.comp hn.snd)).measurableSet.compl)

theorem coanalytic_step {U : Set (Cantor × Cantor)} (hU : AnalyticSet Uᶜ) :
    AnalyticSet (step U)ᶜ := by
  have : PolishSpace (Cantor × Cantor) := {}
  have : PolishSpace Stage := {}
  exact coanalytic_inter (coanalytic_of_measurableSet measurableSet_comparison)
    (coanalytic_preimage_of_continuous
      (continuous_snd.fst.prodMk (continuous_reserve.comp continuous_snd.snd)) hU)

/-- Every stage can code any prescribed real, provided that each section is uncountable. -/
theorem step_rich {U : Set (Cantor × Cantor)} (h : ∀ p, ¬(row U p).Countable)
    (A : History) (p r : Cantor) :
    ∃ a : Cantor, (A, p, a) ∈ step U ∧ ∃ k m : ℕ, 0 < k ∧ ∀ n, a (k * n + m) = r n := by
  have hn : ¬row U p ⊆ range (fun n ↦ (A n).2) :=
    fun hs ↦ h p ((countable_range _).mono hs)
  obtain ⟨b, hb, hmiss⟩ := not_subset.mp hn
  obtain ⟨a, hp, he, h₀, h₁, hr⟩ := avoiding_code A p b r
  refine ⟨a, ⟨⟨hp, ?_, ?_⟩, ?_⟩, 4, 2, by decide, hr⟩
  · exact he.symm ▸ h₀
  · intro n _
    exact ⟨fun hn ↦ hmiss ⟨n, hn.symm.trans he⟩, h₁ n⟩
  · change (p, reserve a) ∈ U
    rw [he]
    exact hb

end TopologyByExample.ProperCoanalytic
