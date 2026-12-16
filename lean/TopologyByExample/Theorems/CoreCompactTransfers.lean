/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Theorems.DomainTheoryLandmarks
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Core-compactness of retracts, wedges and one-point compactifications

The finite subcover condition passes to continuous images of pairs of sets.
This controls the two branches of the wedge independently, even at the glued point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The open-cover condition passes to images, which need not themselves be open. -/
theorem WayBelowOpen.image {V U : Set X} (h : WayBelowOpen V U) {f : X → Y}
    (hf : Continuous f) : WayBelowOpen (f '' V) (f '' U) := by
  refine ⟨image_mono h.1, fun 𝒰 ho hc ↦ ?_⟩
  have hc' : U ⊆ ⋃₀ (preimage f '' 𝒰) := by
    intro x hx
    obtain ⟨W, hw, hxw⟩ := hc (mem_image_of_mem f hx)
    exact ⟨_, ⟨W, hw, rfl⟩, hxw⟩
  have h' := h.2 _ (by rintro _ ⟨W, hw, rfl⟩; exact (ho W hw).preimage hf) hc'
  obtain ⟨ℱ, hs, hfin, hcov⟩ :=
    (exists_subset_image_finite_and (p := fun t ↦ V ⊆ ⋃₀ t)).mp h'
  refine ⟨ℱ, hs, hfin, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨_, ⟨W, hw, rfl⟩, hwx⟩ := hcov hx
  exact ⟨W, hw, hwx⟩

/-- A retract of a core-compact space is core-compact. -/
theorem coreCompactSpace_of_retract (s : X → Y) (r : Y → X) (hs : Continuous s)
    (hr : Continuous r) (h : Function.LeftInverse r s) [CoreCompactSpace Y] :
    CoreCompactSpace X where
  exists_wayBelowOpen U ho x hx := by
    obtain ⟨V, hv, hxv, hway⟩ := CoreCompactSpace.exists_wayBelowOpen _ (ho.preimage hr) (s x)
      (show r (s x) ∈ U by rwa [h x])
    have hsub : s ⁻¹' V ⊆ r '' V := fun z hz ↦ ⟨s z, hz, h z⟩
    exact ⟨_, hv.preimage hs, hxv, WayBelowOpen.mono hsub (hway.image hr)
      (image_preimage_subset r U)⟩

/-- Open subspaces of core-compact spaces are core-compact. -/
theorem coreCompactSpace_of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    [CoreCompactSpace Y] : CoreCompactSpace X where
  exists_wayBelowOpen U ho x hx := by
    obtain ⟨V, hv, hxv, hway⟩ := CoreCompactSpace.exists_wayBelowOpen _ (hf.isOpenMap U ho)
      (f x) (mem_image_of_mem f hx)
    refine ⟨_, hv.preimage hf.continuous, hxv, ?_, fun 𝒰 hopen hc ↦ ?_⟩
    · exact (preimage_mono hway.1).trans (hf.injective.preimage_image U).le
    have hc' : f '' U ⊆ ⋃₀ (image f '' 𝒰) := by
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨W, hw, hyw⟩ := hc hy
      exact ⟨_, ⟨W, hw, rfl⟩, mem_image_of_mem f hyw⟩
    have h' := hway.2 _ (by rintro _ ⟨W, hw, rfl⟩; exact hf.isOpenMap W (hopen W hw)) hc'
    obtain ⟨ℱ, hs, hfin, hcov⟩ :=
      (exists_subset_image_finite_and (p := fun t ↦ V ⊆ ⋃₀ t)).mp h'
    refine ⟨ℱ, hs, hfin, fun z hz ↦ ?_⟩
    obtain ⟨_, ⟨W, hw, rfl⟩, hwz⟩ := hcov hz
    exact ⟨W, hw, hf.injective.mem_set_image.mp hwz⟩

/-- The codomain is a retract via evaluation and constant maps. -/
theorem PointwiseFunctionSpace.reflectCoreCompactSpace [Nonempty X]
    (h : CoreCompactSpace (PointwiseFunctionSpace X Y)) : CoreCompactSpace Y :=
  coreCompactSpace_of_retract (fun y ↦ ⟨ContinuousMap.const X y⟩)
    (fun f : PointwiseFunctionSpace X Y ↦ f.toFun (Classical.arbitrary X))
    (continuous_induced_rng.mpr (continuous_pi fun _ ↦ continuous_id))
    ((continuous_apply _).comp PointwiseFunctionSpace.isEmbedding_toFun.continuous)
    (fun _ ↦ rfl)

namespace WedgeAt

/-- A wedge at closed points is core-compact exactly when both summands are. -/
theorem coreCompactSpace_iff {a : X} {b : Y} (ha : IsClosed ({a} : Set X))
    (hb : IsClosed ({b} : Set Y)) :
    CoreCompactSpace (WedgeAt X Y a b) ↔ CoreCompactSpace X ∧ CoreCompactSpace Y := by
  constructor
  · intro h
    exact ⟨coreCompactSpace_of_retract _ _ continuous_inl continuous_retractLeft
      (retractLeft_inl (x₀ := a) (y₀ := b)),
      coreCompactSpace_of_retract _ _ continuous_inr continuous_retractRight
        (retractRight_inr (x₀ := a) (y₀ := b))⟩
  rintro ⟨hX, hY⟩
  constructor
  intro U ho p hp
  have hl := ho.preimage continuous_inl
  have hr := ho.preimage continuous_inr
  cases p with
  | left x =>
    obtain ⟨V, hv, hx, hw⟩ := hX.exists_wayBelowOpen _ (hl.inter ha.isOpen_compl) x.val
      ⟨by simpa [inl_of_ne x.property], x.property⟩
    exact ⟨_, isOpen_image_inl_of_notMem hv (fun h ↦ (hw.1 h).2 rfl),
      ⟨x.val, hx, inl_of_ne x.property⟩, WayBelowOpen.mono subset_rfl
        (hw.image continuous_inl) (image_subset_iff.mpr inter_subset_left)⟩
  | right y =>
    obtain ⟨W, hw, hy, hw'⟩ := hY.exists_wayBelowOpen _ (hr.inter hb.isOpen_compl) y.val
      ⟨by simpa [inr_of_ne y.property], y.property⟩
    exact ⟨_, isOpen_image_inr_of_notMem hw (fun h ↦ (hw'.1 h).2 rfl),
      ⟨y.val, hy, inr_of_ne y.property⟩, WayBelowOpen.mono subset_rfl
        (hw'.image continuous_inr) (image_subset_iff.mpr inter_subset_left)⟩
  | glue =>
    obtain ⟨V, hv, hav, hv'⟩ := hX.exists_wayBelowOpen _ hl a (by simpa)
    obtain ⟨W, hw, hbw, hw'⟩ := hY.exists_wayBelowOpen _ hr b (by simpa)
    have h₁ := WayBelowOpen.mono subset_rfl (hv'.image continuous_inl)
      (image_preimage_subset _ U)
    have h₂ := WayBelowOpen.mono subset_rfl (hw'.image continuous_inr)
      (image_preimage_subset _ U)
    refine ⟨_, isOpen_union_image hv hw hav hbw, Or.inl ⟨a, hav, inl_base⟩,
      union_subset h₁.1 h₂.1, fun 𝒰 hopen hc ↦ ?_⟩
    obtain ⟨A, ha, hfa, hca⟩ := h₁.2 𝒰 hopen hc
    obtain ⟨B, hb, hfb, hcb⟩ := h₂.2 𝒰 hopen hc
    exact ⟨A ∪ B, union_subset ha hb, hfa.union hfb, by
      rw [sUnion_union]
      exact union_subset_union hca hcb⟩

end WedgeAt

/-- Core-compactness of a closed-point wedge is equivalent to that of both summands. -/
theorem ClosedPointWedge.coreCompactSpace_iff [hX : HasClosedPoint X] [hY : HasClosedPoint Y] :
    CoreCompactSpace (ClosedPointWedge X Y) ↔ CoreCompactSpace X ∧ CoreCompactSpace Y :=
  (Homeomorph.coreCompactSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.coreCompactSpace_iff (ClosedPointWedge.isClosed_canonicalBasepoint hX)
      (ClosedPointWedge.isClosed_canonicalBasepoint hY))

/-- The open inclusion in the one-point compactification reflects core-compactness. -/
theorem coreCompactSpace_of_onePoint (h : CoreCompactSpace (OnePoint X)) :
    CoreCompactSpace X :=
  coreCompactSpace_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe

/-- A closed compact enlargement of the complement of a neighbourhood of infinity
gives a compact neighbourhood inside it. -/
theorem coreCompactSpace_onePoint_of_enlargement [CoreCompactSpace X]
    (h : ∀ K : Set X, IsClosed K → IsCompact K →
      ∃ L : Set X, IsClosed L ∧ IsCompact L ∧ K ⊆ interior L) :
    CoreCompactSpace (OnePoint X) where
  exists_wayBelowOpen U ho p hp := by
    induction p using OnePoint.rec with
    | coe x =>
      obtain ⟨V, hv, hx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _
        (ho.preimage OnePoint.continuous_coe) x hp
      exact ⟨_, OnePoint.isOpen_image_coe.mpr hv, mem_image_of_mem _ hx,
        WayBelowOpen.mono subset_rfl (hw.image OnePoint.continuous_coe)
          (image_preimage_subset _ U)⟩
    | infty =>
      obtain ⟨hk, hkc⟩ := (OnePoint.isOpen_iff_of_mem hp).mp ho
      obtain ⟨L, hl, hlc, hsub⟩ := h _ hk hkc
      let i : X → OnePoint X := (↑)
      have hK : IsCompact (i '' interior L)ᶜ :=
        (OnePoint.isOpen_image_coe.mpr isOpen_interior).isClosed_compl.isCompact
      have hku : (i '' interior L)ᶜ ⊆ U := by
        intro q hq
        induction q using OnePoint.rec with
        | infty => exact hp
        | coe y =>
          by_contra hy
          exact hq ⟨y, hsub hy, rfl⟩
      have hvk : (i '' L)ᶜ ⊆ (i '' interior L)ᶜ :=
        compl_subset_compl.mpr (image_mono interior_subset)
      refine ⟨_, OnePoint.isOpen_compl_image_coe.mpr ⟨hl, hlc⟩,
        OnePoint.infty_notMem_image_coe, hvk.trans hku, fun 𝒰 hopen hc ↦ ?_⟩
      obtain ⟨ℱ, hsub, hfin, hcov⟩ := hK.elim_finite_subcover_image hopen
        (by simpa only [sUnion_eq_biUnion] using hku.trans hc)
      exact ⟨ℱ, hsub, hfin, hvk.trans (by simpa only [sUnion_eq_biUnion] using hcov)⟩

/-- Core-compactness passes to the one-point compactification of a compact space. -/
theorem coreCompactSpace_onePoint_of_compact [CompactSpace X] [CoreCompactSpace X] :
    CoreCompactSpace (OnePoint X) :=
  coreCompactSpace_onePoint_of_enlargement fun _ _ _ ↦
    ⟨univ, isClosed_univ, isCompact_univ, by simp⟩

/-- Core-compactness passes to the one-point compactification of a KC space. -/
theorem coreCompactSpace_onePoint_of_kc [KCSpace X] [CoreCompactSpace X] :
    CoreCompactSpace (OnePoint X) := by
  have : T1Space X := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  have : WellFilteredSpace X := wellFilteredSpace_of_kcSpace
  have : LocallyCompactSpace X := locallyCompactSpace_of_wellFiltered_of_coreCompact
  apply coreCompactSpace_onePoint_of_enlargement
  intro K _ hk
  obtain ⟨L, hl, hsub⟩ := exists_compact_superset hk
  exact ⟨L, KCSpace.isClosed_of_isCompact L hl, hl, hsub⟩

end TopologyByExample
