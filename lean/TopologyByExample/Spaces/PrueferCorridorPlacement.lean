/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferCorridorNativeLimits
public import TopologyByExample.Theorems.PrueferCorridorPlane
public import TopologyByExample.Theorems.PrueferCorridorEndControl
public import TopologyByExample.Theorems.PrueferAttachmentRelativeControl

/-!
# Quantitative placement of whole envelopes in the native strip

The supported motions move entire compact fibre envelopes into the original
strip while keeping each in its prescribed high longitude band. Their actual
native coordinate images are compact. The flat coefficient can therefore be
chosen simultaneously on these images, with longitude tending to zero, height
tending to infinity, and the quadratic slit correction tending to zero.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The positive-index view uses exactly the specified old-stage topology. -/
local instance oldPositiveLimitTopology (G : ClubGuessingStarSequence) (a : LimitStage)
    [t : TopologicalSpace (old a.val)] : TopologicalSpace (old (positiveLimit G a).val) := t

/-- The native coordinates of the part of a moved compact set lying in the original strip. -/
def movedNativeCoordinates (a : PositiveIndex) [TopologicalSpace (old a.val)]
    (H : old a.val ≃ₜ old a.val) (D : Set (old a.val)) : Set (ℝ × ℝ) :=
  nativeStripChart a '' (nativeStripInOld a ⁻¹' (H '' D))

/-- A whole compact envelope moved into the strip has a compact native coordinate image. -/
theorem isCompact_movedNativeCoordinates (a : PositiveIndex) [TopologicalSpace (old a.val)]
    (hs : IsEmbedding (nativeStripInOld a)) (H : old a.val ≃ₜ old a.val)
    {D : Set (old a.val)} (hD : IsCompact D) (hinto : H '' D ⊆ range (nativeStripInOld a)) :
    IsCompact (movedNativeCoordinates a H D) :=
  (hs.isInducing.isCompact_preimage' (hD.image H.continuous) hinto).image
    (nativeStripChart a).continuous

/-- Staying in the prescribed old-stage band transfers both native coordinate bounds. -/
theorem movedNativeCoordinates_bounds (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)] (H : old a.val ≃ₜ old a.val)
    {D : Set (old a.val)} {n : ℕ} (hband : H '' D ⊆ oldBand G a n)
    {p : ℝ × ℝ} (hp : p ∈ movedNativeCoordinates (positiveLimit G a) H D) :
    p.1 ∈ nativeLongitudeBand G a n ∧ nativeBandHeight n < p.2 := by
  obtain ⟨q, hq, rfl⟩ := hp
  exact nativeStripChart_mem_band G a (hband hq)

/-- Any choice of points in the native coordinate images approaches the central cut
and escapes to the top. No additional straightening of the original strip is used. -/
theorem movedNativeCoordinates_limits (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)] (H : old a.val ≃ₜ old a.val)
    (D : ℕ → Set (old a.val)) (hband : ∀ n, H '' D n ⊆ oldBand G a n)
    (p : ℕ → ℝ × ℝ) (hp : ∀ n, p n ∈ movedNativeCoordinates (positiveLimit G a) H (D n)) :
    Tendsto (fun n ↦ (p n).1) atTop (𝓝 0) ∧ Tendsto (fun n ↦ (p n).2) atTop atTop := by
  constructor
  · apply tendsto_def.mpr
    intro U hU
    filter_upwards [nativeLongitudeBand_shrink G a U hU] with n hn
    exact hn (movedNativeCoordinates_bounds G a H (hband n) (hp n)).1
  · apply tendsto_atTop.mpr
    intro b
    filter_upwards [tendsto_nativeBandHeight.eventually_ge_atTop b] with n hn
    exact hn.trans (movedNativeCoordinates_bounds G a H (hband n) (hp n)).2.le

/-- The compact images of whole moved envelopes admit a coefficient controlling every
point of every envelope, with a uniform quadratic correction tending to zero. -/
theorem exists_nativePlacement_coefficient (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)]
    (hs : IsEmbedding (nativeStripInOld (positiveLimit G a))) (H : old a.val ≃ₜ old a.val)
    (D : ℕ → Set (old a.val)) (hD : ∀ n, IsCompact (D n))
    (hinto : ∀ n, H '' D n ⊆ range (nativeStripInOld (positiveLimit G a)) ∩ oldBand G a n) :
    ∃ c : ℝ → ℝ, Continuous c ∧ (∀ x, 0 ≤ c x) ∧ (∀ x, c x = 0 ↔ x = 0) ∧
      (∀ x, c x ≤ |x|) ∧
      (∀ n, ∀ p ∈ movedNativeCoordinates (positiveLimit G a) H (D n),
        c p.1 * (max p.2 0) ^ 2 ≤ 1 / ((n : ℝ) + 1)) ∧
      (∀ p : ℕ → ℝ × ℝ,
        (∀ n, p n ∈ movedNativeCoordinates (positiveLimit G a) H (D n)) →
        Tendsto (fun n ↦ (p n).1) atTop (𝓝 0) ∧
        Tendsto (fun n ↦ (p n).2) atTop atTop ∧
        Tendsto (fun n ↦ c (p n).1 * (max (p n).2 0) ^ 2) atTop (𝓝 0)) := by
  let B := fun n ↦ movedNativeCoordinates (positiveLimit G a) H (D n)
  have hB : ∀ n, IsCompact (B n) := fun n ↦
    isCompact_movedNativeCoordinates (positiveLimit G a) hs H (hD n)
      ((hinto n).trans inter_subset_left)
  have hband := fun n ↦ (hinto n).trans inter_subset_right
  have hBK : ∀ n, ∀ p ∈ B n, p.1 ∈ nativeLongitudeBand G a n :=
    fun n _ hp ↦ (movedNativeCoordinates_bounds G a H (hband n) hp).1
  obtain ⟨c, hc, hc0, hcz, hca, hcontrol, hlimit⟩ :=
    PrueferAttachment.exists_flatCoefficient_tendsto (nativeLongitudeBand G a)
      (fun n ↦ (isCompact_nativeLongitudeBand G a n).isClosed)
      (locallyFinite_nativeLongitudeBand G a) B hB hBK
  refine ⟨c, hc, hc0, hcz, hca, hcontrol, ?_⟩
  intro p hp
  have hxy := movedNativeCoordinates_limits G a H D hband p hp
  exact ⟨hxy.1, hxy.2, hlimit p hp⟩

/-- The relative slit map sends the whole moved envelopes uniformly to its new origin.
This includes every origin in every selected compact clopen trace. -/
theorem movedNativeCoordinates_relative_shrink (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)] (H : old a.val ≃ₜ old a.val)
    (D : ℕ → Set (old a.val)) (hband : ∀ n, H '' D n ⊆ oldBand G a n)
    (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x)
    (hcontrol : ∀ n, ∀ p ∈ movedNativeCoordinates (positiveLimit G a) H (D n),
      c p.1 * (max p.2 0) ^ 2 ≤ 1 / ((n : ℝ) + 1))
    {U : Set (ℝ × ℝ)} (hU : U ∈ 𝓝 ((0, 1) : ℝ × ℝ)) :
    ∀ᶠ n : ℕ in atTop, PrueferAttachment.relativeMap c ''
      movedNativeCoordinates (positiveLimit G a) H (D n) ⊆ U := by
  apply PrueferAttachment.relativeMap_eventually_subset c hc _ ?_ ?_ ?_ hU
  · intro ε hε
    filter_upwards [nativeLongitudeBand_shrink G a (Metric.ball 0 ε)
      (Metric.ball_mem_nhds 0 hε)] with n hn
    intro p hp
    have hm := hn (movedNativeCoordinates_bounds G a H (hband n) hp).1
    simpa only [Metric.mem_ball, Real.dist_eq, sub_zero] using hm
  · intro R
    filter_upwards [tendsto_nativeBandHeight.eventually_ge_atTop R] with n hn
    exact fun p hp ↦ hn.trans (movedNativeCoordinates_bounds G a H (hband n) hp).2.le
  · intro ε hε
    filter_upwards [(tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually
      (gt_mem_nhds hε)] with n hn
    exact fun p hp ↦ (hcontrol n p hp).trans_lt hn

/-- Retained insertion charts construct the supported motion and flat coefficient directly
in the actual old stage. Entire compact tubes, with their compact clopen origin traces,
are sent uniformly to the new slit origin, and the central incoming line is fixed. -/
theorem exists_retained_nativePlacement (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)] [T2Space (old a.val)]
    {A : Type*} [TopologicalSpace A] [Countable A]
    {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
    (e : ∀ n, X n ≃ₜ Complex.slitPlane) (t : ℕ → PrueferAttachment.Fibre)
    (j : ∀ n, PrueferAttachment.Attached (e n) → old a.val)
    (hj : ∀ n, IsOpenEmbedding (j n)) {o : A → old a.val} (ho : IsClosedEmbedding o)
    (hlabel : ∀ n s, j n (PrueferAttachment.fibre (e n) s) =
      ⟨fibrePoint (positiveLadder G a n) s, (G.ladder a).below (n + 1)⟩)
    (hs : IsOpenEmbedding (nativeStripInOld (positiveLimit G a)))
    (hdense : DenseRange (nativeStripInOld (positiveLimit G a)))
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val)) :
    ∃ ε : ℕ → ℝ, ∃ H : old a.val ≃ₜ old a.val, ∃ c : ℝ → ℝ,
      (∀ n, 0 < ε n ∧ j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n) ⊆ oldBand G a n ∧
        IsClopen (o ⁻¹' (j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n))) ∧
        IsCompact (o ⁻¹' (j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n)))) ∧
      (∀ n, H '' (j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n)) ⊆
        range (nativeStripInOld (positiveLimit G a)) ∩ oldBand G a n) ∧
      EqOn H id (⋃ n, oldBand G a n)ᶜ ∧
      (∀ a', (∀ n, o a' ∉ j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n)) →
        H (o a') = o a') ∧
      (∃ K : ℕ → Set (old a.val), (∀ n, IsCompact (K n) ∧ K n ⊆ oldBand G a n) ∧
        EqOn H id (⋃ n, K n)ᶜ ∧ (∀ n, H '' oldBand G a n = oldBand G a n)) ∧
      Continuous c ∧ (∀ x, 0 ≤ c x) ∧ (∀ x, c x = 0 ↔ x = 0) ∧
      (∀ U ∈ 𝓝 ((0, 1) : ℝ × ℝ), ∀ᶠ n : ℕ in atTop,
        PrueferAttachment.relativeMap c '' movedNativeCoordinates (positiveLimit G a) H
          (j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n)) ⊆ U) ∧
      (∀ r, H (nativeCentralLine (positiveLimit G a) r) =
        nativeCentralLine (positiveLimit G a) r) := by
  have hhead : ∀ n, (j n ∘ PrueferAttachment.fibre (e n)) '' Iic (t n) ⊆ oldBand G a n := by
    intro n
    rintro _ ⟨s, _, rfl⟩
    change j n (PrueferAttachment.fibre (e n) s) ∈ oldBand G a n
    rw [hlabel]
    exact fibre_mem_oldBand G a n s
  obtain ⟨ε, H, hε, hinto, hfix, horigin, hsupport⟩ :=
    PrueferAttachment.exists_simultaneous_fibreTube_compression e t j hj ho (oldBand G a)
      (isOpen_oldBand G a hπ) hhead (locallyFinite_oldBand G a hπ)
      (pairwise_disjoint_oldBand G a) hs.isOpen_range hdense
  let D := fun n ↦ j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n)
  have hD : ∀ n, IsCompact (D n) := fun n ↦
    (PrueferAttachment.isCompact_fibreTube (e n) (t n) (ε n)).image (hj n).continuous
  obtain ⟨c, hc, hc0, hcz, _, hcontrol, _⟩ :=
    exists_nativePlacement_coefficient G a hs.isEmbedding H D hD hinto
  refine ⟨ε, H, c, hε, hinto, hfix, horigin, hsupport, hc, hc0, hcz, ?_, ?_⟩
  · intro U hU
    exact movedNativeCoordinates_relative_shrink G a H D
      (fun n ↦ (hinto n).trans inter_subset_right) c hc0 hcontrol hU
  · exact fixed_nativeCentralLine G a hfix

end TopologyByExample.GoodManifold
