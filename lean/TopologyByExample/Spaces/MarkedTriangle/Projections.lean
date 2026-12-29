/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.NoCommuting
public import TopologyByExample.Spaces.MarkedTriangle.Group
public import TopologyByExample.Theorems.TriangleGroups.Classification
public import TopologyByExample.Theorems.TriangleGroups.Infinite

/-!
# The projections of an automorphism

A surjection to either factor kills one of the two commuting
projection kernels. The first factor cannot be an image of the
second, by the disjoint rotation orders. The other projection
must then factor through the second coordinate by injectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Function Subgroup

namespace TopologyByExample.TriangleGroups.Marked

open Signature

theorem split {A : Type} [Group A] (F : Gamma →* A) (hs : Surjective F) (ha : Separated A) :
    (∃ p : H →* A, ∀ x, F x = p (fst x)) ∨
      (∃ q : second.D →* A, ∀ x, F x = q (snd x)) := by
  have h : fst.ker ≤ F.ker ∨ snd.ker ≤ F.ker := by
    by_contra! hn
    obtain ⟨x, hx, hx'⟩ := Set.not_subset.mp hn.1
    obtain ⟨y, hy, hy'⟩ := Set.not_subset.mp hn.2
    have ht (z) : Commute (z * F x * z⁻¹) (F y) := by
      obtain ⟨w, rfl⟩ := hs z
      rw [← map_mul, ← map_inv, ← map_mul]
      have hw : w * x * w⁻¹ ∈ fst.ker := by
        rw [MonoidHom.mem_ker, map_mul, map_inv, map_mul, MonoidHom.mem_ker.mp hx, mul_one,
          mul_inv_cancel]
      exact (fibre.ker_commute hw hy).map F
    exact (ha _ _ ht).elim (fun h ↦ hx' h) (fun h ↦ hy' h)
  rcases h with hl | hr
  · exact .inl ⟨fst.liftOfSurjective fst_onto ⟨F, hl⟩, fun x ↦ by simp⟩
  · exact .inr ⟨snd.liftOfSurjective snd_onto ⟨F, hr⟩, fun x ↦ by simp⟩

theorem first_nontrivial : firstTurn ≠ 1 := by
  intro h
  have e := firstTurn_labels
  rw [h, map_one] at e
  have k := Letters.order_a
  rw [← e, orderOf_one] at k
  exact (by decide : 1 ≠ (2 : ℕ)) k

theorem fst_factor (F : Gamma ≃* Gamma) : ∃ p : H →* H, ∀ x, fst (F x) = p (fst x) := by
  rcases split (fst.comp F.toMonoidHom) (fst_onto.comp F.surjective) first_separated with
    h | ⟨q, hq⟩
  · exact h
  have h := first.rigid.trivial (fun i j ↦ (Signature.disjoint j i).symm) (H.subtype.comp q)
  obtain ⟨z, hz⟩ := (fst_onto.comp F.surjective) firstTurn
  apply (first_nontrivial _).elim
  rw [← hz]
  change fst (F z) = _
  rw [show fst (F z) = _ from hq z]
  exact Subtype.ext (DFunLike.congr_fun h _)

theorem snd_factor (F : Gamma ≃* Gamma) :
    ∃ q : second.D →* second.D, ∀ x, snd (F x) = q (snd x) := by
  rcases split (snd.comp F.toMonoidHom) (snd_onto.comp F.surjective) second_separated with
    ⟨q, hq⟩ | h
  · obtain ⟨p, hp⟩ := fst_factor F
    have : Subsingleton J := by
      refine ⟨fun a b ↦ ?_⟩
      have he : fst (product (1, a)) = fst (product (1, b)) := rfl
      have eq : F (product (1, a)) = F (product (1, b)) := fibre.ext
        ((hp _).trans ((congrArg p he).trans (hp _).symm))
        ((hq _).trans ((congrArg q he).trans (hq _).symm))
      exact congrArg Prod.snd (product_injective (F.injective eq))
    have := second.infinite
    exact (this.not_finite ((finite_iff_finite_and_finiteIndex second.D).mpr
      ⟨(finite_iff_finite_and_finiteIndex J).mpr ⟨inferInstance, inferInstance⟩,
        inferInstance⟩)).elim
  · exact h

end TopologyByExample.TriangleGroups.Marked
