/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Name
public import TopologyByExample.Forcing.Poset.Product

/-!
# Products of filters and names

The two projection embeddings recover the factors of a product generic.
Transport of a name from either factor commutes with evaluation. In
particular both factor extensions are contained in the product extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Product

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {G H : Set ZFSet.{u}}
variable {p q : ZFSet.{u}}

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

/-- A generic for a product is precisely the product of its projections. -/
theorem split {P Q : ForcingPoset V} {K : Set ZFSet.{u}}
    (hk : IsGeneric (prodPoset P Q) K) :
    K = joint ((prodInl P Q).preimage K) ((prodInr P Q).preimage K) := by
  have he := (prod_generic_split hk).2.2
  ext x
  constructor
  · intro hx
    obtain ⟨p, _, q, _, rfl⟩ := ZFSet.mem_prod.mp (hk.subset hx)
    exact mem_joint.mpr ((he p q).mp hx)
  · rintro ⟨p, hp, q, hq, rfl⟩
    exact (he p q).mpr ⟨hp, hq⟩

/-- A generic filter of a product is a product of generic filters. -/
theorem exists_eq_joint {P Q : ForcingPoset V} (h : IsGeneric (prodPoset P Q) G) :
    ∃ K H, IsGeneric P K ∧ IsGeneric Q H ∧ G = joint K H := by
  obtain ⟨hK, hH, he⟩ := prod_generic_split h
  refine ⟨_, _, hK, hH, Set.ext fun z ↦ ⟨fun hz ↦ ?_, ?_⟩⟩
  · obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp (h.subset hz)
    exact mem_joint.mpr ((he _ _).mp hz)
  rintro ⟨p, hp, q, hq, rfl⟩
  exact (he _ _).mpr ⟨hp, hq⟩

variable {P Q : ForcingPoset V}
  (hg : IsGeneric P G) (hh : IsGeneric Q H)
  (hx : IsGeneric (prodPoset P Q) (joint G H))

include hg hh hx

omit hg in
theorem preimage_left : (prodInl P Q).preimage (joint G H) = G := by
  have h := (prod_generic_split hx).2.2
  ext p
  exact ⟨fun hp ↦ (mem_joint.mp ((h _ _).mpr
    ⟨hp, (prod_generic_split hx).2.1.one_mem⟩)).1, fun hp ↦
    ((h _ _).mp (mem_joint.mpr ⟨hp, hh.one_mem⟩)).1⟩

omit hh in
theorem preimage_right : (prodInr P Q).preimage (joint G H) = H := by
  have h := (prod_generic_split hx).2.2
  ext q
  exact ⟨fun hq ↦ (mem_joint.mp ((h _ _).mpr
    ⟨(prod_generic_split hx).1.one_mem, hq⟩)).2, fun hq ↦
    ((h _ _).mp (mem_joint.mpr ⟨hg.one_mem, hq⟩)).2⟩

theorem eval_left (a : P.Name) : (a.map (prodInl P Q)).eval hx = a.eval hg := by
  rw [ForcingPoset.Name.eval_map]
  exact congrArg (fun K ↦ val K a.code) (preimage_left hh hx)

theorem eval_right (a : Q.Name) : (a.map (prodInr P Q)).eval hx = a.eval hh := by
  rw [ForcingPoset.Name.eval_map]
  exact congrArg (fun K ↦ val K a.code) (preimage_right hg hx)

omit hg in
/-- The extension by the left factor lies in the product extension. -/
theorem left_sub :
    genericExtension V P.P G ⊆ genericExtension V (prodPoset P Q).P (joint G H) := by
  simpa only [preimage_left hh hx] using (prodInl P Q).genericExtension_subset (joint G H)

omit hh in
/-- The extension by the right factor lies in the product extension. -/
theorem right_sub :
    genericExtension V Q.P H ⊆ genericExtension V (prodPoset P Q).P (joint G H) := by
  simpa only [preimage_right hg hx] using (prodInr P Q).genericExtension_subset (joint G H)

end TopologyByExample.Forcing.Product
