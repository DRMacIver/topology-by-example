/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin006

/-!
# Sheets of a cover defined by a point stabilizer

A transitive permutation action of a covering group determines an
intermediate cover by the stabilizer of one letter. The inverse
permutation label at that letter distinguishes its sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FlatBundle

universe u

variable {E X B Γ : Type u} [TopologicalSpace E] [TopologicalSpace X] [TopologicalSpace B]
  [Group Γ] [MulAction Γ E] {p : E → X} {q : E → B} {K : Subgroup Γ}
  (hp : IsQuotientCoveringMap p Γ) (hq : IsQuotientCoveringMap q K)
  {ι : Type*} (ρ : Γ →* Equiv.Perm ι) (o : ι) (hK : ∀ g, g ∈ K ↔ ρ g o = o)

include hp hq hK

theorem sameSheet (v : E) (g h : Γ) :
    q (g • v) = q (h • v) ↔ (ρ g)⁻¹ o = (ρ h)⁻¹ o := by
  have := hp.isCancelSMul
  constructor
  · intro he
    obtain ⟨k, hk⟩ := hq.apply_eq_iff_mem_orbit.mp he
    have hg : k.val * h = g := IsCancelSMul.right_cancel _ _ v ((mul_smul _ _ _).trans hk)
    have hf : (ρ k.val)⁻¹ o = o := by
      rw [Equiv.Perm.inv_eq_iff_eq, (hK _).mp k.property]
    rw [← hg, map_mul, mul_inv_rev, Equiv.Perm.mul_apply, hf]
  intro he
  have hm : g * h⁻¹ ∈ K := by
    rw [hK, map_mul, map_inv, Equiv.Perm.mul_apply, ← he]
    exact Equiv.apply_symm_apply _ _
  exact hq.apply_eq_iff_mem_orbit.mpr ⟨⟨_, hm⟩, by
    change (g * h⁻¹) • h • v = g • v
    rw [mul_smul, inv_smul_smul]⟩

/-- The sheets obtained from a point stabilizer are indexed by the
letters of the transitive action. -/
theorem sheets {r : B → X} (hr : ∀ v, r (q v) = p v)
    (t : ι → Γ) (ht : ∀ i, (ρ (t i))⁻¹ o = i) :
    IsCoveringMap r ∧ ∀ x : X, Nonempty (ι ≃ (r ⁻¹' {x})) := by
  refine ⟨CWComplexes.covering_factor K hp hq hr, ?_⟩
  intro x
  obtain ⟨v, rfl⟩ := hp.surjective x
  let f (i : ι) : r ⁻¹' {p v} := ⟨q (t i • v), (hr _).trans (hp.map_smul _)⟩
  refine ⟨Equiv.ofBijective f ⟨?_, ?_⟩⟩
  · intro i j he
    have h := (sameSheet hp hq ρ o hK v (t i) (t j)).mp (congrArg Subtype.val he)
    rwa [ht, ht] at h
  rintro ⟨x, hx⟩
  obtain ⟨y, rfl⟩ := hq.surjective x
  obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp ((hr y).symm.trans hx)
  exact ⟨(ρ g)⁻¹ o, Subtype.ext ((sameSheet hp hq ρ o hK _ _ _).mpr (ht _))⟩

end TopologyByExample.FlatBundle
