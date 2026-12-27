/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionLift
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Homeomorphism groups under countable deletions

The original action injects into the refined action without changing
pointwise evaluations. Consequently the orbit set can only shrink.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

theorem strongly_two (h : StronglyTwoHomogeneousSpace X) :
    StronglyTwoHomogeneousSpace (CountableDeletion X) := by
  constructor
  intro a b c d hab hcd
  obtain ⟨e, he, hf⟩ := h.out (out a) (out b) (out c) (out d)
    (fun h ↦ hab (bijective_out.1 h)) (fun h ↦ hcd (bijective_out.1 h))
  exact ⟨liftAut e, he, hf⟩

theorem stabilizers (h : ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
    (y : CountableDeletion X) :
    ∃ e : CountableDeletion X ≃ₜ CountableDeletion X,
      e y = y ∧ e ≠ Homeomorph.refl (CountableDeletion X) := by
  obtain ⟨e, he, hn⟩ := h (out y)
  exact ⟨liftAut e, he, fun h ↦ hn (lift_injective h)⟩

theorem not_abelian (h : ¬ AbelianHomeomorphismGroup X) :
    ¬ AbelianHomeomorphismGroup (CountableDeletion X) :=
  fun hh ↦ h ⟨fun e f ↦ lift_injective (hh.out (liftAut e) (liftAut f))⟩

theorem not_torsion (h : ¬ TorsionHomeomorphismGroup X) :
    ¬ TorsionHomeomorphismGroup (CountableDeletion X) :=
  fun hh ↦ h ⟨fun e ↦ hh.out (liftAut e)⟩

theorem not_countable_homeo (h : ¬ CountableHomeomorphismGroup X) :
    ¬ CountableHomeomorphismGroup (CountableDeletion X) := by
  intro hh
  have := hh.out
  exact h ⟨lift_injective.countable⟩

theorem not_homeo_fixed (h : ¬ HomeomorphismFixedPointProperty X) :
    ¬ HomeomorphismFixedPointProperty (CountableDeletion X) :=
  fun hh ↦ h ⟨fun e ↦ hh.out (liftAut e)⟩

theorem finite_orbits (h : FinitelyManyOrbitsSpace X) :
    FinitelyManyOrbitsSpace (CountableDeletion X) := by
  have := h.out
  let R := homeoOrbitSetoid (CountableDeletion X)
  let F : Quotient (homeoOrbitSetoid X) → Quotient R :=
    Quotient.map mk (by
      rintro a b ⟨e, he⟩
      exact ⟨liftAut e, congrArg mk he⟩)
  have hs : Surjective F := by
    intro y
    obtain ⟨x, rfl⟩ := Quotient.exists_rep y
    exact ⟨Quotient.mk _ (out x), rfl⟩
  exact ⟨Finite.of_surjective F hs⟩

end TopologyByExample.CountableDeletion
