/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Projections
public import TopologyByExample.Spaces.MarkedTriangle.Symmetry
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Normalising an automorphism of the marked fibre product

The induced second endomorphism preserves the label kernel. The
rigidity theorem and the test for inversion make it inner.
Conjugating in the fibre product leaves just a label-preserving
automorphism on the first coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open Signature

theorem fst_automorphism (F : Gamma ≃* Gamma) :
    ∃ p : H ≃* H, ∀ x, fst (F x) = p (fst x) := by
  obtain ⟨p, hp⟩ := fst_factor F
  obtain ⟨q, hq⟩ := fst_factor F.symm
  refine ⟨{ toFun := p
            invFun := q
            left_inv := ?_
            right_inv := ?_
            map_mul' := map_mul p }, hp⟩
  · intro x
    obtain ⟨z, rfl⟩ := fst_onto x
    rw [← hp, ← hq, F.symm_apply_apply]
  · intro x
    obtain ⟨z, rfl⟩ := fst_onto x
    rw [← hq, ← hp, F.apply_symm_apply]

theorem snd_inner (F : Gamma ≃* Gamma) :
    ∃ u : second.D, ∀ x, snd (F x) = u * snd x * u⁻¹ := by
  obtain ⟨p, hp⟩ := fst_factor F
  obtain ⟨q, hq⟩ := snd_factor F
  have hk (x) (hx : secondLabels x = 1) : secondLabels (q x) = 1 := by
    let z : Gamma := ⟨(1, x), (map_one _).trans hx.symm⟩
    change secondLabels (q (snd z)) = 1
    rw [← hq, ← fibre.agree, hp, show fst z = 1 from rfl, map_one, map_one]
  rcases Letters.second_realizes.inner second.rigid Letters.second_aligned hk with h | ⟨u, hu⟩
  · obtain ⟨z, hz⟩ := (snd_onto.comp F.surjective) (second.rot 0)
    have he : second.rot 0 = 1 := hz.symm.trans ((hq _).trans (DFunLike.congr_fun h _))
    have hn : orderOf (second.rot 0) = 3 := Letters.second_realizes.exact_order 0
    rw [he, orderOf_one] at hn
    exact (by decide : 1 ≠ (3 : ℕ)) hn |>.elim
  exact ⟨u, fun x ↦ (hq x).trans (hu _)⟩

theorem normalize (F : Gamma ≃* Gamma) :
    ∃ z : Gamma, ∃ A : Symmetry, ∀ x : K × J,
      z * F (product x) * z⁻¹ = product (A.onKernel x.1, x.2) := by
  obtain ⟨u, hu⟩ := snd_inner F
  obtain ⟨z, hz⟩ := snd_onto u⁻¹
  let Q := F.trans (MulAut.conj z)
  have b (x) : snd (Q x) = snd x := by
    change snd (z * F x * z⁻¹) = _
    rw [map_mul, map_mul, map_inv, hu, hz, inv_inv, mul_assoc, inv_mul_cancel_right,
      inv_mul_cancel_left]
  obtain ⟨p, hp⟩ := fst_automorphism Q
  have a (x) : markedLabels (p x) = markedLabels x := by
    obtain ⟨v, rfl⟩ := fst_onto x
    rw [← hp, fibre.agree, fibre.agree, b]
  refine ⟨z, ⟨p, a⟩, fun x ↦ fibre.ext ?_ ?_⟩
  · exact hp (product x)
  · exact b (product x)

assert_standard_axioms normalize

end TopologyByExample.TriangleGroups.Marked
