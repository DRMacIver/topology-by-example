/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Connected covers with small images

Continuous maps from compact locally connected sets admit finite
connected covers with arbitrarily small oscillation. A large continuum
in the image is forced to meet the images of three disjoint pieces of
the cover and still has a point left over.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [MetricSpace Y]
  {S : Set X} {F : X → Y} {δ : ℝ}

/-- Cover a compact locally connected set by finitely many connected
pieces on each of which a given continuous map has small oscillation. -/
theorem exists_finite_preconnected_cover_of_continuousOn
    (hk : IsCompact S) [LocallyConnectedSpace S] (hf : ContinuousOn F S) (hδ : 0 < δ) :
    ∃ 𝒰 : Set (Set X), 𝒰.Finite ∧ S ⊆ ⋃₀ 𝒰 ∧
      ∀ U ∈ 𝒰, U ⊆ S ∧ IsPreconnected U ∧ ∀ x ∈ U, ∀ y ∈ U, dist (F x) (F y) < δ := by
  let : CompactSpace S := isCompact_iff_compactSpace.mp hk
  have h (x : S) : ∃ U : Set S, U ⊆ S.domRestrict F ⁻¹' ball (F x) (δ / 2) ∧
      IsOpen U ∧ x ∈ U ∧ IsConnected U :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance _ _
      (hf.domRestrict.continuousAt.preimage_mem_nhds (ball_mem_nhds _ (half_pos hδ)))
  choose U hs ho hm hc using h
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U ho fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩
  refine ⟨(fun x ↦ Subtype.val '' U x) '' (t : Set S), t.finite_toSet.image _, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, hi, hx'⟩ := mem_iUnion₂.mp (ht (mem_univ (⟨x, hx⟩ : S)))
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hi, ⟨⟨x, hx⟩, hx', rfl⟩⟩
  rintro _ ⟨i, _, rfl⟩
  refine ⟨image_subset_iff.mpr fun x _ ↦ x.property,
    (hc i).isPreconnected.image _ continuous_subtypeVal.continuousOn, ?_⟩
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  have h₁ : dist (F x) (F i) < δ / 2 := hs i hx
  have h₂ : dist (F y) (F i) < δ / 2 := hs i hy
  linarith [dist_triangle_right (F x) (F y) (F i)]

omit [TopologicalSpace X] in
/-- Three separated observations of the image of a large continuum.
The preimages of the three points lie in disjoint pieces of the cover,
and the three pieces together miss a fourth point of the preimage. -/
theorem exists_three_disjoint_of_large_image {𝒰 : Set (Set X)}
    (hcov : S ⊆ ⋃₀ 𝒰)
    (hsmall : ∀ U ∈ 𝒰, ∀ x ∈ U, ∀ y ∈ U, dist (F x) (F y) < δ)
    {A : Set Y} (ha : A ⊆ F '' S) (hc : IsPreconnected A)
    (hδ : 0 < δ) (hd : 6 * δ < diam A) :
    ∃ U ∈ 𝒰, ∃ V ∈ 𝒰, ∃ W ∈ 𝒰, Disjoint U V ∧ Disjoint U W ∧ Disjoint V W ∧
      (U ∩ F ⁻¹' A).Nonempty ∧ (V ∩ F ⁻¹' A).Nonempty ∧ (W ∩ F ⁻¹' A).Nonempty ∧
      ¬ S ∩ F ⁻¹' A ⊆ U ∪ V ∪ W := by
  have h : ∃ a ∈ A, ∃ b ∈ A, 6 * δ < dist a b := by
    by_contra! hn
    exact hd.not_ge (diam_le_of_forall_dist_le (by linarith) hn)
  obtain ⟨a, ha', b, hb, hab⟩ := h
  obtain ⟨p, hp, rfl⟩ := ha ha'
  have piece {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 6 * δ) :
      ∃ U ∈ 𝒰, (U ∩ F ⁻¹' A).Nonempty ∧ ∀ x ∈ U, dist (F p) (F x) ∈ Ioo (t - δ) (t + δ) := by
    obtain ⟨y, hy, he⟩ := hc.intermediate_value ha' hb
      (continuous_const.dist continuous_id).continuousOn
      (show t ∈ Icc (dist (F p) (F p)) (dist (F p) b) by
        rw [dist_self]; exact ⟨ht, ht'.trans hab.le⟩)
    obtain ⟨z, hz, rfl⟩ := ha hy
    obtain ⟨U, hu, hzu⟩ := mem_sUnion.mp (hcov hz)
    refine ⟨U, hu, ⟨z, hzu, hy⟩, fun x hx ↦ ?_⟩
    change dist (F p) (F z) = t at he
    constructor
    · linarith [dist_triangle (F p) (F x) (F z), hsmall U hu x hx z hzu]
    · linarith [dist_triangle (F p) (F z) (F x), hsmall U hu z hzu x hx]
  obtain ⟨U, hu, hU, h₁⟩ := piece (t := 2 * δ) (by linarith) (by linarith)
  obtain ⟨V, hv, hV, h₂⟩ := piece (t := 4 * δ) (by linarith) (by linarith)
  obtain ⟨W, hw, hW, h₃⟩ := piece (t := 6 * δ) (by linarith) le_rfl
  refine ⟨U, hu, V, hv, W, hw, ?_, ?_, ?_, hU, hV, hW, ?_⟩
  · exact disjoint_left.mpr fun x h h' ↦ by linarith [(h₁ x h).2, (h₂ x h').1]
  · exact disjoint_left.mpr fun x h h' ↦ by linarith [(h₁ x h).2, (h₃ x h').1]
  · exact disjoint_left.mpr fun x h h' ↦ by linarith [(h₂ x h).2, (h₃ x h').1]
  intro hs
  rcases hs (show p ∈ S ∩ F ⁻¹' A from ⟨hp, ha'⟩) with (h | h) | h
  · linarith [(h₁ p h).1, dist_self (F p)]
  · linarith [(h₂ p h).1, dist_self (F p)]
  · linarith [(h₃ p h).1, dist_self (F p)]

end TopologyByExample
