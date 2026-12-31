/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Dual

/-!
# Generators and coefficient conditions for a triangle group

Two rotations suffice to test whether a vector is fixed. Dually,
with zero coinvariants, differences by these two rotations generate
the entire module. We use a translated second difference to match
the order of the three rotation factors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {t : Signature} {A : Type} [AddCommGroup A]

/-- Three conditions used to lift crossed homomorphisms. -/
structure Conditions (a : Rep t.D A) : Prop where
  /-- No invariant homomorphisms to trivial coefficient groups. -/
  coinvariants : NoCoinvariants a
  /-- No fixed vectors modulo any integer. -/
  fixed : ∀ m, NoFixed (reduced a m)
  /-- Fixed vectors for each individual rotation are norms. -/
  norms : ∀ i x, a (t.rot i) x = x → ∃ y, norm a (t.rot i) (t.n i) y = x

theorem fixed_of_generators {a : Rep t.D A} (x)
    (hx : a (t.rot 0) x = x) (hy : a (t.rot 1) x = x) (g) : a g x = x := by
  let U : Subgroup t.D := {
    carrier := {k | a k x = x}
    one_mem' := act_one _ _
    mul_mem' := by
      intro k l hk hl
      change a (k * l) x = x
      rw [act_mul, show a l x = x from hl]
      exact hk
    inv_mem' := by
      intro k hk
      exact (congrArg (a k⁻¹) (show a k x = x from hk)).symm.trans (act_inv _ _ _) }
  exact (show g ∈ U by rw [t.generated (H := U) hx hy]; exact Subgroup.mem_top _)

theorem NoCoinvariants.differences {a : Rep t.D A} (h : NoCoinvariants a) (v) :
    ∃ x y, (a (t.rot 0) x - x) + a (t.rot 0) (a (t.rot 1) y - y) = v := by
  let X := a (t.rot 0)
  let Y := a (t.rot 1)
  let U := LinearMap.range (X - LinearMap.id) ⊔ LinearMap.range (X.comp (Y - LinearMap.id))
  let f := U.mkQ
  have hx (x) : f (X x) = f x := by
    rw [← sub_eq_zero, ← map_sub]
    exact (Submodule.Quotient.mk_eq_zero _).mpr (Submodule.mem_sup_left ⟨x, rfl⟩)
  have hy (x) : f (Y x) = f x := by
    rw [← sub_eq_zero, ← map_sub, ← hx]
    exact (Submodule.Quotient.mk_eq_zero _).mpr (Submodule.mem_sup_right ⟨x, rfl⟩)
  have h₀ : Twisted.contra a _ (t.rot 0) f = f := LinearMap.ext fun x ↦
    (hx (a (t.rot 0)⁻¹ x)).symm.trans (congrArg f (act_inv' a (t.rot 0) x))
  have h₁ : Twisted.contra a _ (t.rot 1) f = f := LinearMap.ext fun x ↦
    (hy (a (t.rot 1)⁻¹ x)).symm.trans (congrArg f (act_inv' a (t.rot 1) x))
  have he : f = 0 := h.contra _ f (fixed_of_generators _ h₀ h₁)
  have hv : v ∈ U := (Submodule.Quotient.mk_eq_zero _).mp (DFunLike.congr_fun he v)
  obtain ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, heq⟩ := Submodule.mem_sup.mp hv
  exact ⟨x, y, heq⟩

end TopologyByExample.TriangleGroups.Dual.Twisted
