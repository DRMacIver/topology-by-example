/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Orbits

/-!
# An equivariant permutation fixing a chosen point

A group automorphism carrying stabilizers to conjugate stabilizers
induces a permutation of the set equivariant for that automorphism,
preserving each orbit. One base point can be fixed if its stabilizer
is carried to itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual

variable {G S : Type} [Group G] [MulAction G S]

theorem orbit_permutation (A : G ≃* G) (v : S)
    (hv : ∀ g, g • v = v ↔ A g • v = v)
    (h : ∀ x : S, ∃ y : S, orbitOf G y = orbitOf G x ∧ ∀ g, g • x = x ↔ A g • y = y) :
    ∃ u : S ≃ S, u v = v ∧ ∀ (g : G) x, u (g • x) = A g • u x := by
  classical
  let b (z : Orbits G S) := if z = orbitOf G v then v else z.out
  have bb (z) : orbitOf G (b z) = z := by
    unfold b
    split
    · symm; assumption
    · exact Quotient.out_eq _
  have choice (z) : ∃ y : S, orbitOf G y = z ∧
      (∀ g, g • b z = b z ↔ A g • y = y) ∧ (z = orbitOf G v → y = v) := by
    by_cases he : z = orbitOf G v
    · subst z
      exact ⟨v, rfl, by simpa [b] using hv, fun _ ↦ rfl⟩
    obtain ⟨y, hy, hm⟩ := h (b z)
    exact ⟨y, hy.trans (bb z), hm, fun e ↦ (he e).elim⟩
  choose w hw hs hf using choice
  choose r hr using fun x : S ↦ (orbitOf_eq G x _).mp (bb (orbitOf G x)).symm
  let u (x : S) := A (r x) • w (orbitOf G x)
  have eq (z : Orbits G S) (g : G) : u (g • b z) = A g • w z := by
    have he : orbitOf G (g • b z) = z :=
      ((orbitOf_eq G _ _).mpr ⟨g, rfl⟩).trans (bb z)
    have hc := hr (g • b z)
    rw [he] at hc
    have h' := (hs z (g⁻¹ * r (g • b z))).mp (by rw [mul_smul, hc, inv_smul_smul])
    rw [map_mul, map_inv, mul_smul, inv_smul_eq_iff] at h'
    unfold u
    rw [he, h']
  have count (x : S) : orbitOf G (u x) = orbitOf G x :=
    ((orbitOf_eq G _ (w (orbitOf G x))).mpr ⟨_, rfl⟩).trans (hw _)
  have inj : Injective u := by
    intro x y hxy
    have he := (count x).symm.trans ((congrArg (orbitOf G) hxy).trans (count y))
    unfold u at hxy
    rw [he] at hxy
    have hm := (hs (orbitOf G y) ((r y)⁻¹ * r x)).mpr
      (by rw [map_mul, map_inv, mul_smul, hxy, inv_smul_smul])
    rw [mul_smul, inv_smul_eq_iff] at hm
    exact (hr x).symm.trans (by rw [he, hm, hr])
  have surj : Surjective u := by
    intro x
    obtain ⟨g, hg⟩ := (orbitOf_eq G x _).mp (hw (orbitOf G x)).symm
    exact ⟨_, (eq _ (A.symm g)).trans (by rw [A.apply_symm_apply]; exact hg)⟩
  refine ⟨Equiv.ofBijective u ⟨inj, surj⟩, ?_, ?_⟩
  · change u v = v
    simpa only [b, ite_true, one_smul, map_one, hf _ rfl] using eq (orbitOf G v) 1
  · intro g x
    change u (g • x) = A g • u x
    conv => lhs; rw [← hr x, ← mul_smul]
    rw [eq, map_mul, mul_smul]

end TopologyByExample.TriangleGroups.Dual
