/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionConnected
public import TopologyByExample.Spaces.OrbitRepetitionHomotopy

/-!
# Paths in spaces of repeated orbits

The coordinate clocks give paths in arbitrary products of path connected
subsets, as long as the repeated-orbit condition is compatible with the box.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open scoped unitInterval

variable {X : Type*} [TopologicalSpace X]

/-- Coordinate paths can be taken simultaneously inside any nonempty box. -/
theorem box_pathConnected {s : ℕ → Set X} (hc : ∀ i, IsPathConnected (s i))
    (h : (box s).Nonempty) : IsPathConnected (box s) := by
  obtain ⟨x, hx⟩ := h
  refine ⟨x, hx, fun y hy ↦ ?_⟩
  have hp (i : ℕ) := (hc i).joinedIn (x.val i) (hx i trivial) (y.val i) (hy i trivial)
  let p (t : I) (i : ℕ) := (hp i).somePath (clock i t)
  have h₀ : p 0 = x.val := funext fun i ↦ by simp [p, clock_zero]
  have h₁ : p 1 = y.val := funext fun i ↦ by simp [p, clock_one]
  have hr (t : I) : Repeats (p t) := by
    by_cases ht : t = 0
    · rw [ht, h₀]
      exact x.property
    obtain ⟨N, hn⟩ := clock_done ht
    apply y.property.modify (finite_Iio N)
    intro i hi
    simp [p, hn i (not_lt.mp hi)]
  have hcont : Continuous p :=
    continuous_pi fun i ↦ (hp i).somePath.continuous.comp (continuous_clock i)
  exact ⟨⟨⟨fun t ↦ ⟨p t, hr t⟩, hcont.subtype_mk hr⟩, Subtype.ext h₀, Subtype.ext h₁⟩,
    fun t i _ ↦ (hp i).somePath_mem (clock i t)⟩

variable [Nonempty (Space X)]

/-- Path connectedness is preserved and reflected. -/
theorem pathConnected_iff : PathConnectedSpace (Space X) ↔ PathConnectedSpace X := by
  constructor
  · intro h
    exact (surjective_project 0).pathConnectedSpace (continuous_project (X := X) 0)
  intro h
  rw [pathConnectedSpace_iff_univ, ← box_univ]
  exact box_pathConnected (fun _ ↦ isPathConnected_univ) (by rw [box_univ]; exact univ_nonempty)

/-- Path connectedness and local path connectedness of the factor together
are equivalent to local path connectedness of the repetition space. -/
theorem locallyPathConnected_iff :
    LocallyPathConnectedSpace (Space X) ↔ PathConnectedSpace X ∧ LocallyPathConnectedSpace X := by
  constructor
  · intro h
    obtain ⟨x⟩ := ‹Nonempty (Space X)›
    obtain ⟨V, ⟨hv, hc⟩, _⟩ := (path_connected_basis x).mem_iff.mp univ_mem
    obtain ⟨i, hi⟩ := exists_image_univ hv
    refine ⟨pathConnectedSpace_iff_univ.mpr ?_, locallyPathConnected_of h⟩
    exact hi ▸ hc.image (continuous_project i)
  rintro ⟨h, hl⟩
  constructor
  intro x
  rw [hasBasis_self]
  intro W hw
  have hp (a : X) (U : Set X) (hu : U ∈ 𝓝 a) :
      ∃ V ∈ 𝓝 a, IsPathConnected V ∧ V ⊆ U := by
    obtain ⟨V, ⟨hv, hc⟩, hs⟩ := (path_connected_basis a).mem_iff.mp hu
    exact ⟨V, hv, hc, hs⟩
  obtain ⟨s, hs, hc, hsw⟩ := exists_box IsPathConnected hp isPathConnected_univ hw
  exact ⟨box s, hs, box_pathConnected hc ⟨x, mem_of_mem_nhds hs⟩, hsw⟩

end TopologyByExample.OrbitRepetition
