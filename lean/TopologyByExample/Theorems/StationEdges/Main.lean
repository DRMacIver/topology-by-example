/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationEdges.Both
public import TopologyByExample.Theorems.PairCancellation.Axis
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Affine chart returns at finitely many stations

On a compact planar panel, adjust the target chart by a small change
supported near the contacts. If the first coordinate of either point of
a contact belongs to the prescribed finite set, the new chart expression
has an affine germ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Metric Filter Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three
open Stations

variable {X : Type} [MetricSpace X] [CompactSpace X]
    {e : Space → X} {f : X ≃ₜ X} {D U : Set Space} {A : Set ℝ} {ε : ℝ}

/-- Simultaneously make the coordinate return affine at contacts with
finitely many chosen station lines on either side of a compact panel. -/
theorem affine_stations (he : IsOpenEmbedding e)
    (hd : IsCompact D) (hp : ∀ x ∈ D, x.2.1 = 0) (hu : IsOpen U)
    (hs : ∀ x ∈ D, ∀ y ∈ D, f (e x) = e y → x ∈ U ∧ y ∈ U)
    (hc : ∀ x ∈ D, ∀ y ∈ D, f (e x) = e y → ChartGerm e f x)
    (ha : A.Finite) (hε : 0 < ε) :
    ∃ L : Space ≃ₜ Space, Inside L U ∧ (∀ p, dist (L p) p < ε) ∧
      ∀ x ∈ D, ∀ y ∈ D, f (e x) = e (L y) → x.1 ∈ A ∨ y.1 ∈ A →
        ∃ (F : Space →ₗ[ℝ] Space) (b : Space), ∀ᶠ t in 𝓝 x, f (e t) = e (L (F t + b)) := by
  let R := frame ⁻¹' D
  let a := f ∘ e ∘ frame
  let b := e ∘ frame
  have hb : IsOpenEmbedding b := he.comp frame.isOpenEmbedding
  have hf : IsOpenEmbedding a := f.isOpenEmbedding.comp hb
  have hR : IsCompact R := frame.isCompact_preimage.mpr hd
  have hr (x) (hx : x ∈ R) : x.2 = 0 := hp (frame x) hx
  have ht (x) (hx : x ∈ R) (y) (hy : y ∈ R) (heq : a x = b y) :
      a x ∈ e '' U ∧ Stations.Model a b x := by
    obtain ⟨-, h⟩ := hs _ hx _ hy heq
    exact ⟨⟨frame y, h, heq.symm⟩, model_in_frame (hc _ hx _ hy heq)⟩
  obtain ⟨O, hO, ho⟩ := region_of_contacts hf hb hR (he.isOpenMap _ hu) ht
  obtain ⟨δ, hδ, hδ'⟩ := restrict_control he isClosed_closure.isCompact ho hε
  let s (x : P) := x.1 0
  let K := R ∩ s ⁻¹' A
  have hsc : Continuous s := by unfold s; fun_prop
  have hk : IsCompact K := hR.inter_right (ha.isClosed.preimage hsc)
  have hl : Lines K :=
    ⟨fun x hx ↦ hr x hx.1, ha.subset (image_subset_iff.mpr (fun x hx ↦ hx.2))⟩
  obtain ⟨G, hg, hdist, hG⟩ := both hf hb hk hl hR hr inter_subset_left hO hδ
  have hg' (p : X) : dist (G.symm p) p < δ := by
    have h := hdist (G.symm p)
    rwa [Homeomorph.apply_symm_apply, dist_comm] at h
  obtain ⟨L, hL, hLd, hl⟩ := hδ' _ (hg.symm.mono subset_closure) hg'
  refine ⟨L, hL, hLd, fun x hx y hy hxy hmem ↦ ?_⟩
  have hx' : frame.symm x ∈ R := by rwa [mem_preimage, Homeomorph.apply_symm_apply]
  have hy' : frame.symm y ∈ R := by rwa [mem_preimage, Homeomorph.apply_symm_apply]
  have heq : G (a (frame.symm x)) = b (frame.symm y) := by
    apply G.eq_symm_apply.mp
    simp only [a, b, comp_apply, Homeomorph.apply_symm_apply, hl, hxy]
  have hm : frame.symm x ∈ K ∨ frame.symm y ∈ K :=
    hmem.imp (fun h ↦ ⟨hx', h⟩) (fun h ↦ ⟨hy', h⟩)
  obtain ⟨F, c, hc⟩ := affine_in_frame (G := G) (f := f) (e := e) (z := x)
    (hG _ hx' _ hy' heq hm)
  refine ⟨F, c, hc.mono fun t ht ↦ ?_⟩
  exact (G.eq_symm_apply.mpr ht).trans (hl _)

assert_standard_axioms affine_stations

end TopologyByExample.FixedPointIndex.Cancellation.Three
