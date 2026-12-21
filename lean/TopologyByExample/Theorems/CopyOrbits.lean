/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CopyResolution

/-!
# Twisted equivariance on a free basis

Choose a representative of each orbit under a subgroup and assign it
the prescribed value. Freeness determines the extension on all translates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Copies

open CWComplexes.CyclicChains

universe u

/-- Extend the values of `v` on orbit representatives to a linear map
equivariant with respect to the given homomorphism. -/
theorem extend_orbits {G S T : Type u} [Group G] [MulAction G S] [MulAction G T]
    [IsCancelSMul G S] (H : Subgroup G) (t : H →* G) (v : S → T →₀ ℤ) :
    ∃ F : (S →₀ ℤ) →ₗ[ℤ] (T →₀ ℤ),
      (∀ (h : H) z, F (translate (h : G) z) = translate (t h) (F z)) ∧
      ∀ a n, ∃ (g : H) (b : S), (g : G) • b = a ∧
        F (Finsupp.single a n) = n • translate (t g) (v b) := by
  classical
  let q : S → MulAction.orbitRel.Quotient H S := Quotient.mk _
  let s (a : S) := (q a).out
  have hs (a : S) : ∃ g : H, g • s a = a := Quotient.eq.mp (Quotient.out_eq (q a)).symm
  choose c hc using hs
  have hs' (h : H) (a : S) : s (h • a) = s a :=
    congrArg Quotient.out (show q (h • a) = q a from Quotient.eq.mpr ⟨h, rfl⟩)
  have hc' (h : H) (a : S) : c (h • a) = h * c a := by
    apply Subtype.ext
    apply IsCancelSMul.right_cancel _ _ (s a)
    change c (h • a) • s a = (h * c a) • s a
    rw [mul_smul, hc, ← hs' h a, hc]
  let F := Finsupp.lsum ℤ fun a : S ↦
    LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ)) (translate (t (c a)) (v (s a)))
  refine ⟨F, fun h z ↦ ?_, fun a n ↦ ⟨c a, s a, hc a, ?_⟩⟩
  · induction z using Finsupp.induction_linear with
    | zero => simp only [map_zero]
    | add _ _ ha hb => rw [map_add, map_add, map_add, map_add, ha, hb]
    | single a n =>
      rw [show translate (h : G) (Finsupp.single a n) = Finsupp.single (h • a) n by
        simp only [translate, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]; rfl]
      simp only [F, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply, hs',
        hc', map_mul, translate_mul, map_smul]
  · simp only [F, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply]

end TopologyByExample.Copies
