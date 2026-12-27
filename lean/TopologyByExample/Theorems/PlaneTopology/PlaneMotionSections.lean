/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlaneMotions
public import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Topology.Perfect

/-!
# Intersecting a holomorphic graph with a moving set

On a connected parameter domain, a holomorphic function can meet
a holomorphically moving totally disconnected set on a nontrivial
connected set only by following one fixed label throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample.IsPlaneMotion

variable {U K A : Set ℂ} {H : ℂ → ℂ ≃ₜ ℂ} {g : ℂ → ℂ} {c : ℂ}

/-- The label of a section of a moving totally disconnected set
is constant along any connected subset of its domain. -/
theorem exists_label_of_preconnected (h : IsPlaneMotion U c H)
    (hk : IsTotallyDisconnected K) (ha : IsConnected A) (hs : A ⊆ U)
    (hg : ContinuousOn g A) (he : ∀ b ∈ A, g b ∈ H b '' K) :
    ∃ z ∈ K, ∀ b ∈ A, g b = H b z := by
  let f (b : ℂ) := (H b).symm (g b)
  have hf : ContinuousOn f A := h.continuousOn_symm.comp
    (continuousOn_id.prodMk hg) (fun b hb ↦ ⟨hs hb, mem_univ _⟩)
  have hfk (b) (hb : b ∈ A) : f b ∈ K := by
    obtain ⟨z, hz, heq⟩ := he b hb
    simpa only [f, ← heq, Homeomorph.symm_apply_apply] using hz
  have hsub := hk _ (image_subset_iff.mpr (show MapsTo f A K from fun _ hb ↦ hfk _ hb))
    (ha.isPreconnected.image f hf)
  obtain ⟨a, ha'⟩ := ha.nonempty
  refine ⟨f a, hfk a ha', fun b hb ↦ ?_⟩
  rw [hsub (mem_image_of_mem f ha') (mem_image_of_mem f hb)]
  exact ((H b).apply_symm_apply (g b)).symm

/-- Agreement with a moving label on a nondegenerate connected
subset forces agreement everywhere on the parameter domain. -/
theorem exists_global_label_of_preconnected (h : IsPlaneMotion U c H)
    (ho : IsOpen U) (hu : IsPreconnected U) (hk : IsTotallyDisconnected K)
    (hg : DifferentiableOn ℂ g U) (ha : IsPreconnected A) (hn : A.Nontrivial)
    (hs : A ⊆ U) (he : ∀ b ∈ A, g b ∈ H b '' K) :
    ∃ z ∈ K, ∀ b ∈ U, g b = H b z := by
  obtain ⟨z, hz, hgz⟩ := h.exists_label_of_preconnected hk ⟨hn.nonempty, ha⟩ hs
    (hg.continuousOn.mono hs) he
  obtain ⟨a, ha'⟩ := hn.nonempty
  refine ⟨z, hz, fun b hb ↦ (hg.analyticOnNhd ho).eqOn_of_preconnected_of_mem_closure
    ((h.holomorphic z).analyticOnNhd ho) hu (hs ha') ?_ hb⟩
  apply mem_closure_iff_nhds.mpr
  intro V hv
  obtain ⟨y, ⟨hy, hy'⟩, hne⟩ :=
    preperfect_iff_nhds.mp (ha.preperfect_of_nontrivial hn) a ha' V hv
  exact ⟨y, hy, hgz y hy', hne⟩

/-- A holomorphic graph either follows a single label or
meets the moving set on a totally disconnected parameter set. -/
theorem exists_label_or_isTotallyDisconnected (h : IsPlaneMotion U c H)
    (ho : IsOpen U) (hu : IsPreconnected U) (hk : IsTotallyDisconnected K)
    (hg : DifferentiableOn ℂ g U) :
    (∃ z ∈ K, ∀ b ∈ U, g b = H b z) ∨ IsTotallyDisconnected {b ∈ U | g b ∈ H b '' K} := by
  refine or_iff_not_imp_left.mpr fun hn A hs ha ↦ ?_
  exact (A.subsingleton_or_nontrivial).resolve_right fun ht ↦
    hn (h.exists_global_label_of_preconnected ho hu hk hg ha ht
      (fun _ hx ↦ (hs hx).1) (fun _ hx ↦ (hs hx).2))

end TopologyByExample.IsPlaneMotion
