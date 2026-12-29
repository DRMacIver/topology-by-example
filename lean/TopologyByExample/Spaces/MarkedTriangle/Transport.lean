/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.ChainMap

/-!
# Restricting and translating twisted surface maps

Restrict equivariance to a subgroup preserved by the twist.
Postcomposing the map with a translation conjugates the twist.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

attribute [local instance] act₀ act₁ act₂

variable {t : Signature} {P D : Subgroup t.D} {a : D ≃* D}

namespace SurfaceMap

/-- Restrict the group of translations. -/
def restrict (F : SurfaceMap a) {b : P ≃* P} (i : P →* D)
    (hi : ∀ x, (i x).val = x.val) (hb : ∀ x, a (i x) = i (b x)) : SurfaceMap b where
  vertices := F.vertices
  edges := F.edges
  chambers := F.chambers
  sides := F.sides
  faces := F.faces
  equiv₀ g x := by
    have h := F.equiv₀ (i g) x
    rw [hb] at h
    change F.vertices (tr₀ (i g).val x) = tr₀ (i (b g)).val (F.vertices x) at h
    rw [hi, hi] at h
    exact h
  equiv₁ g z := by
    have h := F.equiv₁ (i g) z
    rw [hb] at h
    change F.edges (push (tr₁ (i g).val) z) = push (tr₁ (i (b g)).val) (F.edges z) at h
    rw [hi, hi] at h
    exact h
  equiv₂ g z := by
    have h := F.equiv₂ (i g) z
    rw [hb] at h
    change F.chambers (push (tr₂ (i g).val) z) =
      push (tr₂ (i (b g)).val) (F.chambers z) at h
    rw [hi, hi] at h
    exact h

/-- Translate in the target complex. -/
def translate (F : SurfaceMap a) (d : D) {b : D ≃* D}
    (h : ∀ g, d * a g = b g * d) : SurfaceMap b where
  vertices := F.vertices.trans (MulAction.toPerm d)
  edges := (shift d).comp F.edges
  chambers := (shift d).comp F.chambers
  equiv₀ g x := by
    change d • F.vertices (g • x) = b g • d • F.vertices x
    rw [F.equiv₀, ← mul_smul, ← mul_smul, h]
  equiv₁ g z := by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, F.equiv₁, ← shift_mul, ← shift_mul, h]
  equiv₂ g z := by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, F.equiv₂, ← shift_mul, ← shift_mul, h]
  sides z := by
    have e : (shift d).comp (push F.vertices) =
        push (F.vertices.trans (MulAction.toPerm d)) := by
      apply on_atoms
      intro x
      rw [LinearMap.comp_apply, push_atom, shift_atom, push_atom]
      rfl
    rw [LinearMap.comp_apply, shift_d₁, F.sides, ← LinearMap.comp_apply, e]
  faces z := by
    rw [LinearMap.comp_apply, shift_d₂, F.faces, LinearMap.comp_apply]

end SurfaceMap

end TopologyByExample.TriangleGroups.Dual
