/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Tail
public import Mathlib.Topology.Covering.AddCircle

/-!
# The ordinary torus in independent coordinates

Reduction modulo one in all but the zeroth coordinate is an open
quotient map from the hyperplane to a product of circles. Its fibres
are precisely the translates by the augmentation lattice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Topology

/-- A product of circles of period one. -/
abbrev Torus (n : ℕ) := Fin n → AddCircle (1 : ℝ)

/-- Delete the zeroth coordinate and reduce modulo one. -/
def torusMap (n : ℕ) (v : Plane (Fin (n + 1))) : Torus n := fun i ↦ (euclidean n v i : ℝ)

theorem torus_quotient (n : ℕ) : IsOpenQuotientMap (torusMap n) := by
  let f : Fin n → ℝ → AddCircle (1 : ℝ) := fun _ ↦ (↑)
  have h (i : Fin n) : IsOpenQuotientMap (f i) :=
    (AddCircle.isAddQuotientCoveringMap_coe (1 : ℝ)).isOpenQuotientMap
  exact (IsOpenQuotientMap.piMap h).comp (euclidean n).toHomeomorph.isOpenQuotientMap

private theorem coe_eq (x y : ℝ) :
    (x : AddCircle (1 : ℝ)) = y ↔ ∃ k : ℤ, (k : ℝ) + y = x := by
  rw [← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff]
  simp [zsmul_eq_mul, eq_sub_iff_add_eq]

theorem torus_eq {n : ℕ} (x y : Plane (Fin (n + 1))) :
    torusMap n x = torusMap n y ↔ ∃ k, embed k + y = x := by
  rw [funext_iff]
  simp only [torusMap, coe_eq]
  constructor
  · intro h
    choose k hk using h
    refine ⟨(tailEquiv ℤ n).symm k, (euclidean n).injective ?_⟩
    rw [map_add]
    funext i
    rw [Pi.add_apply, euclidean_embed, LinearEquiv.apply_symm_apply, hk]
  · rintro ⟨k, rfl⟩ i
    exact ⟨tailEquiv ℤ n k i, by rw [map_add, Pi.add_apply, euclidean_embed]⟩

end TopologyByExample.TwistedTorus
