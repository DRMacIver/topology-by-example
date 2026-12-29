/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointBoxTracks
public import TopologyByExample.Theorems.FixedPointAmbientApprox
import TopologyByExample.Theorems.FixedPointRelativeDensity
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Ambient approximation outside the segment and endpoint boxes

Transfer the homotopy of the middle portions of two arcs to the
ambient space. The moving tracks lie in a compact part of the open
patch, so an arc on chart lines can be carried arbitrarily close
to the other arc by an isotopy fixing the complement of the patch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
  {e : Space n → X} {F : Set (Space n)} {r : ℝ}

/-- Approximate an arc relative to the horizontal segment, the two
closed endpoint boxes and any additional finite set outside them.
The parameter intervals outside the moving portion are prescribed. -/
theorem ambient_limit (hn : 2 ≤ n)
    (hX : ∀ x : X, ∃ e : (Fin (2 + n) → ℝ) → X, IsOpenEmbedding e ∧ e 0 = x)
    (he : IsOpenEmbedding e) (hf : F.Finite) (hr : 0 < r) (hr' : r < 1 / 4)
    (hF : ∀ x ∈ F, r < dist x (0, 0, 0) ∧ r < dist x (1, 0, 0))
    {b c : I → X} (hb : OnChartLines (2 + n) b) (hc : Continuous c)
    (hb' : range b ⊆ range e) (hc' : range c ⊆ range e)
    {s t : I} (hst : s < t) (hfix : EqOn b c (Iic s ∪ Ici t))
    (hO : ∀ u ∈ Icc s t, b u ∈ e '' boxPatch F r ∧ c u ∈ e '' boxPatch F r) :
    AmbientLimit (e '' boxPatch F r) b c := by
  obtain ⟨a, ha, rfl⟩ := arc_lift he hb.embedding.continuous hb'
  obtain ⟨d, hd, rfl⟩ := arc_lift he hc hc'
  have hfix' : EqOn a d (Iic s ∪ Ici t) := fun _ h ↦ he.injective (hfix h)
  have hO' (u) (hu : u ∈ Icc s t) : a u ∈ boxPatch F r ∧ d u ∈ boxPatch F r :=
    ⟨he.injective.mem_set_image.mp (hO u hu).1, he.injective.mem_set_image.mp (hO u hu).2⟩
  obtain ⟨J, hJ, h₀, h₁, hstat, hmove⟩ := box_tracks hn hf hr hr' hF ha hd hst hfix' hO'
  let g (p : I × I) := e (J p.1 p.2)
  let A : Set (I × I) := univ ×ˢ Icc s t
  have hk : IsCompact (g '' A) := (isCompact_univ.prod isCompact_Icc).image
    (he.continuous.comp hJ)
  have hsub : g '' A ⊆ e '' boxPatch F r := by
    rintro _ ⟨p, hp, rfl⟩
    exact mem_image_of_mem _ (hmove _ hp.2 _)
  have htracks (u) : (∀ τ, g (τ, u) = e (a u)) ∨ ∀ τ, g (τ, u) ∈ g '' A := by
    by_cases h : u ∈ Icc s t
    · exact Or.inr fun τ ↦ mem_image_of_mem g (show (τ, u) ∈ A from ⟨mem_univ _, h⟩)
    have hu : u ∈ Iic s ∪ Ici t := by
      by_contra h'
      exact h ⟨le_of_not_ge (fun h'' ↦ h' (Or.inl h'')),
        le_of_not_ge (fun h'' ↦ h' (Or.inr h''))⟩
    exact Or.inl fun τ ↦ congrArg e (hstat u hu τ)
  have h := hb.approximate_homotopy (by omega) hX (he.isOpenMap _ (boxPatch_open hf r))
    hk hsub (fun τ ↦ e ∘ J τ) (he.continuous.comp hJ)
    (fun u ↦ congrArg e (h₀ u)) htracks
  rwa [show J 1 = d from funext h₁] at h

assert_standard_axioms box_tracks
assert_standard_axioms ambient_limit

end TopologyByExample.FixedPointIndex.ChartStrip
