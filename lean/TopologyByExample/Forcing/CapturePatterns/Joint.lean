/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CapturePatterns.NoNew
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.CoherentTree.Iteration

/-!
# Products of generic filters

A product of filters is generic exactly when the first filter is generic
and the second is generic over the first extension. Both descriptions
give the same extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {M : CTM.{u}} {G H : Set ZFSet.{u}}
variable {p q s t : ZFSet.{u}}

/-- The product of two filters. -/
def joint (G H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {z | ∃ p ∈ G, ∃ q ∈ H, z = ZFSet.pair p q}

/-- Membership in the product of filters. -/
theorem mem_joint : ZFSet.pair p q ∈ joint G H ↔ p ∈ G ∧ q ∈ H := by
  constructor
  · rintro ⟨p', hp, q', hq, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, hq⟩
  · exact fun h ↦ ⟨p, h.1, q, h.2, rfl⟩

/-- Products of filters are filters. -/
theorem joint_filter {P Q : ForcingPoset V} (hG : IsFilter P G) (hH : IsFilter Q H) :
    IsFilter (prodPoset P Q) (joint G H) where
  subset := by
    rintro _ ⟨p, hp, q, hq, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨hG.subset hp, hH.subset hq⟩
  one_mem := mem_joint.mpr ⟨hG.one_mem, hH.one_mem⟩
  upward := by
    rintro _ y ⟨p, hp, q, hq, rfl⟩ hy hl
    obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨hl, hl'⟩ := prodPoset_le_iff.mp hl
    exact mem_joint.mpr ⟨hG.upward hp hs hl, hH.upward hq ht hl'⟩
  directed := by
    rintro _ _ ⟨p, hp, q, hq, rfl⟩ ⟨s, hs, t, ht, rfl⟩
    obtain ⟨r, hr, hrp, hrs⟩ := hG.directed hp hs
    obtain ⟨u, hu, huq, hut⟩ := hH.directed hq ht
    exact ⟨_, mem_joint.mpr ⟨hr, hu⟩, prodPoset_le_iff.mpr ⟨hrp, huq⟩,
      prodPoset_le_iff.mpr ⟨hrs, hut⟩⟩

variable {P Q : ForcingPoset M.carrier}

/-- Genericity over an intermediate extension implies genericity over the ground. -/
theorem generic_ground {W : Set ZFSet.{u}} [TransitiveModel W]
    {P : ForcingPoset V} {h : V ⊆ W} (hG : IsGeneric (P.lift h) G) : IsGeneric P G :=
  ⟨⟨hG.subset, hG.one_mem, hG.upward, hG.directed⟩, fun D hD hd ↦ hG.meets_dense D (h hD) hd⟩

/-- Successive generics for two fixed posets give a generic for the product. -/
theorem joint_generic (hG : IsGeneric P G)
    (hH : IsGeneric (Q.lift (subset_genericExtension P hG.one_mem) :
      ForcingPoset (M.extend _ hG).carrier) H) :
    IsGeneric (prodPoset P Q) (joint G H) := by
  let W := (M.extend P hG).carrier
  have hV : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hGG := generic_ground hH
  refine ⟨joint_filter hG.toIsFilter hGG.toIsFilter, ?_⟩
  intro D hD hd
  let A := ZFSet.sep (fun q ↦ ∃ p ∈ genericSet P G, ZFSet.pair p q ∈ D) Q.P
  have hg : genericSet P G ∈ W := genericSet_mem_genericExtension P hG.toIsFilter
  have hDW := hV hD
  have hA : A ∈ W := sep_mem_of_definable (by zfdef) (hV Q.P_mem)
  have ha : Q.IsDense A := by
    intro q hq
    have hqM := trans Q.P_mem hq
    have hQ := Q.P_mem
    have hd' : Definable1 M.carrier (fun p ↦ ∃ t ∈ Q.P, Q.Le t q ∧ ZFSet.pair p t ∈ D) := by
      zfdef [le_def Q]
    obtain ⟨s, hs, ⟨t, ht, hle, hst⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd' (by
      intro p hp _
      obtain ⟨r, hr, hl⟩ := hd _ (ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩)
      obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp hl.mem_left
      obtain ⟨h₁, h₂⟩ := prodPoset_le_iff.mp hl
      exact ⟨s, hs, h₁, t, ht, h₂, hr⟩)
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, s, (mem_genericSet hG.subset).mpr hs, hst⟩, hle⟩
  obtain ⟨q, hq, hq'⟩ := hH.meets_dense _ hA ha
  obtain ⟨-, p, hp, hd⟩ := ZFSet.mem_sep.mp hq'
  exact ⟨_, mem_joint.mpr ⟨(mem_genericSet hG.subset).mp hp, hq⟩, hd⟩

/-- The second coordinate of a jointly generic pair is generic over the
extension by the first coordinate. -/
theorem second_generic (hG : IsGeneric P G) (hH : IsGeneric Q H)
    (h : IsGeneric (prodPoset P Q) (joint G H)) :
    IsGeneric (Q.lift (subset_genericExtension P hG.one_mem) :
      ForcingPoset (M.extend _ hG).carrier) H := by
  have he : G = {p | ∃ q ∈ Q.P, ZFSet.pair p q ∈ joint G H} :=
    Set.ext fun _ ↦ ⟨fun hp ↦ ⟨Q.one, Q.one_mem_P, mem_joint.mpr ⟨hp, hH.one_mem⟩⟩,
      fun ⟨_, _, hp⟩ ↦ (mem_joint.mp hp).1⟩
  have he' : H = {q | ∃ p ∈ P.P, ZFSet.pair p q ∈ joint G H} :=
    Set.ext fun _ ↦ ⟨fun hq ↦ ⟨P.one, P.one_mem_P, mem_joint.mpr ⟨hG.one_mem, hq⟩⟩,
      fun ⟨_, _, hq⟩ ↦ (mem_joint.mp hq).2⟩
  rw [he']
  exact CoherentTree.b3ProdPoset_snd_generic h hG he

/-- The product extension is the iterated extension by the two old orders. -/
theorem joint_extension (hG : IsGeneric P G)
    (hH : IsGeneric (Q.lift (subset_genericExtension P hG.one_mem) :
      ForcingPoset (M.extend _ hG).carrier) H) :
    (M.extend (prodPoset P Q) (joint_generic hG hH)).carrier =
      ((M.extend P hG).extend _ hH).carrier := by
  let N := M.extend P hG
  let Q' : ForcingPoset N.carrier := Q.lift (subset_genericExtension P hG.one_mem)
  have h := joint_generic hG hH
  have hH₀ := generic_ground hH
  let W := M.extend (prodPoset P Q) h
  have hMW : M.carrier ⊆ W.carrier := subset_genericExtension _ h.one_mem
  have hNS : N.carrier ⊆ (N.extend Q' hH).carrier := subset_genericExtension Q' hH.one_mem
  have he : genericSet (prodPoset P Q) (joint G H) =
      ZFSet.prod (genericSet P G) (genericSet Q H) := by
    ext x
    rw [mem_genericSet h.subset, ZFSet.mem_prod]
    exact exists_congr fun p ↦ and_congr (mem_genericSet hG.subset).symm
      (exists_congr fun q ↦ and_congr_left' (mem_genericSet hH₀.subset).symm)
  have hg : genericSet (prodPoset P Q) (joint G H) ∈ W.carrier :=
    genericSet_mem_genericExtension _ h.toIsFilter
  have hg' : genericSet P G ∈ N.carrier := genericSet_mem_genericExtension _ hG.toIsFilter
  have hh' : genericSet Q H ∈ (N.extend Q' hH).carrier :=
    genericSet_mem_genericExtension _ hH.toIsFilter
  refine Set.Subset.antisymm (genericExtension_subset_of_mem _ h.subset
    (Set.Subset.trans (subset_genericExtension P hG.one_mem) hNS) ?_) ?_
  · rw [he]
    exact prod_mem (hNS hg') hh'
  rw [he] at hg
  have hd : dom (ZFSet.prod (genericSet P G) (genericSet Q H)) = genericSet P G :=
    ZFSet.ext fun p ↦ ⟨fun hp ↦ (ZFSet.pair_mem_prod.mp (mem_dom.mp hp).choose_spec).1,
      fun hp ↦ mem_dom.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, (mem_genericSet hH₀.subset).mpr
        hH₀.one_mem⟩⟩⟩
  have hr : ran (ZFSet.prod (genericSet P G) (genericSet Q H)) = genericSet Q H :=
    ZFSet.ext fun q ↦ ⟨fun hq ↦ (ZFSet.pair_mem_prod.mp (mem_ran.mp hq).choose_spec).2,
      fun hq ↦ mem_ran.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨(mem_genericSet hG.subset).mpr
        hG.one_mem, hq⟩⟩⟩
  have hNW : N.carrier ⊆ W.carrier :=
    genericExtension_subset_of_mem P hG.subset hMW (hd ▸ dom_mem hg)
  exact genericExtension_subset_of_mem Q' hH.subset hNW (hr ▸ ran_mem hg)

end TopologyByExample.Forcing.CapturePatterns
