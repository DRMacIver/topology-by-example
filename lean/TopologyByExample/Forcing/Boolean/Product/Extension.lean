/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Minimality
public import TopologyByExample.Forcing.Boolean.Product.Generic

/-!
# Interchanging mutually generic filters

The product extension is the least transitive model containing both
factor extensions. It is also the iterated extension in either order.
Use `commute` to change the order without mentioning the product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Product

open TransitiveModel


variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}

/-- The product extension lies in any common extension. -/
theorem extension_le {W : Set ZFSet.{u}} [TransitiveModel W]
    (hg : IsGeneric P G) (hh : IsGeneric Q H) (hx : IsGeneric (prodPoset P Q) (joint G H))
    (hl : (M.extend _ hg).carrier ⊆ W) (hr : (M.extend _ hh).carrier ⊆ W) :
    (M.extend _ hx).carrier ⊆ W := by
  refine genericExtension_subset_of_mem _ hx.subset
    ((subset_genericExtension P hg.one_mem).trans hl) ?_
  have he : genericSet (prodPoset P Q) (joint G H) =
      ZFSet.prod (genericSet P G) (genericSet Q H) := by
    ext x
    rw [mem_genericSet hx.subset, ZFSet.mem_prod]
    exact exists_congr fun p ↦ and_congr (mem_genericSet hg.subset).symm
      (exists_congr fun q ↦ and_congr_left' (mem_genericSet hh.subset).symm)
  rw [he]
  exact prod_mem (hl (genericSet_mem_genericExtension _ hg.toIsFilter))
    (hr (genericSet_mem_genericExtension _ hh.toIsFilter))

/-- The product extension is the iterated extension. -/
theorem joint_extension (hg : IsGeneric P G) (hh : IsGeneric (Q.after hg) H) :
    (M.extend _ (joint_generic hg hh)).carrier =
      ((M.extend _ hg).extend _ hh).carrier := by
  have hx := joint_generic hg hh
  have he := subset_genericExtension (Q.after hg) hh.one_mem
  refine Set.Subset.antisymm (extension_le hg hh.of_lift hx he ?_)
    (genericExtension_subset_of_mem (Q.after hg) hh.subset (left_sub hh.of_lift hx)
      (right_sub hg hx (genericSet_mem_genericExtension _ hh.of_lift.toIsFilter)))
  exact genericExtension_subset_of_mem Q hh.subset
    ((subset_genericExtension P hg.one_mem).trans he)
    (genericSet_mem_genericExtension _ hh.toIsFilter)

/-- Mutual genericity is symmetric. -/
theorem swap_generic (hg : IsGeneric P G) (hh : IsGeneric Q H)
    (hx : IsGeneric (prodPoset P Q) (joint G H)) : IsGeneric (prodPoset Q P) (joint H G) := by
  refine ⟨joint_filter hh.toIsFilter hg.toIsFilter, fun D hd hD ↦ ?_⟩
  have hp := P.P_mem
  have hq := Q.P_mem
  have hr : Definable1 M.carrier fun z ↦ ∃ p ∈ P.P, ∃ q ∈ Q.P,
      z = ZFSet.pair p q ∧ ZFSet.pair q p ∈ D := by zfdef
  obtain ⟨_, hz, ⟨p, _, q, _, rfl, he⟩, -⟩ :=
    hx.meets_definable_denseBelow hx.one_mem hr (by
      intro z hz _
      obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨w, hw, hl⟩ := hD _ (ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩)
      obtain ⟨t, ht, s, hs, rfl⟩ := ZFSet.mem_prod.mp hl.mem_left
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, prodPoset_le_iff.mpr
        (prodPoset_le_iff.mp hl).symm, s, hs, t, ht, rfl, hw⟩)
  exact ⟨_, mem_joint.mpr (mem_joint.mp hz).symm, he⟩

/-- Swapping factors leaves the extension unchanged. -/
theorem swap_extension (hg : IsGeneric P G) (hh : IsGeneric Q H)
    (hx : IsGeneric (prodPoset P Q) (joint G H)) :
    (M.extend _ (swap_generic hg hh hx)).carrier = (M.extend _ hx).carrier := by
  have hy := swap_generic hg hh hx
  exact Set.Subset.antisymm (extension_le hh hg hy (right_sub hg hx) (left_sub hh hx))
    (extension_le hg hh hx (right_sub hh hy) (left_sub hg hy))

/-- Swap the projections of an arbitrary product generic. -/
theorem swap {K : Set ZFSet.{u}} (hk : IsGeneric (prodPoset P Q) K) :
    ∃ hs : IsGeneric (prodPoset Q P)
      (joint ((prodInr P Q).preimage K) ((prodInl P Q).preimage K)),
      (M.extend _ hs).carrier = (M.extend _ hk).carrier := by
  obtain ⟨hg, hh, _⟩ := prod_generic_split hk
  have he := split hk
  have hx := he ▸ hk
  refine ⟨swap_generic hg hh hx, (swap_extension hg hh hx).trans ?_⟩
  exact congrArg (genericExtension M.carrier (prodPoset P Q).P) he.symm

/-- Commute two successive generics for fixed orders, retaining the same filters. -/
theorem commute (hg : IsGeneric P G) (hh : IsGeneric (Q.after hg) H) :
    ∃ hh' : IsGeneric Q H, ∃ hg' : IsGeneric (P.after hh') G,
      ((M.extend _ hg).extend _ hh).carrier = ((M.extend _ hh').extend _ hg').carrier := by
  have hx := joint_generic hg hh
  have hy := swap_generic hg hh.of_lift hx
  refine ⟨hh.of_lift, second_generic hh.of_lift hg hy, ?_⟩
  rw [← joint_extension, ← joint_extension]
  exact (swap_extension hg hh.of_lift hx).symm

end TopologyByExample.Forcing.Product
