/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Instances.Real.Lemmas
import TopologyByExample.OpenProblems.Resolved.Combs
import TopologyByExample.Theorems.PathToArc
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic

/-!
# Combs over closed countable sets

The comb over a closed countable set `T` of the unit interval consists of the unit interval and of
a tooth of height one at each point of `T`. A subcontinuum of the comb which contains two points
of a tooth contains the segment between them, and a subcontinuum which contains points over two
numbers contains the segment of the base between them. So the comb is a dendroid. It is not
locally connected if `T` has a limit point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.LimitComb

open OpenProblems

/-- The comb with teeth of height one at the points of `T`. -/
@[expose] def Comb (T : Set ℝ) : Set (ℝ × ℝ) :=
  {p | p.1 ∈ Icc (0 : ℝ) 1 ∧ p.2 ∈ Icc (0 : ℝ) 1 ∧ (p.2 = 0 ∨ p.1 ∈ T)}

variable {T : Set ℝ}

theorem isCompact_comb (hT : IsClosed T) : IsCompact (Comb T) := by
  have h1 : Comb T = (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) ∩ ({p | p.2 = 0} ∪ {p | p.1 ∈ T}) := by
    ext p
    exact ⟨fun h ↦ ⟨⟨h.1, h.2.1⟩, h.2.2⟩, fun h ↦ ⟨h.1.1, h.1.2, h.2⟩⟩
  rw [h1]
  exact (isCompact_Icc.prod isCompact_Icc).inter_right
    ((isClosed_eq continuous_snd continuous_const).union (hT.preimage continuous_fst))

/-- The points of a tooth. -/
theorem mem_of_pos (w : Comb T) (h : 0 < w.val.2) : w.val.1 ∈ T :=
  w.property.2.2.resolve_left h.ne'

private theorem exists_radius (hT : T.Countable) (s : ℝ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ ε ∈ Ioo 0 δ, s - ε ∉ T ∧ s + ε ∉ T := by
  have h1 : ((fun ε ↦ s - ε) ⁻¹' T ∪ (fun ε ↦ s + ε) ⁻¹' T).Countable :=
    (hT.preimage sub_right_injective).union (hT.preimage (add_right_injective s))
  have h2 : ¬ Ioo 0 δ ⊆ (fun ε ↦ s - ε) ⁻¹' T ∪ (fun ε ↦ s + ε) ⁻¹' T := fun h ↦
    (Cardinal.Real.Ioo_countable_iff.not.mpr (not_le.mpr hδ)) (h1.mono h)
  obtain ⟨ε, hε, h3⟩ := not_subset.mp h2
  exact ⟨ε, hε, fun h ↦ h3 (.inl h), fun h ↦ h3 (.inr h)⟩

/-- A subcontinuum with a gap in a tooth lies above the gap. -/
theorem above_gap (hT : T.Countable) {A : Set (Comb T)} (hAc : IsClosed A) (hA : IsPreconnected A)
    {u w : Comb T} (hu : u ∈ A) (hw : w ∉ A) (h1 : w.val.1 = u.val.1) (h2 : w.val.2 < u.val.2)
    {z : Comb T} (hz : z ∈ A) : z.val.1 = u.val.1 ∧ w.val.2 < z.val.2 := by
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hAc.isOpen_compl w hw
  have h0 : 0 ≤ w.val.2 := w.property.2.1.1
  have key {ε : ℝ} (hε : ε ∈ Ioo 0 δ) (h3 : w.val.1 - ε ∉ T) (h4 : w.val.1 + ε ∉ T) :
      |z.val.1 - w.val.1| < ε ∧ w.val.2 < z.val.2 := by
    by_contra hcon
    have hf : Continuous fun q : Comb T ↦ |q.val.1 - w.val.1| := by fun_prop
    have hg : Continuous fun q : Comb T ↦ q.val.2 := by fun_prop
    have hcov : A ⊆ {q | |q.val.1 - w.val.1| < ε ∧ w.val.2 < q.val.2} ∪
        {q | ε < |q.val.1 - w.val.1| ∨ q.val.2 < w.val.2} := by
      intro q hq
      by_contra h5
      simp only [mem_union, mem_ofPred_eq, not_or, not_and, not_lt] at h5
      obtain ⟨h5, h6, h7⟩ := h5
      rcases h6.eq_or_lt with h8 | h8
      · have h9 : q.val.1 ∈ T ∨ q.val.2 = w.val.2 := by
          rcases h7.eq_or_lt with h10 | h10
          · exact .inr h10.symm
          · exact .inl (mem_of_pos q (h0.trans_lt h10))
        rcases h9 with h9 | h9
        · rcases abs_cases (q.val.1 - w.val.1) with h10 | h10
          · refine h4 ?_
            rwa [← h8, h10.1, add_sub_cancel]
          · refine h3 ?_
            rwa [← h8, h10.1, sub_neg_eq_add, add_sub_cancel]
        · refine hball ?_ hq
          rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq, h9, dist_self, Real.dist_eq, h8]
          exact max_lt hε.2 hδ
      · refine hball ?_ hq
        rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq,
          le_antisymm (h5 h8) h7, dist_self, Real.dist_eq]
        exact max_lt (h8.trans hε.2) hδ
    have hu' : |u.val.1 - w.val.1| < ε := by
      rw [h1, sub_self, abs_zero]
      exact hε.1
    obtain ⟨q, hqA, hq1, hq2⟩ := hA _ _
      ((isOpen_lt hf continuous_const).inter (isOpen_lt continuous_const hg))
      ((isOpen_lt continuous_const hf).union (isOpen_lt hg continuous_const)) hcov
      ⟨u, hu, hu', h2⟩ ⟨z, hz, (hcov hz).resolve_left hcon⟩
    rcases hq2 with h5 | h5
    · exact lt_asymm h5 hq1.1
    · exact lt_asymm h5 hq1.2
  obtain ⟨ε, hε, h3, h4⟩ := exists_radius hT w.val.1 hδ
  refine ⟨?_, (key hε h3 h4).2⟩
  rw [← h1]
  by_contra h5
  obtain ⟨ε, hε, h3, h4⟩ := exists_radius hT w.val.1 (lt_min hδ (abs_pos.mpr (sub_ne_zero.mpr h5)))
  exact (key ⟨hε.1, hε.2.trans_le (min_le_left _ _)⟩ h3 h4).1.not_gt
    (hε.2.trans_le (min_le_right _ _))

/-- A subcontinuum contains the segment between two of its points on a tooth. -/
theorem tooth_mem (hT : T.Countable) {A : Set (Comb T)} (hAc : IsClosed A) (hA : IsPreconnected A)
    {u v w : Comb T} (hu : u ∈ A) (hv : v ∈ A) (h1 : w.val.1 = u.val.1) (h2 : w.val.2 ≤ u.val.2)
    (h3 : v.val.1 = u.val.1 → v.val.2 ≤ w.val.2) : w ∈ A := by
  rcases h2.eq_or_lt with h2 | h2
  · rwa [show w = u from Subtype.ext (Prod.ext h1 h2)]
  · by_contra hw
    obtain ⟨h4, h5⟩ := above_gap hT hAc hA hu hw h1 h2 hv
    exact h5.not_ge (h3 h4)

/-- A subcontinuum contains the segment of the base between two of its points. -/
theorem base_mem (hT : T.Countable) {A : Set (Comb T)} (hAc : IsClosed A) (hA : IsPreconnected A)
    {u v w : Comb T} (hu : u ∈ A) (hv : v ∈ A) (hw0 : w.val.2 = 0) (huw : u.val.1 ≤ w.val.1)
    (hwv : w.val.1 ≤ v.val.1) (hlt : u.val.1 < v.val.1) : w ∈ A := by
  have key {p q : Comb T} (hp : p ∈ A) (hq : q ∈ A) (hpq : p.val.1 ≠ q.val.1)
      (h1 : w.val.1 = p.val.1) : w ∈ A :=
    tooth_mem hT hAc hA hp hq h1 (hw0.trans_le p.property.2.1.1) fun h ↦ (hpq h.symm).elim
  rcases huw.eq_or_lt with h1 | h1
  · exact key hu hv hlt.ne h1.symm
  rcases hwv.eq_or_lt with h2 | h2
  · exact key hv hu hlt.ne' h2
  have hf : Continuous fun q : Comb T ↦ q.val.1 := by fun_prop
  by_contra hw
  have hcov : A ⊆ {q | q.val.1 < w.val.1} ∪ {q | w.val.1 < q.val.1} := fun q hq ↦
    lt_or_gt_of_ne fun h ↦ hw (key hq hu (h.trans_ne h1.ne') h.symm)
  obtain ⟨q, -, h3, h4⟩ := hA _ _ (isOpen_lt hf continuous_const) (isOpen_lt continuous_const hf)
    hcov ⟨u, hu, h1⟩ ⟨v, hv, h2⟩
  have h5 : q.val.1 < w.val.1 := h3
  have h6 : w.val.1 < q.val.1 := h4
  exact lt_asymm h5 h6

/-- The segment of a tooth. -/
@[expose] noncomputable def up (d : ℝ) (hd : d ∈ Icc (0 : ℝ) 1 ∩ T) (s : ℝ) : Comb T :=
  ⟨(d, max 0 (min s 1)), hd.1, ⟨le_max_left _ _, max_le zero_le_one (min_le_right _ _)⟩,
    .inr hd.2⟩

/-- The base. -/
@[expose] noncomputable def along (T : Set ℝ) (s : ℝ) : Comb T :=
  ⟨(max 0 (min s 1), 0), ⟨le_max_left _ _, max_le zero_le_one (min_le_right _ _)⟩,
    ⟨le_rfl, zero_le_one⟩, .inl rfl⟩

theorem continuous_up {d : ℝ} (hd : d ∈ Icc (0 : ℝ) 1 ∩ T) : Continuous (up d hd) :=
  Continuous.subtype_mk (by fun_prop) _

theorem continuous_along : Continuous (along T) := Continuous.subtype_mk (by fun_prop) _

theorem up_val {d : ℝ} (hd : d ∈ Icc (0 : ℝ) 1 ∩ T) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    (up d hd s).val = (d, s) := by
  change (d, max 0 (min s 1)) = _
  rw [min_eq_left hs.2, max_eq_right hs.1]

theorem along_val {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) : (along T s).val = (s, 0) := by
  change (max 0 (min s 1), (0 : ℝ)) = _
  rw [min_eq_left hs.2, max_eq_right hs.1]

private theorem hereditarilyUnicoherent (hT : T.Countable) {A B : Set (Comb T)}
    (hAc : IsClosed A) (hA : IsPreconnected A) (hBc : IsClosed B) (hB : IsPreconnected B) :
    IsPreconnected (A ∩ B) := by
  -- two points on one tooth
  have key (u v : Comb T) (hu : u ∈ A ∩ B) (hv : v ∈ A ∩ B) (h1 : u.val.1 = v.val.1)
      (h2 : u.val.2 ≤ v.val.2) : ∃ S ⊆ A ∩ B, u ∈ S ∧ v ∈ S ∧ IsPreconnected S := by
    rcases h2.eq_or_lt with h2 | h2
    · obtain rfl : u = v := Subtype.ext (Prod.ext h1 h2)
      exact ⟨{u}, singleton_subset_iff.mpr hu, rfl, rfl, isPreconnected_singleton⟩
    have hd : v.val.1 ∈ Icc (0 : ℝ) 1 ∩ T :=
      ⟨v.property.1, mem_of_pos v (u.property.2.1.1.trans_lt h2)⟩
    refine ⟨up _ hd '' Icc u.val.2 v.val.2, ?_, ⟨u.val.2, ⟨le_rfl, h2.le⟩, ?_⟩,
      ⟨v.val.2, ⟨h2.le, le_rfl⟩, ?_⟩, isPreconnected_Icc.image _ (continuous_up hd).continuousOn⟩
    · rintro _ ⟨s, hs, rfl⟩
      have h3 := up_val hd ⟨u.property.2.1.1.trans hs.1, hs.2.trans v.property.2.1.2⟩
      exact ⟨tooth_mem hT hAc hA hv.1 hu.1 (by rw [h3]) (by rw [h3]; exact hs.2)
        fun _ ↦ by rw [h3]; exact hs.1, tooth_mem hT hBc hB hv.2 hu.2 (by rw [h3])
          (by rw [h3]; exact hs.2) fun _ ↦ by rw [h3]; exact hs.1⟩
    · exact Subtype.ext ((up_val hd u.property.2.1).trans (Prod.ext h1.symm rfl))
    · exact Subtype.ext (up_val hd v.property.2.1)
  -- two points over different numbers
  have key' (u v : Comb T) (hu : u ∈ A ∩ B) (hv : v ∈ A ∩ B) (h1 : u.val.1 < v.val.1) :
      ∃ S ⊆ A ∩ B, u ∈ S ∧ v ∈ S ∧ IsPreconnected S := by
    have h2 {s : ℝ} (hs : s ∈ Icc u.val.1 v.val.1) : along T s ∈ A ∩ B := by
      have h3 := along_val (T := T) ⟨u.property.1.1.trans hs.1, hs.2.trans v.property.1.2⟩
      exact ⟨base_mem hT hAc hA hu.1 hv.1 (by rw [h3]) (by rw [h3]; exact hs.1)
        (by rw [h3]; exact hs.2) h1, base_mem hT hBc hB hu.2 hv.2 (by rw [h3])
          (by rw [h3]; exact hs.1) (by rw [h3]; exact hs.2) h1⟩
    have h4 := along_val (T := T) u.property.1
    have h5 := along_val (T := T) v.property.1
    obtain ⟨S, hS, hS1, hS2, hS3⟩ := key (along T u.val.1) u (h2 ⟨le_rfl, h1.le⟩) hu (by rw [h4])
      (by rw [h4]; exact u.property.2.1.1)
    obtain ⟨S', hS', hS1', hS2', hS3'⟩ := key (along T v.val.1) v (h2 ⟨h1.le, le_rfl⟩) hv
      (by rw [h5]) (by rw [h5]; exact v.property.2.1.1)
    have h6 : along T u.val.1 ∈ along T '' Icc u.val.1 v.val.1 :=
      mem_image_of_mem _ ⟨le_rfl, h1.le⟩
    have h7 : along T v.val.1 ∈ along T '' Icc u.val.1 v.val.1 :=
      mem_image_of_mem _ ⟨h1.le, le_rfl⟩
    have h8 : IsPreconnected (along T '' Icc u.val.1 v.val.1) :=
      isPreconnected_Icc.image _ continuous_along.continuousOn
    refine ⟨S ∪ along T '' Icc u.val.1 v.val.1 ∪ S', union_subset (union_subset hS ?_) hS',
      .inl (.inl hS2), .inr hS2', (hS3.union _ hS1 h6 h8).union _ (.inr h7) hS1' hS3'⟩
    rintro _ ⟨s, hs, rfl⟩
    exact h2 hs
  refine isPreconnected_of_forall_pair fun u hu v hv ↦ ?_
  rcases lt_trichotomy u.val.1 v.val.1 with h | h | h
  · exact key' u v hu hv h
  · rcases le_total u.val.2 v.val.2 with h' | h'
    · exact key u v hu hv h h'
    · obtain ⟨S, h1, h2, h3, h4⟩ := key v u hv hu h.symm h'
      exact ⟨S, h1, h3, h2, h4⟩
  · obtain ⟨S, h1, h2, h3, h4⟩ := key' v u hv hu h
    exact ⟨S, h1, h3, h2, h4⟩

/-- The comb is a dendroid. -/
theorem isDendroid (hTc : IsClosed T) (hT : T.Countable) : IsDendroid (Comb T) := by
  have : CompactSpace (Comb T) := isCompact_iff_compactSpace.mp (isCompact_comb hTc)
  have h01 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have h11 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have hbase {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) : Joined (along T 0) (along T s) := by
    have h1 := (((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, h01⟩).image
      (continuous_along (T := T))).joinedIn _ ⟨0, h01, rfl⟩ _ ⟨s, hs, rfl⟩
    exact h1.joined
  have hjoin (p : Comb T) : Joined (along T 0) p := by
    by_cases hp : p.val.2 = 0
    · have h1 : p = along T p.val.1 := by
        refine Subtype.ext ?_
        rw [along_val p.property.1]
        exact Prod.ext rfl hp
      rw [h1]
      exact hbase p.property.1
    · have hd : p.val.1 ∈ Icc (0 : ℝ) 1 ∩ T :=
        ⟨p.property.1, mem_of_pos p (p.property.2.1.1.lt_of_ne' hp)⟩
      have h1 := (((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, h01⟩).image
        (continuous_up hd)).joinedIn _ ⟨0, h01, rfl⟩ _ ⟨p.val.2, p.property.2.1, rfl⟩
      have h2 : up _ hd 0 = along T p.val.1 :=
        Subtype.ext ((up_val hd h01).trans (along_val p.property.1).symm)
      have h3 : up _ hd p.val.2 = p := Subtype.ext (up_val hd p.property.2.1)
      rw [h2, h3] at h1
      exact (hbase p.property.1).trans h1.joined
  have : PathConnectedSpace (Comb T) :=
    ⟨⟨along T 0⟩, fun p q ↦ (hjoin p).symm.trans (hjoin q)⟩
  have : Nontrivial (Comb T) := by
    refine ⟨along T 0, along T 1, fun h ↦ ?_⟩
    have h1 := congrArg (fun p : Comb T ↦ p.val.1) h
    simp only [along_val h01, along_val h11] at h1
    exact zero_ne_one h1
  have hc : IsContinuum (Comb T) := ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  exact ⟨⟨hc, inferInstance⟩, arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
    injectivelyPathConnectedSpace_of_t2_pathPreconnected, hc, fun A B hA hB ↦
      hereditarilyUnicoherent hT hA.1.isClosed hA.2.isPreconnected hB.1.isClosed
        hB.2.isPreconnected⟩

/-- The comb is not locally connected at a tooth which is a limit of teeth. -/
theorem not_locallyConnectedSpace (hT : T.Countable) (hT01 : T ⊆ Icc 0 1) {d : ℝ} (hd : d ∈ T)
    (hlim : ∀ ε > 0, ∃ t ∈ T, t ≠ d ∧ |t - d| < ε) : ¬ LocallyConnectedSpace (Comb T) := by
  intro hloc
  have h11 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have hU : IsOpen {p : Comb T | 0 < p.val.2} := isOpen_lt continuous_const (by fun_prop)
  have hd' : d ∈ Icc (0 : ℝ) 1 ∩ T := ⟨hT01 hd, hd⟩
  obtain ⟨p, hp⟩ : ∃ p : Comb T, p.val = (d, 1) := ⟨_, up_val hd' h11⟩
  have hpU : p ∈ {p : Comb T | 0 < p.val.2} := by
    change 0 < p.val.2
    rw [hp]
    exact one_pos
  have hV := hU.connectedComponentIn (x := p)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hV p (mem_connectedComponentIn hpU)
  obtain ⟨t, ht, htd, htε⟩ := hlim ε hε
  have ht' : t ∈ Icc (0 : ℝ) 1 ∩ T := ⟨hT01 ht, ht⟩
  obtain ⟨q, hq⟩ : ∃ q : Comb T, q.val = (t, 1) := ⟨_, up_val ht' h11⟩
  have hqV : q ∈ connectedComponentIn {p : Comb T | 0 < p.val.2} p := by
    refine hball ?_
    rw [Metric.mem_ball, Subtype.dist_eq, hp, hq, Prod.dist_eq, dist_self, Real.dist_eq]
    exact max_lt htε hε
  have h1 : (fun q : Comb T ↦ q.val.1) '' connectedComponentIn {p : Comb T | 0 < p.val.2} p ⊆
      T := by
    rintro _ ⟨q, hq, rfl⟩
    exact mem_of_pos q (connectedComponentIn_subset _ _ hq)
  have h2 := (isPreconnected_connectedComponentIn (F := {p : Comb T | 0 < p.val.2}) (x := p)).image
    (fun q : Comb T ↦ q.val.1) (by fun_prop)
  have h3 : uIcc d t ⊆ (fun q : Comb T ↦ q.val.1) ''
      connectedComponentIn {p : Comb T | 0 < p.val.2} p :=
    h2.ordConnected.uIcc_subset ⟨p, mem_connectedComponentIn hpU, congrArg Prod.fst hp⟩
      ⟨q, hqV, congrArg Prod.fst hq⟩
  have h4 := hT.mono (h3.trans h1)
  rw [uIcc, Cardinal.Real.Icc_countable_iff] at h4
  exact htd (le_antisymm (le_trans le_sup_right (h4.trans inf_le_left))
    (le_trans le_sup_left (h4.trans inf_le_right)))

end TopologyByExample.LimitComb
