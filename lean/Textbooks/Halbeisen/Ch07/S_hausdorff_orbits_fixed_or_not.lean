/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.hausdorff_orbits_fixed_or_not: orbits of the Hausdorff group on the sphere

This file proves the two observations, made in the proof of Hausdorff's paradox, about the orbits of the group
`H` on the unit sphere `S₂`. The first is that a point of `S₂` equivalent to a fixed point is itself fixed, so
that every orbit of a non-fixed point lies in `S₂ \ F`. The second is the consequence stated after the proof: each
orbit is uniform, all of its points fixed or all of them not fixed. Both are stated for the
glossary's orbit relation `SubgroupOrbitRel hausdorffGroup` restricted to `S₂`, and fixed points are
`hausdorffFixed`. No degenerate-case hypothesis is added.

The second observation is stated as a separate theorem, because the book draws it from the first as a
conclusion of the same argument. Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- A point is a fixed point of `H` exactly when it lies on the sphere and is fixed by some non-identity
element of the subgroup `H` (the elements of `H` as a subgroup of `SO(3)`). -/
private lemma mem_hausdorffFixed_iff (y : R3) :
    y ∈ hausdorffFixed ↔
      y ∈ Metric.sphere (0 : R3) 1 ∧ ∃ ρ ∈ hausdorffGroup, ρ ≠ 1 ∧ rotate ρ y = y := by
  simp only [hausdorffFixed, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨hs, ρ, hne, hr⟩
    exact ⟨hs, ρ.1, ρ.2, fun h => hne (Subtype.ext h), hr⟩
  · rintro ⟨hs, ρ, hm, hne, hr⟩
    exact ⟨hs, ⟨ρ, hm⟩, fun h => hne (congrArg Subtype.val h), hr⟩

/-- If `g ∈ H` maps `x` to a fixed point `y` of `H` on the sphere, then `y` is fixed: `x` is fixed by
some non-identity `ρ ∈ H`, and the conjugate `g ρ g⁻¹` is a non-identity element of `H` fixing `y`. -/
private lemma fixed_of_rotate (g : SO3) (hg : g ∈ hausdorffGroup) {x y : R3}
    (hy : y ∈ Metric.sphere (0 : R3) 1) (hgx : rotate g x = y) (hx : x ∈ hausdorffFixed) :
    y ∈ hausdorffFixed := by
  rw [mem_hausdorffFixed_iff] at hx ⊢
  obtain ⟨-, ρ, hm, hne, hr⟩ := hx
  refine ⟨hy, g * ρ * g⁻¹, mul_mem (mul_mem hg hm) (inv_mem hg), ?_, ?_⟩
  · intro h
    apply hne
    have hρ : ρ = g⁻¹ * (g * ρ * g⁻¹) * g := by group
    rw [hρ, h]
    group
  · rw [← hgx, ← rotate_mul, show g * ρ * g⁻¹ * g = g * ρ by group, rotate_mul, hr]

/-- Halbeisen 7.S.hausdorff_orbits_fixed_or_not. Every point of the sphere that is equivalent under `H` to a
point of `S₂ \ F` lies in `S₂ \ F`: the orbit of a non-fixed point of the sphere contains no fixed point. -/
theorem hausdorffOrbit_subset_nonfixed (x y : R3)
    (hx : x ∈ Metric.sphere (0 : R3) 1 \ hausdorffFixed) (hy : y ∈ Metric.sphere (0 : R3) 1)
    (hxy : SubgroupOrbitRel hausdorffGroup x y) :
    y ∈ Metric.sphere (0 : R3) 1 \ hausdorffFixed := by
  obtain ⟨g, hg, hgx⟩ := hxy
  refine ⟨hy, fun hf => hx.2 ?_⟩
  exact fixed_of_rotate g⁻¹ (inv_mem hg) hx.1
    (by rw [← hgx, ← rotate_mul, inv_mul_cancel, rotate_one]) hf

/-- Halbeisen 7.S.hausdorff_orbits_fixed_or_not. Two points of the sphere that are equivalent under `H` are
either both fixed points or both non-fixed points, so each orbit of `H` on `S₂` is entirely fixed or entirely
non-fixed. -/
theorem hausdorffOrbit_fixed_iff (x y : R3)
    (hx : x ∈ Metric.sphere (0 : R3) 1) (hy : y ∈ Metric.sphere (0 : R3) 1)
    (hxy : SubgroupOrbitRel hausdorffGroup x y) :
    x ∈ hausdorffFixed ↔ y ∈ hausdorffFixed := by
  obtain ⟨g, hg, hgx⟩ := hxy
  exact ⟨fun h => fixed_of_rotate g hg hy hgx h,
    fun h => fixed_of_rotate g⁻¹ (inv_mem hg) hx
      (by rw [← hgx, ← rotate_mul, inv_mul_cancel, rotate_one]) h⟩

end Halbeisen
