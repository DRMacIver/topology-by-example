/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenFibres
public import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# Fibre actions in the compact-open topology

An automorphism of the fibre acts simultaneously at all points of the
patch. The induced topology on these actions is the compact-open topology
on the homeomorphism group of the fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenFibres

open OpenExtension HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {U : Set X}

private abbrev H (Y : Type*) [TopologicalSpace Y] := Y ≃ₜ Y

private def act (U : Set X) (e : H Y) (p : Space U Y) : Space U Y :=
  ⟨(p.val.1, openExtensionLift e p.val.2), by
    have he : openExtensionLift e p.val.2 = point ↔ p.val.2 = point :=
      (openExtensionLift e).injective.eq_iff (b := point)
    exact (not_congr he).trans p.property⟩

private theorem continuous_act (e : H Y) : Continuous (act U e) :=
  (continuous_subtypeVal.fst.prodMk
    ((openExtensionLift e).continuous.comp continuous_subtypeVal.snd)).subtype_mk _

private def extend (U : Set X) (e : H Y) : H (Space U Y) where
  toFun := act U e
  invFun := act U e.symm
  left_inv p := Subtype.ext (Prod.ext rfl ((openExtensionLift e).symm_apply_apply p.val.2))
  right_inv p := Subtype.ext (Prod.ext rfl ((openExtensionLift e).apply_symm_apply p.val.2))
  continuous_toFun := continuous_act _
  continuous_invFun := continuous_act _

private theorem continuous_lift :
    let : TopologicalSpace (H Y) := compactOpenHomeoTopology Y
    Continuous (fun e : H Y ↦ (openExtensionLift e).toContinuousMap) := by
  let : TopologicalSpace (H Y) := compactOpenHomeoTopology Y
  refine continuous_iff_continuousAt.mpr fun e ↦
    ContinuousMap.tendsto_nhds_compactOpen.mpr fun K hk B hb h ↦ ?_
  by_cases hp : point ∈ B
  · rw [hb.2 hp]
    exact Eventually.of_forall fun _ _ _ ↦ trivial
  have ht : OpenExtension.some '' (OpenExtension.some ⁻¹' K) = K :=
    image_some_preimage_some (fun h' ↦ hp (h h'))
  have hc : IsCompact (OpenExtension.some ⁻¹' K) :=
    isOpenEmbedding_some.isInducing.isCompact_iff.mpr (ht.symm ▸ hk)
  have he : MapsTo e.toContinuousMap (OpenExtension.some ⁻¹' K) (OpenExtension.some ⁻¹' B) :=
    fun _ hx ↦ h hx
  have hh : Continuous (Homeomorph.toContinuousMap : H Y → C(Y, Y)) := continuous_induced_dom
  filter_upwards [(hh.continuousAt (x := e)).eventually
    (ContinuousMap.eventually_mapsTo hc hb.1 he)] with f hf
  rw [← ht]
  rintro _ ⟨x, hx, rfl⟩
  exact hf hx

private theorem continuous_extend [T2Space X] [T2Space Y] :
    let : TopologicalSpace (H Y) := compactOpenHomeoTopology Y
    let : TopologicalSpace (H (Space U Y)) := compactOpenHomeoTopology (Space U Y)
    Continuous (extend U (Y := Y)) := by
  let : TopologicalSpace (H Y) := compactOpenHomeoTopology Y
  let val : C(Space U Y, X × OpenExtension Y) := ⟨Subtype.val, continuous_subtypeVal⟩
  let fst : C(Space U Y, X) := ⟨fun p ↦ p.val.1, continuous_subtypeVal.fst⟩
  let snd : C(Space U Y, OpenExtension Y) := ⟨fun p ↦ p.val.2, continuous_subtypeVal.snd⟩
  refine continuous_induced_rng.mpr ?_
  exact (ContinuousMap.isInducing_postcomp val
    IsEmbedding.subtypeVal.isInducing).continuous_iff.mpr
    (ContinuousMap.continuous_prodMk'.comp ((continuous_const (y := fst)).prodMk
      ((ContinuousMap.continuous_precomp snd).comp continuous_lift)))

private theorem restrict {Z : Type*} [TopologicalSpace Z] {x : X} (hx : x ∈ U) (f : Z → H Y) :
    let : TopologicalSpace (H Y) := compactOpenHomeoTopology Y
    let : TopologicalSpace (H (Space U Y)) := compactOpenHomeoTopology (Space U Y)
    Continuous (extend U ∘ f) → Continuous f := by
  dsimp only
  intro h
  let inc : C(Y, Space U Y) :=
    ⟨fibre hx, (continuous_const.prodMk continuous_some).subtype_mk _⟩
  let snd : C(Space U Y, OpenExtension Y) := ⟨fun p ↦ p.val.2, continuous_subtypeVal.snd⟩
  let inj : C(Y, OpenExtension Y) := ⟨OpenExtension.some, continuous_some⟩
  refine continuous_induced_rng.mpr ?_
  exact (ContinuousMap.isInducing_postcomp inj isOpenEmbedding_some.isInducing).continuous_iff.mpr
    ((ContinuousMap.continuous_postcomp snd).comp
      ((ContinuousMap.continuous_precomp inc).comp (continuous_induced_rng.mp h)))

/-- Continuous composition and inversion restrict to the fibre actions. -/
public theorem reflects [T2Space X] [T2Space Y] (hu : U.Nonempty)
    (h : CompactOpenHomeoGroup (Space U Y)) : CompactOpenHomeoGroup Y := by
  obtain ⟨x, hx⟩ := hu
  let : TopologicalSpace (H Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (H (Space U Y)) := compactOpenHomeoTopology (Space U Y)
  have hc : Continuous (extend U (Y := Y)) := continuous_extend
  constructor
  · apply restrict hx
    have he : (fun p : H Y × H Y ↦ extend U (p.1.trans p.2)) =
        fun p ↦ (extend U p.1).trans (extend U p.2) := by
      funext p
      apply Homeomorph.ext
      rintro ⟨⟨z, y⟩, hy⟩
      cases y <;> rfl
    rw [Function.comp_def, he]
    exact h.continuous_comp.comp ((hc.comp continuous_fst).prodMk (hc.comp continuous_snd))
  · apply restrict hx
    exact h.continuous_symm.comp hc

end TopologyByExample.OpenFibres
