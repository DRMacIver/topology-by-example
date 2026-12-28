/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrameSizes
import TopologyByExample.OpenProblems.Resolved.ContinuumSizes
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Tactic.Linarith

/-!
# Paths of subcontinua near a ramification point

Let a frame at a point `v` be given. A subcontinuum of a branch whose least height is small can be
cut off at any small height, and it can be extended towards `v`. A subcontinuum whose largest
height in a branch is small can be shortened and extended in this branch. In both cases we obtain
a path of subcontinua. The first point of the subcontinua moves along the leg.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.StarFrames.Frame

open OpenProblems Resolved ContinuumSizes

variable {L X : Type*} [TopologicalSpace X] (F : Frame L X) [CompactSpace X] [T2Space X]

/-- The image of a subcontinuum. -/
@[expose] def map {g : X → X} (hg : Continuous g) (K : SubcontinuumHyperspace X) :
    SubcontinuumHyperspace X :=
  ⟨⟨g '' K.val.val, (K.val.property.1.isCompact.image hg).isClosed, K.val.property.2.image g⟩,
    K.property.image g hg.continuousOn⟩

theorem continuous_map {g : ℝ × X → X} (hg : Continuous g) (K : SubcontinuumHyperspace X) :
    Continuous fun t ↦ map (hg.comp (Continuous.prodMk_right t)) K := by
  refine Continuous.subtype_mk ?_ _
  exact Hyperspaces.continuous_image_param (κ := fun _ : ℝ ↦ K.val) continuous_const hg
    fun t ↦ rfl

omit [T2Space X] in
theorem lo_lt_hi {j : L} {K : SubcontinuumHyperspace X} (hn : K.val.val.Nontrivial)
    (h : F.lo j K.val < 4) (hK : ∀ p ∈ K.val.val, ∀ i, i ≠ j → F.ht i p = 0) :
    F.lo j K.val < F.hi j K.val := by
  refine (F.lo_le_hi K.val j).lt_of_ne fun h1 ↦ ?_
  obtain ⟨p, hp, q, hq, hpq⟩ := hn
  have h2 (p : X) (hp : p ∈ K.val.val) : p = F.leg j (F.lo j K.val) := by
    have h3 : F.ht j p = F.lo j K.val :=
      le_antisymm ((F.ht_le_hi hp j).trans h1.symm.le) (F.lo_le_ht hp j)
    rw [← h3]
    exact (F.leg_ht' (h3.trans_lt h) (hK p hp)).symm
  exact hpq ((h2 p hp).trans (h2 q hq).symm)

/-- The span of a subcontinuum in a branch is a subcontinuum. -/
theorem isConnected_span {j : L} {K : SubcontinuumHyperspace X} (h : F.lo j K.val < 4)
    (hK : ∀ p ∈ K.val.val, ∀ i, i ≠ j → F.ht i p = 0) : IsConnected (F.span j K.val).val := by
  refine ⟨(F.span j K.val).property.2, ?_⟩
  obtain ⟨p, hp, hpe⟩ := F.exists_lo K.val j
  refine (K.property.isPreconnected.image _ (F.continuous_ret j).continuousOn).union p ?_ ?_
    (isPreconnected_Icc.image _ (F.continuous_leg j).continuousOn)
  · exact ⟨p, hp, F.ret_eq_self (hK p hp)⟩
  · refine ⟨F.lo j K.val, ⟨F.lo_nonneg _ _, le_rfl⟩, ?_⟩
    rw [← hpe]
    exact F.leg_ht' (hpe.trans_lt h) (hK p hp)

/-- A subcontinuum of a branch can be cut off at, or extended to, each small height. -/
theorem exists_cuts {j : L} {K : SubcontinuumHyperspace X} (h : F.lo j K.val < 2)
    (hK : ∀ p ∈ K.val.val, ∀ i, i ≠ j → F.ht i p = 0) :
    ∃ κ : ℝ → SubcontinuumHyperspace X, Continuous κ ∧ κ (F.lo j K.val) = K ∧
      ∀ t, 0 ≤ t → t ≤ 2 → t ≤ F.hi j K.val → (∀ p ∈ (κ t).val.val, ∀ i, i ≠ j → F.ht i p = 0) ∧
        F.lo j (κ t).val = t ∧ F.hi j (κ t).val = F.hi j K.val ∧
          F.span j (κ t).val = F.span j K.val := by
  let C : SubcontinuumHyperspace X := ⟨F.span j K.val, F.isConnected_span (by linarith) hK⟩
  have hCv : ∀ p ∈ C.val.val, ∀ i, i ≠ j → F.ht i p = 0 := by
    rintro _ (⟨q, -, rfl⟩ | ⟨s, hs, rfl⟩) i hi
    · exact F.ht_ret_of_ne hi.symm q
    · exact F.ht_leg_of_ne hi.symm hs.1 (by linarith [hs.2])
  have hChi : ∀ p ∈ C.val.val, F.ht j p ≤ F.hi j K.val := by
    rintro _ (⟨q, hq, rfl⟩ | ⟨s, hs, rfl⟩)
    · exact (F.ht_ret j q).trans_le (F.ht_le_hi hq j)
    · rw [F.ht_leg j s hs.1 (by linarith [hs.2])]
      exact hs.2.trans (F.lo_le_hi _ _)
  have hKC : K.val.val ⊆ C.val.val := fun p hp ↦ .inl ⟨p, hp, F.ret_eq_self (hK p hp)⟩
  -- the legs in the span
  have hCleg {t : ℝ} (ht0 : 0 ≤ t) (ht2 : t ≤ 2) (hth : t ≤ F.hi j K.val) :
      F.leg j t ∈ C.val.val := by
    rcases le_or_gt t (F.lo j K.val) with h1 | h1
    · exact .inr ⟨t, ⟨ht0, h1⟩, rfl⟩
    · obtain ⟨p, hp, hpe⟩ := F.exists_lo K.val j
      obtain ⟨q, hq, hqe⟩ := F.exists_hi K.val j
      exact hKC (F.leg_mem K.val.property.1 K.property.isPreconnected hp hq ht0
        (hpe.trans_le h1.le) (hth.trans_eq hqe.symm) (by rw [hpe, hqe]; exact h1.trans_le hth)
        (by linarith))
  let f (t : ℝ) : ℝ := max 0 (min t 2)
  have hf : Continuous f := by fun_prop
  have hfe {t : ℝ} (ht0 : 0 ≤ t) (ht2 : t ≤ 2) : f t = t := by
    simp only [f]
    rw [min_eq_left ht2, max_eq_right ht0]
  have hcut := F.continuous_cut j hf (fun t ↦ le_max_left _ _)
    (fun t ↦ (max_le (by norm_num) (min_le_right _ _)).trans_lt (by norm_num : (2 : ℝ) < 4))
  refine ⟨fun t ↦ map (hcut.comp (Continuous.prodMk_right t)) C, continuous_map hcut C, ?_, ?_⟩
  · refine Subtype.ext (Subtype.ext ?_)
    change (fun p ↦ F.cut j (f (F.lo j K.val)) p) '' C.val.val = K.val.val
    rw [hfe (F.lo_nonneg _ _) h.le]
    have hlow : F.leg j (F.lo j K.val) ∈ K.val.val := by
      obtain ⟨p, hp, hpe⟩ := F.exists_lo K.val j
      rw [← hpe, F.leg_ht' (by linarith) (hK p hp)]
      exact hp
    refine Subset.antisymm ?_ fun p hp ↦ ⟨p, hKC hp, ?_⟩
    · rintro _ ⟨p, hp, rfl⟩
      dsimp only [cut]
      split_ifs with h1
      · rcases hp with ⟨q, hq, rfl⟩ | ⟨s, hs, rfl⟩
        · rw [F.ret_eq_self (hK q hq), F.ret_eq_self (hK q hq)]
          exact hq
        · rw [F.ht_leg j s hs.1 (by linarith [hs.2])] at h1
          rw [F.ret_eq_self fun i hi ↦ F.ht_leg_of_ne hi.symm hs.1 (by linarith [hs.2]),
            le_antisymm hs.2 h1]
          exact hlow
      · exact hlow
    · dsimp only [cut]
      rw [ite_eq_left (F.lo_le_ht hp j), F.ret_eq_self (hK p hp)]
  · intro t ht0 ht2 hth
    dsimp only
    set K' := map (hcut.comp (Continuous.prodMk_right t)) C with hK'
    have hval : K'.val.val = F.cut j t '' C.val.val := by
      change (fun p ↦ F.cut j (f t) p) '' C.val.val = _
      rw [hfe ht0 ht2]
    have hsub : K'.val.val ⊆ C.val.val := by
      rw [hval]
      rintro _ ⟨p, hp, rfl⟩
      unfold cut
      split_ifs
      · rwa [F.ret_eq_self (hCv p hp)]
      · exact hCleg ht0 ht2 hth
    have hmem {p : X} (hp : p ∈ C.val.val) (h1 : t ≤ F.ht j p) : p ∈ K'.val.val := by
      rw [hval]
      refine ⟨p, hp, ?_⟩
      unfold cut
      rw [ite_eq_left h1, F.ret_eq_self (hCv p hp)]
    have hlo : F.lo j K'.val = t := by
      refine F.lo_eq ?_ ⟨F.leg j t, hmem (hCleg ht0 ht2 hth) ?_, ?_⟩
      · rw [hval]
        rintro _ ⟨p, hp, rfl⟩
        unfold cut
        split_ifs with h1
        · rwa [F.ht_ret]
        · rw [F.ht_leg j t ht0 (by linarith)]
      · rw [F.ht_leg j t ht0 (by linarith)]
      · exact F.ht_leg j t ht0 (by linarith)
    refine ⟨fun p hp ↦ hCv p (hsub hp), hlo, ?_, ?_⟩
    · obtain ⟨p, hp, hpe⟩ := F.exists_hi K.val j
      exact F.hi_eq (fun q hq ↦ hChi q (hsub hq)) ⟨p, hmem (hKC hp) (hth.trans_eq hpe.symm), hpe⟩
    · refine Subtype.ext (Subset.antisymm ?_ ?_)
      · rintro _ (⟨q, hq, rfl⟩ | ⟨s, hs, rfl⟩)
        · rw [F.ret_eq_self (hCv q (hsub hq))]
          exact hsub hq
        · rw [hlo] at hs
          exact hCleg hs.1 (hs.2.trans ht2) (hs.2.trans hth)
      · intro p hp
        rcases le_or_gt t (F.ht j p) with h1 | h1
        · exact .inl ⟨p, hmem hp h1, F.ret_eq_self (hCv p hp)⟩
        · refine .inr ⟨F.ht j p, ⟨F.ht_nonneg j p, ?_⟩, F.leg_ht' (by linarith) (hCv p hp)⟩
          rw [hlo]
          exact h1.le

/-- A subcontinuum with a small largest height in a branch can be shortened and extended in
this branch. -/
theorem exists_caps {j : L} {K : SubcontinuumHyperspace X} (h0 : 0 < F.hi j K.val)
    (h : F.hi j K.val < 2) :
    ∃ κ : ℝ → SubcontinuumHyperspace X, Continuous κ ∧ κ (F.hi j K.val) = K ∧
      ∀ᶠ t in 𝓝 (F.hi j K.val), F.hi j (κ t).val = t := by
  obtain ⟨q, hq, hqe⟩ := F.exists_hi K.val j
  have hqK : F.leg j (F.hi j K.val) ∈ K.val.val := by
    rw [← hqe, F.leg_ht j q (hqe ▸ h0) (by linarith)]
    exact hq
  let C : SubcontinuumHyperspace X := ⟨⟨K.val.val ∪ F.leg j '' Icc (F.hi j K.val) 2,
    K.val.property.1.union (isCompact_Icc.image (F.continuous_leg j)).isClosed, ⟨q, .inl hq⟩⟩,
    ⟨q, .inl hq⟩, K.property.isPreconnected.union _ hqK ⟨_, ⟨le_rfl, h.le⟩, rfl⟩
      (isPreconnected_Icc.image _ (F.continuous_leg j).continuousOn)⟩
  let f (t : ℝ) : ℝ := max (F.hi j K.val / 2) (min t 2)
  have hf : Continuous f := by fun_prop
  have hfe {t : ℝ} (ht0 : F.hi j K.val / 2 ≤ t) (ht2 : t ≤ 2) : f t = t := by
    simp only [f]
    rw [min_eq_left ht2, max_eq_right ht0]
  have hcap := F.continuous_cap j hf (fun t ↦ lt_max_of_lt_left (by linarith))
    (fun t ↦ (max_le (by linarith) (min_le_right _ _)).trans_lt (by norm_num : (2 : ℝ) < 4))
  refine ⟨fun t ↦ map (hcap.comp (Continuous.prodMk_right t)) C, continuous_map hcap C, ?_, ?_⟩
  · refine Subtype.ext (Subtype.ext ?_)
    change (fun p ↦ F.cap j (f (F.hi j K.val)) p) '' C.val.val = K.val.val
    rw [hfe (by linarith) h.le]
    refine Subset.antisymm ?_ fun p hp ↦ ⟨p, .inl hp, ?_⟩
    · rintro _ ⟨p, hp, rfl⟩
      dsimp only [cap]
      split_ifs with h1
      · rcases hp with hp | ⟨s, hs, rfl⟩
        · exact hp
        · rw [F.ht_leg j s (by linarith [hs.1]) (by linarith [hs.2])] at h1
          rwa [le_antisymm h1 hs.1]
      · exact hqK
    · dsimp only [cap]
      rw [ite_eq_left (F.ht_le_hi hp j)]
  · filter_upwards [Ioo_mem_nhds (half_lt_self h0) h] with t ht
    have hval : (map (hcap.comp (Continuous.prodMk_right t)) C).val.val =
        F.cap j t '' C.val.val := by
      change (fun p ↦ F.cap j (f t) p) '' C.val.val = _
      rw [hfe ht.1.le ht.2.le]
    have ht0 : 0 ≤ t := by linarith [ht.1]
    have hleg : F.ht j (F.leg j t) = t := F.ht_leg j t ht0 (by linarith [ht.2])
    refine F.hi_eq ?_ ⟨F.leg j t, ?_, hleg⟩
    · rw [hval]
      rintro _ ⟨p, hp, rfl⟩
      unfold cap
      split_ifs with h1
      · exact h1
      · exact hleg.le
    · rw [hval]
      rcases lt_or_ge t (F.hi j K.val) with h1 | h1
      · refine ⟨q, .inl hq, ?_⟩
        unfold cap
        rw [ite_eq_right (by rw [hqe]; exact not_le.mpr h1)]
      · refine ⟨F.leg j t, .inr ⟨t, ⟨h1, ht.2.le⟩, rfl⟩, ?_⟩
        unfold cap
        rw [ite_eq_left hleg.le]

/-- The first point can be moved along a leg. -/
theorem _root_.TopologyByExample.StarFrames.First.exists_path {F : Frame L X} {r : L}
    {s₀ : SubcontinuumHyperspace X → X} (hs : First F r s₀)
    {K : SubcontinuumHyperspace X} (hn : K.val.val.Nontrivial)
    {k : L} {h : ℝ} (h0 : 0 < h) (h2 : h < 2) (hK : s₀ K = F.leg k h) :
    ∃ κ : ℝ → SubcontinuumHyperspace X, Continuous κ ∧ κ h = K ∧
      ∀ᶠ t in 𝓝 h, s₀ (κ t) = F.leg k t := by
  have hht : F.ht k (s₀ K) = h := by rw [hK, F.ht_leg k h h0.le (by linarith)]
  by_cases hk : k = r
  · subst hk
    have h1 : F.hi k K.val = h := F.hi_eq (fun p hp ↦ (hs.root K p hp).trans_eq hht)
      ⟨_, hs.mem K, hht⟩
    obtain ⟨κ, h3, h4, h5⟩ := F.exists_caps (h1 ▸ h0) (h1 ▸ h2)
    rw [h1] at h4 h5
    refine ⟨κ, h3, h4, ?_⟩
    filter_upwards [h5, Ioo_mem_nhds h0 h2] with t ht ht'
    have h6 : F.ht k (s₀ (κ t)) = t := by
      refine le_antisymm ((F.ht_le_hi (hs.mem _) k).trans_eq ht) ?_
      obtain ⟨p, hp, hpe⟩ := F.exists_hi (κ t).val k
      exact (hpe.trans ht).symm.trans_le (hs.root _ p hp)
    have h7 := F.leg_ht k (s₀ (κ t)) (ht'.1.trans_eq h6.symm) (by linarith [ht'.2])
    rwa [h6, eq_comm] at h7
  · have h1 : F.lo k K.val = h := F.lo_eq (fun p hp ↦ hht.symm.trans_le (hs.branch K k hk p hp))
      ⟨_, hs.mem K, hht⟩
    have hKk (p : X) (hp : p ∈ K.val.val) (i : L) (hi : i ≠ k) : F.ht i p = 0 :=
      F.disj k i p hi.symm (h0.trans_le (hht.symm.trans_le (hs.branch K k hk p hp)))
    have h3 := F.lo_lt_hi hn (by linarith) hKk
    obtain ⟨κ, h4, h5, h6⟩ := F.exists_cuts (by linarith) hKk
    rw [h1] at h3 h5
    refine ⟨κ, h4, h5, ?_⟩
    filter_upwards [Ioo_mem_nhds h0 h2, gt_mem_nhds h3] with t ht ht'
    obtain ⟨h7, h8, -⟩ := h6 t ht.1.le ht.2.le ht'.le
    have h9 : F.ht k (s₀ (κ t)) = t := by
      refine le_antisymm ?_ (h8.symm.trans_le (F.lo_le_ht (hs.mem _) k))
      obtain ⟨p, hp, hpe⟩ := F.exists_lo (κ t).val k
      exact (hs.branch _ k hk p hp).trans_eq (hpe.trans h8)
    have h10 := F.leg_ht k (s₀ (κ t)) (ht.1.trans_eq h9.symm) (by linarith [ht.2])
    rwa [h9, eq_comm] at h10

end TopologyByExample.StarFrames.Frame
