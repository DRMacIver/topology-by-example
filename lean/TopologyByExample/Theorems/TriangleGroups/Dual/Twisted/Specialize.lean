/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Parameters

/-!
# Specializing the universal crossed homomorphism

Each value kills the fixed subgroup of its rotation, since that
subgroup consists of norms. Together the three values kill the
diagonal, so they descend to the universal group of parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {A B : Type} [AddCommGroup A] [AddCommGroup B] {t : Signature} {a : Rep t.D A}

theorem specialize (h : Conditions a) {f : t.D → A →ₗ[ℤ] B}
    (hf : Crossed (contra a B) f) :
    ∃ p : Parameters a →ₗ[ℤ] B, p.comp (value a 0) = f (t.rot 0) ∧
      p.comp (value a 1) = f (t.rot 1) := by
  let F (i) := (fixed a (t.rot i)).liftQ (f (t.rot i)) (h.value_zero hf i)
  let P := (F 0).coprod ((F 1).coprod (F 2))
  have he : LinearMap.range (diagonal a) ≤ LinearMap.ker P := by
    rintro _ ⟨x, rfl⟩
    change f (t.rot 0) x + (f (t.rot 1) (a (t.rot 0)⁻¹ x) +
      f (t.rot 2) (a (t.rot 0 * t.rot 1)⁻¹ x)) = 0
    rw [← add_assoc]
    exact DFunLike.congr_fun hf.product x
  let p := (LinearMap.range (diagonal a)).liftQ P he
  refine ⟨p, LinearMap.ext fun x ↦ ?_, LinearMap.ext fun x ↦ ?_⟩
  · change f (t.rot 0) x + (F 1 0 + F 2 0) = f (t.rot 0) x
    rw [map_zero, map_zero, add_zero, add_zero]
  change F 0 0 + (f (t.rot 1) x + F 2 0) = f (t.rot 1) x
  rw [map_zero, map_zero, add_zero, zero_add]

theorem factor_through_parameters (h : Conditions a) {f : t.D → A →ₗ[ℤ] B}
    (hf : Crossed (contra a B) f) :
    ∃ (p : Parameters a →ₗ[ℤ] B) (c : t.D → A →ₗ[ℤ] Parameters a),
      Crossed (contra a (Parameters a)) c ∧ ∀ g, post A p (c g) = f g := by
  obtain ⟨p, hu, hv⟩ := specialize h hf
  obtain ⟨c, hc, hx, hy⟩ := universal_crossed a
  have he : post A p ∘ c = f := by
    apply (hc.post (post_equivariant a p)).ext hf
    · rw [Function.comp_apply, hx]
      exact hu
    rw [Function.comp_apply, hy]
    exact hv
  exact ⟨p, c, hc, congrFun he⟩

end TopologyByExample.TriangleGroups.Dual.Twisted
