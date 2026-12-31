/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Blocks

/-!
# Positive multiplicity gives an injection on third homology

Add one fixed complex dimension and choose a Euclidean model. The map
on this stabilized space contributes a positive multiple of a standard
block. Injectivity follows because third homology of the special unitary
group is infinite cyclic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

open CWGMV Module

theorem cancel_nsmul {n : ℕ} (hn : 0 < n) {x y : H SU 3} (he : n • x = n • y) :
    x = y := by
  let e := topEquiv sphere (by decide)
  have h := congrArg e he
  rw [map_nsmul, map_nsmul, nsmul_eq_mul, nsmul_eq_mul] at h
  exact e.injective (mul_left_cancel₀ (Nat.cast_ne_zero.mpr hn.ne') h)

theorem Shape.injective {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]
    [FiniteDimensional ℂ V] [Nontrivial V] (b : C(SU, General V)) {n : ℕ}
    (h : Shape (fun g x ↦ (b g).val x) n) (hn : 0 < n) :
    Function.Injective (push b 3) := by
  let E := EuclideanSpace ℂ (Fin (finrank ℂ V + 1))
  let e : (V × ℂ) ≃ₗ[ℂ] E := LinearEquiv.ofFinrankEq _ _ (by simp [E, Module.finrank_prod])
  let u := Split.ofEquiv e
  obtain ⟨f, _, hf, hpush⟩ := h.contribution u.leftPart u.rightPart u.separate_parts
  have he : f = u.leftPart.extension.comp b := by
    exact ContinuousMap.ext fun g ↦ General.ext (hf g)
  have hd : finrank ℂ E = (finrank ℂ V - 1) + 2 := by
    have hp : 0 < finrank ℂ V := Module.finrank_pos
    rw [← e.finrank_eq, Module.finrank_prod, Module.finrank_self]
    omega
  obtain ⟨t, ht⟩ := Split.exists_standard _ E hd
  intro x y hxy
  have hm : push f 3 x = push f 3 y := by
    rw [he, ← push_comp, ← push_comp, hxy]
  rw [hpush t, hpush t] at hm
  apply cancel_nsmul hn
  apply ht
  rwa [map_nsmul, map_nsmul]

end TopologyByExample.SpecialTwo
