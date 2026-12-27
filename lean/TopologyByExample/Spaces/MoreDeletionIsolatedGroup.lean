/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionIsolated
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.Tactic.Choose

/-!
# Homeomorphisms induced by permutations of isolated points

Reflecting restrictions on the homeomorphism group to an infinite
discrete set gives information on the size and structure of the group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

namespace IsolatedActions

open HomeoGroups

variable {X : Type} [TopologicalSpace X] {S : Set X}

/-- A point can be left fixed by swapping two other points of the set. -/
theorem stabilizers (h : Supports S) (x : X) :
    ∃ g : X ≃ₜ X, g x = x ∧ g ≠ Homeomorph.refl X := by
  classical
  have : DiscreteTopology S := isDiscrete_iff_discreteTopology.mp h.1
  obtain ⟨a, ha, ha'⟩ := not_subset.mp
    (fun hs : S ⊆ {x} ↦ h.2.1 ((finite_singleton x).subset hs))
  obtain ⟨b, hb, hb'⟩ := not_subset.mp
    (fun hs : S ⊆ insert a {x} ↦ h.2.1 (((finite_singleton x).insert a).subset hs))
  let A : S := ⟨a, ha⟩
  let B : S := ⟨b, hb⟩
  let f := discreteHomeomorph (Equiv.swap A B)
  obtain ⟨g, hg, hg'⟩ := h.2.2 f
  refine ⟨g, ?_, ?_⟩
  · by_cases hx : x ∈ S
    · have ha : (⟨x, hx⟩ : S) ≠ A := fun he ↦ ha' (congrArg Subtype.val he.symm)
      have hb : (⟨x, hx⟩ : S) ≠ B := fun he ↦ hb' (Or.inr (congrArg Subtype.val he.symm))
      exact (hg ⟨x, hx⟩).trans (congrArg Subtype.val (Equiv.swap_apply_of_ne_of_ne ha hb))
    exact hg' x hx
  intro he
  have he' := hg A
  rw [he, Homeomorph.refl_apply] at he'
  exact hb' (Or.inl ((he'.trans (congrArg Subtype.val (Equiv.swap_apply_left A B))).symm))

/-- Permutations of an infinite discrete piece give uncountably many
homeomorphisms, noncommuting homeomorphisms and one of infinite order. -/
theorem actions (h : Supports S) :
    ¬ CountableHomeomorphismGroup X ∧ ¬ AbelianHomeomorphismGroup X ∧
    ¬ TorsionHomeomorphismGroup X ∧
    ∀ x : X, ∃ g : X ≃ₜ X, g x = x ∧ g ≠ Homeomorph.refl X := by
  have : DiscreteTopology S := isDiscrete_iff_discreteTopology.mp h.1
  choose G hG _ using h.2.2
  refine ⟨?_, ?_, ?_, stabilizers h⟩
  · intro hc
    have hi : Injective G := by
      intro e f he
      ext x
      exact (hG e x).symm.trans ((congrArg (fun g ↦ g x) he).trans (hG f x))
    have := hc.out
    have : CountableHomeomorphismGroup S := ⟨hi.countable⟩
    exact h.2.1 (Set.finite_coe_iff.mp discrete_countableHomeo_finite)
  · intro ha
    have : AbelianHomeomorphismGroup S := by
      constructor
      intro e f
      ext x
      have he := congrArg (fun g : X ≃ₜ X ↦ g x) (ha.out (G e) (G f))
      simpa only [Homeomorph.trans_apply, hG] using he
    exact h.2.1 (Set.finite_coe_iff.mp discrete_abelianHomeo_finite)
  intro ht
  have : TorsionHomeomorphismGroup S := by
    constructor
    intro f
    obtain ⟨n, hn, he⟩ := ht.out (G f)
    have hs : Semiconj (Subtype.val : S → X) f (G f) := fun x ↦ (hG f x).symm
    exact ⟨n, hn, funext fun x ↦ Subtype.ext
      ((hs.iterate_right n x).trans (congrFun he x))⟩
  exact h.2.1 (Set.finite_coe_iff.mp discrete_torsionHomeo_finite)

/-- Hausdorff Fréchet–Urysohn spaces with infinitely many isolated
points have large homeomorphism groups. -/
theorem frechet_actions [T2Space X] [FrechetUrysohnSpace X]
    {A : Set X} (hi : A.Infinite) (ho : ∀ x ∈ A, IsOpen ({x} : Set X)) :
    ¬ CountableHomeomorphismGroup X ∧ ¬ AbelianHomeomorphismGroup X ∧
    ¬ TorsionHomeomorphismGroup X ∧
    ∀ x : X, ∃ g : X ≃ₜ X, g x = x ∧ g ≠ Homeomorph.refl X := by
  obtain ⟨_, h⟩ := exists_supports hi ho
  exact actions h

end IsolatedActions

end TopologyByExample.CountableDeletion
