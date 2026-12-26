/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ShrinkCone

/-!
# Choosing the pair of neighbourhoods

For every point name there is a countable bound on the level
where a choice is available and on both open indices.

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

/-- Branch closure containment is read on one cone. -/
theorem shrinks_iff (hg : IsGeneric E.poset G) (hi : i ∈ E.I) (hj : j ∈ E.I) :
    E.ShrinksOn G i j ↔ ∃ t ∈ G, E.Shrinks t i j := by
  constructor
  · intro h
    have hh : Solved E.Y (fun _ _ ↦ True) (E.Answer i j) G := by
      intro t _ y hy _
      rcases h y hy with ⟨s, hs, h⟩ | ⟨k, hk, ⟨s, hs, h⟩, hp⟩
      · exact ⟨s, hs, .inl h⟩
      obtain ⟨u, hu, ha⟩ := (E.separate_iff hg hi hk).mp hp
      obtain ⟨v, hv, hsv, huv⟩ := E.above_both hg hs hu
      exact ⟨v, hv, .inr ⟨k, hk, E.up _ (hg.subset hs) _ (hg.subset hv) hsv k hk y hy h,
        fun r hr hvr ↦ ha _ hr fun _ h ↦ hvr (huv h)⟩⟩
    exact responds E.tree E.souslin hg E.names (by zfdef) (E.answer_def hi hj)
      (fun _ ht _ hs hts _ hy ↦ E.answer_up hj ht hs hts hy) hh
  rintro ⟨t, ht, h⟩ y hy
  obtain ⟨s, hs, h'⟩ := solved E.tree E.souslin hg E.names (E.answer_def hi hj)
    (fun _ _ _ _ _ _ _ h ↦ h) ht h t ht y hy trivial
  rcases h' with h | ⟨k, hk, h, hp⟩
  · exact .inl ⟨s, hs, h⟩
  exact .inr ⟨k, hk, ⟨s, hs, h⟩, (E.separate_iff hg hi hk).mpr ⟨s, hs, hp⟩⟩

/-- Regularity as used in the choice of pairs. -/
def Regular := ∀ G, IsGeneric E.poset G → ∀ y ∈ E.Y,
  ∃ i ∈ E.I, ∃ j ∈ E.I, E.Member G y i ∧ E.ShrinksOn G i j

/-- Pointwise local shrinkability. -/
def LocalPair (y t : ZFSet.{u}) := ∃ i ∈ D.I, ∃ j ∈ D.I, D.Hit y t i ∧ D.Shrinks t i j

/-- Local shrinkability is dense. -/
theorem dense_pair (hr : E.Regular) (hy : y ∈ E.Y) (ht : t ∈ E.T) :
    ∃ d ∈ E.T, t ⊆ d ∧ E.LocalPair y d := by
  obtain ⟨G, hg, ht⟩ := exists_generic M E.poset ht
  obtain ⟨i, hi, j, hj, ⟨r, hr, h⟩, hs⟩ := hr G hg y hy
  obtain ⟨s, hs, ha⟩ := (E.shrinks_iff hg hi hj).mp hs
  obtain ⟨u, hu, hru, hsu⟩ := E.above_both hg hr hs
  obtain ⟨v, hv, htv, huv⟩ := E.above_both hg ht hu
  exact ⟨v, hg.subset hv, htv, i, hi, j, hj, E.up _ (hg.subset hr) _ (hg.subset hv)
    (fun _ h ↦ huv (hru h)) i hi y hy h, E.shrink_up (fun _ h ↦ huv (hsu h)) ha⟩

/-- Bounded indices of the smaller and the larger open. -/
def PairAt (y t β : ZFSet.{u}) :=
  ∃ i ∈ D.I, ∃ j ∈ D.I, i ∈ β ∧ j ∈ β ∧ D.Hit y t i ∧ D.Shrinks t i j

/-- All nodes above the level allow the bounded choice. -/
def Provided (y β : ZFSet.{u}) := ∀ t ∈ D.T, β ⊆ dom t → D.PairAt y t β

/-- The uniform choice condition is definable. -/
theorem provided_def : Definable2 V D.Provided := by
  have ht := D.tree
  have hi := D.opens
  have hr := D.incidences
  unfold Provided PairAt Hit
  zfdef [D.shrinks_def]

/-- Increasing the bound retains all previous choices on the new cones. -/
theorem provided_mono (hl : α ⊆ β) (h : D.Provided y α) : D.Provided y β := by
  intro t ht hβ
  obtain ⟨i, hi, j, hj, h₁, h₂, hh⟩ := h t ht (fun _ h ↦ hβ (hl h))
  exact ⟨i, hi, j, hj, hl h₁, hl h₂, hh⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
