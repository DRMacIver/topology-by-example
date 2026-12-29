/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.OrbitCover
public import TopologyByExample.Spaces.MarkedTriangle.FreeLift

/-!
# A constant diagonal over each group orbit

Translation of a basis element and translation of its image need
only have the same label to preserve the diagonal term on kernel
orbits. This applies to a twisted chain map preserving the labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.OrbitCover

open OrbitLefschetz

variable {N G A S I : Type} [Group N] [Group G] [Group A] (Q : OrbitCover N G A)
  [MulAction N S] [MulAction G S] (h : Q.Acts S)

include h

theorem together (u v : G) (he : Q.label u = Q.label v) (x y : S) :
    orbitOf N (u • y) = orbitOf N (v • x) ↔ orbitOf N y = orbitOf N x := by
  rw [Q.orbit_eq h, Q.orbit_eq h]
  constructor
  · rintro ⟨g, hg, hxy⟩
    refine ⟨u⁻¹ * g * v, ?_, ?_⟩
    · rw [map_mul, map_mul, map_inv, he, hg, mul_one, inv_mul_cancel]
    rw [mul_smul, mul_smul, hxy, inv_smul_smul]
  · rintro ⟨g, hg, hxy⟩
    refine ⟨u * g * v⁻¹, ?_, ?_⟩
    · rw [map_mul, map_mul, map_inv, he, hg, mul_one, mul_inv_cancel]
    rw [mul_smul, inv_smul_smul, mul_smul, hxy]

theorem shifted (u v : G) (he : Q.label u = Q.label v) (x : S) (z : Ch S) :
    coeff N (shift u z) (v • x) = coeff N z x := by
  classical
  induction z using chain_induction with
  | zero => simp [coeff]
  | add a b ha hb =>
    simp only [coeff, map_add, Finsupp.add_apply] at *
    rw [ha, hb]
  | term y k =>
    simp only [coeff, map_smul, Finsupp.smul_apply, shift_atom, descend, push_atom, atom_apply,
      Q.together h u v he x y]

theorem diagonal {a : G ≃* G} (ha : ∀ g, Q.label (a g) = Q.label g)
    {F : Module.End ℤ (Ch S)} (hf : Twists a F) (g : G) (x : S) :
    coeff N (F (atom (g • x))) (g • x) = coeff N (F (atom x)) x := by
  rw [← shift_atom, hf]
  exact Q.shifted h _ _ (ha g) _ _

end TopologyByExample.TriangleGroups.Dual.OrbitCover
