/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Group
public import TopologyByExample.Theorems.TriangleGroups.Classification

/-!
# Automorphisms preserve the three triangle coordinates

The first and third coordinates can be specified independently.
The first and second must have compatible labels. This distinguishes
the two occurrences of the second triangle group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Trifold

open Signature Letters

private theorem first_component (f : Total →* first.D) :
    ∃ p : first.D →* first.D, ∀ g, f g = p (one g) := by
  have h := first.rigid.trivial (fun i j ↦ (Signature.disjoint j i).symm)
  rcases fibre.factor f first.no_commuting ranges with ⟨u, hu⟩ | ⟨q, hq⟩
  · rw [h u] at hu
    exact ⟨1, hu⟩
  rcases fibre.factor q first.no_commuting Reflected.both with ⟨p, hp⟩ | ⟨v, hv⟩
  · exact ⟨p, fun g ↦ (hq g).trans (hp _)⟩
  rw [h v] at hv
  exact ⟨1, fun g ↦ (hq g).trans (hv _)⟩

private theorem last_components (f : Total →* second.D) :
    (∃ q : second.D →* second.D, ∀ g, f g = q (two g)) ∨
      ∃ r : second.D →* second.D, ∀ g, f g = r (three g) := by
  rcases fibre.factor f second.no_commuting ranges with h | ⟨q, hq⟩
  · exact .inr h
  apply Or.inl
  rcases fibre.factor q second.no_commuting Reflected.both with ⟨p, hp⟩ | ⟨v, hv⟩
  · rw [second.rigid.trivial Signature.disjoint p] at hp
    exact ⟨1, fun g ↦ (hq g).trans (hp _)⟩
  exact ⟨v, fun g ↦ (hq g).trans (hv _)⟩

theorem components (F : Total ≃* Total) :
    ∃ (p : first.D →* first.D) (q r : second.D →* second.D),
      (∀ g, one (F g) = p (one g)) ∧ (∀ g, two (F g) = q (two g)) ∧
        ∀ g, three (F g) = r (three g) := by
  obtain ⟨p, hp⟩ := first_component (one.comp F.toMonoidHom)
  change ∀ g, one (F g) = p (one g) at hp
  rcases last_components (two.comp F.toMonoidHom) with ⟨q, hq⟩ | ⟨q, hq⟩
  · change ∀ g, two (F g) = q (two g) at hq
    rcases last_components (three.comp F.toMonoidHom) with ⟨r, hr⟩ | ⟨r, hr⟩
    · change ∀ g, three (F g) = r (two g) at hr
      obtain ⟨w, hw, hn⟩ := separates
      let g : Total := ⟨(w, 1), hw.trans (map_one ρ).symm⟩
      have he : F g = F 1 := by
        apply ext
        · rw [hp, hp]; rfl
        · rw [hq, hq]; rfl
        rw [hr, hr]; rfl
      have he' : w = 1 := congrArg three (F.injective he)
      exact (hn (by rw [he', map_one])).elim
    exact ⟨p, q, r, hp, hq, hr⟩
  change ∀ g, two (F g) = q (three g) at hq
  obtain ⟨z, hz⟩ := (one_onto.comp F.surjective) (first.rot 0)
  change one (F z) = first.rot 0 at hz
  obtain ⟨g, h₁, h₃⟩ := outside (one z) 1
  have he := one_two (F g)
  rw [hp, h₁, ← hp, hz, Realizes.left, hq, h₃, map_one, map_one] at he
  exact ((by decide : (1 : ℕ) ≠ 2) (by rw [← order_a, he, orderOf_one])).elim

end TopologyByExample.TriangleGroups.Trifold
