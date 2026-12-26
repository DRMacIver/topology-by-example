/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Iso

/-!
# Isomorphisms of submodels fix the sets of countable sets in both submodels

Let `h : K₁ ≅ K₂` be an isomorphism of countable elementary submodels. In the usual statement of the
isomorphism condition for a poset, `h` is the identity on `K₁ ∩ K₂`. We do not assume this. However,
`h` fixes all hereditarily countable elements of `K₁`. So if `A` and `h A` are sets of hereditarily
countable sets and both belong to `K₁`, then `h A = A`, because the two sets have the same elements
in `K₁`.

Consequently a poset whose coordinates are such sets, for example ideals of countable subsets of
`ω₁`, may be treated as if the clause on `K₁ ∩ K₂` were assumed: a coordinate in `K₁` is either
fixed or mapped to a coordinate outside `K₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration.IsoPair

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K₁ K₂ h A B x : ZFSet.{u}}

/-- Two sets in a submodel are equal if they have the same elements in it. -/
private theorem eq_of_same (hN : Model V θ K₁) (hA : A ∈ K₁) (hB : B ∈ K₁)
    (h : ∀ x ∈ K₁, x ∈ A ↔ x ∈ B) : A = B := by
  have key {A B : ZFSet.{u}} (hA : A ∈ K₁) (hB : B ∈ K₁) (h : ∀ x ∈ K₁, x ∈ A → x ∈ B) :
      A ⊆ B := fun x hx ↦ by
    by_contra hn
    obtain ⟨y, hy, hyA, hyB⟩ := hN.witness hA (P := fun x ↦ x ∉ B)
      (PureDelta0.mem 0 1).not [B] (by simpa using hB) (fun _ _ ↦ Iff.rfl) ⟨x, hx, hn⟩
    exact hyB (h y hy hyA)
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ key hA hB (fun y hy ↦ (h y hy).mp) hx,
    fun hx ↦ key hB hA (fun y hy ↦ (h y hy).mpr) hx⟩

variable (H : IsoPair V θ K₁ K₂ h)
include H

/-- A hereditarily countable set of `K₁` belongs to the image of `A` if and only if it belongs to
`A`. -/
theorem mem_apply_iff (hA : A ∈ K₁) (hx : x ∈ K₁) (hc : x ∈ heredCardLtIn V (aleph1In V)) :
    x ∈ apply h A ↔ x ∈ A := by
  rw [H.mem_iff hx hA, H.fix hx hc]

/-- **Fixed sets.** If the first submodel contains a set of hereditarily countable sets and its
image, which is also such a set, then the image is the set itself. -/
theorem apply_eq_self (hA : A ∈ K₁) (hAc : A ⊆ heredCardLtIn V (aleph1In V)) (hB : apply h A ∈ K₁)
    (hBc : apply h A ⊆ heredCardLtIn V (aleph1In V)) : apply h A = A :=
  eq_of_same H.model₁ hB hA fun _ hx ↦
    ⟨fun h ↦ (H.mem_apply_iff hA hx (hBc h)).mp h, fun h ↦ (H.mem_apply_iff hA hx (hAc h)).mpr h⟩

/-- A set of hereditarily countable sets which belongs to the second submodel and to the first one
is fixed, if its preimage consists of hereditarily countable sets. -/
theorem eq_of_apply_mem (hA : A ∈ K₁) (hAc : A ⊆ heredCardLtIn V (aleph1In V)) (hB : B ∈ K₁)
    (hBc : B ⊆ heredCardLtIn V (aleph1In V)) (he : apply h A = B) : A = B := by
  subst he
  exact (H.apply_eq_self hA hAc hB hBc).symm

/-- The two submodels contain the same hereditarily countable elements of `A` and of its image. -/
theorem mem_inter_iff (hA : A ∈ K₁) (hAc : A ⊆ heredCardLtIn V (aleph1In V))
    (hBc : apply h A ⊆ heredCardLtIn V (aleph1In V)) :
    x ∈ K₁ ∧ x ∈ A ↔ x ∈ K₂ ∧ x ∈ apply h A := by
  constructor
  · rintro ⟨hx, hxA⟩
    exact ⟨H.mem_right hx (hAc hxA), (H.mem_apply_iff hA hx (hAc hxA)).mpr hxA⟩
  · rintro ⟨hx, hxA⟩
    have hx' := H.mem_left hx (hBc hxA)
    exact ⟨hx', (H.mem_apply_iff hA hx' (hBc hxA)).mp hxA⟩

end TopologyByExample.Forcing.ProperIteration.IsoPair
