/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Free
import TopologyByExample.Theorems.FixedPointAvoidance
import Mathlib.Analysis.Complex.Basic

/-!
# Removing initial contacts without changing the fixed points

An arbitrarily small motion inside a compact part of the free
patch separates two chart lines. The compact support gives
a positive displacement bound for the inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation

open ArcAvoidance Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {A C U : Set X} {f : X ≃ₜ X}

theorem supported_maps {J : Isotopy X} (h : Supported J U) : MapsTo (J.map 1) U U := by
  obtain ⟨A, -, hA, hj⟩ := h
  exact Isotopy.mapsTo_supportedIn (H := J) (O := U)
    (fun t z hz ↦ hj t z fun hm ↦ hz (hA hm)) 1

theorem on_axis (he : IsOpenEmbedding e) (S : Set ℝ) :
    OnAxis ((fun s ↦ e (s, 0)) '' S) := by
  let w := (Homeomorph.refl ℝ).prodCongr Complex.equivRealProdCLM.toHomeomorph
  refine ⟨e ∘ w, he.comp w.isOpenEmbedding, ?_⟩
  rintro _ ⟨s, _, rfl⟩
  refine ⟨s, congrArg e ?_⟩
  change (s, (0 : ℂ).re, (0 : ℂ).im) = (s, 0)
  simp

/-- Separate the compacta by postcomposition, preserving the fixed set. -/
theorem clear_first [CompactSpace X] (hu : IsOpen U) (hf : ∀ x ∈ U, f x ≠ x)
    (ha : IsCompact A) (hc : IsCompact C) (ha' : OnAxis A) (hc' : OnAxis C)
    (hs : A ∩ C ⊆ U) :
    ∃ J : Isotopy X, Supported J U ∧ Disjoint (J.map 1 '' A) C ∧
      ∀ x, J.map 1 (f x) = x ↔ f x = x := by
  obtain ⟨W, hw, hA, hcl, hk⟩ := exists_open_between_and_isCompact_closure
    (ha.inter hc) hu hs
  obtain ⟨δ, hδ, hgap⟩ := displacement_gap hk f.symm.continuous
    (fun x hx he ↦ hf x (hcl hx) (f.symm_apply_eq.mp he).symm)
  obtain ⟨J, hj, hd, hjc⟩ := ha'.separablePair ha hc hc' (.refl X) (.refl X) hw
    (by simpa using hA) hδ
  refine ⟨J, ⟨closure W, hk, hcl, fun t x hx ↦ hj t x fun h ↦ hx (subset_closure h)⟩,
    by simpa using hjc, fun x ↦ ?_⟩
  by_cases hx : f x ∈ W
  · refine iff_of_false (fun he ↦ ?_) fun he ↦ hf _ (hcl (subset_closure hx)) (congrArg f he)
    have h := hd 1 (f x)
    rw [he] at h
    exact h.not_ge (by simpa using hgap _ (subset_closure hx))
  rw [hj _ _ hx]

end TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation
