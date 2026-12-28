/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.Arms
import TopologyByExample.Theorems.PathToArc
import Mathlib.Tactic

/-!
# The space of legs and arms is a dendroid

The intersection of two subcontinua of a space of legs and arms is connected, since each of the
two contains, with two points, the points between them on the legs and the arms. The space is
arcwise connected, so it is a dendroid.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.OpenProblems

namespace TopologyByExample.LegArms.Arms

variable {C W : Type} [MetricSpace C] [CompactSpace C] [TotallyDisconnectedSpace C]
  [MetricSpace W] [CompactSpace W] [TotallyDisconnectedSpace W]
  {𝒜 : Arms C W} {K : Set (ℝ × ℝ × Linf × Linf)}

omit [TotallyDisconnectedSpace C] [TotallyDisconnectedSpace W] in
theorem Φ_zero_eq {w w' : W} (h : 𝒜.π w = 𝒜.π w') (g : ℝ) :
    𝒜.Φ (w, g, 0) = 𝒜.Φ (w', g, 0) :=
  𝒜.Φ_eq_iff.mpr ⟨rfl, rfl, Or.inr h, Or.inl rfl⟩

omit [TotallyDisconnectedSpace C] [TotallyDisconnectedSpace W] in
theorem vertex_eq (w w' : W) : 𝒜.Φ (w, 0, 0) = 𝒜.Φ (w', 0, 0) :=
  𝒜.Φ_eq_iff.mpr ⟨rfl, rfl, Or.inl rfl, Or.inl rfl⟩

omit [TotallyDisconnectedSpace C] [TotallyDisconnectedSpace W] in
theorem isPreconnected_leg (w : W) (a b : ℝ) :
    IsPreconnected ((fun g ↦ 𝒜.Φ (w, g, 0)) '' uIcc a b) :=
  isPreconnected_uIcc.image _ (𝒜.continuous_Φ.comp (by fun_prop)).continuousOn

omit [TotallyDisconnectedSpace C] [TotallyDisconnectedSpace W] in
theorem continuous_arm (w : W) : Continuous fun g ↦ 𝒜.Φ (w, g, 𝒜.o w g) :=
  𝒜.continuous_Φ.comp (continuous_const.prodMk (continuous_id.prodMk
    (𝒜.continuous_o.comp (continuous_const.prodMk continuous_id))))

/-- A closed preconnected set contains the segment between two of its points on a leg. -/
theorem leg_subset (hKc : IsClosed K) (hK : IsPreconnected K) (hKX : K ⊆ 𝒜.carrier) {w : W}
    {a b : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) (hb : b ∈ Icc (0 : ℝ) 1) (haK : 𝒜.Φ (w, a, 0) ∈ K)
    (hbK : 𝒜.Φ (w, b, 0) ∈ K) : (fun g ↦ 𝒜.Φ (w, g, 0)) '' uIcc a b ⊆ K := by
  wlog hab : a ≤ b generalizing a b
  · rw [uIcc_comm]
    exact this hb ha hbK haK (not_le.mp hab).le
  rw [uIcc_of_le hab]
  rintro _ ⟨g, ⟨hag, hgb⟩, rfl⟩
  rcases hag.eq_or_lt with rfl | hag
  · exact haK
  rcases hgb.eq_or_lt with rfl | hgb
  · exact hbK
  exact leg_mem hKc hK hKX ha.1 hag hgb hb.2 haK hbK

omit [TotallyDisconnectedSpace C] in
/-- A point is joined to a leg by a preconnected set which lies in all closed preconnected sets
that contain the point and are not contained in an arm. The height `s` of its foot is at most the
least zero of the distance function, unless the point is in the leg. -/
theorem exists_foot {q : W × ℝ × ℝ} (hq : q ∈ 𝒜.P) :
    ∃ s ∈ Icc (0 : ℝ) 1, ((q.2.2 = 0 ∧ s = q.2.1) ∨ (q.2.2 ≠ 0 ∧ ∀ η, 𝒜.o q.1 η = 0 → s ≤ η)) ∧
      ∃ S, IsPreconnected S ∧ 𝒜.Φ q ∈ S ∧ 𝒜.Φ (q.1, s, 0) ∈ S ∧
        ∀ K, IsClosed K → IsPreconnected K → K ⊆ 𝒜.carrier → 𝒜.Φ q ∈ K →
          (∃ q' ∈ 𝒜.P, 𝒜.Φ q' ∈ K ∧ (q'.1 ≠ q.1 ∨ q'.2.2 = 0)) → S ⊆ K := by
  obtain ⟨w, h, r⟩ := q
  by_cases hr0 : r = 0
  · subst hr0
    refine ⟨h, hq.1, Or.inl ⟨rfl, rfl⟩, {𝒜.Φ (w, h, 0)}, isPreconnected_singleton, rfl, rfl, ?_⟩
    exact fun K _ _ _ hK _ ↦ singleton_subset_iff.mpr hK
  obtain rfl : r = 𝒜.o w h := hq.2.resolve_left hr0
  have hh : h ∈ Icc (0 : ℝ) 1 := hq.1
  -- the least zero
  let Z : Set ℝ := Icc h 1 ∩ {g | 𝒜.o w g = 0}
  have hoc : Continuous (𝒜.o w) := 𝒜.continuous_o.comp (continuous_const.prodMk continuous_id)
  have hZ : IsCompact Z := isCompact_Icc.inter_right (isClosed_eq hoc continuous_const)
  obtain ⟨j, ⟨⟨hhj, hj1⟩, hj⟩, hjmin⟩ := hZ.exists_isLeast ⟨1, ⟨hh.2, le_rfl⟩, 𝒜.one w⟩
  have hj' : 𝒜.o w j = 0 := hj
  have hlt : h < j := hhj.lt_of_ne fun he ↦ hr0 (he ▸ hj')
  have hpos {g} (h₁ : h ≤ g) (h₂ : g < j) : 0 < 𝒜.o w g :=
    (𝒜.nonneg w g).lt_of_ne fun he ↦ (hjmin ⟨⟨h₁, h₂.le.trans hj1⟩, he.symm⟩).not_gt h₂
  refine ⟨j, ⟨hh.1.trans hhj, hj1⟩, Or.inr ⟨hr0, fun η hη ↦ ?_⟩,
    (fun g ↦ 𝒜.Φ (w, g, 𝒜.o w g)) '' Icc h j,
    isPreconnected_Icc.image _ (continuous_arm w).continuousOn, ⟨h, ⟨le_rfl, hhj⟩, rfl⟩,
    ⟨j, ⟨hhj, le_rfl⟩, by simp only [hj']⟩, ?_⟩
  · have hη' : 𝒜.o w η = 0 := hη
    have hhη : h ≤ η := not_lt.mp fun hlt' ↦
      (hpos le_rfl hlt).not_ge ((𝒜.anti w hlt'.le).trans hη'.le)
    by_contra hηj
    exact (hpos hhη (not_le.mp hηj)).ne' hη'
  · rintro K hKc hK hKX hqK ⟨q', hq', hq'K, hor⟩
    have hsub : Ico h j ⊆ (fun g ↦ 𝒜.Φ (w, g, 𝒜.o w g)) ⁻¹' K := by
      rintro g ⟨hhg, hgj⟩
      rcases hhg.eq_or_lt with rfl | hhg
      · exact hqK
      · exact arm_mem hKc hK hKX hh.1 hhg (hpos hhg.le hgj) hqK hq' hq'K
          (hor.imp id Or.inl)
    rw [image_subset_iff, ← closure_Ico hlt.ne]
    exact closure_minimal hsub (hKc.preimage (continuous_arm w))

/-- The intersection of two closed preconnected subsets of a space of legs and arms is
preconnected. -/
theorem isPreconnected_inter {A B : Set (ℝ × ℝ × Linf × Linf)} (hAc : IsClosed A)
    (hA : IsPreconnected A) (hAX : A ⊆ 𝒜.carrier) (hBc : IsClosed B) (hB : IsPreconnected B)
    (hBX : B ⊆ 𝒜.carrier) : IsPreconnected (A ∩ B) := by
  refine isPreconnected_of_forall_pair fun a ha b hb ↦ ?_
  obtain ⟨q, hq, rfl⟩ := hAX ha.1
  obtain ⟨q', hq', rfl⟩ := hAX hb.1
  by_cases harm : q.1 = q'.1 ∧ q.2.2 ≠ 0 ∧ q'.2.2 ≠ 0
  · -- two points of one arm
    wlog hle : q.2.1 ≤ q'.2.1 generalizing q q'
    · obtain ⟨t, h₁, h₂, h₃, h₄⟩ := this q' hq' hb q hq ha ⟨harm.1.symm, harm.2.2, harm.2.1⟩
        (not_le.mp hle).le
      exact ⟨t, h₁, h₃, h₂, h₄⟩
    obtain ⟨w, h, r⟩ := q
    obtain ⟨w', h', r'⟩ := q'
    obtain ⟨rfl, hr, hr'⟩ : w = w' ∧ r ≠ 0 ∧ r' ≠ 0 := harm
    obtain rfl : r = 𝒜.o w h := hq.2.resolve_left hr
    obtain rfl : r' = 𝒜.o w h' := hq'.2.resolve_left hr'
    have hle' : h ≤ h' := hle
    have key {K} (hKc : IsClosed K) (hK : IsPreconnected K) (hKX : K ⊆ 𝒜.carrier)
        (h₁ : 𝒜.Φ (w, h, 𝒜.o w h) ∈ K) (h₂ : 𝒜.Φ (w, h', 𝒜.o w h') ∈ K) :
        (fun g ↦ 𝒜.Φ (w, g, 𝒜.o w g)) '' Icc h h' ⊆ K := by
      rintro _ ⟨g, ⟨hhg, hgh⟩, rfl⟩
      rcases hhg.eq_or_lt with rfl | hhg
      · exact h₁
      · exact arm_mem hKc hK hKX hq.1.1 hhg (((𝒜.nonneg _ _).lt_of_ne' hr').trans_le
          (𝒜.anti w hgh)) h₁ hq' h₂ (Or.inr (Or.inr hgh))
    exact ⟨_, subset_inter (key hAc hA hAX ha.1 hb.1) (key hBc hB hBX ha.2 hb.2),
      ⟨h, ⟨le_rfl, hle'⟩, rfl⟩, ⟨h', ⟨hle', le_rfl⟩, rfl⟩,
      isPreconnected_Icc.image _ (continuous_arm w).continuousOn⟩
  -- otherwise both points are joined to legs
  obtain ⟨s, hs, -, S, hS, hqS, hsS, hSK⟩ := exists_foot hq
  obtain ⟨s', hs', -, S', hS', hqS', hsS', hSK'⟩ := exists_foot hq'
  have hsub {K} (hKc : IsClosed K) (hK : IsPreconnected K) (hKX : K ⊆ 𝒜.carrier)
      (h₁ : 𝒜.Φ q ∈ K) (h₂ : 𝒜.Φ q' ∈ K) : S ⊆ K ∧ S' ⊆ K := by
    constructor
    · refine hSK K hKc hK hKX h₁ ?_
      by_cases hr : q.2.2 = 0
      · exact ⟨q, hq, h₁, Or.inr hr⟩
      · refine ⟨q', hq', h₂, or_iff_not_imp_left.mpr fun h ↦ ?_⟩
        by_contra hr'
        exact harm ⟨(not_not.mp h).symm, hr, hr'⟩
    · refine hSK' K hKc hK hKX h₂ ?_
      by_cases hr : q'.2.2 = 0
      · exact ⟨q', hq', h₂, Or.inr hr⟩
      · refine ⟨q, hq, h₁, or_iff_not_imp_left.mpr fun h ↦ ?_⟩
        by_contra hr'
        exact harm ⟨not_not.mp h, hr', hr⟩
  have hST : S ⊆ A ∩ B := subset_inter (hsub hAc hA hAX ha.1 hb.1).1 (hsub hBc hB hBX ha.2 hb.2).1
  have hST' : S' ⊆ A ∩ B :=
    subset_inter (hsub hAc hA hAX ha.1 hb.1).2 (hsub hBc hB hBX ha.2 hb.2).2
  have hf := hST hsS
  have hf' := hST' hsS'
  -- join the feet
  obtain ⟨G, hG, hGT, hG₁, hG₂⟩ : ∃ G, IsPreconnected G ∧ G ⊆ A ∩ B ∧
      𝒜.Φ (q.1, s, 0) ∈ G ∧ 𝒜.Φ (q'.1, s', 0) ∈ G := by
    by_cases hπ : 𝒜.π q.1 = 𝒜.π q'.1
    · rw [← Φ_zero_eq hπ] at hf' ⊢
      exact ⟨_, isPreconnected_leg q.1 s s', subset_inter
        (leg_subset hAc hA hAX hs hs' hf.1 hf'.1) (leg_subset hBc hB hBX hs hs' hf.2 hf'.2),
        ⟨s, left_mem_uIcc, rfl⟩, ⟨s', right_mem_uIcc, rfl⟩⟩
    · have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
      have hv (w) : 𝒜.Φ (w, 0, 0) ∈ A ∩ B :=
        ⟨vertex_mem hA hAX hq hq' ha.1 hb.1 hπ w, vertex_mem hB hBX hq hq' ha.2 hb.2 hπ w⟩
      have hv₁ : 𝒜.Φ (q.1, 0, 0) ∈ (fun g ↦ 𝒜.Φ (q.1, g, 0)) '' uIcc s 0 :=
        ⟨0, right_mem_uIcc, rfl⟩
      have hv₂ : 𝒜.Φ (q.1, 0, 0) ∈ (fun g ↦ 𝒜.Φ (q'.1, g, 0)) '' uIcc 0 s' :=
        ⟨0, left_mem_uIcc, vertex_eq q'.1 q.1⟩
      refine ⟨_, (isPreconnected_leg q.1 s 0).union _ hv₁ hv₂ (isPreconnected_leg q'.1 0 s'),
        union_subset (subset_inter ?_ ?_) (subset_inter ?_ ?_),
        Or.inl ⟨s, left_mem_uIcc, rfl⟩, Or.inr ⟨s', right_mem_uIcc, rfl⟩⟩
      exacts [leg_subset hAc hA hAX hs h0 hf.1 (hv _).1, leg_subset hBc hB hBX hs h0 hf.2 (hv _).2,
        leg_subset hAc hA hAX h0 hs' (hv _).1 hf'.1, leg_subset hBc hB hBX h0 hs' (hv _).2 hf'.2]
  exact ⟨S ∪ G ∪ S', union_subset (union_subset hST hGT) hST', Or.inl (Or.inl hqS), Or.inr hqS',
    (hS.union _ hsS hG₁ hG).union _ (Or.inr hG₂) hsS' hS'⟩

omit [TotallyDisconnectedSpace C] [TotallyDisconnectedSpace W] in
theorem isPathConnected_carrier [Nonempty W] : IsPathConnected 𝒜.carrier := by
  obtain ⟨w₀⟩ := ‹Nonempty W›
  have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have h1 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have hleg (w : W) {h : ℝ} (hh : h ∈ Icc (0 : ℝ) 1) :
      JoinedIn 𝒜.carrier (𝒜.Φ (w₀, 0, 0)) (𝒜.Φ (w, h, 0)) := by
    rw [vertex_eq w₀ w]
    have := ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, h0⟩).image
      (f := fun g ↦ 𝒜.Φ (w, g, 0)) (𝒜.continuous_Φ.comp (by fun_prop))
    refine (this.joinedIn _ ⟨0, h0, rfl⟩ _ ⟨h, hh, rfl⟩).mono ?_
    rintro _ ⟨g, hg, rfl⟩
    exact ⟨_, mem_P_zero hg, rfl⟩
  refine ⟨𝒜.Φ (w₀, 0, 0), ⟨_, mem_P_zero h0, rfl⟩, ?_⟩
  rintro _ ⟨⟨w, h, r⟩, ⟨hh, hr⟩, rfl⟩
  obtain rfl | rfl : r = 0 ∨ r = 𝒜.o w h := hr
  · exact hleg w hh
  · refine (hleg w h1).trans ?_
    have := ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, h0⟩).image (continuous_arm (𝒜 := 𝒜) w)
    refine (this.joinedIn _ ⟨1, h1, by simp only [𝒜.one]⟩ _ ⟨h, hh, rfl⟩).mono ?_
    rintro _ ⟨g, hg, rfl⟩
    exact ⟨_, mem_P_o hg, rfl⟩

/-- A space of legs and arms is a dendroid. -/
theorem isDendroid [Nonempty W] : IsDendroid 𝒜.carrier := by
  have : CompactSpace 𝒜.carrier := isCompact_iff_compactSpace.mp 𝒜.isCompact_carrier
  have : PathConnectedSpace 𝒜.carrier := isPathConnected_iff_pathConnectedSpace.mp
    isPathConnected_carrier
  have : Nontrivial 𝒜.carrier := by
    obtain ⟨w⟩ := ‹Nonempty W›
    refine ⟨⟨_, _, mem_P_zero (w := w) ⟨le_rfl, zero_le_one⟩, rfl⟩,
      ⟨_, _, mem_P_zero (w := w) ⟨zero_le_one, le_rfl⟩, rfl⟩, fun h ↦ ?_⟩
    exact zero_ne_one (𝒜.Φ_eq_iff.mp (congrArg Subtype.val h)).1
  have hc : IsContinuum 𝒜.carrier := ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  refine ⟨⟨hc, inferInstance⟩, arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
    injectivelyPathConnectedSpace_of_t2_pathPreconnected, hc, fun A B hA hB ↦ ?_⟩
  rw [← IsInducing.subtypeVal.isPreconnected_image, image_inter Subtype.val_injective]
  exact isPreconnected_inter (hA.1.image continuous_subtypeVal).isClosed
    (hA.2.isPreconnected.image _ continuous_subtypeVal.continuousOn) (Subtype.coe_image_subset _ _)
    (hB.1.image continuous_subtypeVal).isClosed
    (hB.2.isPreconnected.image _ continuous_subtypeVal.continuousOn) (Subtype.coe_image_subset _ _)

end TopologyByExample.LegArms.Arms
