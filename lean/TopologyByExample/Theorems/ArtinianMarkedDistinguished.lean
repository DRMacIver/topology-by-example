/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedSparseDouble
import TopologyByExample.Theorems.ArtinianMarkedMoreClosed

/-!
# A distinguished closed point in a finite quotient and its products

A trivial point stabilizer permits at most one nonsingleton fibre.
When the D-space condition fails over a finite quotient, this fibre
lies above a closed point. Collectionwise Hausdorffness requires any
pair of distinct closed points with a common generisation to include
that point. This condition persists under taking products with a
space with a unique closed point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed point d with at least one other closed point, such that
outside d no two distinct closed points share a generisation. -/
@[expose] def Distinguished (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ d : X, IsClosed ({d} : Set X) ∧ (∃ x : X, IsClosed ({x} : Set X) ∧ x ≠ d) ∧
    ∀ x y z : X, x ⤳ y → x ⤳ z → IsClosed ({y} : Set X) → y ≠ d →
      IsClosed ({z} : Set X) → z ≠ d → y = z

/-- Recover a distinguished closed point of a finite quotient from
collectionwise Hausdorffness, failure of the D-space condition and
a trivial point stabilizer in the total space. -/
theorem distinguished_of_quotient [Finite X] [T0Space X] [HasClosedPoint Y]
    [CollectionwiseHausdorffSpace Y] (e : SeparationQuotient Y ≃ₜ X)
    (hd : ¬VanDouwenDSpace Y)
    (hs : ¬∀ y : Y, ∃ f : Y ≃ₜ Y, f y = y ∧ f ≠ Homeomorph.refl Y) :
    Distinguished X := by
  let p := e ∘ SeparationQuotient.mk
  let m (x : X) := #{y // p y = x}
  have h : IndiscreteFibres m p :=
    ⟨e.isInducing.comp SeparationQuotient.isInducing_mk,
      e.surjective.comp SeparationQuotient.surjective_mk, fun _ ↦ rfl⟩
  have ha : ∃ d : X, IsClosed ({d} : Set X) ∧ m d ≠ 1 := by
    by_contra! hc
    exact hd (dSpace h hc)
  obtain ⟨d, hc, hm⟩ := ha
  obtain ⟨x, hx, he⟩ := h.endpoints.2.mp inferInstance
  refine ⟨d, hc, ⟨x, hx, fun hxd ↦ hm (hxd ▸ he)⟩, ?_⟩
  have h₁ (z) (hz : z ≠ d) : m z = 1 := by_contra fun hn ↦
    hs (two_nontrivial h hm hn hz)
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  exact fun a b c hb hc h₂ h₃ h₄ h₅ ↦ h.collectionwiseHausdorff_iff.mp inferInstance
    a b c hb hc h₂ (h₁ b h₃) h₄ (h₁ c h₅)

/-- A generic point and collectionwise Hausdorffness force any closed
point to be unique in an Artinian space. -/
theorem unique_closed [ArtinianSpace X] [HasGenericPoint X] [HasClosedPoint X]
    [CollectionwiseHausdorffSpace X] : ∃! x : X, IsClosed ({x} : Set X) := by
  obtain ⟨b, hb⟩ := HasGenericPoint.out (X := X)
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  have h : IndiscreteFibres (fun _ ↦ 1) (id : X → X) :=
    ⟨IsInducing.id, surjective_id, fun z ↦ mk_singleton z⟩
  exact ⟨x, hx, fun y hy ↦ h.collectionwiseHausdorff_iff.mp inferInstance
    b y x (hb _) (hb _) hy rfl hx rfl⟩

/-- Distinguish a closed point on a product when the second factor
has a unique closed point. -/
theorem Distinguished.prod (h : Distinguished X) (hu : ∃! y : Y, IsClosed ({y} : Set Y)) :
    Distinguished (X × Y) := by
  obtain ⟨d, hd, ⟨x, hx, hn⟩, hs⟩ := h
  obtain ⟨b, hb, huniq⟩ := hu
  have hc (z : X) (hz : IsClosed ({z} : Set X)) : IsClosed ({(z, b)} : Set (X × Y)) :=
    by rw [← singleton_prod_singleton]; exact hz.prod hb
  have he (z : X × Y) (hz : IsClosed ({z} : Set (X × Y))) :
      IsClosed ({z.1} : Set X) ∧ z.2 = b := by
    obtain ⟨v, w⟩ := z
    have h₁ : (fun a : X ↦ (a, w)) ⁻¹' {(v, w)} = {v} := by ext; simp
    have h₂ : (fun a : Y ↦ (v, a)) ⁻¹' {(v, w)} = {w} := by ext; simp
    exact ⟨h₁ ▸ hz.preimage (continuous_id.prodMk continuous_const),
      huniq w (show IsClosed {w} from
        h₂ ▸ hz.preimage (continuous_const.prodMk continuous_id))⟩
  refine ⟨(d, b), hc _ hd, ⟨(x, b), hc _ hx, fun he ↦ hn (congrArg Prod.fst he)⟩, ?_⟩
  intro a y z hy hz hy' ny hz' nz
  obtain ⟨cy, by'⟩ := he y hy'
  obtain ⟨cz, bz⟩ := he z hz'
  exact Prod.ext (hs a.1 y.1 z.1 (specializes_prod.mp hy).1 (specializes_prod.mp hz).1
    cy (fun h ↦ ny (Prod.ext h by')) cz (fun h ↦ nz (Prod.ext h bz))) (by'.trans bz.symm)

/-- Adjoining a summand without closed points preserves a unique
closed point of the original space. -/
theorem unique_closed_sum (h : ∃! x : X, IsClosed ({x} : Set X)) (hn : ¬HasClosedPoint Y) :
    ∃! x : X ⊕ Y, IsClosed ({x} : Set (X ⊕ Y)) := by
  obtain ⟨x, hx, hu⟩ := h
  refine ⟨Sum.inl x, ?_, ?_⟩
  · change IsClosed ({Sum.inl x} : Set (X ⊕ Y))
    rw [← image_singleton]
    exact IsClosedEmbedding.inl.isClosedMap _ hx
  rintro (y | y) hy
  · have he : (Sum.inl : X → X ⊕ Y) ⁻¹' {Sum.inl y} = {y} := by ext; simp
    exact congrArg Sum.inl (hu y (show IsClosed {y} from he ▸ hy.preimage continuous_inl))
  have he : (Sum.inr : Y → X ⊕ Y) ⁻¹' {Sum.inr y} = {y} := by ext; simp
  exact (hn ⟨y, he ▸ hy.preimage continuous_inr⟩).elim

end TopologyByExample.MarkedFibres.InfiniteBase
