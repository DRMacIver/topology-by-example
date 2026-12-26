/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ReadRegular

/-!
# The actual set of selected points

An element of this set is the value of a selected name at a
successor position. The definition is absolute to an outer
transitive model containing the labels and branch.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises CoherentTree CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Reading

variable (D : Reading V) {M : CTM.{u}} (E : Reading M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open SmallCompact Parts

variable {H₀ : Set ZFSet.{u}} {l d e l₀ : ZFSet.{u}}

/-- The point x occurs at a successor label l. -/
def AtSuccessor (L : ZFSet.{u}) (G : Set ZFSet.{u}) (l x : ZFSet.{u}) :=
  Chart.Follows L l ∧ Value G (D.chart.seen G l) x

/-- The promised discrete set of actual points. -/
def picked (L : ZFSet.{u}) (G : Set ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ l ∈ L, D.AtSuccessor L G l x) D.X

/-- This is a set of points, even before using the forcing hypotheses. -/
theorem picked_sub : D.picked L G ⊆ D.X := ZFSet.sep_subset

variable {Ω : Set ZFSet.{u}} [TransitiveModel Ω]

/-- Definability of evaluation on the selected branch in an outer model. -/
theorem at_def (hg : IsGeneric D.poset G) (hL : L ∈ Ω) (hG : genericSet D.poset G ∈ Ω) :
    Definable2 Ω (D.AtSuccessor L G) := by
  have hr : D.chart.route G ∈ Ω := sUnion_mem hG
  have hd : Definable2 Ω (fun l x ↦ Chart.Follows L l ∧ ∃ s ∈ genericSet D.poset G,
      ZFSet.pair s x ∈ Chart.value l (D.chart.route G)) := by
    zfdef [Chart.next_def hL, Chart.Widths.value_def (V := Ω)]
    exact fun _ ha _ hb ↦ Chart.Widths.value_mem ha hb
  refine hd.of_iff fun _ _ ↦ ?_
  simp only [AtSuccessor, Value, Chart.seen, mem_genericSet hg.subset]

/-- The outer model contains the set of points. -/
theorem picked_mem (hs : V ⊆ Ω) (hg : IsGeneric D.poset G)
    (hL : L ∈ Ω) (hG : genericSet D.poset G ∈ Ω) : D.picked L G ∈ Ω := by
  apply sep_mem_of_definable _ (hs D.points)
  zfdef [D.at_def hg hL hG]

variable {E} {P₁ : E.chart.Selection} (U₀ : E.chart.Through P₁ G H₀)
include U₀

/-- A successor point has an isolating basic set even with respect to
all the chosen labels. -/
theorem isolating (hl : l ∈ P₁.chosen G) (hx : x ∈ E.X)
    (h : E.AtSuccessor (P₁.chosen G) H₀ l x) :
    ∃ i ∈ E.I, E.InOpen H₀ x i ∧
      ∀ e ∈ P₁.chosen G, ∀ y ∈ E.X, Value H₀ (E.chart.seen H₀ e) y →
        E.InOpen H₀ y i → e = l ∧ y = x := by
  obtain ⟨i, hi, h₁, h₂⟩ := U₀.isolate hl h.1
  have hy := E.chart.seen_mem U₀.tree (P₁.typed hl)
  refine ⟨i, hi, (E.member U₀.tree hy hx h.2 hi).mp h₁, fun e he y hy' hv h' ↦ ?_⟩
  have hle := h₂ e he ((E.member U₀.tree (E.chart.seen_mem U₀.tree (P₁.typed he))
    hy' hv hi).mpr h')
  subst e
  exact ⟨rfl, E.unique U₀.tree hy hv h.2⟩

/-- The selected successor points are discrete. -/
theorem discrete (hx : x ∈ E.picked (P₁.chosen G) H₀) :
    ∃ i ∈ E.I, E.InOpen H₀ x i ∧ ∀ y ∈ E.picked (P₁.chosen G) H₀, E.InOpen H₀ y i → y = x := by
  obtain ⟨hx, l, hl, h⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨i, hi, hxi, hi'⟩ := isolating U₀ hl hx h
  refine ⟨i, hi, hxi, fun y hy hyi ↦ ?_⟩
  obtain ⟨hy, e, he, h'⟩ := ZFSet.mem_sep.mp hy
  exact (hi' e he y hy h'.2 hyi).2

end Reading

end TopologyByExample.Forcing.LevelSelection
