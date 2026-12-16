/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BingExampleHCone
public import TopologyByExample.Theorems.FullParacompact
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.UniformConePaths

/-!
# A perfectly normal space with the fixed-point property that is not fully normal

The witness is the uniform-height cone over Bing's Example H, which is perfectly normal and not
metacompact. A fully normal space is paracompact, hence metacompact, so the cone is not fully
normal.

The cone over any totally disconnected space has the fixed-point property. Let `f` move the apex
to a point of positive height on the spine over `b`, and run up that spine from the apex. The
height of the image minus the height of the point is positive at the apex and nonpositive at the
top, so it first vanishes at some positive height `t₀`. Up to `t₀` the image avoids the apex, so
its projection to the base is a connected set, hence a single point, namely `b`; so the point at
height `t₀` on the spine over `b` is fixed.

The declarations are in the namespace `TopologyByExample.TotallyDisconnectedConeFixedPoint`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.TotallyDisconnectedConeFixedPoint

variable {B : Type*} [TopologicalSpace B]

/-- The uniform-height cone over a totally disconnected space has the fixed-point property. -/
theorem fixedPointProperty_uniformCone [TotallyDisconnectedSpace B] :
    FixedPointProperty (UniformCone B) := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases hfa : f UniformCone.apex with _ | ⟨b, s⟩
  · exact ⟨UniformCone.apex, hfa⟩
  let γ : unitInterval → UniformCone B := UniformCone.radial b
  have hγ : Continuous γ := UniformCone.continuous_radial b
  let φ : unitInterval → ℝ := fun t ↦ UniformCone.height (f (γ t)) - t.val
  have hφ : Continuous φ :=
    (UniformCone.continuous_height.comp (hf.comp hγ)).sub continuous_subtypeVal
  have hφ0 : 0 < φ 0 := by
    simp only [φ, γ, UniformCone.radial_zero, Set.Icc.coe_zero, sub_zero]
    rw [hfa]
    exact s.property.1
  have hheight_le : ∀ z : UniformCone B, UniformCone.height z ≤ 1 := by
    rintro (_ | ⟨y, r⟩)
    · exact zero_le_one
    · exact r.property.2
  let Z : Set unitInterval := {t | φ t ≤ 0}
  have hZc : IsClosed Z := isClosed_le hφ continuous_const
  have hZ1 : (1 : unitInterval) ∈ Z := by
    simp only [Z, Set.mem_ofPred_eq, φ, Set.Icc.coe_one]
    linarith [hheight_le (f (γ 1))]
  let t₀ : unitInterval := sInf Z
  have ht₀Z : t₀ ∈ Z := hZc.csInf_mem ⟨1, hZ1⟩ (OrderBot.bddBelow Z)
  have ht₀pos : 0 < t₀ := by
    refine lt_of_le_of_ne bot_le fun h ↦ ?_
    have : (0 : unitInterval) ∈ Z := h ▸ ht₀Z
    exact absurd (this : φ 0 ≤ 0) (not_le.2 hφ0)
  have hlt : ∀ u < t₀, 0 < φ u := fun u hu ↦ not_le.1 fun h ↦ (not_le.2 hu) (csInf_le
    (OrderBot.bddBelow Z) h)
  have hge : ∀ u ≤ t₀, 0 ≤ φ u := by
    have hcl : IsClosed {u : unitInterval | 0 ≤ φ u} := isClosed_le continuous_const hφ
    have hsub : Iio t₀ ⊆ {u : unitInterval | 0 ≤ φ u} := fun u hu ↦ (hlt u hu).le
    intro u hu
    have := closure_minimal hsub hcl
    rw [closure_Iio' (a := t₀) ⟨0, ht₀pos⟩] at this
    exact this hu
  have hφt₀ : φ t₀ = 0 := le_antisymm ht₀Z (hge t₀ le_rfl)
  -- Up to `t₀` the image avoids the apex.
  have hpos : ∀ u ∈ Iic t₀, 0 < UniformCone.height (f (γ u)) := by
    intro u hu
    have h1 := hge u hu
    simp only [φ] at h1
    rcases eq_or_lt_of_le (unitInterval.nonneg u) with h | h
    · have hu0 : u = 0 := Subtype.ext h.symm
      have := hφ0
      simp only [φ, hu0] at this ⊢
      linarith [unitInterval.nonneg (0 : unitInterval)]
    · linarith
  have hrange : (fun u ↦ f (γ u)) '' Iic t₀ ⊆
      range (UniformCone.of : B × ConeHeight → UniformCone B) := by
    rintro _ ⟨u, hu, rfl⟩
    have := hpos u hu
    obtain ⟨p, hp⟩ : ∃ p, f (γ u) = UniformCone.of p := by
      cases h : f (γ u) with
      | none =>
        rw [h] at this
        exact absurd this (lt_irrefl 0)
      | some p => exact ⟨p, rfl⟩
    exact ⟨p, hp.symm⟩
  have hconn : IsPreconnected ((fun u ↦ f (γ u)) '' Iic t₀) :=
    isPreconnected_Iic.image _ (hf.comp hγ).continuousOn
  have hemb := UniformCone.isOpenEmbedding_of (X := B)
  set S := (fun u ↦ f (γ u)) '' Iic t₀ with hSdef
  have hS : IsPreconnected (UniformCone.of ⁻¹' S) := by
    rw [← hemb.isInducing.isPreconnected_image, image_preimage_eq_of_subset hrange]
    exact hconn
  have hsub := (hS.image Prod.fst continuous_fst.continuousOn).subsingleton
  -- The image of the apex lies over `b`.
  have hb : b ∈ Prod.fst '' (UniformCone.of ⁻¹' S) := by
    refine ⟨(b, s), ?_, rfl⟩
    refine ⟨0, ht₀pos.le, ?_⟩
    simp only [γ, UniformCone.radial_zero]
    exact hfa
  obtain ⟨⟨y, r⟩, hyr⟩ := hrange ⟨t₀, le_rfl, rfl⟩
  have hyr' : f (γ t₀) = UniformCone.of (y, r) := hyr.symm
  have hy : y = b := hsub ⟨(y, r), ⟨t₀, le_rfl, hyr'⟩, rfl⟩ hb
  have hr : r.val = t₀.val := by
    have h1 : UniformCone.height (f (γ t₀)) = r.val := by
      rw [hyr']
      rfl
    have := hφt₀
    simp only [φ, h1] at this
    linarith
  refine ⟨γ t₀, ?_⟩
  have hγt₀ : γ t₀ = UniformCone.of (b, ⟨t₀.val, ht₀pos, t₀.property.2⟩) := by
    simp only [γ, UniformCone.radial, show (0 : ℝ) < t₀.val from ht₀pos, ↓reduceDIte]
  rw [hyr', hγt₀, hy]
  congr
  exact Subtype.ext hr

end TopologyByExample.TotallyDisconnectedConeFixedPoint
