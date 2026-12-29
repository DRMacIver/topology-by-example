/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AsphericalMaps.Lift

/-!
# The twist of a lifted homeomorphism

Each composite of lifts of a homeomorphism and its inverse covers
the identity. It is therefore a deck translation, so each composite
of the corresponding group maps is conjugation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Function

namespace TopologyByExample.CWComplexes

variable {E X G : Type*} [TopologicalSpace E] [TopologicalSpace X]
  [Group G] [MulAction G E] {p : E → X} (hp : IsQuotientCoveringMap p G)
  [SimplyConnectedSpace E] [LocallyPathConnectedSpace E]

include hp

omit [LocallyPathConnectedSpace E] in
theorem deck_twist_bijective (A : C(E, E)) (a : G →* G) (h : ∀ x, p (A x) = p x)
    (he : ∀ (g : G) x, A (g • x) = a g • A x) : Bijective a := by
  have := hp.toContinuousConstSMul
  have := hp.isCancelSMul
  obtain ⟨x⟩ := (inferInstance : Nonempty E)
  obtain ⟨u, hu⟩ := hp.apply_eq_iff_mem_orbit.mp (h x)
  have hm (z) : A z = u • z := by
    refine congrFun (hp.isCoveringMap.eq_of_comp_eq A.continuous
      (continuous_const_smul u) ?_ x hu.symm) z
    funext y
    exact (h y).trans (hp.map_smul u).symm
  have ha : (a : G → G) = MulAut.conj u := by
    funext g
    change a g = u * g * u⁻¹
    rw [eq_mul_inv_iff_mul_eq]
    apply IsCancelSMul.right_cancel _ _ x
    rw [mul_smul, ← hm, ← he, hm, mul_smul]
  rw [ha]
  exact (MulAut.conj u).bijective

/-- A homeomorphism has a lift equivariant up to a group automorphism. -/
theorem lift_with_automorphism (f : X ≃ₜ X) :
    ∃ (A : C(E, E)) (a : G ≃* G), (∀ x, p (A x) = f (p x)) ∧
      ∀ (g : G) x, A (g • x) = a g • A x := by
  obtain ⟨A, a, ha, he⟩ := lift_with_endomorphism hp f.toContinuousMap
  obtain ⟨B, b, hb, hk⟩ := lift_with_endomorphism hp f.symm.toContinuousMap
  have left := deck_twist_bijective hp (B.comp A) (b.comp a)
    (fun x ↦ by rw [ContinuousMap.comp_apply, hb, ha]; exact f.symm_apply_apply _)
    (fun g x ↦ by rw [ContinuousMap.comp_apply, he, hk]; rfl)
  have right := deck_twist_bijective hp (A.comp B) (a.comp b)
    (fun x ↦ by rw [ContinuousMap.comp_apply, ha, hb]; exact f.apply_symm_apply _)
    (fun g x ↦ by rw [ContinuousMap.comp_apply, hk, he]; rfl)
  have bij : Bijective a := ⟨fun _ _ h ↦ left.injective (congrArg b h), fun y ↦ by
    obtain ⟨x, hx⟩ := right.surjective y
    exact ⟨b x, hx⟩⟩
  exact ⟨A, MulEquiv.ofBijective a bij, ha, he⟩

end TopologyByExample.CWComplexes
