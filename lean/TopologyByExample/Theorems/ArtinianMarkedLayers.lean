/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMoreEnds

/-!
# Uniform choices of all closed points

Selecting every closed point as a singleton fibre preserves the
D-space and collectionwise Hausdorff properties of the quotient.
A product with a nontrivial preconnected space has no isolated
closed point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

/-- A nontrivial preconnected space has no clopen singleton. -/
theorem no_clopen [Nontrivial X] [PreconnectedSpace X] (x : X) :
    ¬IsClopen ({x} : Set X) := by
  intro h
  have he := h.eq_univ (singleton_nonempty x)
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (mem_singleton_iff.mp (he.symm ▸ mem_univ y))

/-- A product with a nontrivial preconnected second factor has no
clopen singleton. -/
theorem no_clopen_prod [Nontrivial Y] [PreconnectedSpace Y] (p : X × Y) :
    ¬IsClopen ({p} : Set (X × Y)) := by
  rintro h
  have hc : Continuous (fun y : Y ↦ (p.1, y)) := continuous_const.prodMk continuous_id
  have he : (fun y : Y ↦ (p.1, y)) ⁻¹' {p} = ({p.2} : Set Y) := by
    ext y
    simp [Prod.ext_iff]
  exact no_clopen p.2 (he ▸ h.preimage hc)

variable [ArtinianSpace X]

/-- Pseudonormality of the base suffices for every assignment of fibres. -/
theorem pseudo_of_quotient (h : IndiscreteFibres m p) (hp : PseudonormalSpace X) :
    PseudonormalSpace Y := by
  have i : IndiscreteFibres (fun _ ↦ 1) (id : X → X) :=
    ⟨IsInducing.id, surjective_id, fun x ↦ mk_singleton x⟩
  rw [i.pseudonormal_iff] at hp
  exact h.pseudonormal_iff.mpr fun x y z h₁ h₂ hc _ ↦
    hp x y z h₁ h₂ hc (fun _ _ ↦ one_le_aleph0)

/-- The D-space test when every closed point or none is marked. -/
theorem dSpace_all [Nonempty X] (h : IndiscreteFibres m p) {B : Prop}
    (hc : ∀ x : X, IsClosed ({x} : Set X) → (m x = 1 ↔ B)) :
    VanDouwenDSpace Y ↔ B ∧ VanDouwenDSpace X := by
  have i : IndiscreteFibres (fun _ ↦ 1) (id : X → X) :=
    ⟨IsInducing.id, surjective_id, fun x ↦ mk_singleton x⟩
  rw [h.dSpace_iff, i.dSpace_iff]
  constructor
  · intro hd
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨z, -, hz, he⟩ := hd x
    refine ⟨(hc z hz).mp he, fun y ↦ ?_⟩
    obtain ⟨w, hyw, hw, -⟩ := hd y
    exact ⟨w, hyw, hw, rfl⟩
  rintro ⟨hB, hd⟩ x
  obtain ⟨z, hxz, hz, -⟩ := hd x
  exact ⟨z, hxz, hz, (hc z hz).mpr hB⟩

/-- The collectionwise Hausdorff test when every closed point or none is
marked. -/
theorem cwh_all (h : IndiscreteFibres m p) {B : Prop}
    (hc : ∀ x : X, IsClosed ({x} : Set X) → (m x = 1 ↔ B)) :
    CollectionwiseHausdorffSpace Y ↔ ¬B ∨ CollectionwiseHausdorffSpace X := by
  have i : IndiscreteFibres (fun _ ↦ 1) (id : X → X) :=
    ⟨IsInducing.id, surjective_id, fun x ↦ mk_singleton x⟩
  rw [h.collectionwiseHausdorff_iff, i.collectionwiseHausdorff_iff]
  constructor
  · intro hY
    refine or_iff_not_imp_left.mpr fun hB x y z hx hy h₁ _ h₂ _ ↦ ?_
    exact hY x y z hx hy h₁ ((hc _ h₁).mpr (not_not.mp hB)) h₂
      ((hc _ h₂).mpr (not_not.mp hB))
  intro hX x y z hx hy h₁ hm h₂ _
  exact (hX.resolve_left (not_not.mpr ((hc y h₁).mp hm))) x y z hx hy h₁ rfl h₂ rfl

/-- Pseudonormality forces collectionwise Hausdorffness on an Artinian
space with any prescribed fibres. -/
theorem cwh_of_pseudo (h : IndiscreteFibres m p) (hp : PseudonormalSpace Y) :
    CollectionwiseHausdorffSpace Y := by
  apply h.collectionwiseHausdorff_iff.mpr
  intro a b c hab hac hb h₁ hc _
  have hs (x) (hx : b ⤳ x) : m x ≤ ℵ₀ := by
    obtain rfl : x = b := hx.mem_closed hb (mem_singleton b)
    exact h₁.trans_le one_le_aleph0
  have hcount : (closure {b}).Countable := hb.closure_eq.symm ▸ countable_singleton b
  obtain ⟨x, hbx, hcx⟩ := h.pseudonormal_iff.mp hp _ _ _ hab hac hcount hs
  have hxb : x = b := hbx.mem_closed hb (mem_singleton b)
  have hxc : x = c := hcx.mem_closed hc (mem_singleton c)
  exact hxb.symm.trans hxc

omit [ArtinianSpace X] in
/-- A point neither open nor closed stays of this kind under every
homeomorphism. A unique singleton fibre of this kind forces a fixed point. -/
theorem fixed_middle [T0Space X] (h : IndiscreteFibres m p)
    {d : X} (hd : ¬IsOpen ({d} : Set X)) (hnd : ¬IsClosed ({d} : Set X))
    (hm : m d = 1) (hu : ∀ x : X, ¬IsOpen ({x} : Set X) →
      ¬IsClosed ({x} : Set X) → m x = 1 → x = d) : HomeomorphismFixedPointProperty Y := by
  apply h.hfpp_iff.mpr
  intro e he
  have ho : ¬IsOpen ({e d} : Set X) := fun hx ↦ hd (by simpa using e.symm.isOpenMap _ hx)
  have hc : ¬IsClosed ({e d} : Set X) := fun hx ↦ hnd (by simpa using e.symm.isClosedMap _ hx)
  exact ⟨d, hu _ ho hc ((he _).symm.trans hm), hm⟩

omit [ArtinianSpace X] in
/-- When the exceptional sets are invariant, every homeomorphism of
the quotient preserves all three sizes. -/
theorem invariant_sizes (h : IndiscreteFibres m p) {S T : X → Prop}
    (hs : ∀ x, m x = 1 ↔ S x)
    (hsmall : ∀ x, S x ∨ T x → m x ≤ 2)
    {κ : Cardinal.{u}} (hlarge : ∀ x, ¬S x → ¬T x → m x = κ)
    (e : X ≃ₜ X) (hi : ∀ x, (S x ↔ S (e x)) ∧ (T x ↔ T (e x))) :
    ∀ x, m x = m (e x) := by
  intro x
  obtain ⟨hS, hT⟩ := hi x
  by_cases h₁ : S x
  · exact ((hs _).mpr h₁).trans ((hs _).mpr (hS.mp h₁)).symm
  by_cases h₂ : T x
  · have two (y) (hn : ¬S y) (ht : T y) : m y = 2 := by
      refine le_antisymm (hsmall y (Or.inr ht)) (two_le_iff_one_lt.mpr ?_)
      exact lt_of_le_of_ne (Cardinal.one_le_iff_pos.mpr (h.positive y))
        (fun h' ↦ hn ((hs y).mp h'.symm))
    exact (two x h₁ h₂).trans (two _ (mt hS.mpr h₁) (hT.mp h₂)).symm
  exact (hlarge x h₁ h₂).trans (hlarge _ (mt hS.mpr h₁) (mt hT.mpr h₂)).symm

omit [ArtinianSpace X] in
/-- The open and closed singleton tests are invariant under the action
of the homeomorphism group. -/
theorem endpoint_image (e : X ≃ₜ X) (x : X) :
    (IsOpen ({e x} : Set X) ↔ IsOpen ({x} : Set X)) ∧
    (IsClosed ({e x} : Set X) ↔ IsClosed ({x} : Set X)) := by
  constructor
  · simpa using e.isOpen_image (s := {x})
  simpa using e.isClosed_image (s := {x})

/-- Test local injective path connectedness by a non-closed isolated
point, allowing clopen points to retain singleton fibres. -/
theorem paths_all [T0Space X] (h : IndiscreteFibres m p) {a : X}
    (ha : IsOpen ({a} : Set X)) (hna : ¬IsClosed ({a} : Set X)) {R : Prop}
    (hR : R → m a ≤ 2) {κ : Cardinal.{u}} (hb : m a ≤ κ)
    (hh : ¬R → ∀ x : X, IsOpen ({x} : Set X) →
      (IsClosed ({x} : Set X) ∧ m x = 1) ∨ m x = κ) :
    LocallyInjectivelyPathConnectedSpace Y ↔ 𝔠 ≤ κ ∧ ¬R := by
  rw [h.local_paths_iff]
  constructor
  · intro hl
    have hge : 𝔠 ≤ m a := le_of_not_gt fun hsmall ↦ hna (hl _ ha hsmall).1
    have htwo : (2 : Cardinal.{u}) < 𝔠 := ofNat_lt_aleph0.trans aleph0_lt_continuum
    exact ⟨hge.trans hb, fun h' ↦ htwo.not_ge (hge.trans (hR h'))⟩
  rintro ⟨hl, hm⟩ x hx hsmall
  exact (hh hm x hx).resolve_right fun he ↦ hl.not_gt (he ▸ hsmall)

end TopologyByExample.MarkedFibres.InfiniteBase
