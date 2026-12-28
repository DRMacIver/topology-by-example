/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.TreeFrames
import TopologyByExample.OpenProblems.Resolved.FrameCuts
import TopologyByExample.OpenProblems.Resolved.ContinuumSizes
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import Mathlib.Tactic

/-!
# Finite trees admit open selections

Let `X` be a dendrite with finitely many end points. We show that there is a continuous open map
which assigns to every subcontinuum of `X` one of its points (`op2497`). We choose an end point as
a root and begin with the first point of a subcontinuum, seen from the root. At subcontinua with
more than one point this map is open, except where the first point is one of the finitely many
points with at least three branches. We change the map in small disjoint star neighbourhoods of
these points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology unitInterval
open TopologyByExample.DendriteTheory TopologyByExample.OpenProblems.Opit2Ch18To37
open TopologyByExample.StarFrames TopologyByExample.StarFrames.Frame

namespace TopologyByExample.OpenProblems.Resolved.TreeSelection

open TreeMaps ContinuumSizes

variable {X : Type} [TopologicalSpace X]

/-- A point with two branches is not an end point. -/
private theorem not_isEndpoint [T2Space X] {L : Type} (F : Frame L X) {i j : L} (hij : i ≠ j) :
    ¬ IsEndpointInDendroid F.vertex := by
  intro h
  let e (t : I) : X := if (t : ℝ) ≤ 1 / 2 then F.leg i (1 - 2 * t) else F.leg j (2 * t - 1)
  have hec : Continuous e := by
    refine Continuous.if_le ((F.continuous_leg i).comp (by fun_prop))
      ((F.continuous_leg j).comp (by fun_prop)) (by fun_prop) continuous_const fun t ht ↦ ?_
    rw [ht]
    norm_num [F.leg_zero]
  have hei : Function.Injective e := by
    intro s t hst
    have hs := s.property
    have ht := t.property
    simp only [e] at hst
    refine Subtype.ext ?_
    split_ifs at hst with h1 h2 h2
    · linarith [(F.inj ⟨by linarith, by linarith [hs.1]⟩ ⟨by linarith, by linarith [ht.1]⟩ hst).1]
    · rcases F.inj ⟨by linarith, by linarith [hs.1]⟩ ⟨by linarith, by linarith [ht.2]⟩ hst with
        ⟨h3, h4 | h4⟩
      · exact (hij h4).elim
      · linarith
    · rcases F.inj ⟨by linarith, by linarith [hs.2]⟩ ⟨by linarith, by linarith [ht.1]⟩ hst with
        ⟨h3, h4 | h4⟩
      · exact (hij h4.symm).elim
      · linarith
    · linarith [(F.inj ⟨by linarith, by linarith [hs.2]⟩ ⟨by linarith, by linarith [ht.2]⟩ hst).1]
  have h1 : e ⟨1 / 2, by norm_num, by norm_num⟩ = F.vertex := by
    simp only [e]
    norm_num [F.leg_zero]
  rcases h e (hec.isClosedEmbedding hei).isEmbedding _ h1 with h2 | h2
  · have := congrArg Subtype.val h2
    norm_num at this
  · have := congrArg Subtype.val h2
    norm_num at this

/-- Almost all points of a finite tree have at most two branches. -/
private theorem exists_bad (hX : DendriteSpace X) (hfin : {p : X | IsEndpointInDendroid p}.Finite)
    (o : X) : ∃ V : Set X, V.Finite ∧ ∀ q ∉ V, q ≠ o → ∀ {L : Type} (F : Frame L X),
      F.vertex = q → ∀ i j k : L, i ≠ j → i ≠ k → j = k := by
  obtain ⟨ι, hι, h, γ, B, hh, hγ, hB, hB01, hhγ, hfib, hcov⟩ := exists_charts hX hfin o
  refine ⟨⋃ a, γ a '' B a, finite_iUnion fun a ↦ (hB a).image _, fun q hq hqo L F hF i j k hij hik ↦
    ?_⟩
  by_contra hjk
  obtain ⟨a, s, hs, rfl⟩ := hcov q hqo
  have hsB : s ∉ B a := fun h ↦ hq (mem_iUnion.mpr ⟨a, s, h, rfl⟩)
  have hs0 : 0 < s := hs.1.lt_of_ne fun h ↦ hsB (h ▸ (hB01 a).1)
  have hs1 : s < 1 := hs.2.lt_of_ne fun h ↦ hsB (h ▸ (hB01 a).2)
  have hU : ∀ᶠ t in 𝓝 s, t ∈ Icc (0 : ℝ) 1 ∧ t ∉ B a :=
    (Filter.Eventually.and (show ∀ᶠ t in 𝓝 s, t ∈ Ioo (0 : ℝ) 1 from Ioo_mem_nhds hs0 hs1)
      ((hB a).isClosed.isOpen_compl.mem_nhds hsB)).mono
      fun t ht ↦ ⟨Ioo_subset_Icc_self ht.1, ht.2⟩
  -- the chart is injective near the point
  let f (l : L) (t : ℝ) : ℝ := h a (F.leg l t)
  have hfc (l : L) : Continuous (f l) := (hh a).comp (F.continuous_leg l)
  have hf0 (l : L) : f l 0 = s := by
    simp only [f]
    rw [F.leg_zero, hF, hhγ a s hs]
  have h1 (l : L) : ∀ᶠ t in 𝓝 (0 : ℝ), f l t ∈ Icc (0 : ℝ) 1 ∧ f l t ∉ B a :=
    (hfc l).continuousAt.eventually (by rw [hf0]; exact hU)
  obtain ⟨ε, hε, hε'⟩ := Metric.eventually_nhds_iff.mp ((h1 i).and ((h1 j).and (h1 k)))
  obtain ⟨c, hc, hcε⟩ := exists_between (lt_min hε (show (0 : ℝ) < 4 by norm_num))
  have hball {t : ℝ} (ht : t ∈ Icc 0 c) : dist t 0 < ε := by
    rw [Real.dist_eq, sub_zero, abs_of_nonneg ht.1]
    exact ht.2.trans_lt (hcε.trans_le (min_le_left _ _))
  have hc4 : c ≤ 4 := (hcε.trans_le (min_le_right _ _)).le
  have hgood (l : L) (hl : l = i ∨ l = j ∨ l = k) {t : ℝ} (ht : t ∈ Icc 0 c) :
      f l t ∈ Icc (0 : ℝ) 1 ∧ f l t ∉ B a := by
    rcases hl with rfl | rfl | rfl
    exacts [(hε' (hball ht)).1, (hε' (hball ht)).2.1, (hε' (hball ht)).2.2]
  have hinj (l m : L) (hl : l = i ∨ l = j ∨ l = k) (hm : m = i ∨ m = j ∨ m = k) {t u : ℝ}
      (ht : t ∈ Icc 0 c) (hu : u ∈ Icc 0 c) (h : f l t = f m u) : t = u ∧ (l = m ∨ t = 0) := by
    have h2 := hgood l hl ht
    have h3 : F.leg l t = F.leg m u := (hfib a _ h2.1 h2.2 _ rfl).trans
      (hfib a _ h2.1 h2.2 _ h.symm).symm
    exact F.inj ⟨ht.1, ht.2.trans hc4⟩ ⟨hu.1, hu.2.trans hc4⟩ h3
  have h0c : (0 : ℝ) ∈ Icc 0 c := ⟨le_rfl, hc.le⟩
  have hcc : c ∈ Icc 0 c := ⟨hc.le, le_rfl⟩
  -- two legs cannot go to the same side
  have hup (l m : L) (hl : l = i ∨ l = j ∨ l = k) (hm : m = i ∨ m = j ∨ m = k) (hlm : l ≠ m)
      (h2 : s < f l c) (h3 : f l c ≤ f m c) : False := by
    obtain ⟨u, hu, hue⟩ := intermediate_value_Icc hc.le (hfc m).continuousOn
      ⟨(hf0 m).trans_le h2.le, h3⟩
    rcases (hinj l m hl hm hcc hu hue.symm).2 with h4 | h4
    exacts [hlm h4, hc.ne' h4]
  have hdown (l m : L) (hl : l = i ∨ l = j ∨ l = k) (hm : m = i ∨ m = j ∨ m = k) (hlm : l ≠ m)
      (h2 : f l c < s) (h3 : f m c ≤ f l c) : False := by
    obtain ⟨u, hu, hue⟩ := intermediate_value_Icc' hc.le (hfc m).continuousOn
      ⟨h3, h2.le.trans_eq (hf0 m).symm⟩
    rcases (hinj l m hl hm hcc hu hue.symm).2 with h4 | h4
    exacts [hlm h4, hc.ne' h4]
  have hne (l : L) (hl : l = i ∨ l = j ∨ l = k) : f l c ≠ s := fun h ↦
    hc.ne' (hinj l l hl hl hcc h0c (h.trans (hf0 l).symm)).1
  have hup' (l m : L) (hl : l = i ∨ l = j ∨ l = k) (hm : m = i ∨ m = j ∨ m = k) (hlm : l ≠ m)
      (h2 : s < f l c) (h3 : s < f m c) : False :=
    (le_total (f l c) (f m c)).elim (hup l m hl hm hlm h2) (hup m l hm hl hlm.symm h3)
  have hdown' (l m : L) (hl : l = i ∨ l = j ∨ l = k) (hm : m = i ∨ m = j ∨ m = k) (hlm : l ≠ m)
      (h2 : f l c < s) (h3 : f m c < s) : False :=
    (le_total (f m c) (f l c)).elim (hdown l m hl hm hlm h2) (hdown m l hm hl hlm.symm h3)
  have hi : i = i ∨ i = j ∨ i = k := .inl rfl
  have hj : j = i ∨ j = j ∨ j = k := .inr (.inl rfl)
  have hk : k = i ∨ k = j ∨ k = k := .inr (.inr rfl)
  rcases lt_or_gt_of_ne (hne i hi) with h2 | h2 <;>
    rcases lt_or_gt_of_ne (hne j hj) with h3 | h3 <;>
    rcases lt_or_gt_of_ne (hne k hk) with h4 | h4
  · exact hdown' i j hi hj hij h2 h3
  · exact hdown' i j hi hj hij h2 h3
  · exact hdown' i k hi hk hik h2 h4
  · exact hup' j k hj hk hjk h3 h4
  · exact hdown' j k hj hk hjk h3 h4
  · exact hup' i k hi hk hik h2 h4
  · exact hup' i j hi hj hij h2 h3
  · exact hup' i j hi hj hij h2 h3

section Opening

variable {L : Type} {s₀ : SubcontinuumHyperspace X → X} {K : SubcontinuumHyperspace X}

/-- If the first point can be moved along each leg, then the first point map is open at `K`. -/
private theorem image_mem_nhds [Finite L] (F : Frame L X) (hv : s₀ K = F.vertex)
    (h : ∀ i : L, ∃ κ : ℝ → SubcontinuumHyperspace X, Continuous κ ∧ κ 0 = K ∧
      ∀ᶠ t in 𝓝 0, 0 < t → s₀ (κ t) = F.leg i t)
    {𝒩 : Set (SubcontinuumHyperspace X)} (h𝒩 : 𝒩 ∈ 𝓝 K) : s₀ '' 𝒩 ∈ 𝓝 (s₀ K) := by
  have h1 (i : L) : ∀ᶠ y in 𝓝 F.vertex, F.ht i y < 4 ∧ (0 < F.ht i y → y ∈ s₀ '' 𝒩) := by
    obtain ⟨κ, hκ, hκ0, hκs⟩ := h i
    have h2 : ∀ᶠ t in 𝓝 (0 : ℝ), κ t ∈ 𝒩 := hκ.continuousAt.eventually (by rw [hκ0]; exact h𝒩)
    have h3 : Tendsto (F.ht i) (𝓝 F.vertex) (𝓝 0) := by
      rw [← F.ht_vertex i]
      exact (F.continuous_ht i).continuousAt
    have h4 : ∀ᶠ t in 𝓝 (0 : ℝ), t < 4 := Iio_mem_nhds (by norm_num)
    filter_upwards [h3.eventually (h2.and (hκs.and h4))] with y hy
    refine ⟨hy.2.2, fun h0 ↦ ⟨κ (F.ht i y), hy.1, ?_⟩⟩
    rw [hy.2.1 h0, F.leg_ht i y h0 hy.2.2]
  rw [hv]
  filter_upwards [eventually_all.mpr h1] with y hy
  by_cases h2 : ∃ i, 0 < F.ht i y
  · obtain ⟨i, hi⟩ := h2
    exact (hy i).2 hi
  · push Not at h2
    rw [F.eq_vertex y fun i ↦ le_antisymm (h2 i) (F.ht_nonneg i y)]
    exact ⟨K, mem_of_mem_nhds h𝒩, hv⟩

/-- The first point can be moved away from the root by cutting off a part of the subcontinuum. -/
private theorem exists_cut [CompactSpace X] [T2Space X] (F : Frame L X) (hX : DendriteSpace X)
    {o : X} (hsm : ∀ K, s₀ K ∈ K.val.val)
    (hsa : ∀ K, ∀ y ∈ K.val.val, s₀ K ∈ arcHull o y) (hv : s₀ K = F.vertex)
    {j : L} (hj : F.ht j o = 0) (hK : ∀ p ∈ K.val.val, ∀ i, i ≠ j → F.ht i p = 0)
    (hn : K.val.val.Nontrivial) :
    ∃ κ : ℝ → SubcontinuumHyperspace X, Continuous κ ∧ κ 0 = K ∧
      ∀ᶠ t in 𝓝 0, 0 < t → s₀ (κ t) = F.leg j t := by
  have hlo : F.lo j K.val = 0 := F.lo_eq_zero (hv ▸ hsm K) j
  obtain ⟨κ, hκ, hκ0, hκs⟩ := F.exists_cuts (j := j) (by rw [hlo]; norm_num) hK
  rw [hlo] at hκ0
  have hhi : 0 < F.hi j K.val := hlo ▸ F.lo_lt_hi hn (by rw [hlo]; norm_num) hK
  refine ⟨κ, hκ, hκ0, ?_⟩
  filter_upwards [Iio_mem_nhds hhi, Iio_mem_nhds (show (0 : ℝ) < 2 by norm_num)] with t h1 h2 h0
  have h1 : t < F.hi j K.val := h1
  have h2 : t < 2 := h2
  obtain ⟨h3, h4, -, -⟩ := hκs t h0.le h2.le h1.le
  have h5 : F.ht j (s₀ (κ t)) = t := by
    refine le_antisymm ?_ (h4.symm.trans_le (F.lo_le_ht (hsm (κ t)) j))
    obtain ⟨p, hp, hpe⟩ := F.exists_lo (κ t).val j
    rw [h4] at hpe
    exact (F.ht_le_of_mem_arcHull hX hj (hsa _ p hp)).trans_eq hpe
  exact (F.leg_ht j (s₀ (κ t)) (h0.trans_eq h5.symm) (by linarith)).symm.trans
    (congrArg (F.leg j) h5)

/-- The first point can be moved towards the root by adding a part of the leg. -/
private theorem exists_add [T2Space X] (F : Frame L X) (hX : DendriteSpace X) {o : X}
    (hsm : ∀ K, s₀ K ∈ K.val.val) (hsa : ∀ K, ∀ y ∈ K.val.val, s₀ K ∈ arcHull o y)
    (hv : s₀ K = F.vertex) {r : L} (hr : F.ht r o = 4) :
    ∃ κ : ℝ → SubcontinuumHyperspace X, Continuous κ ∧ κ 0 = K ∧
      ∀ᶠ t in 𝓝 0, 0 < t → s₀ (κ t) = F.leg r t := by
  have hvK : F.vertex ∈ K.val.val := hv ▸ hsm K
  let S (t : ℝ) : VietorisHyperspace X := ⟨F.leg r '' Icc 0 (max 0 t),
    (isCompact_Icc.image (F.continuous_leg r)).isClosed, ⟨_, 0, ⟨le_rfl, le_max_left _ _⟩, rfl⟩⟩
  have hS : Continuous S := continuous_segment (F.continuous_leg r) continuous_const
    (continuous_const.max continuous_id) (fun t ↦ le_max_left _ _) fun t ↦ rfl
  let κ (t : ℝ) : SubcontinuumHyperspace X := ⟨⟨K.val.val ∪ (S t).val,
    K.val.property.1.union (S t).property.1, K.val.property.2.inl⟩, K.val.property.2.inl,
    K.property.isPreconnected.union F.vertex hvK
      ⟨0, ⟨le_rfl, le_max_left _ _⟩, F.leg_zero r⟩
      (isPreconnected_Icc.image _ (F.continuous_leg r).continuousOn)⟩
  have hκ : Continuous κ := Continuous.subtype_mk
    (continuous_union (f := fun _ ↦ K.val) (g := S) continuous_const hS fun t ↦ rfl) _
  refine ⟨κ, hκ, ?_, ?_⟩
  · refine Subtype.ext (Subtype.ext ?_)
    change K.val.val ∪ F.leg r '' Icc 0 (max 0 0) = K.val.val
    rw [max_self, Icc_self, image_singleton, F.leg_zero]
    exact union_eq_left.mpr (singleton_subset_iff.mpr hvK)
  · filter_upwards [Iio_mem_nhds (show (0 : ℝ) < 4 by norm_num)] with t h1 h0
    have h1 : t < 4 := h1
    have h2 : F.leg r t ∈ (κ t).val.val := .inr ⟨t, ⟨h0.le, le_max_right _ _⟩, rfl⟩
    have h3 : t ≤ F.ht r (s₀ (κ t)) :=
      (F.ht_leg r t h0.le h1.le).symm.trans_le (F.le_ht_of_mem_arcHull hX hr (hsa _ _ h2))
    have h4 : F.ht r (s₀ (κ t)) ≤ t := by
      rcases hsm (κ t) with h | ⟨u, hu, hue⟩
      · have h5 := F.le_ht_of_mem_arcHull hX hr (hsa K _ h)
        rw [hv, F.ht_vertex] at h5
        exact h5.trans h0.le
      · rw [max_eq_right h0.le] at hu
        rw [← hue, F.ht_leg r u hu.1 (hu.2.trans h1.le)]
        exact hu.2
    have h5 := le_antisymm h4 h3
    exact (F.leg_ht r (s₀ (κ t)) (h0.trans_eq h5.symm) (h5.trans_lt h1)).symm.trans
      (congrArg (F.leg r) h5)

end Opening

/-- Every finite tree admits a continuous open selection for its subcontinua. -/
theorem op2497 : Opit2Ch18To37.MackowiakFiniteTreeAdmitsOpenSelection := by
  intro X _ ⟨hX, hfin⟩
  have := hX.1
  have := hX.2.1
  have := hX.2.2.1
  obtain ⟨x⟩ : Nonempty X := inferInstance
  obtain ⟨o, ho, -⟩ := exists_endpoint_beyond hX x x
  obtain ⟨s₀, hs, hsm, hsa⟩ := exists_first hX o
  obtain ⟨V, hV, hVb⟩ := exists_bad hX hfin o
  choose L hL hF using exists_frame hX hfin o
  let W : Set X := {q | q ∈ V ∧ q ≠ o ∧ Nontrivial (L q)}
  have hW : W.Finite := hV.subset fun q hq ↦ hq.1
  have : Finite W := hW.to_subtype
  obtain ⟨U, hU, hUd⟩ := hW.t2_separation
  choose F hFv hFU hFr using fun q : W ↦ hF q.val (U q.val) ((hU q.val).2.mem_nhds (hU q.val).1)
  choose r hr using fun q : W ↦ hFr q q.property.2.1.symm
  have (q : W) : Nontrivial (L q) := q.property.2.2
  have hfar {p : X} (hp : ∀ q : W, p ∉ (F q).ball) : ∀ᶠ y in 𝓝 p, ∀ q : W, y ∉ (F q).ball :=
    eventually_all.mpr fun q ↦ (F q).isClosed_ball.isOpen_compl.mem_nhds (hp q)
  refine exists_open_selection F r hs hsm
    (fun q ↦ (F q).first hX hs hsm hsa (hr q)) (fun q p hp ↦ ?_) (fun p hp 𝒰 _ ↦ ?_)
    fun K hn hK 𝒩 h𝒩 ↦ ?_
  · filter_upwards [(hU q.val).2.mem_nhds (hFU q hp)] with y hy q' hq'
    by_contra h
    exact (hUd q'.property q.property fun h' ↦ h (Subtype.ext h')).le_bot ⟨hFU q' hq', hy⟩
  · exact (hfar hp).mono fun y hy q hq ↦ (hy q hq).elim
  · have h1 : s₀ '' 𝒩 ∈ 𝓝 (s₀ K) := by
      obtain ⟨G, hGv, -, hGr⟩ := hF (s₀ K) univ univ_mem
      have := hL (s₀ K)
      obtain ⟨p, hp, hpne⟩ := hn.exists_ne (s₀ K)
      obtain ⟨j, hj⟩ : ∃ j, 0 < G.ht j p := by
        by_contra! h
        exact hpne ((G.eq_vertex p fun i ↦ le_antisymm (h i) (G.ht_nonneg i p)).trans hGv)
      by_cases hoK : o = s₀ K
      · have h2 (i : L (s₀ K)) : i = j := by
          by_contra hij
          exact not_isEndpoint G hij (by rw [hGv, ← hoK]; exact ho)
        refine image_mem_nhds G hGv.symm (fun i ↦ ?_) h𝒩
        rw [h2 i]
        refine exists_cut G hX hsm hsa hGv.symm ?_ (fun p _ i hi ↦ (hi (h2 i)).elim) hn
        exact (congrArg (G.ht j) (hoK.trans hGv.symm)).trans (G.ht_vertex j)
      · obtain ⟨r', hr'⟩ := hGr hoK
        have h2 (p : X) (hp : p ∈ K.val.val) : G.ht r' p = 0 := by
          have h3 := (G.le_ht_of_mem_arcHull hX hr' (hsa K p hp)).trans_eq
            ((congrArg (G.ht r') hGv.symm).trans (G.ht_vertex r'))
          exact le_antisymm h3 (G.ht_nonneg _ _)
        have hjr : r' ≠ j := by
          rintro rfl
          exact hj.ne' (h2 p hp)
        have hKV : s₀ K ∉ V := by
          intro h
          let q : W := ⟨s₀ K, h, Ne.symm hoK, ⟨r', j, hjr⟩⟩
          refine hK q fun i ↦ ?_
          exact ((congrArg ((F q).ht i) (hFv q).symm).trans ((F q).ht_vertex i)).trans_le
            zero_le_one
        have h3 (i : L (s₀ K)) (hi : i ≠ j) : i = r' := by
          by_contra h
          exact hi (hVb _ hKV (Ne.symm hoK) G hGv r' i j (Ne.symm h) hjr)
        refine image_mem_nhds G hGv.symm (fun i ↦ ?_) h𝒩
        by_cases hi : i = j
        · rw [hi]
          exact exists_cut G hX hsm hsa hGv.symm
            (G.disj r' j o hjr (by rw [hr']; norm_num))
            (fun p hp i hi ↦ (h3 i hi).symm ▸ h2 p hp) hn
        · rw [h3 i hi]
          exact exists_add G hX hsm hsa hGv.symm hr'
    filter_upwards [h1, hfar hK] with y hy hy'
    exact ⟨fun _ ↦ hy, fun q hq ↦ (hy' q hq).elim⟩

end TopologyByExample.OpenProblems.Resolved.TreeSelection
