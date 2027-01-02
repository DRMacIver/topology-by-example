/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Expanded.Twins

/-!
# Logical dependencies among the two blocks of conditional profiles

The 28 conditional profiles without first countability stand or fall
together. Each failure of the first-countable assertion gives all 28
and at least two of the four first-countable profiles. Either small
uniformity suffices to give all 32.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

open CardinalCharacteristics
open scoped Cardinal

/-- The additional coherent restriction on the universal Choquet question. -/
def CoherentChoquet : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [FirstCountableTopology X] [LocallyCompactSpace X]
    [DSpace X] [ScottTopologySpace X] [CoherentSpace X], ConvergentlyStronglyChoquetSpace X

namespace Study

variable {k c : Prop}

theorem twin_iff (k c : Prop) : Twin k c ↔
    ∃ (X : Type) (_ : TopologicalSpace X), FirstCountableTopology X ∧
      LocallyCompactSpace X ∧ DSpace X ∧ ScottTopologySpace X ∧
      (CoherentSpace X ↔ c) ∧ ¬ConvergentlyStronglyChoquetSpace X := by
  constructor
  · rintro ⟨X, t, _, hv, hg⟩
    have eq (i : ℕ) : (values X).getD i False = (twinRow k c).getD i False := by rw [hv]
    have he : ConvergentlyStronglyChoquetSpace X = False :=
      congrArg (fun v : List Prop ↦ v.getD 2 False) hg
    exact ⟨X, t, (eq 20).mpr trivial, (eq 13).mpr trivial, (eq 4).mpr trivial,
      (eq 8).mpr trivial, iff_of_eq (eq 15), fun h ↦ he.mp h⟩
  rintro ⟨X, t, _, _, _, _, hc, hg⟩
  rw [← propext hc]
  exact twins_of_failure hg _

theorem coherent_iff (k : Prop) : Twin k True ↔ ¬CoherentChoquet := by
  rw [twin_iff]
  constructor
  · rintro ⟨X, t, _, _, _, _, hc, hg⟩ h
    have : CoherentSpace X := hc.mpr trivial
    exact hg (h X)
  intro h
  by_contra he
  exact h fun X t _ _ _ _ _ ↦ by_contra fun h' ↦ he
    ⟨X, t, inferInstance, inferInstance, inferInstance, inferInstance,
      iff_true_intro inferInstance, h'⟩

theorem incoherent_iff (k : Prop) : Twin k False ↔ ¬Choquet := by
  constructor
  · intro ht h
    obtain ⟨X, _, _, _, _, _, _, hg⟩ := (twin_iff k False).mp ht
    exact hg (h X)
  intro h
  by_contra he
  exact h fun _ _ _ _ _ _ ↦ by_contra fun h' ↦ he (incoherent_twins h' k)

theorem Twin.failure (h : Twin k c) : ¬Choquet := by
  obtain ⟨X, _, _, _, _, _, _, hg⟩ := (twin_iff k c).mp h
  exact fun h' ↦ hg (h' X)

theorem Twin.forces_all (h : Twin k c) (k' b : Prop) :
    Twin k' False ∧ Twin k' c ∧
    Extended (nonsoberRow k' b) [False, False, False, False] ∧
    ∀ d w s k'' l c' b' : Prop, Realized (scottRow d w s True k'' l c' True b') →
      Extended (scottRow d w s True k'' l c' False b') [False, False, False, False] :=
  ⟨(incoherent_iff k').mpr h.failure, (twin_iff k' c).mpr ((twin_iff k c).mp h),
    all_of_choquet_failure h.failure k' b⟩

theorem all_twins_iff : (∀ k c : Prop, Twin k c) ↔ ¬CoherentChoquet := by
  refine ⟨fun h ↦ (coherent_iff True).mp (h True True), fun h k c ↦ ?_⟩
  have ht := (coherent_iff k).mpr h
  by_cases hc : c
  · rwa [eq_true hc]
  rw [eq_false hc]
  exact (incoherent_iff k).mpr ht.failure

open QuasiTwins

theorem all_twins_of_escape (h : ∃ z, Escapes z) : ∀ k c : Prop, Twin k c := by
  obtain ⟨z, hz⟩ := h
  obtain ⟨ha, ht⟩ := of_escape hz
  obtain ⟨_, _, _, _, _, _, hg⟩ := slim_counterexample ha ht
  exact all_twins_iff.mpr fun he ↦ hg (he (Space (range (spread z))))

theorem all_twins_of_uniformity (h : meagreUniformityNumber = ℵ₁ ∨
    nullUniformityNumber = ℵ₁) : ∀ k c : Prop, Twin k c :=
  all_twins_of_escape (h.elim escape_nonmeagre escape_nonnull)

end Study

end TopologyByExample.ScottGame
