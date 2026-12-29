/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Components
public import TopologyByExample.Spaces.Trifold.Rigidity

/-!
# The three conjugating elements

Restricting to a single coordinate kernel detects the first and
third label kernels. Setting the third coordinate equal to one
detects the middle rigid label as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Trifold

open Signature Letters
open Reflected (Deck σ)

private theorem lift_conjugator {t : Signature} {x y} (f : Realizes t x y)
    (test : ∀ p : t.D →* t.D, Aligned p →
      (∀ z, f.hom z = 1 → f.hom (p z) = 1) → p = MonoidHom.id _)
    (F : Total ≃* Total) (π : Total →* t.D) (hs : Surjective π)
    (p : t.D →* t.D) (hp : ∀ g, π (F g) = p (π g))
    (hk : ∀ z, f.hom z = 1 → f.hom (p z) = 1) :
    ∃ u, ∀ g, π (F g) = u * π g * u⁻¹ := by
  rcases f.inner t.rigid test hk with h | ⟨u, hu⟩
  · obtain ⟨g, hg⟩ := (hs.comp F.surjective) (t.rot 0)
    have he : t.rot 0 = 1 := hg.symm.trans ((hp g).trans (DFunLike.congr_fun h _))
    have hn := f.exact_order 0
    rw [he, orderOf_one] at hn
    have := t.two 0
    omega
  exact ⟨u, fun g ↦ (hp g).trans (hu _)⟩

theorem inner_components (F : Total ≃* Total) :
    ∃ (u : first.D) (v w : second.D),
      (∀ g, one (F g) = u * one g * u⁻¹) ∧ (∀ g, two (F g) = v * two g * v⁻¹) ∧
        ∀ g, three (F g) = w * three g * w⁻¹ := by
  obtain ⟨p, q, r, hp, hq, hr⟩ := components F
  have h₀ (x) (hx : first_realizes.hom x = 1) : first_realizes.hom (p x) = 1 := by
    let b : Deck := ⟨(x, 1), hx.trans (map_one σ).symm⟩
    let g := sectionMap b
    change first_realizes.hom (p (one g)) = 1
    rw [← hp, one_two, hq, show two g = 1 from rfl, map_one, map_one]
  have h₁ (y) (hy : μ y = 1) : μ (q y) = 1 := by
    obtain ⟨b, rfl⟩ := Reflected.right_onto y
    let g : Total := ⟨(1, b), (map_one μ).trans hy.symm⟩
    change μ (q (two g)) = 1
    rw [← hq, two_three, hr, show three g = 1 from rfl, map_one, map_one]
  have h₂ (y) (hy : μ y = 1) : μ (r y) = 1 := by
    let g : Total := ⟨(y, 1), hy.trans (map_one ρ).symm⟩
    change μ (r (three g)) = 1
    rw [← hr, ← two_three, hq, show two g = 1 from rfl, map_one, map_one]
  obtain ⟨u, hu⟩ := lift_conjugator first_realizes first_aligned F one one_onto p hp h₀
  obtain ⟨v, hv⟩ := lift_conjugator realizes aligned F two two_onto q hq h₁
  obtain ⟨w, hw⟩ := lift_conjugator realizes aligned F three three_onto r hr h₂
  exact ⟨u, v, w, hu, hv, hw⟩

end TopologyByExample.TriangleGroups.Trifold
