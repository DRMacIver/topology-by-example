/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFan
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomeomorphismGroupExamples

/-!
# Discontinuous inversion on the countable metric star with a sphere

Compress arm `n` by raising its radius to the power `n + 2`. A compact
set reaches any fixed positive radius in only finitely many arms, so the
compressions converge to the identity. Inversion fails the compact-open
test on the sequence of compressed midpoints together with the hub.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.MetricStar

open Fan Fan.Space WedgeAt

/-- The uniform star of countably many unit intervals. -/
abbrev Star := Fan.Space (⊥ : Filter ℕ) univ (0 : I)

private theorem continuous_fold : Continuous (fold : Star → I) := by
  rw [continuous_def]
  intro U hu
  refine Fan.isOpen_iff.mpr ⟨fun i ↦ ?_, fun hh ↦ ⟨⟨U, hu.mem_nhds hh, fun i t ht ↦ ?_⟩,
    by simp⟩⟩
  · simpa only [preimage_preimage, Function.comp_def, fold_arm, preimage_id'] using hu
  simpa using ht

private def adjust (n : ℕ) (e : I ≃ₜ I) : Star → Star
  | hub => hub
  | pt i t => arm i (if i = n then e t.val else t.val)

private theorem adjust_arm (n : ℕ) (e : I ≃ₜ I) (he : e 0 = 0) (i : ℕ) (t : I) :
    adjust n e (arm i t) = arm i (if i = n then e t else t) := by
  by_cases h : t = 0
  · subst t
    simp [he, adjust]
  rw [arm_ne i h]
  rfl

private theorem continuous_adjust (n : ℕ) (e : I ≃ₜ I) (he : e 0 = 0) :
    Continuous (adjust n e) := by
  rw [continuous_def]
  intro U hu
  have h := Fan.isOpen_iff.mp hu
  refine Fan.isOpen_iff.mpr ⟨fun i ↦ ?_, fun hh ↦ ⟨?_, by simp⟩⟩
  · rw [preimage_preimage]
    by_cases hi : i = n
    · simpa only [preimage_preimage, Function.comp_def, adjust_arm _ _ he, hi, ↓reduceIte] using
        (h.1 n).preimage e.continuous
    simpa only [Function.comp_def, adjust_arm _ _ he, hi, ↓reduceIte] using h.1 i
  obtain ⟨V, hv, hV⟩ := (h.2 hh).1
  refine ⟨V ∩ e ⁻¹' V, inter_mem hv (e.continuous.continuousAt.preimage_mem_nhds
    (by rwa [he])), fun i t ht ↦ ?_⟩
  rw [mem_preimage, adjust_arm _ _ he]
  split
  · exact hV i ht.2
  exact hV i ht.1

private theorem cancel (n : ℕ) (e : I ≃ₜ I) (he : e 0 = 0) :
    Function.LeftInverse (adjust n e.symm) (adjust n e) := by
  intro z
  obtain ⟨i, t, rfl⟩ := covered z
  have he' : e.symm 0 = 0 := e.symm_apply_eq.mpr he.symm
  rw [adjust_arm _ _ he, adjust_arm _ _ he']
  by_cases hi : i = n <;> simp [hi]

private def compress (n : ℕ) : I ≃ₜ I :=
  HomeoGroups.unitIntervalPow ((n + 2 : ℕ) : ℝ) (by positivity)

private theorem compress_val (n : ℕ) (t : I) :
    (compress n t).val = t.val ^ (n + 2) :=
  Real.rpow_natCast _ _

private theorem compress_zero (n : ℕ) : compress n 0 = 0 := by
  ext
  simp [compress_val]

private theorem compress_le (n : ℕ) (t : I) : compress n t ≤ t := by
  change (compress n t).val ≤ t.val
  exact (compress_val n t).le.trans
    (pow_le_of_le_one t.property.1 t.property.2 (by omega))

private def shift (n : ℕ) : Star ≃ₜ Star where
  toFun := adjust n (compress n)
  invFun := adjust n (compress n).symm
  left_inv := cancel n _ (compress_zero n)
  right_inv := cancel n (compress n).symm
    ((compress n).symm_apply_eq.mpr (compress_zero n).symm)
  continuous_toFun := continuous_adjust n _ (compress_zero n)
  continuous_invFun := continuous_adjust n _
    ((compress n).symm_apply_eq.mpr (compress_zero n).symm)

private theorem shift_arm (n i : ℕ) (t : I) :
    shift n (arm i t) = arm i (if i = n then compress n t else t) :=
  adjust_arm n _ (compress_zero n) _ _

private theorem short_arms {U : Set Star} (hu : IsOpen U) (hh : hub ∈ U) :
    ∃ c : I, 0 < c ∧ ∀ i t, t < c → (arm i t : Star) ∈ U := by
  obtain ⟨V, hv, hV⟩ := ((Fan.isOpen_iff.mp hu).2 hh).1
  obtain ⟨c, hc, hcv⟩ := exists_Ico_subset_of_mem_nhds hv ⟨1, zero_lt_one⟩
  exact ⟨c, hc, fun i t ht ↦ hV i (hcv ⟨bot_le, ht⟩)⟩

private theorem compact_arms {K : Set Star} (hk : IsCompact K) {c : I} (hc : 0 < c) :
    ∀ᶠ n in atTop, ∀ t, (arm n t : Star) ∈ K → t < c := by
  let D := (fold : Star → I) ⁻¹' Ici c
  have hd : IsCompact (K ∩ D) := hk.inter_right (isClosed_Ici.preimage continuous_fold)
  let V := fun i : ℕ ↦ (arm i : I → Star) '' {0}ᶜ
  have hv (i) : IsOpen (V i) := open_arm i isClosed_singleton.isOpen_compl (by simp)
  have hcov : K ∩ D ⊆ ⋃ i, V i := by
    intro z hz
    obtain ⟨i, t, rfl⟩ := covered z
    have h : c ≤ t := by simpa [D] using hz.2
    exact mem_iUnion.mpr ⟨i, t, (hc.trans_le h).ne', rfl⟩
  obtain ⟨F, hf⟩ := hd.elim_finite_subcover V hv hcov
  obtain ⟨m, hm⟩ := F.finite_toSet.bddAbove
  filter_upwards [eventually_gt_atTop m] with n hn
  intro t ht
  by_contra! h
  obtain ⟨i, hi, u, hu, he⟩ := mem_iUnion₂.mp (hf ⟨ht, by simpa [D] using h⟩)
  exact hn.not_ge ((arm_inj hu he).1 ▸ hm hi)

private theorem eventually_maps {K U : Set Star} (hk : IsCompact K) (hu : IsOpen U)
    (hku : K ⊆ U) : ∀ᶠ n in atTop, MapsTo (shift n) K U := by
  have : T2Space Star := Fan.hausdorff bot_le
  by_cases hh : hub ∈ K
  · obtain ⟨c, hc, h⟩ := short_arms hu (hku hh)
    filter_upwards [compact_arms hk hc] with n hn
    intro z hz
    obtain ⟨i, t, rfl⟩ := covered z
    rw [shift_arm]
    split
    · subst i
      exact h n _ ((compress_le n t).trans_lt (hn t hz))
    exact hku hz
  obtain ⟨c, hc, h⟩ := short_arms hk.isClosed.isOpen_compl hh
  filter_upwards [compact_arms hk hc] with n hn
  intro z hz
  obtain ⟨i, t, rfl⟩ := covered z
  have hi : i ≠ n := by
    rintro rfl
    exact h _ _ (hn _ hz) hz
  rw [shift_arm, ite_eq_right hi]
  exact hku hz

private def mid : I := ⟨1 / 2, by constructor <;> norm_num⟩

private theorem mid_lt (n : ℕ) : compress n mid < mid := by
  change (compress n mid).val < mid.val
  rw [compress_val, pow_succ]
  have h := pow_le_of_le_one mid.property.1 mid.property.2 (Nat.succ_ne_zero n)
  change (1 / 2 : ℝ) ^ (n + 1) ≤ 1 / 2 at h
  change (1 / 2 : ℝ) ^ (n + 1) * (1 / 2) < 1 / 2
  linarith

private theorem mid_tendsto :
    Tendsto (fun n ↦ (arm n (compress n mid) : Star)) atTop (𝓝 hub) := by
  have h : Tendsto (fun n ↦ compress n mid) atTop (𝓝 0) := by
    rw [tendsto_subtype_rng]
    simp only [compress_val]
    exact (tendsto_pow_atTop_nhds_zero_of_lt_one mid.property.1
      (show mid.val < 1 by change (1 / 2 : ℝ) < 1; norm_num)).comp (tendsto_add_atTop_nat 2)
  refine tendsto_nhds.mpr fun U hu hh ↦ ?_
  obtain ⟨c, hc, h'⟩ := short_arms hu hh
  filter_upwards [h (gt_mem_nhds hc)] with n hn
  exact h' n _ hn

variable {s : Tag.S}
local notation "W" => WedgeAt Tag.S Star s hub

private def extend (e : Star ≃ₜ Star) : W → W :=
  paste inl (inr ∘ e)

private theorem extend_inr (e : Star ≃ₜ Star) (he : e hub = hub) (x : Star) :
    extend (s := s) e (inr x) = inr (e x) := by
  exact paste_inr _ _ (by simp [he]) x

private theorem cancel_extend (e : Star ≃ₜ Star) (he : e hub = hub) :
    Function.LeftInverse (extend (s := s) e.symm) (extend e) := by
  intro z
  rcases Tag.parts z with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · simp [extend]
  rw [extend_inr _ he, extend_inr _ (e.symm_apply_eq.mpr he.symm), e.symm_apply_apply]

private theorem continuous_extend (e : Star ≃ₜ Star) (he : e hub = hub) :
    Continuous (extend (s := s) e) :=
  continuous_paste WedgeAt.continuous_inl (WedgeAt.continuous_inr.comp e.continuous) (by simp [he])

private def move (n : ℕ) : W ≃ₜ W where
  toFun := extend (shift n)
  invFun := extend (shift n).symm
  left_inv := cancel_extend _ rfl
  right_inv := cancel_extend (shift n).symm rfl
  continuous_toFun := continuous_extend _ rfl
  continuous_invFun := continuous_extend _ rfl

/-- Equip the homeomorphisms with the compact-open topology. -/
local instance : TopologicalSpace (W ≃ₜ W) := compactOpenHomeoTopology _

private theorem move_tendsto : Tendsto (move (s := s)) atTop (𝓝 (Homeomorph.refl W)) := by
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro K hk U hu hku
  have hk' : IsCompact ((inr : Star → W) ⁻¹' K) :=
    (WedgeAt.isClosedEmbedding_inr isClosed_singleton).isCompact_preimage hk
  filter_upwards [eventually_maps hk' (hu.preimage WedgeAt.continuous_inr)
    (fun _ h ↦ hku h)] with n hn
  intro z hz
  change extend (shift n) z ∈ U
  rcases Tag.parts z with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · rw [extend, paste_inl]
    exact hku hz
  rw [extend_inr _ rfl]
  exact hn hz

/-- Inversion on the tagged star is discontinuous at the identity. -/
theorem not_group : ¬ CompactOpenHomeoGroup W := by
  intro h
  have hinv : Tendsto (fun n ↦ (move (s := s) n).symm) atTop (𝓝 (Homeomorph.refl W)) :=
    (h.continuous_symm.tendsto (Homeomorph.refl W)).comp move_tendsto
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at hinv
  let p (n : ℕ) : W := inr (arm n (compress n mid))
  let K : Set W := insert (inr hub) (range p)
  have hk : IsCompact K :=
    ((WedgeAt.continuous_inr.tendsto hub).comp mid_tendsto).isCompact_insert_range
  let U := (fold ∘ (retractRight : W → Star)) ⁻¹' Iio mid
  have hu : IsOpen U := isOpen_Iio.preimage (continuous_fold.comp continuous_retractRight)
  have hku : K ⊆ U := by
    rintro _ (rfl | ⟨n, rfl⟩)
    · simp only [U, mem_preimage, Function.comp_apply, retractRight_inr, mem_Iio]
      change (0 : ℝ) < 1 / 2
      norm_num
    simpa [p, U] using mid_lt n
  obtain ⟨n, hn⟩ := (hinv K hk U hu (fun _ hx ↦ hku hx)).exists
  have hne := hn (show p n ∈ K from mem_insert_of_mem _ (mem_range_self _))
  change (move n).symm (p n) ∈ U at hne
  have he : p n = move n (inr (arm n mid)) := by
    change _ = extend (shift n) _
    rw [extend_inr _ rfl, shift_arm, ite_eq_left rfl]
  rw [he, Homeomorph.symm_apply_apply] at hne
  simp [U] at hne

end TopologyByExample.IndependentProjection.MetricStar
