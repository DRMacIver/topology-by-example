/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import TopologyByExample.OpenProblems.Resolved.CombFrames
import TopologyByExample.OpenProblems.Resolved.ContinuumSizes
import TopologyByExample.OpenProblems.Resolved.FrameCuts
import Mathlib.Tactic

/-!
# An open selection for the subcontinua of a comb

Maćkowiak asked whether a dendroid which is not locally connected can have a continuous open
selection on the hyperspace of its subcontinua. The comb with teeth at `0, 2⁻¹, 2⁻², …` is an
example. The selection is the first point of a subcontinuum, seen from the end of the base, and it
is changed near the feet of the teeth.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CombSelection

open LimitComb StarFrames ContinuumSizes

private abbrev X : Type := Comb teeth

private theorem dist_lt {p q : X} {ε : ℝ} (h1 : |p.val.1 - q.val.1| < ε)
    (h2 : |p.val.2 - q.val.2| < ε) : dist p q < ε := by
  rw [Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  exact max_lt h1 h2

/-- Points near a given point. -/
private theorem eventually_near (p : X) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ q in 𝓝 p, |q.val.1 - p.val.1| < ε ∧ |q.val.2 - p.val.2| < ε := by
  filter_upwards [Metric.ball_mem_nhds p hε] with q hq
  rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hq
  exact max_lt_iff.mp hq

private theorem isolated {i : ℕ} {p : X} (hp : p ∈ (frame i).ball) :
    ∀ᶠ q in 𝓝 p, ∀ j, q ∈ (frame j).ball → j = i := by
  have ha := pos_pos i
  have h1 := abs_le.mp (abs_le_of_mem_ball hp).1
  filter_upwards [eventually_near p (by positivity : 0 < pos i / 16)] with q hq j hj
  have h2 := abs_lt.mp hq.1
  have h3 := abs_le.mp (abs_le_of_mem_ball hj).1
  have hb := pos_pos j
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · linarith [pos_le_of_lt h]
  · linarith [pos_le_of_lt h]

private theorem eventually_notMem {p : X} (h0 : 0 < p.val.1) (hp : ∀ i, p ∉ (frame i).ball) :
    ∀ᶠ q in 𝓝 p, ∀ i, q ∉ (frame i).ball := by
  have h1 : {i | ¬ pos i < p.val.1 / 4}.Finite := by
    have h2 : ∀ᶠ i in atTop, pos i < p.val.1 / 4 :=
      tendsto_pos.eventually (gt_mem_nhds (by linarith))
    rwa [← Nat.cofinite_eq_atTop] at h2
  have h2 : ∀ᶠ q in 𝓝 p, ∀ i ∈ {i | ¬ pos i < p.val.1 / 4}, q ∉ (frame i).ball :=
    (eventually_all_finite h1).mpr fun i _ ↦ (frame i).isClosed_ball.isOpen_compl.mem_nhds (hp i)
  filter_upwards [h2, eventually_near p (half_pos h0)] with q h3 h4 i hi
  by_cases h5 : pos i < p.val.1 / 4
  · have h6 := abs_le.mp (abs_le_of_mem_ball hi).1
    have h7 := abs_lt.mp h4.1
    linarith [pos_pos i]
  · exact h3 i h5 hi

private theorem null {p : X} (hp : ∀ i, p ∉ (frame i).ball) {U : Set X} (hU : U ∈ 𝓝 p) :
    ∀ᶠ q in 𝓝 p, ∀ i, q ∈ (frame i).ball → (frame i).ball ⊆ U := by
  rcases p.property.1.1.eq_or_lt with h0 | h0
  · obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    filter_upwards [eventually_near p (by positivity : 0 < ε / 8)] with q hq i hi z hz
    have h1 := abs_le.mp (abs_le_of_mem_ball hi).1
    have h2 := abs_le.mp (abs_le_of_mem_ball hz).1
    have h3 := (abs_le_of_mem_ball hz).2
    have h4 := (abs_le_of_mem_ball hi).2
    have h5 := abs_lt.mp hq.1
    have h6 := abs_lt.mp hq.2
    have h7 := z.property.2.1.1
    have h8 := q.property.2.1.1
    have h9 := pos_pos i
    refine hball (Metric.mem_ball.mpr (dist_lt ?_ ?_)) <;> rw [abs_lt] <;> constructor <;> linarith
  · filter_upwards [eventually_notMem h0 hp] with q hq i hi using (hq i hi).elim

section Pieces

/-- The subcontinuum which is the image of an interval. -/
private def seg {γ : ℝ → X} (hγ : Continuous γ) {a b : ℝ} (hab : a ≤ b) :
    SubcontinuumHyperspace X :=
  ⟨⟨γ '' Icc a b, (isCompact_Icc.image hγ).isClosed, (nonempty_Icc.mpr hab).image γ⟩,
    (nonempty_Icc.mpr hab).image γ, isPreconnected_Icc.image γ hγ.continuousOn⟩

/-- The union of two subcontinua with a common point. -/
private def glue (K K' : SubcontinuumHyperspace X) (h : (K.val.val ∩ K'.val.val).Nonempty) :
    SubcontinuumHyperspace X :=
  ⟨⟨K.val.val ∪ K'.val.val, K.val.property.1.union K'.val.property.1, K.val.property.2.inl⟩,
    K.val.property.2.inl, K.property.isPreconnected.union' h K'.property.isPreconnected⟩

private theorem up_eq (y : X) (hd : y.val.1 ∈ Icc (0 : ℝ) 1 ∩ teeth) : up _ hd y.val.2 = y :=
  Subtype.ext (up_val hd y.property.2.1)

private theorem along_eq {y : X} (hy : y.val.2 = 0) : along teeth y.val.1 = y :=
  Subtype.ext ((along_val y.property.1).trans (Prod.ext rfl hy.symm))

/-- The first point of a segment of a tooth. -/
private theorem first_up {d : ℝ} (hd : d ∈ Icc (0 : ℝ) 1 ∩ teeth) {a b : ℝ} (ha : 0 ≤ a)
    (hb : b ≤ 1) (hab : a ≤ b) : first (seg (continuous_up hd) hab) = up d hd a := by
  have h1 {s : ℝ} (hs : s ∈ Icc a b) := up_val hd ⟨ha.trans hs.1, hs.2.trans hb⟩
  refine first_eq ⟨a, ⟨le_rfl, hab⟩, rfl⟩ ?_ ?_
  · rintro _ ⟨s, hs, rfl⟩
    rw [h1 hs, h1 ⟨le_rfl, hab⟩]
  · rintro _ ⟨s, hs, rfl⟩
    rw [h1 hs, h1 ⟨le_rfl, hab⟩]
    exact hs.1

/-- The first point after the addition of a segment of the base. -/
private theorem first_glue {K : SubcontinuumHyperspace X} {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1)
    (hab : a ≤ b) (h : (K.val.val ∩ (seg (continuous_along (T := teeth)) hab).val.val).Nonempty)
    (hK : ∀ z ∈ K.val.val, z.val.1 ≤ b) :
    first (glue K (seg continuous_along hab) h) = along teeth b := by
  have h1 := along_val (T := teeth) ⟨ha.trans hab, hb⟩
  refine first_eq (.inr ⟨b, ⟨hab, le_rfl⟩, rfl⟩) ?_ ?_
  · rintro _ (hz | ⟨s, hs, rfl⟩)
    · rw [h1]
      exact hK _ hz
    · rw [h1, along_val ⟨ha.trans hs.1, hs.2.trans hb⟩]
      exact hs.2
  · intro z _
    rw [h1]
    exact z.property.2.1.1

end Pieces

/-- If a subcontinuum lies in a tooth, points of teeth near the first point are first points of
subcontinua near the given subcontinuum. -/
private theorem exists_tooth {K : SubcontinuumHyperspace X} (hn : K.val.val.Nontrivial)
    (hK : ∀ z ∈ K.val.val, z.val.1 = (first K).val.1) {𝒩 : Set (SubcontinuumHyperspace X)}
    (h𝒩 : 𝒩 ∈ 𝓝 K) : (first K).val.1 ∈ teeth ∧ ∃ b, (first K).val.2 < b ∧ b ≤ 1 ∧
      (∀ s ∈ Icc (first K).val.2 b, ∃ z ∈ K.val.val, z.val = ((first K).val.1, s)) ∧
      (∀ z ∈ K.val.val, z.val.2 ≤ b) ∧
      ∀ᶠ y in 𝓝 (first K), y.val.1 ∈ teeth → y ∈ first '' 𝒩 := by
  obtain ⟨u, hu, hu'⟩ := K.val.property.1.isCompact.exists_isMaxOn K.val.property.2
    (f := fun z : X ↦ z.val.2) (by fun_prop)
  have hu1 : ∀ z ∈ K.val.val, z.val.2 ≤ u.val.2 := fun z hz ↦ hu' hz
  have hlt : (first K).val.2 < u.val.2 := by
    refine (first_le hu).lt_of_ne fun h ↦ ?_
    obtain ⟨p, hp, q, hq, hpq⟩ := hn
    refine hpq (Subtype.ext (Prod.ext ((hK p hp).trans (hK q hq).symm) ?_))
    exact (le_antisymm (hu1 p hp) (h ▸ first_le hp)).trans
      (le_antisymm (hu1 q hq) (h ▸ first_le hq)).symm
  have h0 := (first K).property.2.1.1
  have hd : (first K).val.1 ∈ Icc (0 : ℝ) 1 ∩ teeth :=
    ⟨(first K).property.1, hK u hu ▸ mem_of_pos u (h0.trans_lt hlt)⟩
  have hseg (s : ℝ) (hs : s ∈ Icc (first K).val.2 u.val.2) :
      ∃ z ∈ K.val.val, z.val = ((first K).val.1, s) := by
    have h1 := up_val hd ⟨h0.trans hs.1, hs.2.trans u.property.2.1.2⟩
    exact ⟨_, tooth_mem countable_teeth K.val.property.1 K.property.isPreconnected hu (first_mem K)
      (by rw [h1, hK u hu]) (by rw [h1]; exact hs.2) fun _ ↦ by rw [h1]; exact hs.1, h1⟩
  refine ⟨hd.2, u.val.2, hlt, u.property.2.1.2, hseg, hu1, ?_⟩
  obtain ⟨δ, hδ, hclose⟩ := exists_close h𝒩
  filter_upwards [eventually_near (first K) (lt_min hδ (sub_pos.mpr hlt))] with y hy hyT
  have h1 := abs_lt.mp (hy.1.trans_le (min_le_left _ _))
  have h2 := abs_lt.mp (hy.2.trans_le (min_le_left _ _))
  have h3 := abs_lt.mp (hy.2.trans_le (min_le_right _ _))
  have hd' : y.val.1 ∈ Icc (0 : ℝ) 1 ∩ teeth := ⟨y.property.1, hyT⟩
  have h4 : y.val.2 ≤ u.val.2 := by linarith
  have h5 {s : ℝ} (hs : s ∈ Icc y.val.2 u.val.2) := up_val hd'
    ⟨y.property.2.1.1.trans hs.1, hs.2.trans u.property.2.1.2⟩
  refine ⟨seg (continuous_up hd') h4, hclose _ (fun p hp ↦ ?_) ?_,
    (first_up hd' y.property.2.1.1 u.property.2.1.2 h4).trans (up_eq y hd')⟩
  · have h6 : max p.val.2 y.val.2 ∈ Icc y.val.2 u.val.2 := ⟨le_max_right _ _, max_le (hu1 p hp) h4⟩
    refine ⟨_, ⟨_, h6, rfl⟩, dist_lt ?_ ?_⟩
    · rw [h5 h6, hK p hp, abs_lt]
      constructor <;> simp only <;> linarith
    · rw [h5 h6, abs_lt]
      have h7 := first_le hp
      constructor
      · rcases max_cases p.val.2 y.val.2 with h8 | h8 <;> simp only <;> linarith
      · simp only
        linarith [le_max_left p.val.2 y.val.2]
  · rintro _ ⟨s, hs, rfl⟩
    obtain ⟨z, hz, hze⟩ := hseg (max s (first K).val.2) ⟨le_max_right _ _, max_le hs.2 hlt.le⟩
    refine ⟨z, hz, dist_lt ?_ ?_⟩
    · rw [h5 hs, hze, abs_lt]
      constructor <;> simp only <;> linarith
    · rw [h5 hs, hze, abs_lt]
      constructor
      · simp only
        linarith [le_max_left s (first K).val.2]
      · rcases max_cases s (first K).val.2 with h8 | h8 <;> simp only <;> linarith [hs.1]

/-- The first point can be moved on the base outside of the teeth. -/
private theorem exists_base {K : SubcontinuumHyperspace X} (h0 : (first K).val.1 ∉ teeth)
    {𝒩 : Set (SubcontinuumHyperspace X)} (h𝒩 : 𝒩 ∈ 𝓝 K) :
    ∀ᶠ y in 𝓝 (first K), y ∈ first '' 𝒩 := by
  have h2 : (first K).val.2 = 0 := (first K).property.2.2.resolve_right h0
  obtain ⟨δ, hδ, hclose⟩ := exists_close h𝒩
  obtain ⟨η, hη, hfree⟩ := Metric.isOpen_iff.mp isClosed_teeth.isOpen_compl _ h0
  filter_upwards [eventually_near (first K) (lt_min hδ hη)] with y hy
  have h3 := abs_lt.mp (hy.1.trans_le (min_le_left _ _))
  have h4 := abs_lt.mp (hy.1.trans_le (min_le_right _ _))
  have hnot {s : ℝ} (hs : |s - (first K).val.1| < η) : s ∉ teeth := fun h ↦
    hfree (by rwa [Metric.mem_ball, Real.dist_eq]) h
  have hyT : y.val.1 ∉ teeth := hnot (abs_lt.mpr h4)
  have hy2 : y.val.2 = 0 := y.property.2.2.resolve_right hyT
  rcases le_or_gt (first K).val.1 y.val.1 with h5 | h5
  · -- the subcontinuum is extended
    have h6 : (K.val.val ∩ (seg (continuous_along (T := teeth)) h5).val.val).Nonempty :=
      ⟨first K, first_mem K, (first K).val.1, ⟨le_rfl, h5⟩, along_eq h2⟩
    refine ⟨glue K _ h6, hclose _ (fun p hp ↦ ⟨p, .inl hp, by rwa [dist_self]⟩) ?_,
      (first_glue (first K).property.1.1 y.property.1.2 h5 h6
        fun z hz ↦ (le_first hz).trans h5).trans (along_eq hy2)⟩
    rintro _ (hq | ⟨s, hs, rfl⟩)
    · exact ⟨_, hq, by rwa [dist_self]⟩
    · refine ⟨first K, first_mem K, ?_⟩
      have h7 := along_val (T := teeth) ⟨(first K).property.1.1.trans hs.1,
        hs.2.trans y.property.1.2⟩
      refine dist_lt ?_ ?_
      · rw [h7, abs_lt]
        constructor <;> simp only <;> linarith [hs.1, hs.2]
      · rwa [h7, h2, sub_self, abs_zero]
  · -- the subcontinuum is shortened
    let g (z : X) : X := if z.val.1 ≤ y.val.1 then z else y
    have hg : Continuous g := by
      refine Continuous.if_le continuous_id continuous_const (by fun_prop) continuous_const
        fun z hz ↦ ?_
      refine Subtype.ext (Prod.ext hz ?_)
      rw [hy2]
      exact z.property.2.2.resolve_right (hz ▸ hyT)
    have hg1 {z : X} (hz : z.val.1 ≤ y.val.1) : g z = z := ite_eq_left hz
    have hg2 {z : X} (hz : y.val.1 < z.val.1) : g z = y := ite_eq_right (not_le.mpr hz)
    have hgd (z : X) (hz : z ∈ K.val.val) : dist z (g z) < δ := by
      rcases le_or_gt z.val.1 y.val.1 with h6 | h6
      · rwa [hg1 h6, dist_self]
      · rw [hg2 h6]
        have h7 := le_first hz
        have h8 : z.val.2 = 0 := z.property.2.2.resolve_right
          (hnot (abs_lt.mpr ⟨by linarith, by linarith⟩))
        refine dist_lt (abs_lt.mpr ⟨by linarith, by linarith⟩) ?_
        rwa [h8, hy2, sub_self, abs_zero]
    refine ⟨StarFrames.Frame.map hg K, hclose _ (fun p hp ↦ ⟨g p, mem_image_of_mem g hp, hgd p hp⟩)
      ?_, first_eq ⟨first K, first_mem K, hg2 h5⟩ ?_ fun z _ ↦ hy2.trans_le z.property.2.1.1⟩
    · rintro _ ⟨p, hp, rfl⟩
      exact ⟨p, hp, hgd p hp⟩
    · rintro _ ⟨p, hp, rfl⟩
      rcases le_or_gt p.val.1 y.val.1 with h6 | h6
      · rwa [hg1 h6]
      · rw [hg2 h6]

/-- The star neighbourhoods near the foot of the limit tooth are covered by the first points of
connected families of subcontinua. -/
private theorem exists_families {K : SubcontinuumHyperspace X} {b δ : ℝ} (hb0 : 0 < b) (hb : b ≤ 1)
    (hK0 : ∀ z ∈ K.val.val, z.val.1 = 0 ∧ z.val.2 ≤ b)
    (hK1 : ∀ s ∈ Icc 0 b, ∃ z ∈ K.val.val, z.val = (0, s)) {𝒩 : Set (SubcontinuumHyperspace X)}
    (hδ : 0 < δ) (hclose : ∀ L : SubcontinuumHyperspace X, (∀ p ∈ K.val.val, ∃ q ∈ L.val.val,
      dist p q < δ) → (∀ q ∈ L.val.val, ∃ p ∈ K.val.val, dist p q < δ) → L ∈ 𝒩) {i : ℕ}
    (hi : 2 * pos i < δ) (hib : pos i ≤ b) (k : Fin 3) :
    ∃ 𝒞 ⊆ 𝒩, IsPreconnected 𝒞 ∧ (frame i).leg 0 1 ∈ first '' 𝒞 ∧
      (frame i).leg k 1 ∈ first '' 𝒞 := by
  have ha := pos_pos i
  have ha2 := pos_le_half i
  obtain ⟨hl0, hl1, hl2⟩ := frame_leg i
  obtain ⟨o, hoK, ho⟩ := hK1 0 ⟨le_rfl, hb0.le⟩
  by_cases hk : k = 1
  · subst hk
    have hd : pos i ∈ Icc (0 : ℝ) 1 ∩ teeth := ⟨teeth_subset (pos_mem i), pos_mem i⟩
    have hup {s : ℝ} (hs : s ∈ Icc 0 b) := up_val hd ⟨hs.1, hs.2.trans hb⟩
    -- the segments of the tooth
    let f (t : ℝ) : ℝ := max 0 (min t (pos i / 16))
    have hf (t : ℝ) : 0 ≤ f t ∧ f t ≤ pos i / 16 :=
      ⟨le_max_left _ _, max_le (by positivity) (min_le_right _ _)⟩
    have hfb (t : ℝ) : f t ≤ b := (hf t).2.trans (by linarith)
    have hfe {t : ℝ} (ht : t ∈ Icc 0 (pos i / 16)) : f t = t := by
      simp only [f]
      rw [min_eq_left ht.2, max_eq_right ht.1]
    let α (t : ℝ) : SubcontinuumHyperspace X := seg (continuous_up hd) (hfb t)
    have hα : Continuous α := Continuous.subtype_mk (continuous_segment (continuous_up hd)
      (by fun_prop) continuous_const hfb fun _ ↦ rfl) _
    -- the tooth with segments of the base
    have hβ0 (t : ℝ) : pos i ≤ pos i + f t := le_add_of_nonneg_right (hf t).1
    have hββ (t : ℝ) : ((α 0).val.val ∩ (seg (continuous_along (T := teeth))
        (hβ0 t)).val.val).Nonempty := by
      refine ⟨up _ hd 0, ⟨0, ⟨(hfe ⟨le_rfl, by positivity⟩).le, hb0.le⟩, rfl⟩, pos i,
        ⟨le_rfl, hβ0 t⟩, Subtype.ext ?_⟩
      rw [along_val hd.1, hup ⟨le_rfl, hb0.le⟩]
    let β (t : ℝ) : SubcontinuumHyperspace X := glue (α 0) (seg continuous_along (hβ0 t)) (hββ t)
    have hβ : Continuous β := Continuous.subtype_mk (continuous_union (f := fun _ ↦ (α 0).val)
      (g := fun t ↦ (seg (continuous_along (T := teeth)) (hβ0 t)).val) continuous_const
      (continuous_segment continuous_along continuous_const (by fun_prop) hβ0 fun _ ↦ rfl)
      fun _ ↦ rfl) _
    have hαβ : β 0 = α 0 := by
      refine Subtype.ext (Subtype.ext (union_eq_left.mpr ?_))
      rintro _ ⟨s, hs, rfl⟩
      rw [hfe ⟨le_rfl, by positivity⟩, add_zero] at hs
      obtain rfl : s = pos i := le_antisymm hs.2 hs.1
      refine ⟨0, ⟨(hfe ⟨le_rfl, by positivity⟩).le, hb0.le⟩, Subtype.ext ?_⟩
      rw [along_val hd.1, hup ⟨le_rfl, hb0.le⟩]
    -- the distances
    have hα1 (t : ℝ) (p : X) (hp : p ∈ K.val.val) : ∃ q ∈ (α t).val.val, dist p q < δ := by
      obtain ⟨h1, h2⟩ := hK0 p hp
      have h3 : max p.val.2 (f t) ∈ Icc (f t) b := ⟨le_max_right _ _, max_le h2 (hfb t)⟩
      refine ⟨_, ⟨_, h3, rfl⟩, dist_lt ?_ ?_⟩
      · rw [hup ⟨(hf t).1.trans h3.1, h3.2⟩, h1, abs_lt]
        constructor <;> simp only <;> linarith
      · rw [hup ⟨(hf t).1.trans h3.1, h3.2⟩, abs_lt]
        have h4 := p.property.2.1.1
        have h5 := hf t
        constructor
        · rcases max_cases p.val.2 (f t) with h8 | h8 <;> simp only <;> linarith
        · simp only
          linarith [le_max_left p.val.2 (f t)]
    have hα2 (t : ℝ) (q : X) (hq : q ∈ (α t).val.val) : ∃ p ∈ K.val.val, dist p q < δ := by
      obtain ⟨s, hs, rfl⟩ := hq
      have hs0 := (hf t).1.trans hs.1
      obtain ⟨z, hz, hze⟩ := hK1 s ⟨hs0, hs.2⟩
      refine ⟨z, hz, dist_lt ?_ ?_⟩
      · rw [hup ⟨hs0, hs.2⟩, hze, abs_lt]
        constructor <;> simp only <;> linarith
      · rwa [hup ⟨hs0, hs.2⟩, hze, sub_self, abs_zero]
    have h1 : pos i / 16 ∈ Icc 0 (pos i / 16) := ⟨by positivity, le_rfl⟩
    refine ⟨α '' Icc 0 (pos i / 16) ∪ β '' Icc 0 (pos i / 16), union_subset ?_ ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨t, -, rfl⟩
      exact hclose _ (hα1 t) (hα2 t)
    · rintro _ ⟨t, -, rfl⟩
      refine hclose _ (fun p hp ↦ ?_) ?_
      · obtain ⟨q, hq, hpq⟩ := hα1 0 p hp
        exact ⟨q, .inl hq, hpq⟩
      · rintro _ (hq | ⟨s, hs, rfl⟩)
        · exact hα2 0 _ hq
        · have h2 := (hf t).2
          have h3 := along_val (T := teeth) (s := s) ⟨ha.le.trans hs.1, by linarith [hs.2]⟩
          refine ⟨o, hoK, dist_lt ?_ ?_⟩
          · rw [h3, ho, abs_lt]
            constructor <;> simp only <;> linarith [hs.1, hs.2]
          · rwa [h3, ho, sub_self, abs_zero]
    · exact (isPreconnected_Icc.image α hα.continuousOn).union (α 0)
        ⟨0, ⟨le_rfl, by positivity⟩, rfl⟩ ⟨0, ⟨le_rfl, by positivity⟩, hαβ⟩
        (isPreconnected_Icc.image β hβ.continuousOn)
    · refine ⟨β (pos i / 16), .inr ⟨_, h1, rfl⟩, ?_⟩
      have h2 : pos i + f (pos i / 16) = pos i + pos i / 16 := by rw [hfe h1]
      refine (first_glue ha.le (by rw [h2]; linarith) (hβ0 _) (hββ _) ?_).trans
        (Subtype.ext ?_)
      · rintro _ ⟨s, hs, rfl⟩
        rw [hup ⟨(hf 0).1.trans hs.1, hs.2⟩]
        exact hβ0 _
      · rw [h2, along_val ⟨by positivity, by linarith⟩, hl0]
    · refine ⟨α (pos i / 16), .inl ⟨_, h1, rfl⟩, (first_up hd (hf _).1 hb (hfb _)).trans
        (Subtype.ext ?_)⟩
      rw [hfe h1, hup ⟨by positivity, by linarith⟩, hl1]
  · -- the limit tooth with segments of the base
    have hβ0 (t : ℝ) : 0 ≤ max 0 t := le_max_left _ _
    have hββ (t : ℝ) : (K.val.val ∩ (seg (continuous_along (T := teeth))
        (hβ0 t)).val.val).Nonempty := by
      refine ⟨o, hoK, 0, ⟨le_rfl, hβ0 t⟩, Subtype.ext ?_⟩
      rw [along_val ⟨le_rfl, zero_le_one⟩, ho]
    let β (t : ℝ) : SubcontinuumHyperspace X := glue K (seg continuous_along (hβ0 t)) (hββ t)
    have hβ : Continuous β := Continuous.subtype_mk (continuous_union (f := fun _ ↦ K.val)
      (g := fun t ↦ (seg (continuous_along (T := teeth)) (hβ0 t)).val) continuous_const
      (continuous_segment continuous_along continuous_const (by fun_prop) hβ0 fun _ ↦ rfl)
      fun _ ↦ rfl) _
    have hβf {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1) : first (β t) = along teeth t := by
      have h1 : max 0 t = t := max_eq_right ht
      refine (first_glue le_rfl (h1.trans_le ht') (hβ0 t) (hββ t) fun z hz ↦ ?_).trans
        (by rw [h1])
      rw [(hK0 z hz).1]
      exact hβ0 t
    refine ⟨β '' Icc (pos i - pos i / 16) (pos i + pos i / 16), ?_,
      isPreconnected_Icc.image β hβ.continuousOn, ?_, ?_⟩
    · rintro _ ⟨t, ht, rfl⟩
      refine hclose _ (fun p hp ↦ ⟨p, .inl hp, by rwa [dist_self]⟩) ?_
      rintro _ (hq | ⟨s, hs, rfl⟩)
      · exact ⟨_, hq, by rwa [dist_self]⟩
      · rw [max_eq_right (by linarith [ht.1])] at hs
        have h3 := along_val (T := teeth) (s := s) ⟨hs.1, by linarith [hs.2, ht.2]⟩
        refine ⟨o, hoK, dist_lt ?_ ?_⟩
        · rw [h3, ho, abs_lt]
          constructor <;> simp only <;> linarith [hs.1, hs.2, ht.2]
        · rwa [h3, ho, sub_self, abs_zero]
    · refine ⟨_, ⟨pos i + pos i / 16, ⟨by linarith, le_rfl⟩, rfl⟩,
        (hβf (by linarith) (by linarith)).trans (Subtype.ext ?_)⟩
      rw [along_val ⟨by linarith, by linarith⟩, hl0]
    · match k with
      | 0 =>
        refine ⟨_, ⟨pos i + pos i / 16, ⟨by linarith, le_rfl⟩, rfl⟩,
          (hβf (by linarith) (by linarith)).trans (Subtype.ext ?_)⟩
        rw [along_val ⟨by linarith, by linarith⟩, hl0]
      | 1 => exact (hk rfl).elim
      | 2 =>
        refine ⟨_, ⟨pos i - pos i / 16, ⟨le_rfl, by linarith⟩, rfl⟩,
          (hβf (by linarith) (by linarith)).trans (Subtype.ext ?_)⟩
        rw [along_val ⟨by linarith, by linarith⟩, hl2]

/-- The points near the first point of a subcontinuum are first points of subcontinua near the
given subcontinuum, up to the changes near the feet of the teeth. -/
private theorem eventually_first {K : SubcontinuumHyperspace X} (hn : K.val.val.Nontrivial)
    (hK : ∀ i, first K ∉ (frame i).ball) {𝒩 : Set (SubcontinuumHyperspace X)} (h𝒩 : 𝒩 ∈ 𝓝 K) :
    ∀ᶠ y in 𝓝 (first K), ((∀ i, y ∉ (frame i).ball) → y ∈ first '' 𝒩) ∧
      ∀ i, y ∈ (frame i).ball → ∀ k, ∃ 𝒞 ⊆ 𝒩, IsPreconnected 𝒞 ∧
        (frame i).leg 0 1 ∈ first '' 𝒞 ∧ (frame i).leg k 1 ∈ first '' 𝒞 := by
  have h2 := (first K).property.2.1.1
  rcases (first K).property.1.1.eq_or_lt with h0 | h0
  · -- the limit tooth
    have hK0 (z : X) (hz : z ∈ K.val.val) : z.val.1 = (first K).val.1 :=
      (le_first hz).antisymm (h0 ▸ z.property.1.1)
    obtain ⟨-, b, hb0, hb, hseg, hKb, hT⟩ := exists_tooth hn hK0 h𝒩
    rcases h2.eq_or_lt with h2 | h2
    · obtain ⟨δ, hδ, hclose⟩ := exists_close h𝒩
      rw [← h0, ← h2] at hseg
      rw [← h2] at hb0
      filter_upwards [hT, eventually_near (first K) (by positivity : 0 < min (δ / 4) (b / 4))]
        with y hyT hy
      rw [← h0, sub_zero, ← h2, sub_zero] at hy
      have h3 := abs_lt.mp (hy.1.trans_le (min_le_left _ _))
      have h4 := abs_lt.mp (hy.1.trans_le (min_le_right _ _))
      refine ⟨fun _ ↦ ?_, fun i hi k ↦ ?_⟩
      · by_cases h5 : y.val.1 ∈ teeth
        · exact hyT h5
        have h6 : y.val.2 = 0 := y.property.2.2.resolve_right h5
        have h7 : along teeth 0 = first K :=
          Subtype.ext ((along_val ⟨le_rfl, zero_le_one⟩).trans (Prod.ext h0 h2))
        have h8 : (K.val.val ∩ (seg (continuous_along (T := teeth))
            y.property.1.1).val.val).Nonempty :=
          ⟨first K, first_mem K, 0, ⟨le_rfl, y.property.1.1⟩, h7⟩
        refine ⟨glue K _ h8, hclose _ (fun p hp ↦ ⟨p, .inl hp, by rwa [dist_self]⟩) ?_,
          (first_glue le_rfl y.property.1.2 y.property.1.1 h8 fun z hz ↦ ?_).trans
            (along_eq h6)⟩
        · rintro _ (hq | ⟨s, hs, rfl⟩)
          · exact ⟨_, hq, by rwa [dist_self]⟩
          · refine ⟨first K, first_mem K, ?_⟩
            have h9 := along_val (T := teeth) ⟨hs.1, hs.2.trans y.property.1.2⟩
            refine dist_lt ?_ ?_
            · rw [h9, ← h0, abs_lt]
              constructor <;> simp only <;> linarith [hs.1, hs.2]
            · rwa [h9, ← h2, sub_self, abs_zero]
        · rw [hK0 z hz, ← h0]
          exact y.property.1.1
      · have h5 := abs_le.mp (abs_le_of_mem_ball hi).1
        have h6 := pos_pos i
        exact exists_families hb0 hb (fun z hz ↦ ⟨(hK0 z hz).trans h0.symm, hKb z hz⟩) hseg hδ
          hclose (by linarith) (by linarith) k
    · filter_upwards [hT, eventually_near (first K) (half_pos h2)] with y hyT hy
      have h3 := abs_lt.mp hy.1
      have h4 := abs_lt.mp hy.2
      refine ⟨fun _ ↦ hyT (mem_of_pos y (by linarith)), fun i hi ↦ ?_⟩
      have h5 := abs_le.mp (abs_le_of_mem_ball hi).1
      have h6 := (abs_le_of_mem_ball hi).2
      linarith [pos_pos i]
  · suffices h : ∀ᶠ y in 𝓝 (first K), y ∈ first '' 𝒩 by
      filter_upwards [h, eventually_notMem h0 hK] with y h3 h4
      exact ⟨fun _ ↦ h3, fun i hi ↦ (h4 i hi).elim⟩
    rcases h2.eq_or_lt with h2 | h2
    · refine exists_base (fun h ↦ ?_) h𝒩
      obtain h3 | ⟨i, h3⟩ := h
      · exact h0.ne' h3
      · exact hK i (mem_ball_of_eq (Prod.ext h3.symm h2.symm))
    · obtain ⟨-, b, -, -, -, -, hT⟩ := exists_tooth hn (fun z hz ↦ eq_first_of_pos h2 hz) h𝒩
      filter_upwards [hT, eventually_near (first K) h2] with y hyT hy
      exact hyT (mem_of_pos y (by linarith [(abs_lt.mp hy.2).1]))

/-- There is a dendroid which is not locally connected and has a continuous open selection on the
hyperspace of its subcontinua. -/
theorem op3338 : Opit2Ch18To37.MackowiakNonLocallyConnectedDendroidOpenSelection := by
  have hX := isDendroid isClosed_teeth countable_teeth
  have : ConnectedSpace X := hX.1.1.2.2.1
  refine ⟨X, inferInstance, hX, ?_, exists_open_selection frame (fun _ ↦ 0) continuous_first
    first_mem first_frame (fun i p hp ↦ isolated hp) (fun p hp U hU ↦ null hp hU)
    fun K hn hK 𝒩 h𝒩 ↦ eventually_first hn hK h𝒩⟩
  refine not_locallyConnectedSpace countable_teeth teeth_subset zero_mem fun ε hε ↦ ?_
  obtain ⟨n, hn⟩ := (tendsto_pos.eventually (gt_mem_nhds hε)).exists
  exact ⟨pos n, pos_mem n, (pos_pos n).ne', by rwa [sub_zero, abs_of_pos (pos_pos n)]⟩

end TopologyByExample.OpenProblems.Resolved.CombSelection
