/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionAnalytic
public import TopologyByExample.Spaces.OrbitRepetitionFan
import Mathlib.Topology.Separation.GDelta

/-!
# Fσ orbits in binary cube cones

Each orbit comprises whole levels of the cone. If it meets an interior
level then it contains all interior levels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open scoped unitInterval
open CantorFan

variable (J : Type)

/-- The heights of one orbit form an open or closed subset of the interval. -/
theorem fan_heights (q : Orbit (Fan J)) :
    IsOpen {t | orbit (axis J false t) = q} ∨ IsClosed {t | orbit (axis J false t) = q} := by
  let S := {t | orbit (axis J false t) = q}
  have hi (t : I) (ht : t ∉ ({0, 1} : Set I)) :
      orbit (axis J false t) = orbit (axis J false middle) := by
    have h0 : t ≠ 0 := fun h ↦ ht (Or.inl h)
    have h1 : t ≠ 1 := fun h ↦ ht (Or.inr h)
    obtain ⟨c, hc, he⟩ := power_between h0 h1
    symm
    refine orbit_eq_iff.mpr
      ⟨(transform J false (fun _ ↦ false) _ (power_zero c hc) (power_one c hc)).act, ?_⟩
    rw [transform_axis, he]
    rfl
  have hf : ({0, 1} : Set I).Finite := by simp
  by_cases h : orbit (axis J false middle) = q
  · have hs : Sᶜ ⊆ ({0, 1} : Set I) := by
      intro t ht
      by_contra hn
      exact ht ((hi t hn).trans h)
    exact Or.inl (isClosed_compl_iff.mp (hf.subset hs).isClosed)
  have hs : S ⊆ ({0, 1} : Set I) := by
    intro t ht
    by_contra hn
    exact h ((hi t hn).symm.trans ht)
  exact Or.inr (hf.subset hs).isClosed

/-- Each orbit is Fσ even when there are uncountably many cube coordinates. -/
theorem fan_FsigmaOrbits : FsigmaOrbits (Fan J) := by
  intro q
  let S := {t | orbit (axis J false t) = q}
  have he : orbit ⁻¹' {q} = height J false ⁻¹' S := by
    ext x
    obtain ⟨⟨b, t⟩, rfl⟩ := surjective J false x
    change orbit (CantorFan.join J false (b, t)) = q ↔ orbit (axis J false t) = q
    rw [← flip_axis J false b t, orbit_apply]
  rw [he, ← preimage_compl]
  apply IsGδ.preimage (continuous_height J false)
  rcases fan_heights J q with ho | hc
  · exact ho.isClosed_compl.isGδ
  exact hc.isOpen_compl.isGδ

end TopologyByExample.OrbitRepetition
