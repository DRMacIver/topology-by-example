/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAvoidance.Steer
public import TopologyByExample.Theorems.ArcAvoidance.Lift
public import TopologyByExample.Theorems.FixedPointPlanarPatch
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Disjoining an axis and an embedded line in three dimensions

Work inside a compact product tube in the prescribed patch.
Pick a new first coordinate, select a transverse displacement and
lift it to an ambient isotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.ArcAvoidance

variable {X : Type} [MetricSpace X] {e : ℝ × ℂ → X} {b : ℝ → X}
  {C : Set ℝ} {B O : Set X} {ε : ℝ}

private theorem tube (he : Continuous e) (hc : IsCompact C) (ho : IsOpen O)
    (hs : ∀ t ∈ C, e (t, 0) ∈ O) :
    ∃ W : Set ℝ, IsCompact W ∧ C ⊆ interior W ∧ ∃ r : ℝ, 0 < r ∧
      e '' (W ×ˢ closedBall (0 : ℂ) r) ⊆ O := by
  have ht : C ×ˢ {(0 : ℂ)} ⊆ e ⁻¹' O := by
    rintro ⟨t,z⟩ ⟨ht,hz⟩
    obtain rfl : z = 0 := hz
    exact hs t ht
  obtain ⟨U,V,hu,hv,hs,hv₀,h⟩ :=
    generalized_tube_lemma hc isCompact_singleton (ho.preimage he) ht
  obtain ⟨δ,hδ,hd⟩ := hc.exists_cthickening_subset_open hu hs
  obtain ⟨r,hr,hr'⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (hv.mem_nhds
    (singleton_subset_iff.mp hv₀))
  exact ⟨_,hc.cthickening,(self_subset_thickening hδ C).trans
    (thickening_subset_interior_cthickening δ C),r,hr, image_subset_iff.mpr
      ((prod_mono hd hr').trans h)⟩

private theorem move (he : IsOpenEmbedding e) (hb : IsEmbedding b) (hc : IsCompact C)
    (hB : IsCompact B) (hbr : B ⊆ range b) (ho : IsOpen O)
    (hs : ∀ t ∈ C, e (t, 0) ∈ O) (hε : 0 < ε) :
    ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ s ∈ C, H.map 1 (e (s, 0)) ∉ B := by
  have : TietzeExtension.{0,0} ℂ :=
    TietzeExtension.of_homeo Complex.equivRealProdCLM.toHomeomorph
  obtain ⟨f,hf,hf₀,ht⟩ := direction he hb
  obtain ⟨W,hw,hsw,r,hr,hsub⟩ := tube hf.continuous hc ho (fun t h ↦ (hf₀ t).symm ▸ hs t h)
  obtain ⟨δ,hδ,hd⟩ := extend_small_isotopy hf (hw.prod (isCompact_closedBall _ r)) hε
  have ht' (t : ℝ) : IsTotallyDisconnected {z | f (t,z) ∈ B} :=
    fun A h ↦ ht t A (fun _ hx ↦ hbr (h hx))
  obtain ⟨u,hu,hb,hs,hm⟩ := steer hf.continuous hB.isClosed ht' hc hw hsw
    (lt_min (half_pos hr) hδ)
  obtain ⟨J,hJ,hJd,hJf⟩ := lift hu hs hr hδ hb
  obtain ⟨H,hH,hHd,hHe⟩ := hd J hJ hJd
  refine ⟨H,fun t x hx ↦ hH t x (fun h ↦ hx (hsub h)),hHd,fun s h ↦ ?_⟩
  rw [← hf₀ s,hHe,hJf]
  exact hm s h

/-- A compact portion of a chart axis can be moved off a compact subset
of any embedded line by an arbitrarily small isotopy. -/
theorem separate (he : IsOpenEmbedding e) (hb : IsEmbedding b) (hc : IsCompact C)
    (hB : IsCompact B) (hbr : B ⊆ range b) (ho : IsOpen O)
    (hs : (fun s ↦ e (s, 0)) '' C ∩ B ⊆ O) (hε : 0 < ε) :
    ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
      Disjoint (H.map 1 '' ((fun s ↦ e (s, 0)) '' C)) B := by
  have h : Continuous fun t ↦ e (t, 0) := he.continuous.comp (continuous_id.prodMk continuous_const)
  obtain ⟨Q,r,hq,hsub,hr,hnear⟩ := contact_patch h hB hc ho (by rwa [inter_comm])
  obtain ⟨H,hH,hd,hm⟩ := move he hb (hc.inter hq) hB hbr ho (fun _ hx ↦ hsub hx.2) (lt_min hε hr)
  refine ⟨H,hH,fun t x ↦ (lt_min_iff.mp (hd t x)).1, disjoint_left.mpr ?_⟩
  rintro _ ⟨_,⟨s,hs,rfl⟩,rfl⟩ hy
  have hs' := hnear _ hy s hs ((dist_comm _ _).trans_lt (lt_min_iff.mp (hd 1 (e (s, 0)))).2)
  exact hm s ⟨hs,interior_subset hs'⟩ hy

assert_standard_axioms separate

end TopologyByExample.FixedPointIndex.ArcAvoidance
