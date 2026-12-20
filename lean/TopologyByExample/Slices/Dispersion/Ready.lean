/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Ground
public import TopologyByExample.Slices.Dispersion.DirectTorsion
import TopologyByExample.Theorems.PolishSpacesAtlasBase

/-!
# Joining marked factors by direct wedges

A puncture away from the glued point leaves connected images of both
summands, still meeting at that point. The mark remains a Gδ point with
a neighbourhood contracting onto it. All fourteen remaining conditions
can therefore be combined repeatedly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.Pilot

open WedgeAt PilotBridge PolishSpaces

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}

/-- Both coordinate conditions together characterize the glued point. -/
theorem isGδ_glue (hx : IsGδ ({x} : Set X)) (hy : IsGδ ({y} : Set Y)) :
    IsGδ ({glue} : Set (WedgeAt X Y x y)) := by
  have he : ({glue} : Set (WedgeAt X Y x y)) = retractLeft ⁻¹' {x} ∩ retractRight ⁻¹' {y} := by
    ext z
    exact ⟨by rintro rfl; exact ⟨rfl, rfl⟩, fun h ↦ eq_of_coordinates h.1 h.2⟩
  rw [he]
  exact (hx.preimage continuous_retractLeft).inter (hy.preimage continuous_retractRight)

omit [TopologicalSpace Y] in
private theorem puncture_preimage [PreconnectedSpace X] (h : ∀ z, z ≠ x →
    IsPreconnected ({z}ᶜ : Set X)) {i : X → Y} (hi : Injective i) {p : Y} (hp : p ≠ i x) :
    IsPreconnected (i ⁻¹' {p}ᶜ) := by
  by_cases he : p ∈ range i
  · obtain ⟨z, rfl⟩ := he
    rw [preimage_compl, show i ⁻¹' {i z} = {z} by ext; exact hi.eq_iff]
    exact h z (fun e ↦ hp (congrArg i e))
  have hu : i ⁻¹' {p}ᶜ = univ :=
    eq_univ_of_forall fun z hz ↦ he ⟨z, hz⟩
  rw [hu]
  exact isPreconnected_univ

/-- A wedge of two connected spaces with no cuts away from their marks has
no cuts away from the glued point. -/
theorem puncture_wedge [PreconnectedSpace X] [PreconnectedSpace Y]
    (hx : ∀ z, z ≠ x → IsPreconnected ({z}ᶜ : Set X))
    (hy : ∀ z, z ≠ y → IsPreconnected ({z}ᶜ : Set Y))
    (p : WedgeAt X Y x y) (hp : p ≠ glue) : IsPreconnected ({p}ᶜ : Set (WedgeAt X Y x y)) := by
  have hl := puncture_preimage hx inl_injective (show p ≠ inl x by rwa [inl_base])
  have hr := puncture_preimage hy inr_injective (show p ≠ inr y by rwa [inr_base])
  have h := IsPreconnected.union glue
    (show glue ∈ inl '' (inl ⁻¹' {p}ᶜ) from ⟨x, by rw [mem_preimage, inl_base]; exact hp.symm,
      inl_base⟩)
    (show glue ∈ inr '' (inr ⁻¹' {p}ᶜ) from ⟨y, by rw [mem_preimage, inr_base]; exact hp.symm,
      inr_base⟩)
    (hl.image _ WedgeAt.continuous_inl.continuousOn)
    (hr.image _ WedgeAt.continuous_inr.continuousOn)
  rwa [image_preimage_eq_inter_range, image_preimage_eq_inter_range, ← inter_union_distrib_left,
    WedgeAt.range_inl_union_range_inr, inter_univ] at h

variable {a b z p g l m s c t h w A F a' b' z' p' g' l' m' s' c' t' h' w' A' F' : Prop}

/-- Marking the glued point retains all the input data with the signs
combined by conjunction. -/
theorem Ground.join (u : Ground x a b z p g l m s c t h w A F)
    (v : Ground y a' b' z' p' g' l' m' s' c' t' h' w' A' F') (hx : Pointed x) (hy : Pointed y) :
    Ground (glue : WedgeAt X Y x y) (a ∧ a') (b ∧ b') (z ∧ z') (p ∧ p') (g ∧ g')
      (l ∧ l') (m ∧ m') (s ∧ s') (c ∧ c') (t ∧ t') (h ∧ h') (w ∧ w') (A ∧ A') (F ∧ F') := by
  have := u.t1
  have := v.t1
  have hX : IsClosed ({x} : Set X) := isClosed_singleton
  have hY : IsClosed ({y} : Set Y) := isClosed_singleton
  have ht₁ := (WedgeAt.t1Space_iff hX hY).mpr ⟨u.t1, v.t1⟩
  obtain ⟨hu, -, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw, hf⟩ := u.part
  obtain ⟨hv, -, ka, kb, kz, kp, kg, -, km, ks, kc, kt, kh, kw, kf⟩ := v.part
  refine ⟨?_, ht₁, isGδ_glue u.site v.site, puncture_wedge u.away v.away,
    (wedge_local_iff hX hY).trans (and_congr u.localArcs v.localArcs),
    (wedge_arc_iff hX hY).trans (and_congr u.arcs v.arcs)⟩
  exact ⟨WedgeAt.preconnectedSpace_iff.mpr ⟨hu, hv⟩, ⟨glue, isClosed_singleton⟩,
    (wedge_alpha_iff hX hY).trans (and_congr ha ka),
    (wedge_baire_iff hX hY).trans (and_congr hb kb),
    (wedge_countableDimensional_iff hX hY).trans (and_congr hz kz),
    (wedge_pi_iff hX hY).trans (and_congr hp kp),
    (PilotDirect.finitelyGeneratedHomology_iff hx hy).trans (and_congr hg kg),
    iff_false_intro fun q ↦ hd.mp ((wedgeAt_hasCountableDispersionSet_iff hX hY).mp q).1,
    (PilotDirect.semiContractible_iff hx hy).trans (and_congr hm km),
    (wedge_strong_iff hX hY).trans (and_congr hs ks),
    (wedge_subpara_iff hX hY).trans (and_congr hc kc),
    (PilotDirect.torsionFree_iff hx hy).trans (and_congr ht kt),
    (PilotDirect.trivialFirstHomology_iff hx hy).trans (and_congr hh kh),
    (wedge_weight_iff hX hY).trans (and_congr hw kw),
    wedgeAt_fixedPointProperty_iff.trans (and_congr hf kf)⟩

/-- A direct wedge is ready for another direct wedge at its marked point. -/
theorem Ready.join (u : Ready a b z p g l m s c t h w A F)
    (v : Ready a' b' z' p' g' l' m' s' c' t' h' w' A' F') :
    Ready (a ∧ a') (b ∧ b') (z ∧ z') (p ∧ p') (g ∧ g') (l ∧ l') (m ∧ m')
      (s ∧ s') (c ∧ c') (t ∧ t') (h ∧ h') (w ∧ w') (A ∧ A') (F ∧ F') := by
  obtain ⟨X, _, x, hu, hx⟩ := u
  obtain ⟨Y, _, y, hv, hy⟩ := v
  have := hu.t1
  have := hv.t1
  exact ⟨WedgeAt X Y x y, inferInstance, glue, hu.join hv hx hy, PilotDirect.good_glue hx hy⟩

end TopologyByExample.Pilot
