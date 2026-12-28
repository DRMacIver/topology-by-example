/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Poset.Generic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Symmetries of posets of trees

Let `Φ` be an involution of a set `B` which belongs to the model. A poset whose conditions are
subsets of `B`, ordered by inclusion, is *symmetric* for `Φ` if the image of each condition is a
condition. The image of a generic filter under such a symmetry is again generic.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel

/-- The image of `T` under the relation `Φ` on `B`. -/
@[expose] noncomputable def img (B Φ T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ s ∈ T, ZFSet.pair s t ∈ Φ) B

/-- The set `Φ` is the graph of an involution of `B`. -/
structure IsInvolution (B Φ : ZFSet.{u}) : Prop where
  sub : Φ ⊆ ZFSet.prod B B
  total : ∀ s ∈ B, ∃ t, ZFSet.pair s t ∈ Φ
  unique : ∀ {s t t'}, ZFSet.pair s t ∈ Φ → ZFSet.pair s t' ∈ Φ → t = t'
  symm : ∀ {s t}, ZFSet.pair s t ∈ Φ → ZFSet.pair t s ∈ Φ

/-- The conditions are subsets of `B`, ordered by inclusion, and closed under images. -/
structure Symmetric {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (B Φ : ZFSet.{u}) : Prop where
  sub : ∀ T ∈ Q.P, T ⊆ B
  le : ∀ S T, Q.Le S T ↔ S ∈ Q.P ∧ T ∈ Q.P ∧ S ⊆ T
  img : ∀ T ∈ Q.P, img B Φ T ∈ Q.P

variable {B Φ S T s t : ZFSet.{u}}

namespace IsInvolution

variable (h : IsInvolution B Φ)

include h

theorem mem_img : t ∈ img B Φ T ↔ ∃ s ∈ T, ZFSet.pair s t ∈ Φ :=
  ZFSet.mem_sep.trans ⟨And.right, fun ⟨s, hs, hst⟩ ↦
    ⟨(ZFSet.pair_mem_prod.mp (h.sub hst)).2, s, hs, hst⟩⟩

theorem mem_img_iff (hst : ZFSet.pair s t ∈ Φ) : t ∈ img B Φ T ↔ s ∈ T := by
  rw [h.mem_img]
  exact ⟨fun ⟨s', hs, h'⟩ ↦ h.unique (h.symm h') (h.symm hst) ▸ hs, fun hs ↦ ⟨s, hs, hst⟩⟩

theorem img_img (hT : T ⊆ B) : img B Φ (img B Φ T) = T := by
  ext t
  rw [h.mem_img]
  constructor
  · rintro ⟨s, hs, hst⟩
    exact (h.mem_img_iff (h.symm hst)).mp hs
  · intro ht
    obtain ⟨s, hs⟩ := h.total t (hT ht)
    exact ⟨s, (h.mem_img_iff hs).mpr ht, h.symm hs⟩

theorem img_mono (hST : S ⊆ T) : img B Φ S ⊆ img B Φ T := fun t ht ↦ by
  obtain ⟨s, hs, hst⟩ := h.mem_img.mp ht
  exact h.mem_img.mpr ⟨s, hST hs, hst⟩

end IsInvolution

/-- The image of a filter under a symmetry. -/
@[expose] def moved (P B Φ : ZFSet.{u}) (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {T | T ∈ P ∧ img B Φ T ∈ H}

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {H : Set ZFSet.{u}}

theorem moved_moved (h : IsInvolution B Φ) (hQ : Symmetric Q B Φ) (hH : H ⊆ {T | T ∈ Q.P}) :
    moved Q.P B Φ (moved Q.P B Φ H) = H := by
  ext T
  constructor
  · rintro ⟨h1, -, h2⟩
    rwa [h.img_img (hQ.sub T h1)] at h2
  · intro hT
    have h1 := hH hT
    refine ⟨h1, hQ.img T h1, ?_⟩
    rwa [h.img_img (hQ.sub T h1)]

/-- **The image of a generic filter under a symmetry is generic.** -/
theorem moved_generic (h : IsInvolution B Φ) (hQ : Symmetric Q B Φ) (hB : B ∈ V) (hΦ : Φ ∈ V)
    (hH : IsGeneric Q H) : IsGeneric Q (moved Q.P B Φ H) := by
  have hle {S T : ZFSet.{u}} (hl : Q.Le S T) : Q.Le (img B Φ S) (img B Φ T) := by
    obtain ⟨h1, h2, h3⟩ := (hQ.le S T).mp hl
    exact (hQ.le _ _).mpr ⟨hQ.img S h1, hQ.img T h2, h.img_mono h3⟩
  have hback {T : ZFSet.{u}} (hT : T ∈ H) : img B Φ T ∈ moved Q.P B Φ H := by
    have h1 := hH.subset hT
    exact ⟨hQ.img T h1, (h.img_img (hQ.sub T h1)).symm ▸ hT⟩
  refine ⟨⟨fun T hT ↦ hT.1, ⟨Q.one_mem_P, ?_⟩, fun S T hS hT hl ↦
    ⟨hT, hH.upward hS.2 (hQ.img T hT) (hle hl)⟩, fun S T hS hT ↦ ?_⟩, fun D hD hd ↦ ?_⟩
  · have h1 := hQ.img _ Q.one_mem_P
    have h2 := hle (Q.le_one _ h1)
    rw [h.img_img (hQ.sub _ Q.one_mem_P)] at h2
    exact hH.upward hH.one_mem h1 h2
  · obtain ⟨R, hR, h1, h2⟩ := hH.directed hS.2 hT.2
    have h1 := hle h1
    have h2 := hle h2
    rw [h.img_img (hQ.sub S hS.1)] at h1
    rw [h.img_img (hQ.sub T hT.1)] at h2
    exact ⟨_, hback hR, h1, h2⟩
  · have hPV := Q.P_mem
    have hE : ZFSet.sep (fun T ↦ ∃ S ∈ D, S ∈ Q.P ∧ ∀ t ∈ B, t ∈ T ↔
        ∃ s ∈ S, ZFSet.pair s t ∈ Φ) Q.P ∈ V :=
      sep_mem_of_definable (by zfdef) hPV
    have key {S T : ZFSet.{u}} (hT : T ∈ Q.P)
        (hS : ∀ t ∈ B, t ∈ T ↔ ∃ s ∈ S, ZFSet.pair s t ∈ Φ) : T = img B Φ S := by
      ext t
      rw [h.mem_img]
      refine ⟨fun ht ↦ (hS t (hQ.sub T hT ht)).mp ht, fun ⟨s, hs, hst⟩ ↦
        (hS t (ZFSet.pair_mem_prod.mp (h.sub hst)).2).mpr ⟨s, hs, hst⟩⟩
    obtain ⟨T, hT, hTE⟩ := hH.meets_dense _ hE fun T hT ↦ by
      obtain ⟨S, hS, hST⟩ := hd _ (hQ.img T hT)
      have hl := hle hST
      rw [h.img_img (hQ.sub T hT)] at hl
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hl.mem_left, S, hS, hST.mem_left, fun t _ ↦ h.mem_img⟩, hl⟩
    obtain ⟨hTP, S, hS, hSP, hST⟩ := ZFSet.mem_sep.mp hTE
    obtain rfl := key hTP hST
    exact ⟨S, ⟨hSP, hT⟩, hS⟩

end TopologyByExample.Forcing.DiamondModels
