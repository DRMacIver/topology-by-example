/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.StarFrames
public import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import TopologyByExample.OpenProblems.Resolved.HyperspaceLocal
import TopologyByExample.OpenProblems.Resolved.ContinuumSizes
import TopologyByExample.OpenProblems.Resolved.FrameCuts
import TopologyByExample.OpenProblems.Resolved.FrameVertex
import Mathlib.Tactic.Linarith

/-!
# Open selections from a first point map

Let a first point map on the subcontinua of a continuum be given. It is a continuous selection,
which is not open at the subcontinua whose first point is a ramification point. If the
ramification points have disjoint star neighbourhoods which form a null family, the first point
map can be changed for the subcontinua whose first point lies in one of these neighbourhoods, such
that the selection becomes open.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.StarFrames

open OpenProblems Resolved ContinuumSizes

variable {X : Type*} [TopologicalSpace X]

namespace Frame

variable {L : Type*} (F : Frame L X)

/-- The points of small height. -/
@[expose] def ball : Set X := {p | ∀ i, F.ht i p ≤ 1}

theorem isClosed_ball : IsClosed F.ball := by
  have h1 : F.ball = ⋂ i, {p | F.ht i p ≤ 1} := by
    ext p
    rw [mem_iInter]
    rfl
  rw [h1]
  exact isClosed_iInter fun i ↦ isClosed_le (F.continuous_ht i) continuous_const

theorem leg_mem_ball {i : L} {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) : F.leg i s ∈ F.ball := by
  intro j
  by_cases hij : i = j
  · subst hij
    rw [F.ht_leg i s hs.1 (by linarith [hs.2])]
    exact hs.2
  · rw [F.ht_leg_of_ne hij hs.1 (by linarith [hs.2])]
    exact zero_le_one

/-- A connected set which meets two legs contains the ramification point. -/
theorem vertex_mem_of_legs {S : Set X} (hS : IsPreconnected S) {i j : L} (hij : i ≠ j) {p q : X}
    (hp : p ∈ S) (hq : q ∈ S) (hip : 0 < F.ht i p) (hjq : 0 < F.ht j q) : F.vertex ∈ S := by
  by_contra hv
  have h1 : IsOpen {z | 0 < F.ht i z} := isOpen_lt continuous_const (F.continuous_ht i)
  have h2 : IsOpen (⋃ k : {k // k ≠ i}, {z | 0 < F.ht k z}) :=
    isOpen_iUnion fun k ↦ isOpen_lt continuous_const (F.continuous_ht k)
  have h0 : S ⊆ {z | 0 < F.ht i z} ∪ ⋃ k : {k // k ≠ i}, {z | 0 < F.ht k z} := by
    intro z hz
    by_contra h3
    refine hv ?_
    rw [← F.eq_vertex z fun k ↦ ?_]
    · exact hz
    · refine le_antisymm (not_lt.mp fun h4 ↦ h3 ?_) (F.ht_nonneg k z)
      by_cases hk : k = i
      · subst hk
        exact .inl h4
      · exact .inr (mem_iUnion.mpr ⟨⟨k, hk⟩, h4⟩)
  obtain ⟨z, hz, h3, h4⟩ := hS _ _ h1 h2 h0 ⟨p, hp, hip⟩
    ⟨q, hq, mem_iUnion.mpr ⟨⟨j, hij.symm⟩, hjq⟩⟩
  obtain ⟨⟨k, hk⟩, h4⟩ := mem_iUnion.mp h4
  have h5 : 0 < F.ht k z := h4
  rw [F.disj i k z (Ne.symm hk) h3] at h5
  exact lt_irrefl _ h5

/-- A connected set which contains the ends of the leg of the root and of each other leg. -/
theorem ball_subset [Nontrivial L] {r : L} {S : Set X}
    (h : ∀ k, ∃ T ⊆ S, IsPreconnected T ∧ F.leg r 1 ∈ T ∧ F.leg k 1 ∈ T) : F.ball ⊆ S := by
  have h1 {k : L} (T : Set X) (hT : IsPreconnected T) (h2 : F.leg k 1 ∈ T) {j : L} (hj : j ≠ k)
      (h3 : F.leg j 1 ∈ T) {h : ℝ} (h0 : 0 ≤ h) (h1 : h ≤ 1) : F.leg k h ∈ T := by
    have h4 : F.ht k (F.leg k 1) = 1 := F.ht_leg k 1 zero_le_one (by norm_num)
    have h5 : F.ht j (F.leg j 1) = 1 := F.ht_leg j 1 zero_le_one (by norm_num)
    rcases h0.eq_or_lt with rfl | h0
    · rw [F.leg_zero]
      exact F.vertex_mem_of_legs hT hj.symm h2 h3 (one_pos.trans_eq h4.symm)
        (one_pos.trans_eq h5.symm)
    · obtain ⟨z, hz, rfl⟩ := hT.intermediate_value h3 h2 (F.continuous_ht k).continuousOn
        ⟨(F.ht_leg_of_ne hj zero_le_one (by norm_num)).trans_le h0.le, h1.trans_eq h4.symm⟩
      rwa [F.leg_ht k z h0 (by linarith)]
  intro y hy
  obtain ⟨k, s, hs, rfl⟩ := mem_iUnion.mp (F.mem_star_iff'.mpr hy)
  by_cases hk : k = r
  · subst hk
    obtain ⟨j, hj⟩ := exists_ne k
    obtain ⟨T, hTS, hT, h2, h3⟩ := h j
    exact hTS (h1 T hT h2 hj h3 hs.1 hs.2)
  · obtain ⟨T, hTS, hT, h2, h3⟩ := h k
    exact hTS (h1 T hT h3 (Ne.symm hk) h2 hs.1 hs.2)

end Frame

section Choice

variable [CompactSpace X] [T2Space X] [PreconnectedSpace X] {L : Type*} [Finite L] [Nontrivial L]
  {F : Frame L X} {r : L} {s₀ : SubcontinuumHyperspace X → X}

/-- The choice near one ramification point, in terms of the first point. -/
private theorem exists_local [TopologicalSpace.MetrizableSpace X] (hs : First F r s₀) :
    ∃ c : SubcontinuumHyperspace X → X, ContinuousOn c {K | s₀ K ∈ F.ball} ∧
      (∀ K, s₀ K ∈ F.ball → c K ∈ K.val.val ∧ c K ∈ F.ball) ∧
      (∀ K k, s₀ K = F.leg k 1 → c K = F.leg k 1) ∧
      (∀ K, (∀ i, F.ht i (s₀ K) < 1) → ∀ i, F.ht i (c K) < 1) ∧
      ∀ K, (∀ i, F.ht i (s₀ K) < 1) → K.val.val.Nontrivial → ∀ 𝒩 ∈ 𝓝 K,
        c '' (𝒩 ∩ {K | s₀ K ∈ F.ball}) ∈ 𝓝 (c K) := by
  classical
  obtain ⟨w, hwc, hw⟩ := exists_size X
  obtain ⟨c, h1, h2, h3, h4, h5, h6⟩ := (hs.vertex hwc hw).exists_choice
  have h7 (K : SubcontinuumHyperspace X) : F.coord w r K r = F.ht r (s₀ K) :=
    (Frame.coord_root K).trans (hs.hi_eq K)
  have h8 (K : SubcontinuumHyperspace X) (j : L) (hj : j ≠ r) : F.low K j = F.ht j (s₀ K) :=
    hs.lo_eq K hj
  refine ⟨c, h1, fun K hK ↦ ⟨(h2 K hK).1, F.mem_star_iff'.mp (h2 K hK).2⟩, fun K k hk ↦ ?_,
    fun K hK ↦ (F.mem_star_iff one_pos (by norm_num)).mp (h5 K (fun i ↦ (hK i).le)
      ((h7 K).trans_lt (hK r)) fun j hj ↦ (h8 K j hj).trans_lt (hK j)),
    fun K hK hn ↦ h6 K (fun i ↦ (hK i).le) ((h7 K).trans_lt (hK r))
      (fun j hj ↦ (h8 K j hj).trans_lt (hK j)) hn⟩
  have h9 : K ∈ F.near s₀ := by
    have h10 : F.leg k 1 ∈ F.ball := F.leg_mem_ball ⟨zero_le_one, le_rfl⟩
    rwa [← hk] at h10
  have h10 : F.ht k (s₀ K) = 1 := by rw [hk, F.ht_leg k 1 zero_le_one (by norm_num)]
  by_cases hkr : k = r
  · subst hkr
    exact h3 K h9 ((h7 K).trans h10)
  · exact h4 K h9 k hkr ((h8 K k hkr).trans h10)

end Choice

/-- A first point map can be changed near the ramification points to an open selection. -/
theorem exists_open_selection [CompactSpace X] [T2Space X] [PreconnectedSpace X]
    [TopologicalSpace.MetrizableSpace X] {ι : Type*} {L : ι → Type*} [∀ i, Finite (L i)]
    [∀ i, Nontrivial (L i)] (F : ∀ i, Frame (L i) X) (r : ∀ i, L i)
    {s₀ : SubcontinuumHyperspace X → X} (hs₀ : Continuous s₀) (hs₀m : ∀ K, s₀ K ∈ K.val.val)
    (hs : ∀ i, First (F i) (r i) s₀)
    (hdisj : ∀ i, ∀ p ∈ (F i).ball, ∀ᶠ q in 𝓝 p, ∀ j, q ∈ (F j).ball → j = i)
    (hnull : ∀ p, (∀ i, p ∉ (F i).ball) → ∀ U ∈ 𝓝 p, ∀ᶠ q in 𝓝 p, ∀ i, q ∈ (F i).ball →
      (F i).ball ⊆ U)
    (hopen : ∀ K : SubcontinuumHyperspace X, K.val.val.Nontrivial → (∀ i, s₀ K ∉ (F i).ball) →
      ∀ 𝒩 ∈ 𝓝 K, ∀ᶠ y in 𝓝 (s₀ K), ((∀ i, y ∉ (F i).ball) → y ∈ s₀ '' 𝒩) ∧
        ∀ i, y ∈ (F i).ball → ∀ k, ∃ 𝒞 ⊆ 𝒩, IsPreconnected 𝒞 ∧ (F i).leg (r i) 1 ∈ s₀ '' 𝒞 ∧
          (F i).leg k 1 ∈ s₀ '' 𝒞) :
    ∃ s : SubcontinuumHyperspace X → X, Continuous s ∧ IsOpenMap s ∧ ∀ K, s K ∈ K.val.val := by
  classical
  choose c hcc hcm hcb hci hco using fun i ↦ exists_local (hs i)
  let s (K : SubcontinuumHyperspace X) : X :=
    if h : ∃ i, s₀ K ∈ (F i).ball then c h.choose K else s₀ K
  have hsb {i : ι} {K : SubcontinuumHyperspace X} (h : s₀ K ∈ (F i).ball) : s K = c i K := by
    have h1 : ∃ i, s₀ K ∈ (F i).ball := ⟨i, h⟩
    have h2 : h1.choose = i := (hdisj i _ h).self_of_nhds _ h1.choose_spec
    simp only [s]
    rw [dite_eq_left h1, h2]
  have hso {K : SubcontinuumHyperspace X} (h : ∀ i, s₀ K ∉ (F i).ball) : s K = s₀ K := by
    simp only [s]
    exact dite_eq_right (not_exists.mpr h)
  have hend {i : ι} {k : L i} {K : SubcontinuumHyperspace X} (h : s₀ K = (F i).leg k 1) :
      s K = (F i).leg k 1 := by
    have h1 : s₀ K ∈ (F i).ball := h ▸ (F i).leg_mem_ball ⟨zero_le_one, le_rfl⟩
    rw [hsb h1, hcb i K k h]
  have hsm (K : SubcontinuumHyperspace X) : s K ∈ K.val.val := by
    by_cases h : ∃ i, s₀ K ∈ (F i).ball
    · obtain ⟨i, hi⟩ := h
      rw [hsb hi]
      exact (hcm i K hi).1
    · push Not at h
      rw [hso h]
      exact hs₀m K
  -- the points of a ball
  have hcases {i : ι} {p : X} (hp : p ∈ (F i).ball) :
      (∀ k, (F i).ht k p < 1) ∨ ∃ k, p = (F i).leg k 1 := by
    by_cases h : ∃ k, (F i).ht k p = 1
    · obtain ⟨k, hk⟩ := h
      refine .inr ⟨k, ?_⟩
      have h1 := (F i).leg_ht k p (hk ▸ one_pos) (by rw [hk]; norm_num)
      rw [← h1, hk]
    · push Not at h
      exact .inl fun k ↦ (hp k).lt_of_ne (h k)
  have hsc : Continuous s := by
    refine continuous_iff_continuousAt.mpr fun K U hU ↦ ?_
    change ∀ᶠ K' in 𝓝 K, s K' ∈ U
    by_cases h : ∃ i, s₀ K ∈ (F i).ball
    · obtain ⟨i, hi⟩ := h
      have h1 : ∀ᶠ K' in 𝓝 K, s₀ K' ∈ (F i).ball → c i K' ∈ U :=
        eventually_nhdsWithin_iff.mp ((hcc i K hi).eventually (hsb hi ▸ hU))
      have h2 : ∀ᶠ K' in 𝓝 K, s₀ K' ∉ (F i).ball → s₀ K' ∈ U := by
        rcases hcases hi with h3 | ⟨k, hk⟩
        · have h4 : ∀ᶠ K' in 𝓝 K, ∀ k, (F i).ht k (s₀ K') < 1 := eventually_all.mpr fun k ↦
            (((F i).continuous_ht k).comp hs₀).continuousAt.eventually (gt_mem_nhds (h3 k))
          filter_upwards [h4] with K' h5 h6
          exact (h6 fun k ↦ (h5 k).le).elim
        · rw [hend hk, ← hk] at hU
          filter_upwards [hs₀.continuousAt hU] with K' h5 _ using h5
      filter_upwards [h1, h2, hs₀.continuousAt.eventually (hdisj i _ hi)] with K' h3 h4 h5
      by_cases h6 : ∃ j, s₀ K' ∈ (F j).ball
      · obtain ⟨j, hj⟩ := h6
        obtain rfl := h5 j hj
        rw [hsb hj]
        exact h3 hj
      · push Not at h6
        rw [hso h6]
        exact h4 (h6 i)
    · push Not at h
      rw [hso h] at hU
      filter_upwards [hs₀.continuousAt hU, hs₀.continuousAt.eventually (hnull _ h U hU)]
        with K' h1 h2
      by_cases h6 : ∃ j, s₀ K' ∈ (F j).ball
      · obtain ⟨j, hj⟩ := h6
        rw [hsb hj]
        exact h2 j hj (hcm j K' hj).2
      · push Not at h6
        rwa [hso h6]
  suffices h : ∀ K, ∀ 𝒩 ∈ 𝓝 K, s '' 𝒩 ∈ 𝓝 (s K) from ⟨s, hsc, IsOpenMap.of_nhds_le
    fun K 𝒩 h𝒩 ↦ mem_of_superset (h K _ h𝒩) (image_preimage_subset _ _), hsm⟩
  intro K 𝒩 h𝒩
  by_cases hn : K.val.val.Nontrivial
  swap
  · -- the points
    obtain ⟨x, hx⟩ := K.val.property.2
    have h1 : K = SineLoop.sing x := by
      refine Subtype.ext (Subtype.ext ?_)
      exact (not_nontrivial_iff.mp hn).eq_singleton_of_mem hx
    have h2 (y : X) : s (SineLoop.sing y) = y := hsm (SineLoop.sing y)
    subst h1
    rw [h2]
    filter_upwards [SineLoop.continuous_sing.continuousAt h𝒩] with y hy
    exact ⟨_, hy, h2 y⟩
  by_cases h : ∃ i, s₀ K ∈ (F i).ball
  swap
  · push Not at h
    rw [hso h]
    filter_upwards [hopen K hn h 𝒩 h𝒩] with y hy
    by_cases h1 : ∃ i, y ∈ (F i).ball
    · obtain ⟨i, hi⟩ := h1
      refine (F i).ball_subset (r := r i) (fun k ↦ ?_) hi
      obtain ⟨𝒞, h2, h3, ⟨K₁, h4, h5⟩, K₂, h6, h7⟩ := hy.2 i hi k
      exact ⟨s '' 𝒞, image_mono h2, h3.image s hsc.continuousOn, ⟨K₁, h4, hend h5⟩,
        ⟨K₂, h6, hend h7⟩⟩
    · push Not at h1
      obtain ⟨K', h2, h3⟩ := hy.1 h1
      refine ⟨K', h2, ?_⟩
      rw [hso (h3.symm ▸ h1), h3]
  obtain ⟨i, hi⟩ := h
  rcases hcases hi with h1 | ⟨k, hk⟩
  · rw [hsb hi]
    refine mem_of_superset (hco i K h1 hn 𝒩 h𝒩) ?_
    rintro _ ⟨K', ⟨h2, h3⟩, rfl⟩
    exact ⟨K', h2, hsb h3⟩
  -- the ends of the legs
  rw [hend hk]
  obtain ⟨κ, hκ, hκK, hκs⟩ := (hs i).exists_path hn one_pos (by norm_num) hk
  let φ (t : ℝ) : ℝ := (F i).ht k (s (κ t))
  have hφ : Continuous φ := ((F i).continuous_ht k).comp (hsc.comp hκ)
  have h1 : ∀ᶠ t in 𝓝 (1 : ℝ), κ t ∈ 𝒩 := hκ.continuousAt (hκK.symm ▸ h𝒩)
  have h2 : ∀ᶠ t in 𝓝 (1 : ℝ), ∀ j, s₀ (κ t) ∈ (F j).ball → j = i := by
    have h3 : Tendsto (fun t ↦ s₀ (κ t)) (𝓝 1) (𝓝 (s₀ K)) :=
      (hs₀.comp hκ).tendsto' _ _ (by rw [Function.comp_apply, hκK])
    exact h3.eventually (hdisj i _ hi)
  have h3 : ∀ᶠ t in 𝓝 (1 : ℝ), (1 < t → φ t = t) ∧ (t < 1 → φ t < 1) := by
    filter_upwards [hκs, h2, Ioo_mem_nhds zero_lt_one one_lt_two] with t h4 h5 h6
    have h7 : (F i).ht k (s₀ (κ t)) = t := by
      rw [h4, (F i).ht_leg k t h6.1.le (by linarith [h6.2])]
    refine ⟨fun h8 ↦ ?_, fun h8 ↦ ?_⟩
    · have h9 : ∀ j, s₀ (κ t) ∉ (F j).ball := by
        intro j hj
        obtain rfl := h5 j hj
        have h10 := hj k
        rw [h7] at h10
        exact h10.not_gt h8
      simp only [φ]
      rw [hso h9, h7]
    · have h9 : s₀ (κ t) ∈ (F i).ball := h4 ▸ (F i).leg_mem_ball ⟨h6.1.le, h8.le⟩
      simp only [φ]
      rw [hsb h9]
      refine hci i _ (fun j ↦ ?_) k
      by_cases hj : j = k
      · subst hj
        rwa [h7]
      · rw [h4, (F i).ht_leg_of_ne (Ne.symm hj) h6.1.le (by linarith [h6.2])]
        exact one_pos
  obtain ⟨δ, hδ, h4⟩ := Metric.eventually_nhds_iff_ball.mp (h1.and h3)
  have h5 {t : ℝ} (ht : |t - 1| < δ) := h4 t (by rwa [Metric.mem_ball, Real.dist_eq])
  have h6 : φ (1 - δ / 2) < 1 := (h5 (by
    rw [abs_lt]; constructor <;> linarith)).2.2 (by linarith)
  have h7 : 1 < φ (1 + δ / 2) := by
    rw [(h5 (by rw [abs_lt]; constructor <;> linarith)).2.1 (by linarith)]
    linarith
  have h8 : (F i).ht k ((F i).leg k 1) = 1 := (F i).ht_leg k 1 zero_le_one (by norm_num)
  have h9 : ∀ᶠ y in 𝓝 ((F i).leg k 1), (F i).ht k y ∈ Ioo (max 0 (φ (1 - δ / 2)))
      (min 4 (φ (1 + δ / 2))) := by
    have h10 : Tendsto ((F i).ht k) (𝓝 ((F i).leg k 1)) (𝓝 1) :=
      ((F i).continuous_ht k).tendsto' _ _ h8
    exact h10.eventually (Ioo_mem_nhds (max_lt one_pos h6) (lt_min (by norm_num) h7))
  filter_upwards [h9] with y hy
  obtain ⟨t, ht, hty⟩ := intermediate_value_Icc (by linarith) hφ.continuousOn
    ⟨(le_max_right _ _).trans hy.1.le, hy.2.le.trans (min_le_right _ _)⟩
  refine ⟨κ t, (h5 (abs_lt.mpr ⟨by linarith [ht.1], by linarith [ht.2]⟩)).1, ?_⟩
  have h10 : (F i).ht k (s (κ t)) = (F i).ht k y := hty
  have h11 := (le_max_left _ _).trans_lt hy.1
  have h12 := hy.2.trans_le (min_le_left _ _)
  rw [← (F i).leg_ht k y h11 h12, ← h10, (F i).leg_ht k _ (h10 ▸ h11) (h10 ▸ h12)]

end TopologyByExample.StarFrames
