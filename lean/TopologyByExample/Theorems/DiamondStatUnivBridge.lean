/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.DiamondMetaLindelof
public import TopologyByExample.Theorems.SmallCoverCwh

/-!
# Universe-lowering bridge for `♢` for stationary systems

`DiamondForStationarySystemsUniv.{u}` asserts Fleissner's diamond for stationary systems at every
regular uncountable cardinal in `Cardinal.{u}`, while `DiamondForStationarySystems` is its `Type 0`
specialization `DiamondForStationarySystemsUniv.{0}`. Lifting any regular uncountable cardinal
`κ : Cardinal.{0}` to `Cardinal.lift.{u} κ : Cardinal.{u}` induces an order isomorphism between
`κ.ord.ToType` and `(Cardinal.lift.{u} κ).ord.ToType`, so `DiamondForStationarySystemsUniv.{u}`
implies `DiamondForStationarySystems`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Ordinal Order

namespace TopologyByExample.OrdinalCombinatorics

universe u v

private lemma isClub_image_orderIso {α : Type u} {β : Type v} [LinearOrder α] [LinearOrder β]
    (e : α ≃o β) {C : Set α} (hC : IsClub C) : IsClub (e '' C) := by
  refine ⟨?_, ?_⟩
  · intro s hsub hne hs b hb
    have hpre_ne : (e ⁻¹' s).Nonempty := by
      obtain ⟨y, hy⟩ := hne
      exact ⟨e.symm y, by simpa using hy⟩
    have hpre_dir : DirectedOn (· ≤ ·) (e ⁻¹' s) := by
      intro x hx y hy
      obtain ⟨z, hz, hxz, hyz⟩ := hs (e x) hx (e y) hy
      exact ⟨e.symm z, by simpa using hz, e.le_iff_le.mp (by simpa using hxz),
        e.le_iff_le.mp (by simpa using hyz)⟩
    have hpre_sub : e ⁻¹' s ⊆ C := by
      intro x hx
      obtain ⟨c, hc, hce⟩ := hsub hx
      exact e.injective hce ▸ hc
    have hpre_lub : IsLUB (e ⁻¹' s) (e.symm b) := by
      constructor
      · intro x hx
        exact e.le_iff_le.mp (by simpa using hb.1 hx)
      · intro w hw
        have : b ≤ e w := hb.2 fun y hy ↦ by
          have := hw (show e.symm y ∈ e ⁻¹' s by simpa using hy)
          simpa using e.monotone this
        exact e.le_iff_le.mp (by simpa using this)
    have hmem : e.symm b ∈ C := hC.dirSupClosed hpre_sub hpre_ne hpre_dir hpre_lub
    exact ⟨e.symm b, hmem, e.apply_symm_apply b⟩
  · intro y
    obtain ⟨x, hx, hle⟩ := hC.isCofinal (e.symm y)
    exact ⟨e x, ⟨x, hx, rfl⟩, by simpa using e.monotone hle⟩

private lemma isStationary_image_orderIso {α : Type u} {β : Type v} [LinearOrder α] [LinearOrder β]
    (e : α ≃o β) {S : Set α} (hS : IsStationary S) : IsStationary (e '' S) := by
  intro C hC
  obtain ⟨x, hxS, hxC⟩ := hS (isClub_image_orderIso e.symm hC)
  obtain ⟨y, hyC, rfl⟩ := hxC
  exact ⟨y, ⟨e.symm y, hxS, e.apply_symm_apply y⟩, hyC⟩

/-- `DiamondForStationarySystemsAt` transfers down across cardinal universe lifting. -/
theorem diamondStatAt_of_lift {κ : Cardinal.{0}}
    (h : DiamondForStationarySystemsAt (Cardinal.lift.{u} κ)) :
    DiamondForStationarySystemsAt κ := by
  have htype :
      Ordinal.type ((· < ·) : ULift.{u} κ.ord.ToType → ULift.{u} κ.ord.ToType → Prop) =
        Ordinal.type ((· < ·) : (Cardinal.lift.{u} κ).ord.ToType →
          (Cardinal.lift.{u} κ).ord.ToType → Prop) := by
    rw [Ordinal.type_toType, ← Cardinal.lift_ord]
    have h1 := Ordinal.type_ulift.{0, u} ((· < ·) : κ.ord.ToType → κ.ord.ToType → Prop)
    rw [Ordinal.type_toType] at h1
    exact h1
  obtain ⟨r⟩ := Ordinal.type_eq.mp htype
  let uliftIso : κ.ord.ToType ≃o ULift.{u} κ.ord.ToType :=
    { toEquiv := Equiv.ulift.symm
      map_rel_iff' := Iff.rfl }
  let e : κ.ord.ToType ≃o (Cardinal.lift.{u} κ).ord.ToType :=
    uliftIso.trans (OrderIso.ofRelIsoLT r)
  intro S hS
  let S' : ((Cardinal.lift.{u} κ).ord.ToType → (Cardinal.lift.{u} κ).ord.ToType) →
      Set (Cardinal.lift.{u} κ).ord.ToType :=
    fun f' ↦ e '' S (fun x ↦ e.symm (f' (e x)))
  have hS' : IsStationarySystem S' := by
    refine ⟨fun f' ↦ isStationary_image_orderIso e (hS.stationary _), fun f' g' α hfg ↦ ?_⟩
    have hiff := hS.coherent (fun x ↦ e.symm (f' (e x))) (fun x ↦ e.symm (g' (e x))) (e.symm α)
      fun β hβ ↦ congrArg e.symm (hfg (e β) (by simpa using e.lt_iff_lt.mpr hβ))
    constructor
    · rintro ⟨a, ha, rfl⟩
      rw [e.symm_apply_apply] at hiff
      exact ⟨a, hiff.mp ha, rfl⟩
    · rintro ⟨a, ha, rfl⟩
      rw [e.symm_apply_apply] at hiff
      exact ⟨a, hiff.mpr ha, rfl⟩
  obtain ⟨g', hg'⟩ := h S' hS'
  refine ⟨fun α β ↦ e.symm (g' (e α) ⟨e β.val, e.lt_iff_lt.mpr β.property⟩), fun f ↦ ?_⟩
  let f' : (Cardinal.lift.{u} κ).ord.ToType → (Cardinal.lift.{u} κ).ord.ToType :=
    fun y ↦ e (f (e.symm y))
  have hstat' := hg' f'
  have hstat := isStationary_image_orderIso e.symm hstat'
  have hsub : e.symm '' {α | α ∈ S' f' ∧ ∀ β : Iio α, f' β.val = g' α β} ⊆
      {α | α ∈ S f ∧
        ∀ β : Iio α, f β.val = e.symm (g' (e α) ⟨e β.val, e.lt_iff_lt.mpr β.property⟩)} := by
    rintro _ ⟨α', ⟨⟨a, ha, rfl⟩, hguess⟩, rfl⟩
    have ha' : a ∈ S f := by
      have hf : (fun x ↦ e.symm (f' (e x))) = f := by
        funext x; simp [f']
      rwa [hf] at ha
    rw [e.symm_apply_apply]
    refine ⟨ha', fun β ↦ ?_⟩
    have hβ' : e β.val < e a := e.lt_iff_lt.mpr β.property
    have h1 := congrArg e.symm (hguess ⟨e β.val, hβ'⟩)
    simpa [f'] using h1
  intro C hC
  obtain ⟨x, hx, hxC⟩ := hstat hC
  exact ⟨x, hsub hx, hxC⟩

/-- `DiamondForStationarySystemsUniv.{u}` implies the `Type 0` principle
`DiamondForStationarySystems`. -/
theorem diamondStat_of_univ (h : DiamondForStationarySystemsUniv.{u}) :
    DiamondForStationarySystems := by
  intro κ hκ hreg
  have hκ' : (ℵ₀ : Cardinal.{u}) < Cardinal.lift.{u} κ := by
    simpa [Cardinal.lift_aleph0] using Cardinal.lift_lt.{0, u}.mpr hκ
  have hreg' : (Cardinal.lift.{u} κ).IsRegular := Cardinal.isRegular_lift_iff.mpr hreg
  exact diamondStatAt_of_lift (h (Cardinal.lift.{u} κ) hκ' hreg')

end TopologyByExample.OrdinalCombinatorics

namespace TopologyByExample.DiamondStatUnivBridge

universe u

/-- Universe-polymorphic wrapper for `SmallCoverCwh.collectionwiseHausdorff`. -/
theorem smallCoverCwh_collectionwiseHausdorff
    {X : Type u} [TopologicalSpace X] [NormalSpace X]
    (hdiam : OrdinalCombinatorics.DiamondForStationarySystemsUniv.{u})
    [WeaklyLocallyCompactSpace X] [MetaLindelofSpace X] (hs : Cardinals.density X ≤ 𝔠) :
    CollectionwiseHausdorffSpace X :=
  SmallCoverCwh.collectionwiseHausdorff (OrdinalCombinatorics.diamondStat_of_univ hdiam) hs

/-- Universe-polymorphic wrapper for `DiamondMetaLindelof.metaLindelofSpace`. -/
theorem diamondMetaLindelof_metaLindelofSpace
    {X : Type u} [TopologicalSpace X]
    (hgch : Cardinals.GCH.{u})
    (hdiam : OrdinalCombinatorics.DiamondForStationarySystemsUniv.{u})
    [CountablyParacompactSpace X] [SubmetacompactSpace X] [CountablePiCharacter X]
    (hs : Cardinals.density X ≤ 𝔠) :
    MetaLindelofSpace X :=
  DiamondMetaLindelof.metaLindelofSpace hgch (OrdinalCombinatorics.diamondStat_of_univ hdiam) hs

end TopologyByExample.DiamondStatUnivBridge
