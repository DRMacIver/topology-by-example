/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Spaces.TwoEndedQuadrant

/-!
# Spine of two-ended quadrants

Copies `Q_k` (`k : ℕ`) of the two-ended quadrant `TwoEndedQuadrant`, with the origin of `Q_k`
attached to `1 / (k + 1)` on the unit interval `I = [0, 1]`, shrinking to `0`.

This space is embedded-arc connected and semi-Hausdorff, while failing local Hausdorffness (at `0`)
and unique sequential limits (in each `Q_k`).

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped NNReal unitInterval

namespace TopologyByExample

/-- The spine of two-ended quadrants: the unit interval `I` with a copy of
`TwoEndedQuadrant \ {pt (0, 0)}` attached at each `1 / (k + 1)`. -/
inductive SpineOfQuadrants : Type
  /-- A point on the spine `I = [0, 1]`. -/
  | spine : I → SpineOfQuadrants
  /-- A non-origin point in the `k`-th attached copy of `TwoEndedQuadrant`. -/
  | branch : ℕ → {q : TwoEndedQuadrant // q ≠ TwoEndedQuadrant.pt (0, 0)} → SpineOfQuadrants

namespace SpineOfQuadrants

instance : Nonempty SpineOfQuadrants := ⟨spine 0⟩

/-- The attachment point `1 / (k + 1) ∈ I` of the `k`-th quadrant copy. -/
noncomputable def attachPt (k : ℕ) : I :=
  ⟨1 / ((k : ℝ) + 1), by positivity, by
    rw [div_le_one (by positivity)]
    linarith [Nat.cast_nonneg (α := ℝ) k]⟩

theorem attachPt_pos (k : ℕ) : 0 < (attachPt k : ℝ) := by
  change 0 < 1 / ((k : ℝ) + 1)
  positivity

theorem attachPt_injective : Function.Injective attachPt := by
  intro j k h
  have h1 : (1 : ℝ) / ((j : ℝ) + 1) = 1 / ((k : ℝ) + 1) := congrArg Subtype.val h
  have h2 : (j : ℝ) = (k : ℝ) := by
    have hj : (j : ℝ) + 1 ≠ 0 := by positivity
    have hk : (k : ℝ) + 1 ≠ 0 := by positivity
    rw [div_eq_div_iff hj hk] at h1
    linarith
  exact Nat.cast_injective h2

/-- Embedding of the `k`-th copy of `TwoEndedQuadrant` into `SpineOfQuadrants`, sending `pt (0, 0)`
to `spine (attachPt k)`. -/
noncomputable def embedQ (k : ℕ) (q : TwoEndedQuadrant) : SpineOfQuadrants := by
  classical
  exact if h : q = TwoEndedQuadrant.pt (0, 0) then spine (attachPt k)
  else branch k ⟨q, h⟩

theorem embedQ_origin (k : ℕ) : embedQ k (TwoEndedQuadrant.pt (0, 0)) = spine (attachPt k) := by
  classical
  simp [embedQ]

theorem embedQ_of_ne (k : ℕ) {q : TwoEndedQuadrant} (hq : q ≠ TwoEndedQuadrant.pt (0, 0)) :
    embedQ k q = branch k ⟨q, hq⟩ := by
  classical
  simp [embedQ, hq]

theorem embedQ_injective (k : ℕ) : Function.Injective (embedQ k) := by
  intro q₁ q₂ h
  by_cases h1 : q₁ = TwoEndedQuadrant.pt (0, 0) <;>
    by_cases h2 : q₂ = TwoEndedQuadrant.pt (0, 0)
  · exact h1.trans h2.symm
  · rw [h1, embedQ_origin, embedQ_of_ne k h2] at h; cases h
  · rw [embedQ_of_ne k h1, h2, embedQ_origin] at h; cases h
  · rw [embedQ_of_ne k h1, embedQ_of_ne k h2] at h
    injection h with _ hsub
    exact congrArg Subtype.val hsub

theorem embedQ_ne_of_ne_idx {j k : ℕ} (hjk : j ≠ k) (q₁ q₂ : TwoEndedQuadrant) :
    embedQ j q₁ ≠ embedQ k q₂ := by
  intro h
  by_cases h1 : q₁ = TwoEndedQuadrant.pt (0, 0) <;>
    by_cases h2 : q₂ = TwoEndedQuadrant.pt (0, 0)
  · rw [h1, h2, embedQ_origin, embedQ_origin] at h
    injection h with hat
    exact hjk (attachPt_injective hat)
  · rw [h1, embedQ_origin, embedQ_of_ne k h2] at h; cases h
  · rw [embedQ_of_ne j h1, h2, embedQ_origin] at h; cases h
  · rw [embedQ_of_ne j h1, embedQ_of_ne k h2] at h
    injection h with hEq _
    exact hjk hEq

/-- Projection onto the spine `I`, collapsing the `k`-th quadrant onto `attachPt k`. -/
noncomputable def proj : SpineOfQuadrants → I
  | spine t => t
  | branch k _ => attachPt k

theorem proj_embedQ (k : ℕ) (q : TwoEndedQuadrant) : proj (embedQ k q) = attachPt k := by
  by_cases h : q = TwoEndedQuadrant.pt (0, 0)
  · rw [h, embedQ_origin]; rfl
  · rw [embedQ_of_ne k h]; rfl

/-- Topology on `SpineOfQuadrants`: open traces on `I` and each `Q_k`, and every open neighbourhood
of `spine 0` contains `[0, ε)` and all `Q_k` with `attachPt k < ε` for some `ε > 0`. -/
instance : TopologicalSpace SpineOfQuadrants where
  IsOpen U :=
    IsOpen (spine ⁻¹' U) ∧
      (∀ k : ℕ, IsOpen (embedQ k ⁻¹' U)) ∧
      (spine 0 ∈ U → ∃ ε : ℝ, 0 < ε ∧
        (∀ t : I, (t : ℝ) < ε → spine t ∈ U) ∧
        (∀ k : ℕ, (attachPt k : ℝ) < ε → ∀ q : TwoEndedQuadrant, embedQ k q ∈ U))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ,
    fun _ ↦ ⟨1, zero_lt_one, fun _ _ ↦ mem_univ _, fun _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun k ↦ (hU.2.1 k).inter (hV.2.1 k), fun ⟨h0U, h0V⟩ ↦ ?_⟩
    obtain ⟨ε₁, hε₁, hs₁, hq₁⟩ := hU.2.2 h0U
    obtain ⟨ε₂, hε₂, hs₂, hq₂⟩ := hV.2.2 h0V
    refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂,
      fun t ht ↦ ⟨hs₁ t (lt_of_lt_of_le ht (min_le_left _ _)),
        hs₂ t (lt_of_lt_of_le ht (min_le_right _ _))⟩,
      fun k hk q ↦ ⟨hq₁ k (lt_of_lt_of_le hk (min_le_left _ _)) q,
        hq₂ k (lt_of_lt_of_le hk (min_le_right _ _)) q⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun k ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).2.1 k
    · rintro ⟨U, hUS, h0U⟩
      obtain ⟨ε, hε, hs, hq⟩ := (hS U hUS).2.2 h0U
      exact ⟨ε, hε, fun t ht ↦ ⟨U, hUS, hs t ht⟩, fun k hk q ↦ ⟨U, hUS, hq k hk q⟩⟩

theorem isOpen_iff {U : Set SpineOfQuadrants} :
    IsOpen U ↔
      IsOpen (spine ⁻¹' U) ∧
        (∀ k : ℕ, IsOpen (embedQ k ⁻¹' U)) ∧
        (spine 0 ∈ U → ∃ ε : ℝ, 0 < ε ∧
          (∀ t : I, (t : ℝ) < ε → spine t ∈ U) ∧
          (∀ k : ℕ, (attachPt k : ℝ) < ε → ∀ q : TwoEndedQuadrant, embedQ k q ∈ U)) :=
  Iff.rfl

/-- The projection `proj : SpineOfQuadrants → I` is continuous. -/
theorem continuous_proj : Continuous proj := by
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff]
  refine ⟨hU, fun k ↦ ?_, fun h0 ↦ ?_⟩
  · by_cases hk : attachPt k ∈ U
    · have heq : embedQ k ⁻¹' (proj ⁻¹' U) = univ := by
        ext q; simp [proj_embedQ, hk]
      rw [heq]; exact isOpen_univ
    · have heq : embedQ k ⁻¹' (proj ⁻¹' U) = ∅ := by
        ext q; simp [proj_embedQ, hk]
      rw [heq]; exact isOpen_empty
  · have h0U : (0 : I) ∈ U := h0
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU 0 h0U
    refine ⟨ε, hε, fun t ht ↦ ?_, fun k hk q ↦ ?_⟩
    · change t ∈ U
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
        abs_of_nonneg t.property.1]
      exact ht
    · change proj (embedQ k q) ∈ U
      rw [proj_embedQ]
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
        abs_of_nonneg (attachPt k).property.1]
      exact hk

/-- The inclusion of the spine `I` is a closed embedding. -/
theorem isClosedEmbedding_spine : IsClosedEmbedding spine := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap ?_ (fun _ _ h ↦ by injection h) ?_
  · rw [continuous_def]
    exact fun U hU ↦ (isOpen_iff.mp hU).1
  · intro F hF
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, fun k ↦ ?_, fun h0 ↦ ?_⟩
    · have heq : spine ⁻¹' (spine '' F)ᶜ = Fᶜ := by
        rw [preimage_compl, preimage_image_eq _ (fun _ _ h ↦ by injection h)]
      rw [heq]
      exact hF.isOpen_compl
    · by_cases hk : attachPt k ∈ F
      · have heq : embedQ k ⁻¹' (spine '' F)ᶜ =
            ({TwoEndedQuadrant.pt (0, 0)} : Set TwoEndedQuadrant)ᶜ := by
          ext q
          by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
          · subst hq; simp [embedQ_origin, hk]
          · simp [embedQ_of_ne k hq, hq]
        rw [heq]
        exact isClosed_singleton.isOpen_compl
      · have heq : embedQ k ⁻¹' (spine '' F)ᶜ = univ := by
          ext q
          by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
          · subst hq; simp [embedQ_origin, hk]
          · simp [embedQ_of_ne k hq]
        rw [heq]
        exact isOpen_univ
    · have h0F : (0 : I) ∈ Fᶜ := fun h ↦ h0 ⟨0, h, rfl⟩
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hF.isOpen_compl 0 h0F
      refine ⟨ε, hε, fun t ht hmem ↦ ?_, fun k hk q hmem ↦ ?_⟩
      · obtain ⟨t', ht'F, hEq⟩ := hmem
        injection hEq with ht'
        rw [ht'] at ht'F
        have hdist : dist t 0 < ε := by
          rw [Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero, abs_of_nonneg t.property.1]
          exact ht
        exact hball hdist ht'F
      · obtain ⟨t', ht'F, hEq⟩ := hmem
        by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
        · subst hq
          rw [embedQ_origin] at hEq
          injection hEq with ht'
          subst ht'
          have hdist : dist (attachPt k) 0 < ε := by
            rw [Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
              abs_of_nonneg (attachPt k).property.1]
            exact hk
          exact hball hdist ht'F
        · rw [embedQ_of_ne k hq] at hEq
          cases hEq

/-- The inclusion `embedQ k` of each two-ended quadrant copy is a closed embedding. -/
theorem isClosedEmbedding_embedQ (k : ℕ) : IsClosedEmbedding (embedQ k) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap ?_ (embedQ_injective k) ?_
  · rw [continuous_def]
    exact fun U hU ↦ (isOpen_iff.mp hU).2.1 k
  · intro F hF
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, fun j ↦ ?_, fun _ ↦ ?_⟩
    · by_cases h0 : TwoEndedQuadrant.pt (0, 0) ∈ F
      · have heq : spine ⁻¹' (embedQ k '' F)ᶜ = ({attachPt k} : Set I)ᶜ := by
          ext t
          simp only [mem_preimage, mem_compl_iff, mem_image, mem_singleton_iff]
          constructor
          · intro h ht
            subst ht
            exact h ⟨TwoEndedQuadrant.pt (0, 0), h0, embedQ_origin k⟩
          · rintro ht ⟨q, hqF, hEq⟩
            by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
            · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'; exact ht hEq'.symm
            · rw [embedQ_of_ne k hq] at hEq; cases hEq
        rw [heq]
        exact isClosed_singleton.isOpen_compl
      · have heq : spine ⁻¹' (embedQ k '' F)ᶜ = univ := by
          ext t
          simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
          rintro ⟨q, hqF, hEq⟩
          by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
          · subst hq; exact h0 hqF
          · rw [embedQ_of_ne k hq] at hEq; cases hEq
        rw [heq]
        exact isOpen_univ
    · by_cases hjk : j = k
      · subst hjk
        have heq : embedQ j ⁻¹' (embedQ j '' F)ᶜ = Fᶜ := by
          rw [preimage_compl, preimage_image_eq _ (embedQ_injective j)]
        rw [heq]
        exact hF.isOpen_compl
      · have heq : embedQ j ⁻¹' (embedQ k '' F)ᶜ = univ := by
          ext q
          simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
          rintro ⟨q', _, hEq⟩
          exact embedQ_ne_of_ne_idx hjk q q' hEq.symm
        rw [heq]
        exact isOpen_univ
    · refine ⟨(attachPt k : ℝ), attachPt_pos k, fun t ht hmem ↦ ?_, fun j hj q hmem ↦ ?_⟩
      · obtain ⟨q, _, hEq⟩ := hmem
        by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
        · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'
          exact lt_irrefl _ (hEq' ▸ ht)
        · rw [embedQ_of_ne k hq] at hEq; cases hEq
      · obtain ⟨q', _, hEq⟩ := hmem
        have hjk : j ≠ k := fun h ↦ lt_irrefl _ (h ▸ hj)
        exact embedQ_ne_of_ne_idx hjk q q' hEq.symm

/-- Pushing forward an open subset of `TwoEndedQuadrant` not containing the origin gives an open
subset of `SpineOfQuadrants`. -/
theorem isOpen_embedQ_image_of_notMem {k : ℕ} {U : Set TwoEndedQuadrant}
    (hU : IsOpen U) (h0 : TwoEndedQuadrant.pt (0, 0) ∉ U) : IsOpen (embedQ k '' U) := by
  rw [isOpen_iff]
  refine ⟨?_, fun j ↦ ?_, ?_⟩
  · have heq : spine ⁻¹' (embedQ k '' U) = ∅ := by
      ext t
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
      rintro ⟨q, hqU, hEq⟩
      by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
      · subst hq; exact h0 hqU
      · rw [embedQ_of_ne k hq] at hEq; cases hEq
    rw [heq]
    exact isOpen_empty
  · by_cases hjk : j = k
    · subst hjk
      rw [preimage_image_eq _ (embedQ_injective j)]
      exact hU
    · have heq : embedQ j ⁻¹' (embedQ k '' U) = ∅ := by
        ext q
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
        rintro ⟨q', _, hEq⟩
        exact embedQ_ne_of_ne_idx hjk q q' hEq.symm
      rw [heq]
      exact isOpen_empty
  · rintro ⟨q, hqU, hEq⟩
    by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
    · subst hq; exact False.elim (h0 hqU)
    · rw [embedQ_of_ne k hq] at hEq; cases hEq

/-! ### Failure of unique sequential limits -/

/-- The spine of two-ended quadrants does not have unique sequential limits, as `Q_0` embeds into
it. -/
theorem not_uniqueSequentialLimitsSpace : ¬ UniqueSequentialLimitsSpace SpineOfQuadrants := by
  intro h
  have hQ : UniqueSequentialLimitsSpace TwoEndedQuadrant := by
    refine ⟨fun {u a b} ha hb ↦ ?_⟩
    have ha' := ((isClosedEmbedding_embedQ 0).continuous.tendsto a).comp ha
    have hb' := ((isClosedEmbedding_embedQ 0).continuous.tendsto b).comp hb
    exact embedQ_injective 0 (h.eq_of_tendsto ha' hb')
  exact TwoEndedQuadrant.not_uniqueSequentialLimitsSpace hQ

/-! ### Failure of local Hausdorffness -/

/-- Every neighbourhood of `spine 0` contains a full copy `Q_k`, hence an inseparable pair, so the
space is not locally Hausdorff. -/
theorem not_locallyHausdorffSpace : ¬ LocallyHausdorffSpace SpineOfQuadrants := by
  intro h
  obtain ⟨S, hS_nhds, hS_t2⟩ := h.out (spine 0)
  obtain ⟨U, hUS, hUopen, h0U⟩ := mem_nhds_iff.mp hS_nhds
  obtain ⟨ε, hε, -, hq⟩ := (isOpen_iff.mp hUopen).2.2 h0U
  obtain ⟨k, hk⟩ := exists_nat_gt (1 / ε)
  have hattach : (attachPt k : ℝ) < ε := by
    change 1 / ((k : ℝ) + 1) < ε
    rw [div_lt_iff₀ (by positivity)]
    have hk' : 1 < (k : ℝ) * ε := (div_lt_iff₀ hε).mp hk
    nlinarith
  have hQsub : ∀ q : TwoEndedQuadrant, embedQ k q ∈ S := fun q ↦ hUS (hq k hattach q)
  let c : S := ⟨embedQ k TwoEndedQuadrant.colEnd, hQsub _⟩
  let r : S := ⟨embedQ k TwoEndedQuadrant.rowEnd, hQsub _⟩
  have hne : c ≠ r := fun hEq ↦ by
    have h1 := embedQ_injective k (congrArg Subtype.val hEq)
    cases h1
  let : T2Space S := hS_t2
  obtain ⟨V₁, V₂, hV₁, hV₂, hcV₁, hrV₂, hdisj⟩ := t2_separation hne
  obtain ⟨W₁, hW₁, rfl⟩ := isOpen_induced_iff.mp hV₁
  obtain ⟨W₂, hW₂, rfl⟩ := isOpen_induced_iff.mp hV₂
  have hW₁' : IsOpen (embedQ k ⁻¹' W₁) := (isOpen_iff.mp hW₁).2.1 k
  have hW₂' : IsOpen (embedQ k ⁻¹' W₂) := (isOpen_iff.mp hW₂).2.1 k
  obtain ⟨N₁, hN₁⟩ := (TwoEndedQuadrant.isOpen_iff.mp hW₁').2.1 hcV₁
  obtain ⟨N₂, hN₂⟩ := (TwoEndedQuadrant.isOpen_iff.mp hW₂').2.2 hrV₂
  let p : ℝ≥0 × ℝ≥0 := (N₁ + 1, N₂ + 1)
  have hp1 : embedQ k (TwoEndedQuadrant.pt p) ∈ W₁ := hN₁ p (lt_add_one N₁)
  have hp2 : embedQ k (TwoEndedQuadrant.pt p) ∈ W₂ := hN₂ p (lt_add_one N₂)
  exact disjoint_left.mp hdisj
    (show (⟨embedQ k (TwoEndedQuadrant.pt p), hQsub _⟩ : S) ∈ Subtype.val ⁻¹' W₁ from hp1)
    (show (⟨embedQ k (TwoEndedQuadrant.pt p), hQsub _⟩ : S) ∈ Subtype.val ⁻¹' W₂ from hp2)

/-! ### Semi-Hausdorffness -/

/-- An open set around `spine (attachPt k)` built from an open neighbourhood `U` of `pt (0, 0)` in
`TwoEndedQuadrant` and a small open interval around `attachPt k` avoiding `0` and all other
`attachPt j`. -/
private theorem exists_open_around_origin (k : ℕ) {U : Set TwoEndedQuadrant}
    (hU : IsOpen U) (h0 : TwoEndedQuadrant.pt (0, 0) ∈ U) :
    ∃ W : Set SpineOfQuadrants, IsOpen W ∧ spine (attachPt k) ∈ W ∧
      embedQ k ⁻¹' W = U ∧ ∀ x ∈ W, proj x = attachPt k → x ∈ embedQ k '' U := by
  let δ : ℝ := 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2))
  have hδpos : 0 < δ := by positivity
  let J : Set I := {t : I | |(t : ℝ) - (attachPt k : ℝ)| < δ}
  have hJopen : IsOpen J :=
    isOpen_lt (continuous_abs.comp (continuous_subtypeVal.sub continuous_const)) continuous_const
  have hJ_mem : attachPt k ∈ J := by simp [J, hδpos]
  have hJ_not_zero : (0 : I) ∉ J := by
    simp only [J, mem_ofPred_eq, Set.Icc.coe_zero, zero_sub, abs_neg,
      abs_of_pos (attachPt_pos k), not_lt]
    change 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) ≤ 1 / ((k : ℝ) + 1)
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [Nat.cast_nonneg (α := ℝ) k]
  have hJ_only_k : ∀ j : ℕ, attachPt j ∈ J → j = k := by
    intro j hj
    by_contra hne
    have hdiff : δ ≤ |(attachPt j : ℝ) - (attachPt k : ℝ)| := by
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have hle : (j : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hlt
        have hpos : 0 < (attachPt j : ℝ) - (attachPt k : ℝ) := by
          change 0 < 1 / ((j : ℝ) + 1) - 1 / ((k : ℝ) + 1)
          rw [sub_pos, div_lt_div_iff₀ (by positivity) (by positivity)]
          linarith
        rw [abs_of_pos hpos]
        change 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) ≤ 1 / ((j : ℝ) + 1) - 1 / ((k : ℝ) + 1)
        have hsub : 1 / ((j : ℝ) + 1) - 1 / ((k : ℝ) + 1) =
            ((k : ℝ) - (j : ℝ)) / (((j : ℝ) + 1) * ((k : ℝ) + 1)) := by
          field_simp; ring
        rw [hsub, div_le_div_iff₀ (by positivity) (by positivity)]
        have hk1 : (1 : ℝ) ≤ (k : ℝ) - (j : ℝ) := by linarith
        have hj0 : (0 : ℝ) ≤ (j : ℝ) := Nat.cast_nonneg j
        have hk0 : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
        have hjk : (j : ℝ) + 1 ≤ (k : ℝ) + 2 := by linarith
        have h1 : ((j : ℝ) + 1) * ((k : ℝ) + 1) ≤ (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) := by
          nlinarith
        have h2 : 2 * ((k : ℝ) + 1) * ((k : ℝ) + 2) ≤
            ((k : ℝ) - (j : ℝ)) * (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) := by
          exact le_mul_of_one_le_left (by positivity) hk1
        linarith
      · have hle : (k : ℝ) + 1 ≤ (j : ℝ) := by exact_mod_cast hgt
        have hpos : 0 < (attachPt k : ℝ) - (attachPt j : ℝ) := by
          change 0 < 1 / ((k : ℝ) + 1) - 1 / ((j : ℝ) + 1)
          rw [sub_pos, div_lt_div_iff₀ (by positivity) (by positivity)]
          linarith
        rw [abs_sub_comm, abs_of_pos hpos]
        change 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) ≤ 1 / ((k : ℝ) + 1) - 1 / ((j : ℝ) + 1)
        have h1 : 1 / ((j : ℝ) + 1) ≤ 1 / ((k : ℝ) + 2) := by
          rw [div_le_div_iff₀ (by positivity) (by positivity)]
          linarith
        have h2 : 1 / ((k : ℝ) + 1) - 1 / ((k : ℝ) + 2) =
            1 / (((k : ℝ) + 1) * ((k : ℝ) + 2)) := by
          field_simp; ring
        have h3 : 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) ≤
            1 / (((k : ℝ) + 1) * ((k : ℝ) + 2)) := by
          rw [div_le_div_iff₀ (by positivity) (by positivity)]
          nlinarith [Nat.cast_nonneg (α := ℝ) k]
        linarith
    exact not_lt_of_ge hdiff hj
  let W : Set SpineOfQuadrants := (embedQ k '' U) ∪ (spine '' J)
  refine ⟨W, ?_, Or.inr ⟨attachPt k, hJ_mem, rfl⟩, ?_, ?_⟩
  · rw [isOpen_iff]
    refine ⟨?_, fun j ↦ ?_, ?_⟩
    · have heq : spine ⁻¹' W = J := by
        ext t
        simp only [W, mem_preimage, mem_union, mem_image]
        constructor
        · rintro (⟨q, hqU, hEq⟩ | ⟨t', ht'J, hEq⟩)
          · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
            · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'; exact hEq' ▸ hJ_mem
            · rw [embedQ_of_ne k hq] at hEq; cases hEq
          · injection hEq with hEq'; exact hEq' ▸ ht'J
        · intro ht; exact Or.inr ⟨t, ht, rfl⟩
      rw [heq]; exact hJopen
    · by_cases hjk : j = k
      · subst hjk
        have heq : embedQ j ⁻¹' W = U := by
          ext q
          simp only [W, mem_preimage, mem_union, mem_image]
          constructor
          · rintro (⟨q', hq'U, hEq⟩ | ⟨t, _, hEq⟩)
            · exact embedQ_injective j hEq ▸ hq'U
            · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
              · subst hq; exact h0
              · rw [embedQ_of_ne j hq] at hEq; cases hEq
          · intro hqU; exact Or.inl ⟨q, hqU, rfl⟩
        rw [heq]; exact hU
      · have heq : embedQ j ⁻¹' W = ∅ := by
          ext q
          simp only [W, mem_preimage, mem_union, mem_image, mem_empty_iff_false, iff_false]
          rintro (⟨q', _, hEq⟩ | ⟨t, htJ, hEq⟩)
          · exact embedQ_ne_of_ne_idx hjk q q' hEq.symm
          · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
            · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'
              exact hjk (hJ_only_k j (hEq' ▸ htJ))
            · rw [embedQ_of_ne j hq] at hEq; cases hEq
        rw [heq]; exact isOpen_empty
    · rintro (⟨q, _, hEq⟩ | ⟨t, htJ, hEq⟩)
      · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
        · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'
          exact absurd (congrArg Subtype.val hEq') (attachPt_pos k).ne'
        · rw [embedQ_of_ne k hq] at hEq; cases hEq
      · injection hEq with hEq'; exact False.elim (hJ_not_zero (hEq' ▸ htJ))
  · ext q
    simp only [W, mem_preimage, mem_union, mem_image]
    constructor
    · rintro (⟨q', hq'U, hEq⟩ | ⟨t, _, hEq⟩)
      · exact embedQ_injective k hEq ▸ hq'U
      · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
        · subst hq; exact h0
        · rw [embedQ_of_ne k hq] at hEq; cases hEq
    · intro hqU; exact Or.inl ⟨q, hqU, rfl⟩
  · rintro x (hxU | ⟨t, _, rfl⟩) hproj
    · exact hxU
    · change t = attachPt k at hproj
      rw [hproj]
      exact ⟨TwoEndedQuadrant.pt (0, 0), h0, embedQ_origin k⟩

/-- Regular open separation from two disjoint open neighbourhoods. -/
private theorem exists_regularOpen_of_disjoint {x y : SpineOfQuadrants}
    {U V : Set SpineOfQuadrants} (hU : IsOpen U) (hV : IsOpen V) (hx : x ∈ U) (hy : y ∈ V)
    (hd : Disjoint U V) :
    ∃ W : Set SpineOfQuadrants, IsRegularOpen W ∧ x ∈ W ∧ y ∉ W := by
  refine ⟨interior (closure U), isRegularOpen_interior_closure U,
    interior_maximal subset_closure hU hx, fun hy' ↦ ?_⟩
  obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.mp (interior_subset hy') V hV hy
  exact disjoint_left.mp hd hzU hzV

/-- `embedQ k '' colNbhd 1` is regular open in `SpineOfQuadrants`. -/
private theorem isRegularOpen_embedQ_colNbhd (k : ℕ) :
    IsRegularOpen (embedQ k '' TwoEndedQuadrant.colNbhd 1) := by
  have hnot0 : TwoEndedQuadrant.pt (0, 0) ∉ TwoEndedQuadrant.colNbhd 1 := by
    change ¬ ((1 : ℝ≥0) < 0); exact not_lt_of_ge zero_le
  have hopen : IsOpen (embedQ k '' TwoEndedQuadrant.colNbhd 1) :=
    isOpen_embedQ_image_of_notMem (TwoEndedQuadrant.isOpen_colNbhd 1) hnot0
  rw [isRegularOpen_iff]
  refine subset_antisymm ?_ (interior_maximal subset_closure hopen)
  have hcl : closure (embedQ k '' TwoEndedQuadrant.colNbhd 1) ⊆
      embedQ k '' closure (TwoEndedQuadrant.colNbhd 1) :=
    closure_minimal (image_mono subset_closure)
      ((isClosedEmbedding_embedQ k).isClosedMap _ isClosed_closure)
  intro x hx
  obtain ⟨q, hqcl, rfl⟩ := hcl (interior_subset hx)
  have hpre_open :
      IsOpen (embedQ k ⁻¹' interior (closure (embedQ k '' TwoEndedQuadrant.colNbhd 1))) :=
    (isOpen_iff.mp isOpen_interior).2.1 k
  have hpre_sub : embedQ k ⁻¹' interior (closure (embedQ k '' TwoEndedQuadrant.colNbhd 1)) ⊆
      closure (TwoEndedQuadrant.colNbhd 1) := by
    intro q' hq'
    obtain ⟨q'', hq''cl, hEq⟩ := hcl (interior_subset hq')
    exact embedQ_injective k hEq ▸ hq''cl
  have hq_int : q ∈ interior (closure (TwoEndedQuadrant.colNbhd 1)) :=
    interior_maximal hpre_sub hpre_open hx
  have hreg : interior (closure (TwoEndedQuadrant.colNbhd 1)) = TwoEndedQuadrant.colNbhd 1 :=
    isRegularOpen_iff.mp (TwoEndedQuadrant.isRegularOpen_colNbhd zero_lt_one)
  exact ⟨q, hreg ▸ hq_int, rfl⟩

/-- `embedQ k '' rowNbhd 1` is regular open in `SpineOfQuadrants`. -/
private theorem isRegularOpen_embedQ_rowNbhd (k : ℕ) :
    IsRegularOpen (embedQ k '' TwoEndedQuadrant.rowNbhd 1) := by
  have hnot0 : TwoEndedQuadrant.pt (0, 0) ∉ TwoEndedQuadrant.rowNbhd 1 := by
    change ¬ ((1 : ℝ≥0) < 0); exact not_lt_of_ge zero_le
  have hopen : IsOpen (embedQ k '' TwoEndedQuadrant.rowNbhd 1) :=
    isOpen_embedQ_image_of_notMem (TwoEndedQuadrant.isOpen_rowNbhd 1) hnot0
  rw [isRegularOpen_iff]
  refine subset_antisymm ?_ (interior_maximal subset_closure hopen)
  have hcl : closure (embedQ k '' TwoEndedQuadrant.rowNbhd 1) ⊆
      embedQ k '' closure (TwoEndedQuadrant.rowNbhd 1) :=
    closure_minimal (image_mono subset_closure)
      ((isClosedEmbedding_embedQ k).isClosedMap _ isClosed_closure)
  intro x hx
  obtain ⟨q, hqcl, rfl⟩ := hcl (interior_subset hx)
  have hpre_open :
      IsOpen (embedQ k ⁻¹' interior (closure (embedQ k '' TwoEndedQuadrant.rowNbhd 1))) :=
    (isOpen_iff.mp isOpen_interior).2.1 k
  have hpre_sub : embedQ k ⁻¹' interior (closure (embedQ k '' TwoEndedQuadrant.rowNbhd 1)) ⊆
      closure (TwoEndedQuadrant.rowNbhd 1) := by
    intro q' hq'
    obtain ⟨q'', hq''cl, hEq⟩ := hcl (interior_subset hq')
    exact embedQ_injective k hEq ▸ hq''cl
  have hq_int : q ∈ interior (closure (TwoEndedQuadrant.rowNbhd 1)) :=
    interior_maximal hpre_sub hpre_open hx
  have hreg_row : IsRegularOpen (TwoEndedQuadrant.rowNbhd 1) := by
    have heq :
        TwoEndedQuadrant.rowNbhd 1 = TwoEndedQuadrant.swap ⁻¹' TwoEndedQuadrant.colNbhd 1 := by
      ext z; cases z <;> rfl
    rw [heq, isRegularOpen_iff, ← TwoEndedQuadrant.swap.preimage_closure,
      ← TwoEndedQuadrant.swap.preimage_interior,
      isRegularOpen_iff.mp (TwoEndedQuadrant.isRegularOpen_colNbhd zero_lt_one)]
  exact ⟨q, isRegularOpen_iff.mp hreg_row ▸ hq_int, rfl⟩

/-- The spine of two-ended quadrants is semi-Hausdorff. -/
theorem semiHausdorffSpace : SemiHausdorffSpace SpineOfQuadrants := by
  constructor
  intro x y hxy
  by_cases hproj : proj x ≠ proj y
  · obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hproj
    exact exists_regularOpen_of_disjoint (hU.preimage continuous_proj) (hV.preimage continuous_proj)
      hxU hyV (hUV.preimage proj)
  · push Not at hproj
    -- Both `x` and `y` lie in the same copy `embedQ k`.
    have hsame : ∃ k q₁ q₂, x = embedQ k q₁ ∧ y = embedQ k q₂ := by
      cases x with
      | spine s =>
        cases y with
        | spine t => exact absurd (congrArg spine hproj) hxy
        | branch k q =>
          have hs : s = attachPt k := hproj
          exact ⟨k, TwoEndedQuadrant.pt (0, 0), q.val, by rw [hs, embedQ_origin],
            (embedQ_of_ne k q.property).symm⟩
      | branch k q =>
        cases y with
        | spine t =>
          have ht : attachPt k = t := hproj
          exact ⟨k, q.val, TwoEndedQuadrant.pt (0, 0), (embedQ_of_ne k q.property).symm,
            by rw [← ht, embedQ_origin]⟩
        | branch j r =>
          have hkj : k = j := attachPt_injective hproj
          subst hkj
          exact ⟨k, q.val, r.val, (embedQ_of_ne k q.property).symm,
            (embedQ_of_ne k r.property).symm⟩
    obtain ⟨k, q₁, q₂, rfl, rfl⟩ := hsame
    have hq12 : q₁ ≠ q₂ := fun h ↦ hxy (congrArg (embedQ k) h)
    have hsep_of_t2 : ∀ U V : Set TwoEndedQuadrant, IsOpen U → IsOpen V →
        q₁ ∈ U → q₂ ∈ V → Disjoint U V →
        ∃ W : Set SpineOfQuadrants, IsRegularOpen W ∧ embedQ k q₁ ∈ W ∧ embedQ k q₂ ∉ W := by
      intro U V hU hV hq₁ hq₂ hUV
      by_cases h0U : TwoEndedQuadrant.pt (0, 0) ∈ U
      · have h0V : TwoEndedQuadrant.pt (0, 0) ∉ V := fun h ↦ disjoint_left.mp hUV h0U h
        obtain ⟨W, hWopen, _, hWpre, hWproj⟩ := exists_open_around_origin k hU h0U
        have hVopen : IsOpen (embedQ k '' V) := isOpen_embedQ_image_of_notMem hV h0V
        have hdisj : Disjoint W (embedQ k '' V) := by
          rw [Set.disjoint_iff]
          rintro z ⟨hzW, q, hqV, rfl⟩
          exact disjoint_left.mp hUV (hWpre ▸ hzW) hqV
        have hq₁W : embedQ k q₁ ∈ W := by rw [← mem_preimage, hWpre]; exact hq₁
        exact exists_regularOpen_of_disjoint hWopen hVopen hq₁W ⟨q₂, hq₂, rfl⟩ hdisj
      · by_cases h0V : TwoEndedQuadrant.pt (0, 0) ∈ V
        · obtain ⟨W, hWopen, _, hWpre, _⟩ := exists_open_around_origin k hV h0V
          have hUopen : IsOpen (embedQ k '' U) := isOpen_embedQ_image_of_notMem hU h0U
          have hdisj : Disjoint (embedQ k '' U) W := by
            rw [Set.disjoint_iff]
            rintro z ⟨⟨q, hqU, rfl⟩, hzW⟩
            exact disjoint_left.mp hUV hqU (hWpre ▸ hzW)
          have hq₂W : embedQ k q₂ ∈ W := by rw [← mem_preimage, hWpre]; exact hq₂
          exact exists_regularOpen_of_disjoint hUopen hWopen ⟨q₁, hq₁, rfl⟩ hq₂W hdisj
        · exact exists_regularOpen_of_disjoint (isOpen_embedQ_image_of_notMem hU h0U)
            (isOpen_embedQ_image_of_notMem hV h0V) ⟨q₁, hq₁, rfl⟩ ⟨q₂, hq₂, rfl⟩
            (disjoint_image_of_injective (embedQ_injective k) hUV)
    cases q₁ with
    | pt p =>
      obtain ⟨U, V, hU, hV, hpU, hqV, hUV⟩ := TwoEndedQuadrant.t2_separation_pt p hq12
      exact hsep_of_t2 U V hU hV hpU hqV hUV
    | colEnd =>
      cases q₂ with
      | pt p =>
        obtain ⟨U, V, hU, hV, hpU, hcV, hUV⟩ := TwoEndedQuadrant.t2_separation_pt p hq12.symm
        exact hsep_of_t2 V U hV hU hcV hpU hUV.symm
      | colEnd => exact absurd rfl hq12
      | rowEnd =>
        refine ⟨embedQ k '' TwoEndedQuadrant.colNbhd 1, isRegularOpen_embedQ_colNbhd k,
          ⟨TwoEndedQuadrant.colEnd, trivial, rfl⟩, ?_⟩
        rintro ⟨q, hq, hEq⟩
        have := embedQ_injective k hEq
        subst this
        exact False.elim hq
    | rowEnd =>
      cases q₂ with
      | pt p =>
        obtain ⟨U, V, hU, hV, hpU, hrV, hUV⟩ := TwoEndedQuadrant.t2_separation_pt p hq12.symm
        exact hsep_of_t2 V U hV hU hrV hpU hUV.symm
      | rowEnd => exact absurd rfl hq12
      | colEnd =>
        refine ⟨embedQ k '' TwoEndedQuadrant.rowNbhd 1, isRegularOpen_embedQ_rowNbhd k,
          ⟨TwoEndedQuadrant.rowEnd, trivial, rfl⟩, ?_⟩
        rintro ⟨q, hq, hEq⟩
        have := embedQ_injective k hEq
        subst this
        exact False.elim hq

/-! ### Embedded-arc connectedness -/

/-- Concatenating two closed-embedded paths that meet only at the shared endpoint yields a
closed-embedded path. -/
private theorem isClosedEmbedding_trans {X : Type*} [TopologicalSpace X] {a b c : X}
    {γ₁ : Path a b} {γ₂ : Path b c}
    (h₁ : IsClosedEmbedding γ₁) (h₂ : IsClosedEmbedding γ₂)
    (hmeet : ∀ s t : I, γ₁ s = γ₂ t → s = 1 ∧ t = 0) :
    IsClosedEmbedding (γ₁.trans γ₂) := by
  have hinj : Function.Injective (γ₁.trans γ₂) := by
    intro s t hst
    by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
    · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      have hEq := h₁.injective hst
      exact Subtype.ext (by
        have := congrArg Subtype.val hEq
        dsimp at this
        linarith)
    · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      obtain ⟨hs1, ht0⟩ := hmeet _ _ hst
      have h1 : 2 * (s : ℝ) = 1 := congrArg Subtype.val hs1
      have h2 : 2 * (t : ℝ) - 1 = 0 := congrArg Subtype.val ht0
      exact Subtype.ext (by linarith)
    · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      obtain ⟨ht1, hs0⟩ := hmeet _ _ hst.symm
      have h1 : 2 * (t : ℝ) = 1 := congrArg Subtype.val ht1
      have h2 : 2 * (s : ℝ) - 1 = 0 := congrArg Subtype.val hs0
      exact Subtype.ext (by linarith)
    · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      have hEq := h₂.injective hst
      exact Subtype.ext (by
        have := congrArg Subtype.val hEq
        dsimp at this
        linarith)
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap (γ₁.trans γ₂).continuous hinj ?_
  intro F hF
  let F₁ : Set I := F ∩ {t : I | (t : ℝ) ≤ 1 / 2}
  let F₂ : Set I := F ∩ {t : I | 1 / 2 ≤ (t : ℝ)}
  have hF_eq : F = F₁ ∪ F₂ := by
    ext t
    simp only [F₁, F₂, mem_union, mem_inter_iff, mem_ofPred_eq]
    constructor
    · intro ht
      rcases le_total (t : ℝ) (1 / 2) with h | h
      · exact Or.inl ⟨ht, h⟩
      · exact Or.inr ⟨ht, h⟩
    · rintro (⟨ht, _⟩ | ⟨ht, _⟩) <;> exact ht
  have hF₁_comp : IsCompact F₁ :=
    (hF.inter (isClosed_le continuous_subtypeVal continuous_const)).isCompact
  have hF₂_comp : IsCompact F₂ :=
    (hF.inter (isClosed_le continuous_const continuous_subtypeVal)).isCompact
  let φ₁ : I → I := fun t ↦ ⟨min 1 (2 * (t : ℝ)), le_min zero_le_one (by linarith [t.property.1]),
    min_le_left _ _⟩
  let φ₂ : I → I := fun t ↦ ⟨max 0 (2 * (t : ℝ) - 1), le_max_left _ _,
    max_le zero_le_one (by linarith [t.property.2])⟩
  have hφ₁_cont : Continuous φ₁ :=
    (continuous_const.min (continuous_const.mul continuous_subtypeVal)).subtype_mk _
  have hφ₂_cont : Continuous φ₂ :=
    (continuous_const.max
      ((continuous_const.mul continuous_subtypeVal).sub continuous_const)).subtype_mk _
  have himg₁ : (γ₁.trans γ₂) '' F₁ = γ₁ '' (φ₁ '' F₁) := by
    ext x
    simp only [mem_image]
    constructor
    · rintro ⟨t, ⟨htF, htle⟩, rfl⟩
      have htle' : (t : ℝ) ≤ 1 / 2 := htle
      refine ⟨φ₁ t, ⟨t, ⟨htF, htle⟩, rfl⟩, ?_⟩
      simp only [Path.trans_apply, htle', ↓reduceDIte]
      congr 1
      exact Subtype.ext (by dsimp [φ₁]; exact min_eq_right (by linarith))
    · rintro ⟨_, ⟨t, ⟨htF, htle⟩, rfl⟩, rfl⟩
      have htle' : (t : ℝ) ≤ 1 / 2 := htle
      refine ⟨t, ⟨htF, htle⟩, ?_⟩
      simp only [Path.trans_apply, htle', ↓reduceDIte]
      congr 1
      exact Subtype.ext (by dsimp [φ₁]; exact (min_eq_right (by linarith)).symm)
  have himg₂ : (γ₁.trans γ₂) '' F₂ = γ₂ '' (φ₂ '' F₂) := by
    ext x
    simp only [mem_image]
    constructor
    · rintro ⟨t, ⟨htF, htge⟩, rfl⟩
      refine ⟨φ₂ t, ⟨t, ⟨htF, htge⟩, rfl⟩, ?_⟩
      by_cases hlt : (t : ℝ) ≤ 1 / 2
      · have hhalf : (t : ℝ) = 1 / 2 := le_antisymm hlt htge
        simp only [Path.trans_apply, hlt, ↓reduceDIte]
        have h1 : (⟨2 * (t : ℝ), by linarith [t.property.1], by linarith⟩ : I) = 1 :=
          Subtype.ext (by dsimp; linarith)
        have h2 : φ₂ t = 0 := Subtype.ext (by dsimp [φ₂]; rw [hhalf]; norm_num)
        rw [h1, h2, γ₁.target, γ₂.source]
      · simp only [Path.trans_apply, hlt, ↓reduceDIte]
        congr 1
        exact Subtype.ext (by dsimp [φ₂]; exact max_eq_right (by linarith))
    · rintro ⟨_, ⟨t, ⟨htF, htge⟩, rfl⟩, rfl⟩
      refine ⟨t, ⟨htF, htge⟩, ?_⟩
      by_cases hlt : (t : ℝ) ≤ 1 / 2
      · have hhalf : (t : ℝ) = 1 / 2 := le_antisymm hlt htge
        simp only [Path.trans_apply, hlt, ↓reduceDIte]
        have h1 : (⟨2 * (t : ℝ), by linarith [t.property.1], by linarith⟩ : I) = 1 :=
          Subtype.ext (by dsimp; linarith)
        have h2 : φ₂ t = 0 := Subtype.ext (by dsimp [φ₂]; rw [hhalf]; norm_num)
        rw [h1, h2, γ₁.target, γ₂.source]
      · simp only [Path.trans_apply, hlt, ↓reduceDIte]
        congr 1
        exact Subtype.ext (by dsimp [φ₂]; exact (max_eq_right (by linarith)).symm)
  rw [hF_eq, image_union, himg₁, himg₂]
  exact (h₁.isClosedMap _ (hF₁_comp.image hφ₁_cont).isClosed).union
    (h₂.isClosedMap _ (hF₂_comp.image hφ₂_cont).isClosed)

/-- Reversing a closed-embedded path yields a closed-embedded path. -/
private theorem isClosedEmbedding_symm {X : Type*} [TopologicalSpace X] {a b : X}
    {γ : Path a b} (hγ : IsClosedEmbedding γ) : IsClosedEmbedding γ.symm := by
  have hcont : Continuous (unitInterval.symm : I → I) :=
    (continuous_const.sub continuous_subtypeVal).subtype_mk _
  let e : I ≃ₜ I :=
    { toFun := unitInterval.symm
      invFun := unitInterval.symm
      left_inv := unitInterval.symm_symm
      right_inv := unitInterval.symm_symm
      continuous_toFun := hcont
      continuous_invFun := hcont }
  have heq : (γ.symm : I → X) = (γ : I → X) ∘ e := rfl
  rw [heq]
  exact hγ.comp e.isClosedEmbedding

/-- Closed-embedded path in `TwoEndedQuadrant` from `colEnd` to `pt (0, 0)` along the horizontal
axis. -/
private theorem exists_closedArc_colEnd_origin_Q :
    ∃ γ : Path TwoEndedQuadrant.colEnd (TwoEndedQuadrant.pt (0, 0)), IsClosedEmbedding γ := by
  let f : I → TwoEndedQuadrant := fun t ↦
    if (t : ℝ) = 0 then TwoEndedQuadrant.colEnd
    else TwoEndedQuadrant.pt (Real.toNNReal ((1 - (t : ℝ)) / (t : ℝ)), 0)
  have hf0 : f 0 = TwoEndedQuadrant.colEnd := by simp [f]
  have hf1 : f 1 = TwoEndedQuadrant.pt (0, 0) := by simp [f]
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht0 : (t : ℝ) = 0
    · have hft : f t = TwoEndedQuadrant.colEnd := by simp only [f, ht0, ↓reduceIte]
      rw [ContinuousAt, hft, TwoEndedQuadrant.hasBasis_nhds_colEnd.tendsto_right_iff]
      intro N _
      have hpos : (0 : ℝ) < (N : ℝ) + 2 := by positivity
      let δ : ℝ := 1 / ((N : ℝ) + 2)
      have hopen : IsOpen {s : I | (s : ℝ) < δ} := isOpen_lt continuous_subtypeVal continuous_const
      filter_upwards [hopen.mem_nhds (by change (t : ℝ) < δ; rw [ht0]; exact div_pos one_pos hpos)]
        with s hs
      have hs' : (s : ℝ) < δ := hs
      by_cases hs0 : (s : ℝ) = 0
      · simp only [f, hs0, ↓reduceIte]; trivial
      · simp only [f, hs0, ↓reduceIte, TwoEndedQuadrant.colNbhd, mem_ofPred_eq]
        have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
        change (N : ℝ) < (Real.toNNReal ((1 - (s : ℝ)) / (s : ℝ)) : ℝ)
        rw [Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr s.property.2) hspos.le),
          lt_div_iff₀ hspos]
        have h1 : ((N : ℝ) + 2) * (s : ℝ) < ((N : ℝ) + 2) * δ :=
          mul_lt_mul_of_pos_left hs' hpos
        have h2 : ((N : ℝ) + 2) * δ = 1 := by dsimp [δ]; field_simp
        linarith
    · let g : I → TwoEndedQuadrant := fun s ↦
        TwoEndedQuadrant.pt (Real.toNNReal ((1 - (s : ℝ)) / (s : ℝ)), 0)
      have hg_cont : ContinuousAt g t := by
        refine TwoEndedQuadrant.isOpenEmbedding_pt.continuous.continuousAt.comp ?_
        refine ContinuousAt.prodMk ?_ continuousAt_const
        exact continuous_real_toNNReal.continuousAt.comp
          ((continuousAt_const.sub continuous_subtypeVal.continuousAt).div
            continuous_subtypeVal.continuousAt ht0)
      refine hg_cont.congr ?_
      have hpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
      filter_upwards [(isOpen_lt continuous_const continuous_subtypeVal).mem_nhds hpos] with s hs
      have hs0 : (s : ℝ) ≠ 0 := ne_of_gt hs
      simp only [f, g, hs0, ↓reduceIte]
  have hf_inj : Function.Injective f := by
    intro s t hst
    by_cases hs0 : (s : ℝ) = 0 <;> by_cases ht0 : (t : ℝ) = 0
    · exact Subtype.ext (hs0.trans ht0.symm)
    · simp only [f, hs0, ht0, ↓reduceIte] at hst; cases hst
    · simp only [f, hs0, ht0, ↓reduceIte] at hst; cases hst
    · simp only [f, hs0, ht0, ↓reduceIte] at hst
      have h1 := congrArg NNReal.toReal (congrArg Prod.fst (TwoEndedQuadrant.pt_injective hst))
      rw [Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr s.property.2) s.property.1),
        Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr t.property.2) t.property.1),
        div_eq_div_iff hs0 ht0] at h1
      exact Subtype.ext (by linarith)
  have hclosed_range : IsClosed (range f) := by
    rw [← isOpen_compl_iff, TwoEndedQuadrant.isOpen_iff]
    refine ⟨?_, fun h ↦ False.elim (h ⟨0, hf0⟩), fun _ ↦ ⟨0, fun p hp ⟨t, ht⟩ ↦ ?_⟩⟩
    · have heq : TwoEndedQuadrant.pt ⁻¹' (range f)ᶜ = {p : ℝ≥0 × ℝ≥0 | 0 < p.2} := by
        ext p
        simp only [mem_preimage, mem_compl_iff, mem_range, mem_ofPred_eq]
        constructor
        · intro hnot
          by_contra hle
          have hp2 : p.2 = 0 := le_antisymm (le_of_not_gt hle) zero_le
          let t : I := ⟨1 / ((p.1 : ℝ) + 1), by positivity, by
            rw [div_le_one (by positivity)]; linarith [p.1.coe_nonneg]⟩
          apply hnot
          refine ⟨t, ?_⟩
          have ht0 : (t : ℝ) ≠ 0 := by change 1 / ((p.1 : ℝ) + 1) ≠ 0; positivity
          simp only [f, ht0, ↓reduceIte]
          apply congrArg TwoEndedQuadrant.pt
          refine Prod.ext (Subtype.ext ?_) (by exact hp2.symm)
          change (Real.toNNReal ((1 - (t : ℝ)) / (t : ℝ)) : ℝ) = (p.1 : ℝ)
          rw [Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr t.property.2) t.property.1)]
          change (1 - 1 / ((p.1 : ℝ) + 1)) / (1 / ((p.1 : ℝ) + 1)) = (p.1 : ℝ)
          have hpos : (p.1 : ℝ) + 1 ≠ 0 := by positivity
          field_simp
          ring
        · rintro hp2 ⟨t, ht⟩
          by_cases ht0 : (t : ℝ) = 0
          · simp only [f, ht0, ↓reduceIte] at ht; cases ht
          · simp only [f, ht0, ↓reduceIte] at ht
            have h0 := congrArg Prod.snd (TwoEndedQuadrant.pt_injective ht)
            exact absurd h0.symm (ne_of_gt hp2)
      rw [heq]
      exact isOpen_lt continuous_const continuous_snd
    · by_cases ht0 : (t : ℝ) = 0
      · simp only [f, ht0, ↓reduceIte] at ht; cases ht
      · simp only [f, ht0, ↓reduceIte] at ht
        have h0 := congrArg Prod.snd (TwoEndedQuadrant.pt_injective ht)
        exact absurd h0.symm (ne_of_gt hp)
  have hf_ne : ∀ t, f t ≠ TwoEndedQuadrant.rowEnd := fun t ↦ by
    by_cases ht0 : (t : ℝ) = 0 <;> simp only [f, ht0, ↓reduceIte] <;> intro h <;> cases h
  let fSub : I → {x : TwoEndedQuadrant // x ≠ TwoEndedQuadrant.rowEnd} := fun t ↦ ⟨f t, hf_ne t⟩
  have hfSub_cont : Continuous fSub := hf_cont.subtype_mk hf_ne
  have hf_emb : IsEmbedding f :=
    let : T2Space {x : TwoEndedQuadrant // x ≠ TwoEndedQuadrant.rowEnd} :=
      TwoEndedQuadrant.t2Space_ne_rowEnd
    IsEmbedding.subtypeVal.comp
      ((hfSub_cont.isClosedEmbedding
        (fun s t h ↦ hf_inj (congrArg Subtype.val h))).isEmbedding)
  exact ⟨⟨⟨f, hf_cont⟩, hf0, hf1⟩, ⟨hf_emb, hclosed_range⟩⟩

/-- Every non-origin point `q` of `TwoEndedQuadrant` is joined to `pt (0, 0)` by a closed-embedded
path. -/
private theorem exists_closedArc_to_origin_Q (q : TwoEndedQuadrant)
    (hq : q ≠ TwoEndedQuadrant.pt (0, 0)) :
    ∃ γ : Path q (TwoEndedQuadrant.pt (0, 0)), IsClosedEmbedding γ := by
  cases q with
  | pt p =>
    have hp0 : p ≠ (0, 0) := fun h ↦ hq (congrArg TwoEndedQuadrant.pt h)
    let seg : I → ℝ≥0 × ℝ≥0 := fun t ↦
      (Real.toNNReal ((1 - (t : ℝ)) * (p.1 : ℝ)),
       Real.toNNReal ((1 - (t : ℝ)) * (p.2 : ℝ)))
    have hseg_cont : Continuous seg := by
      refine Continuous.prodMk ?_ ?_
      · exact continuous_real_toNNReal.comp
          ((continuous_const.sub continuous_subtypeVal).mul continuous_const)
      · exact continuous_real_toNNReal.comp
          ((continuous_const.sub continuous_subtypeVal).mul continuous_const)
    have hseg_inj : Function.Injective seg := by
      intro s t hst
      have h1 := congrArg NNReal.toReal (congrArg Prod.fst hst)
      have h2 := congrArg NNReal.toReal (congrArg Prod.snd hst)
      have hs1 : 0 ≤ 1 - (s : ℝ) := sub_nonneg.mpr s.property.2
      have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
      rw [Real.coe_toNNReal _ (mul_nonneg hs1 p.1.coe_nonneg),
        Real.coe_toNNReal _ (mul_nonneg ht1 p.1.coe_nonneg)] at h1
      rw [Real.coe_toNNReal _ (mul_nonneg hs1 p.2.coe_nonneg),
        Real.coe_toNNReal _ (mul_nonneg ht1 p.2.coe_nonneg)] at h2
      by_contra hne
      have hst' : (t : ℝ) - (s : ℝ) ≠ 0 := sub_ne_zero.mpr (fun h ↦ hne (Subtype.ext h.symm))
      have hp1 : (p.1 : ℝ) = 0 :=
        (mul_eq_zero.mp (show ((t : ℝ) - (s : ℝ)) * (p.1 : ℝ) = 0 by linarith)).resolve_left hst'
      have hp2 : (p.2 : ℝ) = 0 :=
        (mul_eq_zero.mp (show ((t : ℝ) - (s : ℝ)) * (p.2 : ℝ) = 0 by linarith)).resolve_left hst'
      exact hp0 (Prod.ext (Subtype.ext hp1) (Subtype.ext hp2))
    have hclosed : IsClosedMap (TwoEndedQuadrant.pt ∘ seg) := by
      intro F hF
      have hcomp : IsCompact (seg '' F) := hF.isCompact.image hseg_cont
      rw [image_comp, ← isOpen_compl_iff, TwoEndedQuadrant.isOpen_iff]
      refine ⟨?_, ?_, ?_⟩
      · rw [preimage_compl, preimage_image_eq _ TwoEndedQuadrant.pt_injective]
        exact hcomp.isClosed.isOpen_compl
      · intro _
        refine ⟨p.1 + 1, fun r hr ⟨q', ⟨t, _, hqt⟩, hEq⟩ ↦ ?_⟩
        have hseg_r : seg t = r := hqt.trans (TwoEndedQuadrant.pt_injective hEq)
        have h1 := congrArg NNReal.toReal (congrArg Prod.fst hseg_r)
        have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
        rw [Real.coe_toNNReal _ (mul_nonneg ht1 p.1.coe_nonneg)] at h1
        have hle : (1 - (t : ℝ)) * (p.1 : ℝ) ≤ (p.1 : ℝ) := by
          nlinarith [t.property.1, p.1.coe_nonneg]
        have hr' : (p.1 : ℝ) + 1 < (r.1 : ℝ) := by exact_mod_cast hr
        linarith
      · intro _
        refine ⟨p.2 + 1, fun r hr ⟨q', ⟨t, _, hqt⟩, hEq⟩ ↦ ?_⟩
        have hseg_r : seg t = r := hqt.trans (TwoEndedQuadrant.pt_injective hEq)
        have h2 := congrArg NNReal.toReal (congrArg Prod.snd hseg_r)
        have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
        rw [Real.coe_toNNReal _ (mul_nonneg ht1 p.2.coe_nonneg)] at h2
        have hle : (1 - (t : ℝ)) * (p.2 : ℝ) ≤ (p.2 : ℝ) := by
          nlinarith [t.property.1, p.2.coe_nonneg]
        have hr' : (p.2 : ℝ) + 1 < (r.2 : ℝ) := by exact_mod_cast hr
        linarith
    refine ⟨⟨⟨TwoEndedQuadrant.pt ∘ seg,
        TwoEndedQuadrant.isOpenEmbedding_pt.continuous.comp hseg_cont⟩,
      ?_, ?_⟩, IsClosedEmbedding.of_continuous_injective_isClosedMap
      (TwoEndedQuadrant.isOpenEmbedding_pt.continuous.comp hseg_cont)
      (TwoEndedQuadrant.pt_injective.comp hseg_inj) hclosed⟩
    · apply congrArg TwoEndedQuadrant.pt; ext <;> simp [seg]
    · apply congrArg TwoEndedQuadrant.pt; ext <;> simp [seg]
  | colEnd => exact exists_closedArc_colEnd_origin_Q
  | rowEnd =>
    obtain ⟨γ, hγ⟩ := exists_closedArc_colEnd_origin_Q
    refine ⟨γ.map TwoEndedQuadrant.swap.continuous, TwoEndedQuadrant.swap.isClosedEmbedding.comp hγ⟩

/-- Closed-embedded path along the spine between two distinct points `s, t ∈ I`. -/
private theorem exists_closedArc_spine {s t : I} (hst : s ≠ t) :
    ∃ γ : Path (spine s) (spine t), IsClosedEmbedding γ ∧ range γ ⊆ range spine := by
  let seg : I → I := fun u ↦
    ⟨(1 - (u : ℝ)) * (s : ℝ) + (u : ℝ) * (t : ℝ), by
      have hu0 : 0 ≤ (u : ℝ) := u.property.1
      have hu1 : 0 ≤ 1 - (u : ℝ) := sub_nonneg.mpr u.property.2
      have hs0 : 0 ≤ (s : ℝ) := s.property.1
      have ht0 : 0 ≤ (t : ℝ) := t.property.1
      positivity, by
      have := sub_nonneg.mpr u.property.2
      nlinarith [u.property.1, u.property.2, s.property.2, t.property.2]⟩
  have hseg_cont : Continuous seg :=
    (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)).subtype_mk _
  have hseg_inj : Function.Injective seg := by
    intro u v huv
    have h1 := congrArg Subtype.val huv
    dsimp [seg] at h1
    have h2 : ((u : ℝ) - (v : ℝ)) * ((t : ℝ) - (s : ℝ)) = 0 := by linarith
    have hts : (t : ℝ) - (s : ℝ) ≠ 0 := sub_ne_zero.mpr (fun h ↦ hst (Subtype.ext h.symm))
    exact Subtype.ext (sub_eq_zero.mp ((mul_eq_zero.mp h2).resolve_right hts))
  have hseg_closed : IsClosedEmbedding seg := hseg_cont.isClosedEmbedding hseg_inj
  refine ⟨⟨⟨spine ∘ seg, isClosedEmbedding_spine.continuous.comp hseg_cont⟩,
    congrArg spine (Subtype.ext (by simp [seg])),
    congrArg spine (Subtype.ext (by simp [seg]))⟩,
    isClosedEmbedding_spine.comp hseg_closed, ?_⟩
  rintro _ ⟨u, rfl⟩
  exact ⟨seg u, rfl⟩

/-- The spine of two-ended quadrants is connected by embedded arcs. -/
theorem embeddedArcConnected : ArcConnectedSpace SpineOfQuadrants := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | spine s =>
    cases y with
    | spine t =>
      have hst : s ≠ t := fun h ↦ hxy (congrArg spine h)
      obtain ⟨γ, hγ, _⟩ := exists_closedArc_spine hst
      exact ⟨γ, hγ.isEmbedding⟩
    | branch k q =>
      obtain ⟨γQ, hγQ⟩ := exists_closedArc_to_origin_Q q.val q.property
      let γBranch : Path (spine (attachPt k)) (branch k q) :=
        (γQ.symm.map (isClosedEmbedding_embedQ k).continuous).cast
          (embedQ_origin k).symm (embedQ_of_ne k q.property).symm
      have hγBranch : IsClosedEmbedding γBranch :=
        (isClosedEmbedding_embedQ k).comp (isClosedEmbedding_symm hγQ)
      by_cases hs : s = attachPt k
      · subst hs
        exact ⟨γBranch, hγBranch.isEmbedding⟩
      · obtain ⟨γS, hγS, hγS_sub⟩ := exists_closedArc_spine hs
        refine ⟨γS.trans γBranch, (isClosedEmbedding_trans hγS hγBranch ?_).isEmbedding⟩
        intro u v huv
        have hv_spine : γBranch v ∈ range spine := huv ▸ hγS_sub ⟨u, rfl⟩
        have hv0 : v = 0 := by
          obtain ⟨r, hr⟩ := hv_spine
          have heq : γBranch v = embedQ k (γQ.symm v) := rfl
          rw [heq] at hr
          by_cases h0 : γQ.symm v = TwoEndedQuadrant.pt (0, 0)
          · have hsymm : γQ (unitInterval.symm v) = γQ 1 := by
              change γQ.symm v = γQ 1; rw [h0, γQ.target]
            have := hγQ.injective hsymm
            have hvv : (1 : ℝ) - (v : ℝ) = 1 := congrArg Subtype.val this
            exact Subtype.ext (by rw [Set.Icc.coe_zero]; linarith)
          · rw [embedQ_of_ne k h0] at hr; cases hr
        subst hv0
        have hu1 : γS u = γS 1 := by rw [huv, γBranch.source, γS.target]
        exact ⟨hγS.injective hu1, rfl⟩
  | branch k q =>
    cases y with
    | spine t =>
      obtain ⟨γQ, hγQ⟩ := exists_closedArc_to_origin_Q q.val q.property
      let γBranch : Path (branch k q) (spine (attachPt k)) :=
        (γQ.map (isClosedEmbedding_embedQ k).continuous).cast
          (embedQ_of_ne k q.property).symm (embedQ_origin k).symm
      have hγBranch : IsClosedEmbedding γBranch :=
        (isClosedEmbedding_embedQ k).comp hγQ
      by_cases ht : attachPt k = t
      · subst ht
        exact ⟨γBranch, hγBranch.isEmbedding⟩
      · obtain ⟨γS, hγS, hγS_sub⟩ := exists_closedArc_spine ht
        refine ⟨γBranch.trans γS, (isClosedEmbedding_trans hγBranch hγS ?_).isEmbedding⟩
        intro u v huv
        have hu_spine : γBranch u ∈ range spine := huv.symm ▸ hγS_sub ⟨v, rfl⟩
        have hu1 : u = 1 := by
          obtain ⟨r, hr⟩ := hu_spine
          have heq : γBranch u = embedQ k (γQ u) := rfl
          rw [heq] at hr
          by_cases h0 : γQ u = TwoEndedQuadrant.pt (0, 0)
          · exact hγQ.injective (h0.trans γQ.target.symm)
          · rw [embedQ_of_ne k h0] at hr; cases hr
        subst hu1
        have hv0 : γS 0 = γS v := γS.source.trans (γBranch.target.symm.trans huv)
        exact ⟨rfl, (hγS.injective hv0).symm⟩
    | branch j r =>
      by_cases hkj : k = j
      · subst hkj
        have hqr : q.val ≠ r.val := fun h ↦ hxy (congrArg (branch k) (Subtype.ext h))
        obtain ⟨γQ, hγQ⟩ := TwoEndedQuadrant.embeddedArcConnected.exists_arc q.val r.val hqr
        let γ : Path (branch k q) (branch k r) :=
          (γQ.map (isClosedEmbedding_embedQ k).continuous).cast
            (embedQ_of_ne k q.property).symm (embedQ_of_ne k r.property).symm
        exact ⟨γ, (isClosedEmbedding_embedQ k).isEmbedding.comp hγQ⟩
      · obtain ⟨γQ₁, hγQ₁⟩ := exists_closedArc_to_origin_Q q.val q.property
        obtain ⟨γQ₂, hγQ₂⟩ := exists_closedArc_to_origin_Q r.val r.property
        let γ₁ : Path (branch k q) (spine (attachPt k)) :=
          (γQ₁.map (isClosedEmbedding_embedQ k).continuous).cast
            (embedQ_of_ne k q.property).symm (embedQ_origin k).symm
        let γ₃ : Path (spine (attachPt j)) (branch j r) :=
          (γQ₂.symm.map (isClosedEmbedding_embedQ j).continuous).cast
            (embedQ_origin j).symm (embedQ_of_ne j r.property).symm
        have hγ₁ : IsClosedEmbedding γ₁ := (isClosedEmbedding_embedQ k).comp hγQ₁
        have hγ₃ : IsClosedEmbedding γ₃ :=
          (isClosedEmbedding_embedQ j).comp (isClosedEmbedding_symm hγQ₂)
        have hat : attachPt k ≠ attachPt j := fun h ↦ hkj (attachPt_injective h)
        obtain ⟨γ₂, hγ₂, hγ₂_sub⟩ := exists_closedArc_spine hat
        have h12 : IsClosedEmbedding (γ₁.trans γ₂) := by
          refine isClosedEmbedding_trans hγ₁ hγ₂ fun u v huv ↦ ?_
          have hu_spine : γ₁ u ∈ range spine := huv.symm ▸ hγ₂_sub ⟨v, rfl⟩
          have hu1 : u = 1 := by
            obtain ⟨s, hs⟩ := hu_spine
            have heq : γ₁ u = embedQ k (γQ₁ u) := rfl
            rw [heq] at hs
            by_cases h0 : γQ₁ u = TwoEndedQuadrant.pt (0, 0)
            · exact hγQ₁.injective (h0.trans γQ₁.target.symm)
            · rw [embedQ_of_ne k h0] at hs; cases hs
          subst hu1
          have hv0 : γ₂ 0 = γ₂ v := γ₂.source.trans (γ₁.target.symm.trans huv)
          exact ⟨rfl, (hγ₂.injective hv0).symm⟩
        refine ⟨(γ₁.trans γ₂).trans γ₃, (isClosedEmbedding_trans h12 hγ₃ ?_).isEmbedding⟩
        intro u v huv
        have hv0 : v = 0 := by
          have heq : γ₃ v = embedQ j (γQ₂.symm v) := rfl
          by_cases h0 : γQ₂.symm v = TwoEndedQuadrant.pt (0, 0)
          · have hsymm : γQ₂ (unitInterval.symm v) = γQ₂ 1 := by
              change γQ₂.symm v = γQ₂ 1; rw [h0, γQ₂.target]
            have := hγQ₂.injective hsymm
            have hvv : (1 : ℝ) - (v : ℝ) = 1 := congrArg Subtype.val this
            exact Subtype.ext (by rw [Set.Icc.coe_zero]; linarith)
          · exfalso
            rw [heq, embedQ_of_ne j h0] at huv
            by_cases hu : (u : ℝ) ≤ 1 / 2
            · simp only [Path.trans_apply, hu, ↓reduceDIte] at huv
              have heq1 : γ₁ ⟨2 * (u : ℝ), by linarith [u.property.1], by linarith⟩ =
                  embedQ k (γQ₁ _) := rfl
              rw [heq1] at huv
              exact embedQ_ne_of_ne_idx hkj _ _ (huv.trans (embedQ_of_ne j h0).symm)
            · simp only [Path.trans_apply, hu, ↓reduceDIte] at huv
              obtain ⟨s, hs⟩ := hγ₂_sub ⟨_, rfl⟩
              rw [← hs] at huv
              cases huv
        subst hv0
        have hu1 : (γ₁.trans γ₂) u = (γ₁.trans γ₂) 1 := by
          rw [huv, γ₃.source, (γ₁.trans γ₂).target]
        exact ⟨h12.injective hu1, rfl⟩

end SpineOfQuadrants

end TopologyByExample
