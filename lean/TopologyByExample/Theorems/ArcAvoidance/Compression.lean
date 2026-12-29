/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAvoidance.Pinch
public import TopologyByExample.Theorems.ArcAvoidance.Axis
public import TopologyByExample.Theorems.FixedPointCompactExtension
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compressing parallel families towards finitely many axes

The final compression need not be one-to-one. Any open neighbourhood
of the compressed family already contains the whole moving compactum
at some earlier stage, when the change is still a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.ArcAvoidance
local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {C Q : Set V}
  {O : Set X} {ε : ℝ} {K : Set ℝ}

private theorem before_limit {U : Set V} (ho : IsOpen U) (hc : IsCompact C)
    {f : ℝ → ℝ} (hf : Continuous f) {δ : ℝ} (hu : MapsTo (pinch Q δ f 1) C U) :
    ∃ t ∈ Ico (0 : ℝ) 1, MapsTo (pinch Q δ f t) C U := by
  have h : ∀ᶠ t in 𝓝 (1 : ℝ), ∀ x ∈ C, pinch Q δ f t x ∈ U := by
    apply hc.eventually_forall_of_forall_eventually
    intro x hx
    exact (pinch_continuous Q δ hf).continuousAt.eventually (ho.mem_nhds (hu hx))
  obtain ⟨t, ⟨ht, ht'⟩, hs⟩ := ((eventually_mem_nhdsWithin.and
    ((lt_mem_nhds (zero_lt_one : (0 : ℝ) < 1)).filter_mono nhdsWithin_le_nhds)).and
    (h.filter_mono (nhdsWithin_le_nhds (s := Iio 1)))).exists
  exact ⟨t, ⟨le_of_lt ht', ht⟩, fun _ hx ↦ hs _ hx⟩

theorem compress (he : IsOpenEmbedding e) (ho : IsOpen O) (hq : IsCompact Q)
    (hs : Q ⊆ e ⁻¹' O) (hc : IsCompact C) (hsub : C ⊆ Q)
    (hk : IsCompact K) (hK : interior K = ∅)
    (ha : ∀ x ∈ C, x.1 ∈ K ∧ x.2.1 = 0) (hε : 0 < ε) :
    ∃ (A : Set X) (S : Set ℝ), IsCompact A ∧ A ⊆ O ∧ S.Finite ∧
      (∀ x ∈ A, ∃ s ∈ S, ∃ z : ℝ, x = e (s, 0, z)) ∧
      ∀ U : Set X, IsOpen U → A ⊆ U → ∃ H ∈ Isotopy.supportedIn O,
        (∀ t x, dist (H.map t x) x < ε) ∧ MapsTo (H.map 1) (e '' C) U := by
  rcases Q.eq_empty_or_nonempty with rfl | hn
  · have h : C = ∅ := eq_empty_of_subset_empty hsub
    exact ⟨∅, ∅, isCompact_empty, empty_subset _, finite_empty, by simp, fun _ _ _ ↦
      ⟨_, Isotopy.refl_mem_supportedIn _, fun _ x ↦ (dist_self x).trans_lt hε, by simp [h, MapsTo]⟩⟩
  obtain ⟨r, hr, hO⟩ := hq.exists_cthickening_subset_open (ho.preimage he.continuous) hs
  obtain ⟨η, hη, hL⟩ := extend_small_isotopy he
    (show IsCompact (cthickening r Q) from hq.cthickening) hε
  obtain ⟨δ, hδ, h'⟩ := exists_between (lt_min hr hη)
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp h'
  obtain ⟨f, hf, hm, hd, hfin⟩ := plateau hk hK hδ
  let g := e ∘ pinch Q δ f 1
  have hg : Continuous g := he.continuous.comp
    ((pinch_continuous Q δ hf).comp (continuous_const.prodMk continuous_id))
  refine ⟨g '' C, f '' K, hc.image hg, image_subset_iff.mpr ?_, hfin, ?_, fun U hu hU ↦ ?_⟩
  · intro x hx
    exact hO (mem_cthickening_of_dist_le _ x _ _ (hsub hx)
      ((pinch_dist Q hd (right_mem_Icc.mpr zero_le_one) x).trans h₁.le))
  · rintro _ ⟨x, hx, rfl⟩
    refine ⟨_, mem_image_of_mem f (ha x hx).1, x.2.2, ?_⟩
    rw [show g x = e (pinch Q δ f 1 x) from rfl, pinch_end hd (hsub hx)]
    exact congrArg e (Prod.ext rfl (Prod.ext (ha x hx).2 rfl))
  obtain ⟨t, ht, htu⟩ := before_limit (hu.preimage he.continuous) hc hf
    (Q := Q) (δ := δ) (fun _ hx ↦ hU (mem_image_of_mem g hx))
  obtain ⟨J, hj, hsmall, hJ⟩ := pinch_motion hn hf hm hd ht
  obtain ⟨H, hH, Hsmall, He⟩ := hL J
    (fun u x hx ↦ hj u x (fun h ↦ hx (cthickening_mono h₁.le Q h)))
    (fun u x ↦ (hsmall u x).trans_lt h₂)
  refine ⟨H, fun u x hx ↦ hH u x (fun h ↦ hx (image_subset_iff.mpr hO h)), Hsmall, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  rw [He, hJ]
  exact htu hx

end TopologyByExample.FixedPointIndex.ArcAvoidance
