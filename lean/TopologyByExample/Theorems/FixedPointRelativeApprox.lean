/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointAmbientApprox
public import TopologyByExample.Theorems.FixedPointSupportedSpace
public import TopologyByExample.Theorems.FixedPointArcCoordinates
public import TopologyByExample.Theorems.FixedPointRelativeTrack
import Mathlib.Tactic.Linarith

/-!
# Moving an arc while protecting part of a line

Allow the given arc to meet the protected set. The target must agree
on these parameters. On the part where the target is already close,
we do not need a straight path to stay inside the permitted open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Metric Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Move an arc towards a target in a common chart by an isotopy
fixing a compact subset of a line and the complement of an open
region W. The displayed chart need not straighten the initial arc. -/
theorem OnChartLines.relative_approx (hm : 4 ≤ m)
    (hX : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {v : V} {i : Fin m} (hv : v i = 0)
    {L : Set V} (hl : IsCompact L) (hsub : ∀ y ∈ L, ∃ s : ℝ, y = s • v)
    {e : V → X} (he : IsOpenEmbedding e)
    {a c : I → V} (hb : OnChartLines m (e ∘ a)) (ha : Continuous a) (hc : Continuous c)
    (hfix : ∀ s, a s ∈ L → c s = a s) {W : Set X} (ho : IsOpen W)
    {τ : ℝ} (hτ : 0 < τ)
    (hgood : ∀ s, τ ≤ dist (a s) (c s) → ∀ t, e (arcBlend t (a s) (c s)) ∈ W) :
    ∃ H : Isotopy X, H ∈ Isotopy.supportedIn ((range e ∩ (e '' L)ᶜ) ∩ W) ∧
      ∃ d : I → V, Continuous d ∧ (∀ s, e (d s) = H.map 1 (e (a s))) ∧
        ∀ s, dist (d s) (c s) < 3 * τ := by
  obtain ⟨J, K, hk, hs, hJ, h₀, hK, hd⟩ := relative_arc_tracks hm hv hl hsub
    (ho.preimage he.continuous) ha hc hfix hτ hgood
  let O := (range e ∩ (e '' L)ᶜ) ∩ W
  have hopen : IsOpen O :=
    (he.isOpen_range.inter (hl.image he.continuous).isClosed.isOpen_compl).inter ho
  have hK' : e '' K ⊆ O := by
    rintro _ ⟨y, hy, rfl⟩
    refine ⟨⟨mem_range_self y, ?_⟩, (hs hy).1⟩
    rintro ⟨z, hz, heq⟩
    exact (hs hy).2 ((he.injective heq) ▸ hz)
  have hA := hb.approximate_homotopy hm hX hopen (hk.image he.continuous) hK'
    (fun t ↦ e ∘ J t) (he.continuous.comp hJ) (fun x ↦ congrArg e (h₀ x))
    (fun x ↦ (hK x).imp (fun h t ↦ congrArg e (h t)) (fun h t ↦ mem_image_of_mem e (h t)))
  have hc' : Continuous (J 1) := hJ.comp (continuous_const.prodMk continuous_id)
  obtain ⟨δ, hδ, hnear⟩ := arc_coordinates he hc' hτ
  obtain ⟨H, hH, hp⟩ := hA _ hδ
  obtain ⟨d, hg, hg', hgt⟩ := hnear _ ((H.map 1).continuous.comp hb.embedding.continuous) hp
  refine ⟨H, hH, d, hg, hg', fun s ↦ ?_⟩
  linarith only [hgt s, hd s, dist_triangle (d s) (J 1 s) (c s)]

end TopologyByExample.FixedPointIndex
