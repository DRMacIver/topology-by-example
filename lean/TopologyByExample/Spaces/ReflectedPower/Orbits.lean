/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Group

/-!
# Finitely many chamber blocks for the reflected base

Refine each of the finitely many orbits for the original fibre
product by remembering two extra permutation labels. Equal labels
give a translation by the new group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.TriangleGroups.Reflected

open Signature

theorem blocks : ∃ S : Set (first.W × second.W), S.Finite ∧
    ∀ w, ∃ x ∈ S, ∃ g : Deck, (fstWord g, sndWord g) * x = w := by
  obtain ⟨T, hT, h⟩ := Letters.transversal
  have := hT.to_subtype
  let old (g : Letters.Gamma) := (Letters.one g, Letters.two g)
  have ho (w) : ∃ t : T, ∃ g, old g * t.val = w := by
    obtain ⟨t, ht, g, hg⟩ := h w
    exact ⟨⟨t, ht⟩, g, hg⟩
  choose t g hg using ho
  let key (w) := (t w, Letters.first_realizes.hom (g w).val.1, σ (g w).val.2)
  let rep := Function.invFun key
  refine ⟨Set.range rep, finite_range _, fun w ↦ ⟨rep (key w), ⟨_, rfl⟩, ?_⟩⟩
  set y := rep (key w)
  have he : key w = key y := (Function.invFun_eq ⟨w, rfl⟩).symm
  obtain ⟨ht, hh⟩ := Prod.mk.inj he
  obtain ⟨hl, hr⟩ := Prod.mk.inj hh
  let a : Deck := ⟨((g w).val.1 * (g y).val.1⁻¹, (g w).val.2 * (g y).val.2⁻¹), by
    change Letters.first_realizes.hom (_ * _) = σ (_ * _)
    rw [map_mul, map_mul, map_inv, map_inv, hl, hr, mul_inv_cancel, mul_inv_cancel]⟩
  have ha : (fstWord a, sndWord a) = old (g w) * (old (g y))⁻¹ := rfl
  refine ⟨a, ?_⟩
  rw [ha, mul_assoc, show (old (g y))⁻¹ * y = (t y).val from
    inv_mul_eq_iff_eq_mul.mpr (hg y).symm, ← ht, hg]

end TopologyByExample.TriangleGroups.Reflected
