/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerTightness
public import TopologyByExample.Spaces.RayPowerDensity
public import TopologyByExample.Theorems.PiBases

/-!
# π-character and π-weight in closed-ray powers

Every open set inside a proper coordinate ray must restrict the
corresponding coordinate. This gives the π-character bound at a
single constant point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace

variable {I A : Type} [LinearOrder A] [Nontrivial A]

theorem countable_of_pi (h : CountablePiCharacter (Space I A)) : Countable I := by
  classical
  let _ := nontrivial (A := A)
  obtain ⟨a, b, hab⟩ := exists_pair_lt (WithUpperSet A)
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out (fun _ ↦ b)
  have hx (U : B) : ∃ x F, cylinder x F ⊆ U.val := by
    obtain ⟨y, hy⟩ := (ho U U.property).2
    exact ⟨y, small ((ho U U.property).1.mem_nhds hy)⟩
  choose x F hs using hx
  have := hc.to_subtype
  apply countable_univ_iff.mp
  refine (countable_iUnion fun U ↦ (F U).finite_toSet.countable).mono fun i _ ↦ ?_
  obtain ⟨V, hv, hV⟩ := hr _ (coordinate i b) le_rfl
  let U : B := ⟨V, hv⟩
  refine mem_iUnion.mpr ⟨U, ?_⟩
  by_contra hn
  let y (j : I) := if j = i then a else x U j
  have hy : y ∈ cylinder (x U) (F U) := by
    intro j hj
    have ne : j ≠ i := fun hji ↦ hn (hji ▸ hj)
    simp [y, ne]
  have hle : b ≤ y i := hV (hs U hy)
  exact hab.not_ge (by simpa [y] using hle)

theorem pi_character_iff :
    CountablePiCharacter (Space I A) ↔ Countable I := by
  refine ⟨countable_of_pi, fun _ ↦ ?_⟩
  let _ := first (I := I) (A := A)
  exact CountablePiCharacter.of_first

theorem pi_weight [Countable I] (h : SmallCof A) : CountablePiWeight (Space I A) := by
  obtain ⟨D, hd, hD⟩ := (separable (I := I) h).exists_countable_dense
  have := hd.to_subtype
  let g (p : D × Finset I) := cylinder p.1.val p.2
  refine ⟨_, ⟨?_, ?_⟩, countable_range g⟩
  · rintro _ ⟨⟨x, F⟩, rfl⟩
    exact ⟨cylinder_open _ _, x.val, mem_cylinder _ _⟩
  intro U ho hn
  obtain ⟨x, hx, hxu⟩ := hD.exists_mem_open ho hn
  obtain ⟨F, hs⟩ := small (ho.mem_nhds hxu)
  exact ⟨_, mem_range_self (f := g) (⟨x, hx⟩, F), hs⟩

theorem pi_weight_iff [Nonempty I] :
    CountablePiWeight (Space I A) ↔ Countable I ∧ SmallCof A := by
  refine ⟨fun _ ↦ ?_, by rintro ⟨_, h⟩; exact pi_weight h⟩
  exact ⟨countable_of_pi (A := A) CountablePiWeight.character,
    cofinal_of_separable (I := I) CountablePiWeight.separable⟩

end TopologyByExample.RayPowers
