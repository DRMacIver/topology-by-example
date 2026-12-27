/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerWitness
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# Symmetry of split Cantor powers

The fan moves also apply when no restriction on the points is
imposed. Consequently all powers admit clopen neighbourhoods
on which supported homeomorphisms act transitively.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149

variable {X : Type} [TopologicalSpace X]

theorem Rich.zero (h : Rich (univ : Set X)) : ZeroDimensionalSpace X := by
  apply zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mpr
  intro x
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · obtain ⟨B, hb, hx, hs, -⟩ := h.local_move x (mem_univ _) U hu
    exact ⟨B, ⟨hb, hx⟩, hs⟩
  rintro ⟨B, ⟨hb, hx⟩, hs⟩
  exact mem_of_superset (hb.isOpen.mem_nhds hx) hs

theorem Rich.strong (h : Rich (univ : Set X)) : StronglyLocallyHomogeneousSpace X := by
  constructor
  intro x W hw hx
  obtain ⟨B, hb, hm, hs, he⟩ := h.local_move x (mem_univ _) W (hw.mem_nhds hx)
  refine ⟨B, hb.isOpen, hm, hs, ?_⟩
  intro a ha b hb'
  obtain ⟨u, hu, hf, -⟩ := he a (mem_univ _) ha
  obtain ⟨v, hv, hg, -⟩ := he b (mem_univ _) hb'
  refine ⟨u.symm.trans v, by simp [← hu, hv], fun z hz ↦ ?_⟩
  have he' : u.symm z = z := u.symm_apply_eq.mpr (hf hz).symm
  exact (congrArg v he').trans (hg hz)

namespace SplitSet

variable (A : SplitSet) (I : Type)

theorem unrestricted : Rich (univ : Set (I → A.Point)) := by
  have h : BaseSat (univ : Set A.Point) := fun _ _ _ _ ↦ mem_univ _
  have he : allIn (univ : Set A.Point) I = univ := eq_univ_of_forall fun _ _ ↦ mem_univ _
  exact he ▸ (rich A.saturated A.oscillates h).power_rich I

theorem zero : ZeroDimensionalSpace (I → A.Point) := (A.unrestricted I).zero

theorem strong : StronglyLocallyHomogeneousSpace (I → A.Point) := (A.unrestricted I).strong

theorem exchange (p q : A.Point) : ∃ e : A.Point ≃ₜ A.Point, e p = q ∧ e q = p := by
  by_cases h : p = q
  · exact ⟨Homeomorph.refl _, h, h.symm⟩
  obtain ⟨k, l, hd⟩ := fans h
  obtain ⟨e⟩ := nonempty_equiv_J A.oscillates p q k l
  let u := swap A.saturated p q k l e hd
  have he : u p = q := swap_corner A.saturated hd
  exact ⟨u, he, u.symm_apply_eq.mpr he.symm⟩

theorem bihomogeneous : BihomogeneousSpace (I → A.Point) := by
  constructor
  intro x y
  choose e he he' using fun i ↦ A.exchange (x i) (y i)
  exact ⟨Homeomorph.piCongrRight e, funext he, funext he'⟩

end SplitSet

end TopologyByExample.SplitPower
