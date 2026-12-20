/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionCosetsIff
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.LeafBundle013
import TopologyByExample.Spaces.TinyBundle004
import Mathlib.Topology.Instances.RatLemmas

/-!
# Distinguishing countable products with a circle

An infinite discrete family of circles has infinite-dimensional zeroth homology.
Over the rationals, every homeomorphism supported away from a transversal
preserves each circle, preventing strong local homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.DispersionCosets

/-- Distinct discrete coordinates distinguish path components. -/
theorem naturals_not_euler : ¬EulerCharacteristicZeroSpace (Circle × ℕ) := by
  intro h
  have := EulerComponents.finite_components (X := Circle × ℕ)
  let f (n : ℕ) := ZerothHomotopy.mk ((1 : Circle), n)
  apply not_finite_iff_infinite.mpr (inferInstance : Infinite ℕ)
  apply Finite.of_injective f
  intro n m hnm
  have hj : Joined ((1 : Circle), n) (1, m) := Quotient.exact hnm
  obtain ⟨p⟩ := hj.map continuous_snd
  exact (isPreconnected_range p.continuous).subsingleton p.source_mem_range p.target_mem_range

/-- A homeomorphism fixing one point in each circle cannot move points between
the circles, and every open neighbourhood meets several of them. -/
theorem rationals_not_stronglyLocallyHomogeneous :
    ¬StronglyLocallyHomogeneousSpace (Circle × ℚ) := by
  intro h
  have := Circle.nontrivial
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Circle
  let W : Set (Circle × ℚ) := Prod.fst ⁻¹' {y}ᶜ
  obtain ⟨U, hu, hx, hsub, hmove⟩ := h.out (x, 0) W
    (isClosed_singleton.isOpen_compl.preimage continuous_fst) hxy
  apply Rationals.not_hasIsolatedPoint
  let i (q : ℚ) := (x, q)
  have he : i ⁻¹' U = {0} := by
    ext q
    constructor
    · intro hq
      obtain ⟨e, he, hfix⟩ := hmove (x, 0) hx (x, q) hq
      have hy : e (y, 0) = (y, 0) := hfix _ fun h ↦ hsub h rfl
      let g (a : Circle) := (e (a, 0)).2
      have hg : Continuous g := (e.continuous.comp (continuous_id.prodMk continuous_const)).snd
      have hxy' : g x = g y :=
        (isPreconnected_range hg).subsingleton (mem_range_self _) (mem_range_self _)
      simpa [g, he, hy] using hxy'
    · rintro rfl
      exact hx
  exact ⟨0, he ▸ hu.preimage (show Continuous i from continuous_const.prodMk continuous_id)⟩

end TopologyByExample.DispersionCosets
