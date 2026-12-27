/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Small
public import TopologyByExample.Theorems.MinimalPowers.Rationalize
public import TopologyByExample.Theorems.MinimalPowers.Match
public import TopologyByExample.Theorems.MinimalPowers.Good

/-!
# Removing the finite exceptions

The image of the characters supported on the exceptional set is countable. Match the
original point there while killing torsion. The quotient of the two evaluations then
factors through the complementary projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {K : Type} [CommGroup K] [TopologicalSpace K] {p : ℕ}

open OpenProblems.Solutions.TbeOp0898

variable [IsTopologicalGroup K] [CompactSpace K] [T2Space K] {G : Subgroup K}

variable {J : Type} (ι : Dual K →+ J →₀ ℚ)

theorem match_exceptions (hc : IsCountablyCompact (G : Set K)) (hd : Dense (G : Set K))
    (hr : Rationalizes ι) {E : Set J} (hf : E.Finite) (f : (J →₀ ℚ) →+ Angles) :
    ∃ y ∈ G, ∀ a : Dual K, project Eᶜ (ι a) = 0 → ev y a = f (ι a) := by
  have : Countable (project Eᶜ).ker := countable_kernel hf
  obtain ⟨u, hu⟩ := representatives ι E
  have hh (n : ℕ) (hn : n ≠ 0) : ∃ z, z ^ n = point (f.comp ι) := by
    obtain ⟨g, hg⟩ := root_hom hn f
    refine ⟨point (g.comp ι), eq_of_ev fun a ↦ ?_⟩
    simp only [ev_pow, ev_point, AddMonoidHom.comp_apply, hg]
  obtain ⟨y, hy, ha, ht⟩ := match_killing_torsion hc hd u _ hh
  refine ⟨y, hy, fun a he ↦ ?_⟩
  obtain ⟨i, hi⟩ := hu a he
  obtain ⟨m, hm, hz⟩ := hr.torsion (u i - a) (by rw [map_sub, hi, sub_self])
  have := ht _ m hm hz
  rw [map_sub, sub_eq_zero, ha, ev_point, AddMonoidHom.comp_apply, hi] at this
  exact this.symm

theorem rational_points (hp : p.Prime) (hc : IsCountablyCompact (G : Set K))
    (hd : Dense (G : Set K)) (he : Essential G) (hr : Rationalizes ι)
    (hj : BelowMeasurable J) (f : (J →₀ ℚ) →+ Angles) : point (f.comp ι) ∈ G := by
  obtain ⟨E, hf, hb⟩ := bounded_off_finite ι hp hc he hj
  obtain ⟨y, hy, hm⟩ := match_exceptions ι hc hd hr hf f
  let z := point (f.comp ι)
  have hh (a : Dual K) (h : (project Eᶜ).comp ι a = 0) : ev (z / y) a = 0 := by
    simp only [ev_div, z, ev_point, AddMonoidHom.comp_apply, hm _ h, sub_self]
  obtain ⟨g, hg⟩ := extend_angle _ _ hh
  have hz : z / y = point (g.comp ((project Eᶜ).comp ι)) := by
    apply eq_of_ev
    intro a
    rw [ev_point, AddMonoidHom.comp_apply, hg]
  have hm' : z / y ∈ G := hz.symm ▸ hb.contains hp hc g
  simpa only [div_mul_cancel] using G.mul_mem hm' hy

end TopologyByExample.MinimalPowers
