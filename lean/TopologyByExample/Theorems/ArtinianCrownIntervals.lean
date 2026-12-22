/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianCrownModels
public import TopologyByExample.Theorems.ArtinianIntervalsModels

/-!
# Compact spaces with a free action of the two-element group

Pair the two minima in the interval model with two closed points.
The sheet exchange is still free and there are no further symmetries.
This gives examples in dimension at most one at every infinite size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample.TipPair

open MinChains (Marks)

universe u

/-- The group action remains free when it was free on the original points. -/
theorem free {X : Type u} [TopologicalSpace X] [Nontrivial (Marks X)]
    (h : ∀ f : X ≃ₜ X, ∀ x, f x = x → f = Homeomorph.refl _) :
    ∀ e : TipPair X ≃ₜ TipPair X, ∀ y, e y = y → e = Homeomorph.refl _ := by
  obtain ⟨E, -, he⟩ := actions (X := X)
  intro e y hy
  obtain ⟨f, rfl⟩ := E.surjective e
  rw [h f _ ((he _ _).mp hy)]
  exact E.map_one

/-- Paired intervals with their isolated and closed points linked. -/
abbrev Intervals (a : Ordinal.{u}) (k : ℕ) := Model (PairedInterval.Model a) k

/-- For every infinite limit ordinal the paired interval construction gives
a compact model of dimension at most one whose group acts freely. -/
theorem intervals {a : Ordinal.{u}} (ha : Order.IsSuccLimit a) (k : ℕ) :
    Properties (PairedInterval.Model a) k ∧
    #(Intervals a k) = a.card ∧ DimAtMostOneSpace (Intervals a k) ∧
    ¬HomeomorphismFixedPointProperty (Intervals a k) ∧
    Nonempty (Bool ≃ (Intervals a k ≃ₜ Intervals a k)) ∧
    ∀ e : Intervals a k ≃ₜ Intervals a k, ∀ y, e y = y → e = Homeomorph.refl _ := by
  obtain ⟨_, _, _, he, _, _, hn, _, _, _, _, _, _, _, _, hh, ⟨e⟩, hf⟩ :=
    PairedInterval.properties ha
  have : Infinite (LowerOrdinal a) := by
    rw [Cardinal.infinite_iff, LowerOrdinal.cardinality, aleph0_le_card]
    exact omega0_le_of_isSuccLimit ha
  have : Infinite (PairedInterval.Model a) := by
    rw [Cardinal.infinite_iff, he, aleph0_le_card]
    exact omega0_le_of_isSuccLimit ha
  have : Nontrivial (Marks (PairedInterval.Model a)) := two_marks hh
  have H := properties hn k
  refine ⟨H, H.size.trans he, H.dimOne.mpr ?_, mt H.homeoFixed.mp hh,
    ⟨e.trans H.groups.some.toEquiv⟩, MinChains.free (free hf)⟩
  let _ := WellFoundedLT.toOrderBot (LowerOrdinal a)
  let f (i : Marks (PairedInterval.Model a)) := i.val.sheet
  have eq (i : Marks (PairedInterval.Model a)) : PairedInterval.origin (f i) = i.val :=
    (PairedInterval.spec.mpr (PairedInterval.origin_le i.val)).mem_open i.property
      (mem_singleton _)
  have hinj : Function.Injective f := by
    intro i j h
    exact Subtype.ext ((eq i).symm.trans ((congrArg PairedInterval.origin h).trans (eq j)))
  simpa using Nat.card_le_card_of_injective f hinj

end TopologyByExample.TipPair
