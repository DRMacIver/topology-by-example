/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.OrbitCover
import Mathlib.Tactic.Group

/-!
# Multiplicity over a single orbit

Choose an element carrying the base point to a representative of
each kernel orbit. Its products with the elements of the stabilizer
give all labels exactly once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Function MulAction

namespace TopologyByExample.TriangleGroups.Dual.OrbitCover

open OrbitLefschetz

variable {N G A S I : Type} [Group N] [Group G] [Group A] (Q : OrbitCover N G A)
  [MulAction N S] [MulAction G S] (π : Projection G S I) (h : Q.Acts S)

include h in
theorem stabilizer_inj [IsCancelSMul N S] (x : S) :
    Injective fun r : stabilizer G x ↦ Q.label r.val := by
  intro a b he
  have e : Q.label (a.val * b.val⁻¹) = 1 := by rw [map_mul, map_inv, mul_inv_eq_one]; exact he
  obtain ⟨n, hn⟩ := (Q.kernel _).mp e
  have eq : n • x = (1 : N) • x := by
    rw [← h, hn, mul_smul, inv_smul_eq_iff.mpr (show x = b.val • x from b.property.symm),
      one_smul]
    exact a.property
  rw [IsCancelSMul.right_cancel _ _ x eq, map_one] at hn
  exact Subtype.ext (mul_inv_eq_one.mp hn.symm)

theorem fibre_card [IsCancelSMul N S] (i : I) :
    Nat.card (Q.Fibre π h i) * Nat.card (stabilizer G (π.lift i)) = Nat.card A := by
  choose r hr using Q.translate π h i
  let f (z : Q.Fibre π h i × stabilizer G (π.lift i)) := Q.label (r z.1 * z.2.val)
  rw [← Nat.card_prod]
  refine Nat.card_congr (Equiv.ofBijective f ⟨?_, ?_⟩)
  · rintro ⟨q, a⟩ ⟨s, b⟩ he
    change Q.label (r q * a.val) = Q.label (r s * b.val) at he
    have eq : q = s := by
      apply Subtype.ext
      have h' : orbitOf N q.val.out = orbitOf N s.val.out := by
        apply (Q.orbit_eq h _ _).mpr
        refine ⟨r q * a.val * (r s * b.val)⁻¹, by rw [map_mul, map_inv, he, mul_inv_cancel], ?_⟩
        rw [mul_smul, inv_smul_eq_iff.mpr (by
          rw [mul_smul, show b.val • π.lift i = _ from b.property, hr]),
          mul_smul, show a.val • π.lift i = _ from a.property, hr]
      exact (Quotient.out_eq _).symm.trans (h'.trans (Quotient.out_eq _))
    subst s
    rw [map_mul, map_mul, mul_right_inj] at he
    exact Prod.ext rfl (Q.stabilizer_inj h _ he)
  · intro y
    obtain ⟨g, rfl⟩ := Q.onto y
    let q : Q.Fibre π h i := ⟨orbitOf N (g • π.lift i), by
      rw [Q.base_mk, (π.orbit _ _).mpr ⟨g, rfl⟩, π.section_eq]⟩
    obtain ⟨n, hn⟩ := (orbitOf_eq N q.val.out (g • π.lift i)).mp (Quotient.out_eq q.val)
    have hm : (r q)⁻¹ * (Q.inc n * g) ∈ stabilizer G (π.lift i) := by
      rw [mem_stabilizer_iff, mul_smul, mul_smul, h, hn, ← hr, inv_smul_smul]
    refine ⟨(q, ⟨_, hm⟩), ?_⟩
    change Q.label (r q * ((r q)⁻¹ * (Q.inc n * g))) = Q.label g
    rw [mul_inv_cancel_left, map_mul, Q.trivial, one_mul]

end TopologyByExample.TriangleGroups.Dual.OrbitCover
