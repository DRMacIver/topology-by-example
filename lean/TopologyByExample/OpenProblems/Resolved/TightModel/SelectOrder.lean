/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Concrete

/-!
# The selection forcing

Discharge all the compatibility and paired master requirements
for a chart equipped with the maximal families.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

namespace Widths.Choices

variable {D} {I₀ : Index V D.allRows} {B₀ : D.Widths I₀} (C₀ : B₀.Choices)
  (S : D.Filters) (J₀ : Slots V)

/-- Realize the model label through an arbitrary cone. -/
theorem program (hm : Merging D.T) (hc : D.Compact) (hy : y ∈ D.Y) :
    Program S I₀ (C₀.kit S J₀) := by
  refine ⟨hm, C₀.rule S J₀, fun _ h ↦ h, rfl, D.cards_sub, D.some_card hy,
    S.some_table, C₀.display S J₀, ?_⟩
  intro θ K N hp hj s hs
  obtain ⟨z, hz⟩ := S.master hm hy hc hp.toPrepared N
  obtain ⟨a, ha, hsa, h⟩ := D.complete I₀ N.height_mem hs
  let l := triple (Model.height V K) z a
  have hl : l ∈ D.cards := D.card N.height_mem hz.1 ha
  have he : left l = Model.height V K := left_pair _ _
  have hrow : line l = z := by simp only [l, triple, line, right_pair, left_pair]
  have hnode : point l = a := by simp only [l, triple, point, right_pair]
  refine ⟨l, ⟨hl, (D.mem_allowed I₀).mpr ⟨hl, ?_⟩, he, ?_⟩,
    by rwa [hrow], by rwa [hnode]⟩
  · rw [he, hrow, hnode]
    exact ⟨h, S.clears hm N hp.toPrepared hz⟩
  intro p _ hk
  change S.Demands I₀ (left l) (line l) p
  rw [he, hrow]
  exact S.master_demands I₀ N hj hz hk

end Widths.Choices

/-- A concrete selection order, with the diagrams used to read
the generic set. -/
structure Selection (D : Chart V) where
  /-- Index of earlier rows. -/
  index : Index V D.allRows
  /-- Maximal families. -/
  filters : D.Filters
  /-- Slot indices. -/
  slots : Slots V
  /-- Label bounds. -/
  widths : D.Widths index
  /-- Pair of opens for each test. -/
  choices : widths.Choices
  /-- Common parameter. -/
  tag : ZFSet.{u}
  /-- The tag is internal. -/
  mem : tag ∈ V
  /-- Long labels reaching every cone are dense. -/
  tall : Tall D ((choices.kit filters slots).deck mem)
  /-- The order has paired masters and reflects finite lists. -/
  realizes : ((choices.kit filters slots).copies mem).Realizes D.T

/-- Existence of the order from the ground chart properties. -/
theorem selection (hm : Merging D.T) (hc : D.Compact) (hs : D.Supplies) (hy : y ∈ D.Y)
    (S : D.Filters) (I₀ : Index V D.allRows) : Nonempty D.Selection := by
  obtain ⟨J₀⟩ := Slots.exists_slots (V := V)
  obtain ⟨B₀⟩ := D.widths I₀ hm hs
  obtain ⟨i, hi⟩ := D.some_index hs hy
  obtain ⟨C₀⟩ := B₀.choices hi
  obtain ⟨t, ht, h, h'⟩ := (C₀.program S J₀ hm hc hy).step
  exact ⟨I₀, S, J₀, B₀, C₀, t, ht, h, h'⟩

namespace Selection

variable {D} (P₀ : D.Selection)

/-- Array presentation. -/
abbrev data := P₀.choices.kit P₀.filters P₀.slots

/-- The deck of finite lists. -/
abbrev deck := P₀.data.deck P₀.mem

/-- The forcing order. -/
abbrev poset := P₀.deck.poset

/-- The isomorphism condition. -/
theorem pic : IsPicIn V P₀.poset := P₀.realizes.pic

/-- Properness of the order. -/
theorem proper : IsProperIn V P₀.poset := P₀.realizes.proper

/-- Preservation of the tree. -/
theorem preserve (P₀ : E.Selection) (hg : IsGeneric P₀.poset G) :
    IsBinarySouslinTreeIn (M.extend _ hg).carrier E.T := P₀.realizes.preserve hg

end Selection

end Chart

end TopologyByExample.Forcing.LevelSelection
