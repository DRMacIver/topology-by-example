/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionAssembly

/-!
# Choosing a marker from an infinite family

Only finitely many homeomorphism types occur among the clopen subsets of
the input. An infinite family of distinct types at each required Euler
characteristic therefore suffices. The fourth rational Betti number is one
way to distinguish the types.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.IndependentProjection

/-- Some member of a family of pairwise non-homeomorphic spaces avoids all
clopen subspaces of a space with finitely many clopen subsets. -/
theorem exists_markerAvoids {ι : Type*} [Infinite ι] (M : ι → Type)
    [∀ i, TopologicalSpace (M i)] (hd : Pairwise fun i j ↦ ¬ Nonempty (M i ≃ₜ M j))
    (X : Type) [TopologicalSpace X] [Finite (Clopens X)] :
    ∃ i, MarkerAvoids (M i) X := by
  by_contra hn
  have bad (i : ι) : ∃ S : Clopens X, Nonempty (M i ≃ₜ (S : Set X)) := by
    by_contra h
    exact hn ⟨i, fun S hs he ↦ h ⟨⟨S, hs⟩, he⟩⟩
  choose S hS using bad
  have hinj : Function.Injective S := by
    intro i j hij
    by_contra hne
    have hi := hS i
    rw [hij] at hi
    obtain ⟨ei⟩ := hi
    obtain ⟨ej⟩ := hS j
    exact hd hne ⟨ei.trans ej.symm⟩
  have := Finite.of_injective S hinj
  exact not_finite ι

/-- The conditions on a marker that are independent of the input space. -/
@[expose] def MarkerCandidate (M : Type) [TopologicalSpace M] (z : ℤ) : Prop :=
  ConnectedSpace M ∧ ¬ FinitelyManyOrbitsSpace M ∧ HomeomorphismFixedPointProperty M ∧
    ¬ NowhereLocallyCompactSpace M ∧ InputValues (fun _ ↦ False) M ∧ HasEuler M z

/-- A candidate is a suitable marker as soon as its homeomorphism type is absent. -/
theorem MarkerCandidate.with_avoidance {M X : Type} [TopologicalSpace M] [TopologicalSpace X]
    {z : ℤ} (h : MarkerCandidate M z) (ha : MarkerAvoids M X) :
    IsMarker M X ∧ HasEuler M z := by
  obtain ⟨hc, ho, hf, hl, hv, he⟩ := h
  exact ⟨⟨hc, ha, ho, hf, hl, hv⟩, he⟩

/-- It suffices to give infinitely many homeomorphism types at each Euler characteristic. -/
theorem markers_of_pairwise (h : ∀ z : ℤ, ∃ (M : ℕ → Type) (_ : ∀ n, TopologicalSpace (M n)),
    (∀ n, MarkerCandidate (M n) z) ∧ Pairwise fun i j ↦ ¬ Nonempty (M i ≃ₜ M j)) :
    Markers := by
  intro X tx fx z
  obtain ⟨M, tM, hc, hd⟩ := h z
  obtain ⟨i, hi⟩ := exists_markerAvoids M hd X
  exact ⟨M i, tM i, (hc i).with_avoidance hi⟩

/-- Distinct fourth rational Betti numbers distinguish the candidates.
Their finiteness is already part of the Euler characteristic condition. -/
theorem markers_of_fourthBetti (h : ∀ z : ℤ, ∃ (M : ℕ → Type) (_ : ∀ n, TopologicalSpace (M n)),
    (∀ n, MarkerCandidate (M n) z) ∧
      Function.Injective fun i ↦ Module.finrank ℚ (SingularHomology ℚ (M i) 4)) :
    Markers := by
  apply markers_of_pairwise
  intro z
  obtain ⟨M, tM, hc, hd⟩ := h z
  refine ⟨M, tM, hc, ?_⟩
  rintro i j hij ⟨e⟩
  exact hij (hd (Homeomorph.singularHomologyEquiv ℚ e 4).finrank_eq)

/-- It also suffices to exceed any prescribed bound on the fourth Betti number.
Only the candidates need finite total rational homology. -/
theorem markers_of_unbounded_fourthBetti (h : ∀ (z : ℤ) (b : ℕ),
    ∃ (M : Type) (_ : TopologicalSpace M),
      MarkerCandidate M z ∧ b < Module.finrank ℚ (SingularHomology ℚ M 4)) :
    Markers := by
  intro X tx fx z
  let rank (S : Clopens X) := Module.finrank ℚ (SingularHomology ℚ (S : Set X) 4)
  obtain ⟨b, hb⟩ := (Set.finite_range rank).bddAbove
  obtain ⟨M, tM, hc, hm⟩ := h z b
  refine ⟨M, tM, hc.with_avoidance ?_⟩
  rintro S hs ⟨e⟩
  rw [(Homeomorph.singularHomologyEquiv ℚ e 4).finrank_eq] at hm
  exact hm.not_ge (hb (Set.mem_range_self (f := rank) ⟨S, hs⟩))

end TopologyByExample.IndependentProjection
