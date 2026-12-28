/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableRefinementSupports
public import TopologyByExample.Theorems.ClosureIntersections
import Mathlib.Tactic.TypeStar

/-!
# Closure intersections after countable deletions

A cocountable refinement has no isolated points precisely when every
nonempty original open set is uncountable. In that case a common point
of the closures of open envelopes still belongs to the closures of the
corresponding refined open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CocountableRefinement

variable {X : Type*} [TopologicalSpace X]

/-- A countable open neighbourhood can be reduced to a singleton. -/
theorem crowded_iff :
    ¬HasIsolatedPoint (CocountableRefinement X) ↔
      ∀ U : Set X, IsOpen U → U.Nonempty → ¬ U.Countable := by
  constructor
  · rintro h U hu ⟨x, hx⟩ hc
    apply h
    refine ⟨ofOrig x, isOpen_iff.mpr ?_⟩
    rintro _ rfl
    refine ⟨U, hu, U \ {x}, hc.mono sdiff_subset, ⟨hx, fun hy ↦ hy.2 rfl⟩, ?_⟩
    intro y hy
    exact toOrig_injective (by_contra fun hn ↦ hy.2 ⟨hy.1, hn⟩)
  rintro h ⟨x, hx⟩
  obtain ⟨U, hu, C, hc, hm, hs⟩ := isOpen_iff.mp hx _ rfl
  apply h U hu ⟨_, hm.1⟩
  refine (hc.insert x.val).mono fun y hy ↦ ?_
  by_cases he : y ∈ C
  · exact .inr he
  exact .inl (congrArg toOrig (show ofOrig y = x from hs _ ⟨hy, he⟩))

/-- Refined open sets contain the whole original closure of their envelope in their
refined closure when there are no isolated points in the refinement. -/
theorem closure_of_envelope (h : ¬ HasIsolatedPoint (CocountableRefinement X))
    {W : Set (CocountableRefinement X)} {x : X} (hx : x ∈ closure (envelope W)) :
    ofOrig x ∈ closure W := by
  refine mem_closure_iff.mpr fun V hv hm ↦ ?_
  obtain ⟨U, hu, C, hc, hm', hs⟩ := isOpen_iff.mp hv _ hm
  obtain ⟨y, hy, T, ht, hy', D, hd, hs'⟩ := mem_closure_iff.mp hx U hu hm'.1
  obtain ⟨z, hz, hn⟩ := not_subset.mp (show ¬ U ∩ T ⊆ C ∪ D from
    fun he ↦ crowded_iff.mp h _ (hu.inter ht) ⟨y, hy, hy'⟩ ((hc.union hd).mono he))
  exact ⟨ofOrig z, hs _ ⟨hz.1, fun hC ↦ hn (.inl hC)⟩,
    hs' _ ⟨hz.2, fun hD ↦ hn (.inr hD)⟩⟩

/-- Countable deletions preserve the two-set closure test if they isolate no point. -/
theorem antiUrysohn [AntiUrysohnSpace X] (h : ¬HasIsolatedPoint (CocountableRefinement X)) :
    AntiUrysohnSpace (CocountableRefinement X) := by
  constructor
  intro U V hu hn hv hm
  obtain ⟨x, hx, hy⟩ := AntiUrysohnSpace.meet _ _ (isOpen_envelope U) (nonempty_envelope hu hn)
    (isOpen_envelope V) (nonempty_envelope hv hm)
  exact ⟨_, closure_of_envelope h hx, closure_of_envelope h hy⟩

/-- Countable deletions preserve the finite closure test if they isolate no point. -/
theorem superconnected [SuperconnectedSpace X] (h : ¬HasIsolatedPoint (CocountableRefinement X)) :
    SuperconnectedSpace (CocountableRefinement X) := by
  constructor
  intro S hf hn ho
  have he : ∀ U ∈ envelope '' S, IsOpen U ∧ U.Nonempty := by
    rintro _ ⟨W, hw, rfl⟩
    exact ⟨isOpen_envelope _, nonempty_envelope (ho W hw).1 (ho W hw).2⟩
  obtain ⟨x, hx⟩ := SuperconnectedSpace.meet _ (hf.image _) (hn.image _) he
  exact ⟨ofOrig x, fun W hw ↦ closure_of_envelope h (hx _ (mem_image_of_mem _ hw))⟩

/-- The identity back to the original topology preserves anti-Urysohnness. -/
theorem of_antiUrysohn [AntiUrysohnSpace (CocountableRefinement X)] : AntiUrysohnSpace X :=
  AntiUrysohnSpace.image continuous_toOrig toOrig_surjective

/-- The identity back to the original topology preserves superconnectedness. -/
theorem of_superconnected [SuperconnectedSpace (CocountableRefinement X)] : SuperconnectedSpace X :=
  SuperconnectedSpace.image continuous_toOrig toOrig_surjective

end TopologyByExample.CocountableRefinement
