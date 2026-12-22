/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotion
public import TopologyByExample.Theorems.ArtinianAttachmentMarks
public import TopologyByExample.Theorems.ArtinianLineActions
import all TopologyByExample.Theorems.ArtinianMarkedCommutingProduct
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion

/-!
# Moving marked points on a product

Use the marks from the finite factor, together with all points
whose second coordinate is moved by a chosen symmetry. Endpoints
of the second factor are fixed by every homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {P : X → Prop} {A B H D C : Prop}


open RigidChainProduct

/-- Mark a product point if it was marked in the first factor or if its
second coordinate is moved. -/
@[expose] def stripes (P : X → Prop) (g : Y ≃ₜ Y) (z : X × Y) : Prop :=
  P z.1 ∨ g z.2 ≠ z.2

section Endpoints

variable [ArtinianSpace Y] [HasGenericPoint Y] [CollectionwiseHausdorffSpace Y]

omit [ArtinianSpace Y] [CollectionwiseHausdorffSpace Y] in
private theorem fixes_open (g : Y ≃ₜ Y) (y : Y) (hy : IsOpen ({y} : Set Y)) : g y = y := by
  obtain ⟨b, hb⟩ := HasGenericPoint.out (X := Y)
  have eq (z : Y) (hz : IsOpen ({z} : Set Y)) : b = z := (hb z).mem_open hz (mem_singleton _)
  exact (eq _ (by simpa using g.isOpenMap _ hy)).symm.trans (eq _ hy)

private theorem unique_closed (y z : Y) (hy : IsClosed ({y} : Set Y))
    (hz : IsClosed ({z} : Set Y)) : y = z := by
  obtain ⟨b, hb⟩ := HasGenericPoint.out (X := Y)
  have h : IndiscreteFibres (fun _ ↦ 1) (id : Y → Y) :=
    ⟨IsInducing.id, surjective_id, fun x ↦ mk_singleton x⟩
  exact h.collectionwiseHausdorff_iff.mp inferInstance b y z (hb _) (hb _) hy rfl hz rfl

private theorem stripe_closed (g : Y ≃ₜ Y) (z : X × Y) (hz : IsClosed ({z} : Set (X × Y))) :
    stripes P g z ↔ P z.1 := by
  have hc := ((sections z).2 hz).2
  have hf : g z.2 = z.2 := unique_closed _ _ (by simpa using g.isClosedMap _ hc) hc
  exact or_iff_left (not_not.mpr hf)

omit [ArtinianSpace Y] [HasGenericPoint Y] [CollectionwiseHausdorffSpace Y] in
private theorem closed_pair {x : X} {y : Y} (hx : IsClosed ({x} : Set X))
    (hy : IsClosed ({y} : Set Y)) : IsClosed ({(x, y)} : Set (X × Y)) := by
  rw [← singleton_prod_singleton]
  exact hx.prod hy

variable [Infinite Y] [T0Space Y]

/-- Transport all the endpoint tests and the motion to a product.
The second factor need have no closed point. -/
theorem product (f : Motion P A B H D C) (g : Y ≃ₜ Y) :
    Marks (stripes P g) A (B ∧ HasClosedPoint Y) (H ∨ ¬HasClosedPoint Y)
      (D ∨ ¬HasClosedPoint Y) False := by
  obtain ⟨b, hb, -⟩ := isolated (Classical.arbitrary Y)
  obtain ⟨a, ha, hna, hA⟩ := f.high
  obtain ⟨u, hu⟩ := f.omitted
  obtain ⟨e, he, hk, hm⟩ := f.move
  have : Nontrivial X := by
    obtain ⟨_, x, z, _, _, _, _, hn, -⟩ := f.low
    exact ⟨z, x, hn⟩
  have ho : IsOpen ({(a, b)} : Set (X × Y)) := by
    rw [← singleton_prod_singleton]
    exact ha.prod hb
  refine ⟨⟨(u, b), not_or.mpr ⟨hu, not_not.mpr (fixes_open g _ hb)⟩⟩,
    ⟨e.prodCongr g, ?_, ?_, ?_⟩, ⟨(a, b), ho, fun hc ↦ hna (((sections _).2 hc).1),
    fun h ↦ Or.inl (hA h)⟩, ?_, ?_, ?_, ?_, ?_⟩
  · intro h
    exact he (Homeomorph.ext fun x ↦ congrArg Prod.fst (DFunLike.congr_fun h (x, b)))
  · rintro ⟨x, y⟩
    exact or_congr (hk x) (not_congr g.injective.eq_iff)
  · rintro ⟨x, y⟩ (ht | ht) hh
    · exact hm x ht (congrArg Prod.fst hh)
    exact ht (congrArg Prod.snd hh)
  · intro z hz h
    obtain ⟨hx, hy⟩ := (sections z).1 hz
    exact f.opens z.1 hx (h.resolve_right (not_not.mpr (fixes_open g _ hy)))
  · constructor
    · rintro ⟨z, hz, h⟩
      obtain ⟨hx, hy⟩ := (sections z).2 hz
      exact ⟨f.closed _ hx ((stripe_closed g z hz).mp h), ⟨_, hy⟩⟩
    rintro ⟨hB, h⟩
    obtain ⟨y, hy⟩ := h.exists_isClosed
    obtain ⟨_, x, _, _, _, hx, _, _, hm⟩ := f.low
    exact ⟨(x, y), closed_pair hx hy, Or.inl (hm hB)⟩
  · constructor
    · intro hh
      refine or_iff_not_imp_right.mpr fun hy ↦ f.cwh.mp ?_
      obtain ⟨t, ht⟩ := (not_not.mp hy).exists_isClosed
      intro x y z hxy hxz h₁ h₂ h₃ h₄
      exact congrArg Prod.fst (hh (x, t) (y, t) (z, t)
        (specializes_prod.mpr ⟨hxy, specializes_rfl⟩) (specializes_prod.mpr ⟨hxz, specializes_rfl⟩)
        (closed_pair h₁ ht) (Or.inl h₂) (closed_pair h₃ ht) (Or.inl h₄))
    intro h x y z hxy hxz hy hy' hz hz'
    obtain ⟨h₁, h₂⟩ := (sections y).2 hy
    obtain ⟨h₃, h₄⟩ := (sections z).2 hz
    have hH := h.resolve_right (not_not.mpr (show HasClosedPoint Y from ⟨_, h₂⟩))
    exact Prod.ext (f.cwh.mpr hH _ _ _ (specializes_prod.mp hxy).1 (specializes_prod.mp hxz).1
      h₁ ((stripe_closed g y hy).mp hy') h₃ ((stripe_closed g z hz).mp hz'))
      (unique_closed _ _ h₂ h₄)
  · constructor
    · intro hh
      refine or_iff_not_imp_right.mpr fun hy ↦ f.kernel.mp ?_
      obtain ⟨t, ht⟩ := (not_not.mp hy).exists_isClosed
      intro x hx
      exact (stripe_closed g (x, t) (closed_pair hx ht)).mp (hh _ (closed_pair hx ht))
    intro h z hz
    obtain ⟨hx, hy⟩ := (sections z).2 hz
    have hD := h.resolve_right (not_not.mpr (show HasClosedPoint Y from ⟨_, hy⟩))
    exact Or.inl (f.kernel.mpr hD _ hx)
  refine iff_false_intro ?_
  rintro ⟨_, x, hx, -⟩
  exact ChainAttachment.product_no_cut (F := X) (Y := Y) ⟨x, hx⟩

end Endpoints

/-- If no closed point of the finite factor is marked, every product
point can escape the marked set, using the identity on the right. -/
theorem escapes [Finite X] [T0Space X] (f : Motion P A B H D C) (h : ¬B) :
    Escapes (stripes P (Homeomorph.refl Y)) := by
  rintro ⟨x, y⟩
  obtain ⟨z, hxz, hz⟩ := closed_above x
  exact ⟨(z, y), specializes_prod.mpr ⟨hxz, specializes_rfl⟩, not_or.mpr
    ⟨fun hp ↦ h (f.closed _ hz hp), not_not.mpr rfl⟩⟩

/-- A marked closed point witnessing a conflict in the first factor still
witnesses it over any countable nonempty closed set in the second factor. -/
theorem conflict (f : Motion P A B H D C) (h : B) (g : Y ≃ₜ Y)
    (hy : ¬∀ S : Set Y, IsClosed S → S.Nonempty → ¬S.Countable) :
    Conflict (stripes P g) := by
  push Not at hy
  obtain ⟨S, hs, ⟨t, ht⟩, hcount⟩ := hy
  obtain ⟨x, y, z, hxy, hxz, h₁, h₂, hn, hm⟩ := f.low
  refine ⟨(x, t), (y, t), (z, t), specializes_prod.mpr ⟨hxy, specializes_rfl⟩,
    specializes_prod.mpr ⟨hxz, specializes_rfl⟩, ?_, ?_, ?_⟩
  · exact ((countable_singleton y).prod hcount).mono
      (closure_minimal (singleton_subset_iff.mpr (show (y, t) ∈ ({y} : Set X) ×ˢ S from
        ⟨mem_singleton y, ht⟩)) (h₁.prod hs))
  · intro w hw
    have he : w.1 = y := (specializes_prod.mp hw).1.mem_closed h₁ (mem_singleton _)
    exact Or.inl (he.symm ▸ hm h)
  rintro ⟨w, hyw, hzw⟩
  have he : w.1 = y := (specializes_prod.mp hyw).1.mem_closed h₁ (mem_singleton _)
  exact hn ((show w.1 = z from (specializes_prod.mp hzw).1.mem_closed h₂
    (mem_singleton _)).symm.trans he)

omit [TopologicalSpace X] in
/-- The product has finitely many omitted points when the first factor
and the fixed set in the second factor are finite. -/
theorem omitted_finite [Finite X] (g : Y ≃ₜ Y) (h : {y | g y = y}.Finite) :
    {z | ¬stripes P g z}.Finite := by
  apply ((finite_univ (α := X)).prod h).subset
  intro z hz
  exact ⟨mem_univ _, not_not.mp (not_or.mp hz).2⟩

/-- Infinitely many fixed points give infinitely many omitted points. -/
theorem omitted_infinite (f : Motion P A B H D C) (g : Y ≃ₜ Y)
    (h : {y | g y = y}.Infinite) : {z | ¬stripes P g z}.Infinite := by
  obtain ⟨x, hx⟩ := f.omitted
  apply (h.image (show Injective (Prod.mk x : Y → X × Y) from
    fun _ _ he ↦ congrArg Prod.snd he).injOn).mono
  rintro _ ⟨y, hy, rfl⟩
  exact not_or.mpr ⟨hx, not_not.mpr hy⟩

end TopologyByExample.MarkedFibres.Moving
