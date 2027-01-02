/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Positive
public import TopologyByExample.Theorems.ScottGames.ScottGame.Negative

/-!
# The W-space question under two set-theoretic hypotheses

The implications below are internal to Lean. The relative consistency
of the continuum hypothesis and of MA(ℵ₁) is a separate metamathematical
input to the independence statement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open Cardinal hiding univ
open TopologyByExample.SetTheory

namespace TopologyByExample.ScottGame

/-- The question for Scott dcpos, in the project's language. -/
def Sobriety : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
    [LocallyCompactSpace X] [WSpace X], SoberSpace X

/-- The same question using the Scott topology on a partial order. -/
def OrderSobriety : Prop :=
  ∀ (X : Type) [PartialOrder X] [TopologicalSpace X] [IsScott X univ]
    [LocallyCompactSpace X] [WSpace X],
    (∀ D : Set X, D.Nonempty → DirectedOn (· ≤ ·) D → ∃ s, IsLUB D s) → SoberSpace X

/-- Can we use the increasing-choice theorem with W in place of first countability? -/
def IncreasingChoice : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [ScottTopologySpace X] [LocallyCompactSpace X]
    [WSpace X] (G : ℕ → Set X), (∀ i, IsOpen (G i)) → (∀ i, Dense (G i)) →
    ∀ O : Set X, IsOpen O → O.Nonempty →
      ∃ x : ℕ → X, x 0 ∈ O ∧ (∀ i, x i ∈ G i) ∧ ∀ i, SpecLE (x i) (x (i + 1))

/-- Is every locally compact W Scott dcpo Baire? -/
def Baire : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
    [LocallyCompactSpace X] [WSpace X], BaireSpace X

/-- Do even core-compact W Scott spaces admit countable neighbourhood bases? -/
def CountableCharacter : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [ScottTopologySpace X] [CoreCompactSpace X]
    [WSpace X], FirstCountableTopology X

theorem positive (ma : MartinsAxiomKappa ℵ₁) :
    Sobriety ∧ OrderSobriety ∧ IncreasingChoice ∧ Baire ∧ CountableCharacter := by
  refine ⟨fun _ _ _ _ _ _ ↦ sober ma, fun _ _ _ _ _ _ ↦ sober_dcpo ma,
    fun _ _ _ _ _ G ho hd _ ↦ choices ma G ho hd, ?_, fun _ _ _ _ _ ↦ first_countable_core ma⟩
  intro X _ _ _ _ _
  have : FirstCountableTopology X := first_countable ma
  exact FirstCountableScott.baireSpace

theorem negative (ch : Cardinal.continuum.{0} = ℵ₁) :
    ¬Sobriety ∧ ¬OrderSobriety ∧ ¬IncreasingChoice ∧ ¬Baire ∧ ¬CountableCharacter := by
  obtain ⟨X, sel⟩ := SequentialScott.selected_exists ch
  have := sel.scott
  have := sel.dSpace
  have := sel.locallyCompact
  have := wSpace sel
  have := isScott sel
  refine ⟨fun h ↦ sel.not_sober (h X), fun h ↦ sel.not_sober (h X (dcpo sel)),
    ?_, fun h ↦ sel.not_baire (h X), fun h ↦ ?_⟩
  · intro h
    obtain ⟨G, _, ho, _, hd, s, _, _⟩ := failedChoices sel
    obtain ⟨x, _, hx, he⟩ := h X G (fun i ↦ (ho i).1) (fun i ↦ (ho i).2)
      univ isOpen_univ ⟨s 0, trivial⟩
    have hm : Monotone x :=
      monotone_nat_of_le_succ fun n ↦ SequentialScott.spec_sub.mp (he n)
    have hdir := (directedOn_range.mpr hm.directed_le).mono fun _ _ h ↦
      SequentialScott.spec_sub.mpr h
    obtain ⟨i, hi⟩ := hd _ hdir
    exact Set.disjoint_left.mp hi (mem_range_self i) (hx i)
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  have := h X
  exact sel.not_sober FirstCountableScott.soberSpace

end TopologyByExample.ScottGame
