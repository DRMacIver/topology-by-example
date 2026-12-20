/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Cone
import all TopologyByExample.Slices.Dispersion.BridgeArcs
import TopologyByExample.Theorems.TinyBundle007

/-!
# Arcs and punctures in the two-exception cone

A positive strip is a product, while a segment along a ray connects the
apex to any positive endpoint. The open positive cylinder stays connected
after a deletion and is dense in the remaining space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotCone

open UniformCone Pilot PilotBridge

private theorem arc_of_embedding {X : Type} [TopologicalSpace X] {U : Set Space}
    {f : X → Space} (hf : IsEmbedding f) (ha : ArcConnectedSpace X)
    (hr : ∀ x, f x ∈ U) (a b : X) (hne : f a ≠ f b) : ArcIn U (f a) (f b) := by
  obtain ⟨p, hp⟩ := ha.exists_arc a b (fun h ↦ hne (congrArg f h))
  exact ⟨p.map hf.continuous, hf.comp hp, fun t ↦ hr (p t)⟩

private theorem from_apex {ε : ℝ} (p : Base × ConeHeight)
    (h : height (of p) < ε) :
    ArcIn {z : Space | height z < ε} apex (of p) := by
  let J := Icc (0 : ℝ) 1 ∩ Iio ε
  have hj : InjectivelyPathConnectedSpace J :=
    injectivelyPathConnectedSpace_of_convex ((convex_Icc _ _).inter (convex_Iio _))
  let f : J → Space := radial p.1 ∘ inclusion (s := J) inter_subset_left
  have hf : IsEmbedding f := (embedding_radial _).comp (IsEmbedding.inclusion _)
  let a : J := ⟨0, unitInterval.zero_mem, p.2.property.1.trans h⟩
  let b : J := ⟨p.2.val, ⟨p.2.property.1.le, p.2.property.2⟩, h⟩
  have hfa : f a = apex := radial_zero _
  have hfb : f b = of p := radial_altitude p
  have hh : ∀ x, f x ∈ {z : Space | height z < ε} := by
    intro x
    change height (radial _ _) < ε
    rw [height_radial]
    exact x.property.2
  have he := arc_of_embedding hf inferInstance hh a b
    (fun h ↦ of_ne_apex p (hfb.symm.trans (h.symm.trans hfa)))
  rwa [hfa, hfb] at he

/-- Every upper bound on height cuts out an arc-connected open strip. -/
theorem arcs_strip (ε : ℝ) : ArcConnectedSpace {z : Space | height z < ε} := by
  apply (arcs_iff _).mpr
  rintro (_ | p) hp (_ | q) hq hn
  · exact (hn rfl).elim
  · exact from_apex q hq
  · exact arcIn_symm (from_apex p hp)
  let J := Ioc (0 : ℝ) 1 ∩ Iio ε
  have hj : InjectivelyPathConnectedSpace J :=
    injectivelyPathConnectedSpace_of_convex ((convex_Ioc _ _).inter (convex_Iio _))
  let f : Base × J → Space :=
    of ∘ Prod.map id (inclusion (s := J) inter_subset_left)
  have hf : IsEmbedding f := isOpenEmbedding_of.isEmbedding.comp
    (IsEmbedding.id.prodMap (IsEmbedding.inclusion _))
  have hbase : ArcConnectedSpace Base := PilotCorner.arcConnectedSpace (by intro h; cases h)
  exact arc_of_embedding (U := {z | height z < ε}) hf (arcs_prod hbase inferInstance)
    (fun z ↦ z.2.property.2) (p.1, ⟨_, p.2.property, hp⟩) (q.1, ⟨_, q.2.property, hq⟩) hn

/-- The whole cone is arc connected. -/
theorem arcConnectedSpace : ArcConnectedSpace Space := by
  have he : {z : Space | height z < 2} = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    exact lt_of_le_of_lt (altitude z).property.2 one_lt_two
  exact arcs_univ_iff.mp (he ▸ arcs_strip 2)

/-- Use strips at the apex and product neighbourhoods elsewhere. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace Space := by
  constructor
  rintro (_ | p) U hu hx
  · obtain ⟨ε, hε, hs⟩ := exists_strip_subset (hu.mem_nhds hx)
    exact ⟨_, isOpen_lt continuous_height continuous_const, hε, hs, arcs_strip ε⟩
  have : LocallyInjectivelyPathConnectedSpace ConeHeight :=
    locallyInjectivelyPathConnectedSpace_of_convex (convex_Ioc _ _)
  have h := local_arcs_prod (PilotCorner.locallyArcConnectedSpace .double)
    (inferInstance : LocallyArcConnectedSpace ConeHeight)
  obtain ⟨V, hv, hm, hs, ha⟩ := h.exists_open p _ (hu.preimage continuous_of) hx
  exact ⟨_, isOpen_image_of hv, mem_image_of_mem _ hm, image_subset_iff.mpr hs,
    arcConnectedSpace_of_homeomorph (isOpenEmbedding_of.isEmbedding.homeomorphImage V) ha⟩

/-- The positive cylinder is dense in the cone. -/
theorem dense_of : DenseRange (of : Base × ConeHeight → Space) := by
  rintro (_ | p)
  · apply mem_closure_iff.mpr
    intro U hu hx
    obtain ⟨ε, hε, hs⟩ := exists_strip_subset (hu.mem_nhds hx)
    obtain ⟨u, hu, hu'⟩ := exists_between (lt_min hε zero_lt_one)
    exact ⟨_, hs (show height (of (PilotCorner.up .double 0, ⟨u, hu,
      (hu'.trans_le (min_le_right _ _)).le⟩)) < ε from hu'.trans_le (min_le_left _ _)),
      mem_range_self _⟩
  exact subset_closure (mem_range_self p)

/-- Deleting a point leaves a connected dense part of the positive cylinder. -/
theorem not_hasCutPoint : ¬HasCutPoint Space := by
  have : PathConnectedSpace Base := PilotCorner.pathConnectedSpace .double
  have : Nontrivial Base := ⟨_, _, (WithTopology.toTopology_injective (PilotCorner.topology
    .double)).ne zero_ne_one⟩
  have : PreconnectedSpace ConeHeight :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioc
  have : Nontrivial ConeHeight := by
    obtain ⟨u, hu, hu'⟩ := exists_between (zero_lt_one : (0 : ℝ) < 1)
    exact ⟨⟨u, hu, hu'.le⟩, ⟨1, zero_lt_one, le_rfl⟩, fun h ↦ hu'.ne (congrArg Subtype.val h)⟩
  intro h
  obtain ⟨z, hz⟩ := h.exists_point
  apply hz
  have hp : IsPreconnected (of ⁻¹' ({z}ᶜ : Set Space)) := by
    cases z with
    | none =>
      have he : of ⁻¹' ({apex}ᶜ : Set Space) = univ :=
        eq_univ_of_forall fun x ↦ of_ne_apex x
      exact he.symm ▸ isPreconnected_univ
    | some p =>
      change IsPreconnected (of ⁻¹' ({of p}ᶜ : Set Space))
      rw [preimage_compl, ← image_singleton, of_injective.preimage_image]
      exact preconnected_punctured_prod p
  apply (hp.image _ continuous_of.continuousOn).subset_closure (image_preimage_subset _ _)
  rw [image_preimage_eq_inter_range]
  exact fun x hx ↦ isOpen_compl_singleton.inter_closure ⟨hx, dense_of x⟩

end TopologyByExample.PilotCone
