/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SineLoopFamilies
public import TopologyByExample.OpenProblems.Resolved.CellCharts
import all TopologyByExample.OpenProblems.Resolved.SineLoopFamilies
import TopologyByExample.OpenProblems.Resolved.SineLoopList
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Tactic

/-!
# Cells in the hyperspace of the sine loop

The hyperspace of subcontinua of the sine loop is a countable union of closed sets with charts of
dimension at most three. Every subcontinuum which is not a point, not contained in the bar and not
the whole space is the centre of a two-cell. The parts of the bar with an arc attached are limits of
three-cells.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

open Hyperspaces

theorem val_eq {K L : SubcontinuumHyperspace Loop} (h : K = L) : K.val.val = L.val.val :=
  congrArg (fun M : SubcontinuumHyperspace Loop ↦ M.val.val) h

theorem seg_le {c d c' d' : ℝ} (hc : -1 ≤ c) (hcd : c ≤ d) (hd : d ≤ 1)
    (h : seg c d ⊆ seg c' d') : c' ≤ c ∧ d ≤ d' := by
  have h1 : c ∈ Icc (-1 : ℝ) 1 := ⟨hc, hcd.trans hd⟩
  have h2 : d ∈ Icc (-1 : ℝ) 1 := ⟨hc.trans hcd, hd⟩
  have h3 := (h (bar_mem_seg h1 ⟨le_rfl, hcd⟩)).2
  have h4 := (h (bar_mem_seg h2 ⟨hcd, le_rfl⟩)).2
  rw [height_bar h1] at h3
  rw [height_bar h2] at h4
  exact ⟨h3.1, h4.2⟩

public theorem injOn_cSeg : InjOn cSeg PSeg := by
  intro p hp q hq h
  have h1 := val_eq h
  rw [cSeg_val hp, cSeg_val hq] at h1
  have h2 := seg_le hp.1 hp.2.1 hp.2.2 h1.subset
  have h3 := seg_le hq.1 hq.2.1 hq.2.2 h1.symm.subset
  exact Prod.ext (le_antisymm h3.1 h2.1) (le_antisymm h2.2 h3.2)

theorem ray_le {a b a' b' : ℝ} (ha : 0 < a) (hab : a ≤ b) (hb : b < 1)
    (h : ray a b ⊆ ray a' b') : a' ≤ a ∧ b ≤ b' := by
  have h1 := (phi_mem_ray_iff ⟨ha, hab.trans_lt hb⟩).1 (h (mem_ray ⟨ha.le, hab.trans_lt hb⟩
    ⟨le_rfl, hab⟩))
  have h2 := (phi_mem_ray_iff ⟨ha.trans_le hab, hb⟩).1 (h (mem_ray ⟨ha.le.trans hab, hb⟩
    ⟨hab, le_rfl⟩))
  exact ⟨h1.1, h2.2⟩

public theorem injOn_cRay : InjOn cRay {p | 0 < p.1 ∧ p.1 ≤ p.2 ∧ p.2 < 1} := by
  intro p hp q hq h
  have h1 := val_eq h
  rw [cRay_val ⟨hp.1.le, hp.2.1, hp.2.2.le, hp.2.1.trans_lt hp.2.2⟩,
    cRay_val ⟨hq.1.le, hq.2.1, hq.2.2.le, hq.2.1.trans_lt hq.2.2⟩] at h1
  have h2 := ray_le hp.1 hp.2.1 hp.2.2 h1.subset
  have h3 := ray_le hq.1 hq.2.1 hq.2.2 h1.symm.subset
  exact Prod.ext (le_antisymm h3.1 h2.1) (le_antisymm h2.2 h3.2)

theorem eq_bar_zero {b : ℝ} (hb : b < 1) {x : Loop} (hx : x ∈ ray 0 b) (h : At 1 x) :
    x = bar 0 := by
  obtain ⟨β, hβ, h1⟩ := hx
  rcases hβ.1.eq_or_lt with rfl | h2
  · rw [← phi_zero, (at_iff ⟨le_rfl, one_pos⟩ x).1 h1]
  · exact absurd ((at_iff ⟨h2.le, hβ.2.trans_lt hb⟩ x).1 h1 ▸ h)
      (not_at_one ⟨h2, hβ.2.trans_lt hb⟩)

theorem ext_le {p q : ℝ × ℝ × ℝ} (hp : p ∈ PExt) (hq : q ∈ PExt) (hp1 : p.2.2 < 1)
    (hq1 : q.2.2 < 1) (h : seg p.1 p.2.1 ∪ ray 0 p.2.2 ⊆ seg q.1 q.2.1 ∪ ray 0 q.2.2) :
    q.1 ≤ p.1 ∧ p.2.1 ≤ q.2.1 ∧ p.2.2 ≤ q.2.2 := by
  have h0 : height (bar 0) = 0 := height_bar ⟨by norm_num, zero_le_one⟩
  have h1 : seg p.1 p.2.1 ⊆ seg q.1 q.2.1 := by
    intro x hx
    rcases h (Or.inl hx) with h2 | h2
    · exact h2
    · rw [eq_bar_zero hq1 h2 hx.1]
      exact bar_mem_seg ⟨by norm_num, zero_le_one⟩ ⟨hq.1.2, hq.2.1.1⟩
  have h2 := seg_le hp.1.1 (hp.1.2.trans hp.2.1.1) hp.2.1.2 h1
  refine ⟨h2.1, h2.2, ?_⟩
  rcases hp.2.2.1.eq_or_lt with h3 | h3
  · rw [← h3]
    exact hq.2.2.1
  · rcases h (Or.inr (mem_ray ⟨h3.le, hp1⟩ ⟨h3.le, le_rfl⟩)) with h4 | h4
    · exact absurd h4.1 (not_at_one ⟨h3, hp1⟩)
    · exact ((phi_mem_ray_iff ⟨h3, hp1⟩).1 h4).2

public theorem injOn_cExt : InjOn cExt (PExt ∩ {p | p.2.2 < 1}) := by
  intro p hp q hq h
  have h1 := val_eq h
  rw [cExt_val hp.1, cExt_val hq.1] at h1
  have h2 := ext_le hp.1 hq.1 hp.2 hq.2 h1.subset
  have h3 := ext_le hq.1 hp.1 hq.2 hp.2 h1.symm.subset
  exact Prod.ext (le_antisymm h3.1 h2.1)
    (Prod.ext (le_antisymm h2.2.1 h3.2.1) (le_antisymm h2.2.2 h3.2.2))

theorem phi_mem_two {p : ℝ × ℝ} {β : ℝ} (hβ : β ∈ Ioo (0 : ℝ) 1) :
    phi β ∈ ray 0 p.1 ∪ ray p.2 1 ↔ β ≤ p.1 ∨ p.2 ≤ β := by
  rw [mem_union, phi_mem_ray_iff hβ, phi_mem_ray_iff hβ]
  exact or_congr (and_iff_right hβ.1.le) (and_iff_left hβ.2.le)

theorem two_le {p q : ℝ × ℝ} (hp : 0 ≤ p.1 ∧ p.1 < p.2 ∧ p.2 ≤ 1)
    (h : ray 0 q.1 ∪ ray q.2 1 ⊆ ray 0 p.1 ∪ ray p.2 1) : q.1 ≤ p.1 ∧ p.2 ≤ q.2 := by
  constructor
  · by_contra! h1
    obtain ⟨β, h2, h3⟩ := exists_between (lt_min h1 hp.2.1)
    have h4 : β ∈ Ioo (0 : ℝ) 1 :=
      ⟨hp.1.trans_lt h2, (h3.trans_le (min_le_right _ _)).trans_le hp.2.2⟩
    rcases (phi_mem_two h4).1 (h ((phi_mem_two h4).2 (Or.inl (h3.trans_le (min_le_left _ _)).le)))
      with h5 | h5
    · exact absurd h2 h5.not_gt
    · exact absurd (h3.trans_le (min_le_right _ _)) h5.not_gt
  · by_contra! h1
    obtain ⟨β, h2, h3⟩ := exists_between (max_lt h1 hp.2.1)
    have h4 : β ∈ Ioo (0 : ℝ) 1 :=
      ⟨hp.1.trans_lt ((le_max_right _ _).trans_lt h2), h3.trans_le hp.2.2⟩
    rcases (phi_mem_two h4).1 (h ((phi_mem_two h4).2 (Or.inr ((le_max_left _ _).trans_lt h2).le)))
      with h5 | h5
    · exact absurd ((le_max_right _ _).trans_lt h2) h5.not_gt
    · exact absurd h3 h5.not_gt

public theorem injOn_cTwo : InjOn cTwo {p | 0 ≤ p.1 ∧ p.1 < p.2 ∧ p.2 ≤ 1} := by
  intro p hp q hq h
  have h1 := val_eq h
  rw [cTwo_val ⟨hp.1, hp.2.1.le, hp.2.2⟩, cTwo_val ⟨hq.1, hq.2.1.le, hq.2.2⟩] at h1
  have h2 := two_le hp h1.symm.subset
  have h3 := two_le hq h1.subset
  exact Prod.ext (le_antisymm h3.1 h2.1) (le_antisymm h2.2 h3.2)

/-! ### Charts -/

/-- Small numbers. -/
noncomputable def small (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

theorem small_pos (n : ℕ) : 0 < small n := by unfold small; positivity

theorem exists_small {x : ℝ} (hx : 0 < x) : ∃ n, small n < x := exists_nat_one_div_lt hx

theorem isCompact_of_box {P : Set (ℝ × ℝ)} (hP : IsClosed P) (h : ∀ p ∈ P, p.1 ∈ Icc (-1 : ℝ) 1 ∧
    p.2 ∈ Icc (-1 : ℝ) 1) : IsCompact P :=
  (isCompact_Icc.prod isCompact_Icc).of_isClosed_subset hP fun p hp ↦ h p hp

theorem charted_mono {A : Set (SubcontinuumHyperspace Loop)} (h : Charted 2 A) : Charted 3 A := by
  obtain ⟨h1, g, h2, h3⟩ := h
  refine ⟨h1, fun z ↦ ![g z 0, g z 1, 0], ?_, ?_⟩
  · refine continuousOn_pi.2 fun i ↦ ?_
    fin_cases i
    · exact continuousOn_pi.1 h2 0
    · exact continuousOn_pi.1 h2 1
    · exact continuousOn_const
  · intro x hx y hy h
    refine h3 hx hy (funext fun i ↦ ?_)
    fin_cases i
    · exact congrFun h 0
    · exact congrFun h 1

/-- The arcs of the ray which stay away from the bar. -/
def rayPart (n : ℕ) : Set (ℝ × ℝ) := {p | small n ≤ p.1 ∧ p.1 ≤ p.2 ∧ p.2 ≤ 1 - small n}

theorem isClosed_pseg : IsClosed PSeg :=
  (isClosed_le continuous_const continuous_fst).inter
    ((isClosed_le continuous_fst continuous_snd).inter
    (isClosed_le continuous_snd continuous_const))

public theorem isClosed_ptwo : IsClosed PTwo :=
  (isClosed_le continuous_const continuous_fst).inter
    ((isClosed_le continuous_fst continuous_snd).inter
    (isClosed_le continuous_snd continuous_const))

theorem isClosed_rayPart (n : ℕ) : IsClosed (rayPart n) :=
  (isClosed_le continuous_const continuous_fst).inter
    ((isClosed_le continuous_fst continuous_snd).inter
    (isClosed_le continuous_snd continuous_const))

public theorem isClosed_pext : IsClosed PExt := by
  have h1 : Continuous fun p : ℝ × ℝ × ℝ ↦ p.2.1 := by fun_prop
  have h2 : Continuous fun p : ℝ × ℝ × ℝ ↦ p.2.2 := by fun_prop
  exact ((isClosed_le continuous_const continuous_fst).inter
    (isClosed_le continuous_fst continuous_const)).inter
    (((isClosed_le continuous_const h1).inter (isClosed_le h1 continuous_const)).inter
    ((isClosed_le continuous_const h2).inter (isClosed_le h2 continuous_const)))

public theorem isCompact_pext : IsCompact PExt := by
  refine ((isCompact_Icc (a := (-1 : ℝ)) (b := 1)).prod ((isCompact_Icc (a := (-1 : ℝ))
    (b := 1)).prod (isCompact_Icc (a := (-1 : ℝ)) (b := 1)))).of_isClosed_subset isClosed_pext ?_
  rintro ⟨c, d, b⟩ ⟨⟨h1, h2⟩, ⟨h3, h4⟩, h5, h6⟩
  dsimp only at *
  exact ⟨⟨h1, by linarith⟩, ⟨by linarith, h4⟩, by linarith, h6⟩

public theorem charted_seg : Charted 2 (cSeg '' PSeg) := by
  exact charted_image (isCompact_of_box isClosed_pseg fun p hp ↦
    ⟨⟨hp.1, hp.2.1.trans hp.2.2⟩, hp.1.trans hp.2.1, hp.2.2⟩) continuousOn_cSeg injOn_cSeg
    continuous_plane' plane'_injective

theorem charted_ray (n : ℕ) : Charted 2 (cRay '' rayPart n) := by
  have h0 := small_pos n
  have hm : rayPart n ⊆ {p | 0 < p.1 ∧ p.1 ≤ p.2 ∧ p.2 < 1} := fun p hp ↦
    ⟨h0.trans_le hp.1, hp.2.1, by linarith [hp.2.2]⟩
  refine charted_image (isCompact_of_box (isClosed_rayPart n) ?_)
    (continuousOn_cRay.mono fun p hp ↦ ?_) (injOn_cRay.mono hm) continuous_plane' plane'_injective
  · rintro p hp
    obtain ⟨h1, h2, h3⟩ := hm hp
    constructor <;> constructor <;> linarith
  · obtain ⟨h1, h2, h3⟩ := hm hp
    exact ⟨h1.le, h2, h3.le, h2.trans_lt h3⟩

theorem charted_ext (n : ℕ) : Charted 3 (cExt '' (PExt ∩ {p | p.2.2 ≤ 1 - small n})) := by
  have h0 := small_pos n
  have hc : IsClosed {p : ℝ × ℝ × ℝ | p.2.2 ≤ 1 - small n} :=
    isClosed_le (by fun_prop) (by fun_prop)
  have hm : PExt ∩ {p | p.2.2 ≤ 1 - small n} ⊆ PExt ∩ {p | p.2.2 < 1} := by
    intro p hp
    have h1 : p.2.2 ≤ 1 - small n := hp.2
    exact ⟨hp.1, show p.2.2 < 1 by linarith⟩
  exact charted_image (isCompact_pext.inter_right hc) (continuousOn_cExt.mono inter_subset_left)
    (injOn_cExt.mono hm) continuous_space' space'_injective

theorem charted_two (n : ℕ) : Charted 2 (cTwo '' (PTwo ∩ {p | p.1 + small n ≤ p.2})) := by
  have h0 := small_pos n
  have hc : IsClosed {p : ℝ × ℝ | p.1 + small n ≤ p.2} :=
    isClosed_le (by fun_prop) (by fun_prop)
  have hm : PTwo ∩ {p | p.1 + small n ≤ p.2} ⊆ {p | 0 ≤ p.1 ∧ p.1 < p.2 ∧ p.2 ≤ 1} :=
    fun p hp ↦ ⟨hp.1.1, (lt_add_of_pos_right _ h0).trans_le hp.2, hp.1.2.2⟩
  refine charted_image (isCompact_of_box (isClosed_ptwo.inter hc) ?_)
    (continuousOn_cTwo.mono inter_subset_left) (injOn_cTwo.mono hm) continuous_plane'
    plane'_injective
  · rintro ⟨a, b⟩ ⟨⟨h1, h2, h3⟩, -⟩
    dsimp only at *
    constructor <;> constructor <;> linarith

theorem two_self (a : ℝ) : ray 0 a ∪ ray a 1 = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨β, hβ⟩ := exists_at x
  exact (le_total β a).imp (fun h ↦ ⟨β, ⟨hβ.mem.1, h⟩, hβ⟩) fun h ↦ ⟨β, ⟨h, hβ.mem.2⟩, hβ⟩

/-- The list of the subcontinua in terms of the parametrizations. -/
public theorem cases_hyper (K : SubcontinuumHyperspace Loop) :
    (∃ p ∈ PSeg, K = cSeg p) ∨ (∃ p : ℝ × ℝ, 0 < p.1 ∧ p.1 ≤ p.2 ∧ p.2 < 1 ∧ K = cRay p) ∨
    (∃ p ∈ PExt, 0 < p.2.2 ∧ p.2.2 < 1 ∧ K = cExt p) ∨
    (∃ p : ℝ × ℝ, 0 ≤ p.1 ∧ p.1 < p.2 ∧ p.2 < 1 ∧ K = cTwo p) ∨ K.val.val = univ := by
  rcases cases_continuum K.val.property.1 K.property with ⟨c, d, h1, h2, h3, h⟩ |
    ⟨a, b, h1, h2, h3, h⟩ | ⟨c, d, b, h1, h2, h3, h4, h5, h6, h⟩ | ⟨a, b, h1, h2, h3, h⟩
  · exact Or.inl ⟨(c, d), ⟨h1, h2, h3⟩, ext_val (h.trans
      (cSeg_val (p := (c, d)) ⟨h1, h2, h3⟩).symm)⟩
  · exact Or.inr (Or.inl ⟨(a, b), h1, h2, h3, ext_val (h.trans
      (cRay_val (p := (a, b)) ⟨h1.le, h2, h3.le, h2.trans_lt h3⟩).symm)⟩)
  · have h7 : (c, d, b) ∈ PExt := ⟨⟨h1, h2⟩, ⟨h3, h4⟩, h5.le, h6.le⟩
    exact Or.inr (Or.inr (Or.inl ⟨_, h7, h5, h6, ext_val (h.trans (cExt_val h7).symm)⟩))
  · rcases h2.eq_or_lt with rfl | h4
    · exact Or.inr (Or.inr (Or.inr (Or.inr (h.trans (two_self a)))))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨(a, b), h1, h4, h3, ext_val (h.trans
        (cTwo_val (p := (a, b)) ⟨h1, h2, h3.le⟩).symm)⟩)))

public theorem isClosed_univ_point :
    IsClosed {K : SubcontinuumHyperspace Loop | K.val.val = univ} := by
  have : {K : SubcontinuumHyperspace Loop | K.val.val = univ}.Subsingleton :=
    fun K hK L hL ↦ ext_val (Eq.trans hK (Eq.symm hL))
  exact this.isClosed

/-- There are no four-cells in the hyperspace. -/
public theorem not_injective_four {f : (Fin 4 → ℝ) → SubcontinuumHyperspace Loop}
    (hf : Continuous f) : ¬ Function.Injective f := by
  let A : Option (Option (Fin 3 × ℕ)) → Set (SubcontinuumHyperspace Loop) := fun i ↦ match i with
    | none => cSeg '' PSeg
    | some none => {K | K.val.val = univ}
    | some (some (0, n)) => cRay '' rayPart n
    | some (some (1, n)) => cExt '' (PExt ∩ {p | p.2.2 ≤ 1 - small n})
    | some (some (2, n)) => cTwo '' (PTwo ∩ {p | p.1 + small n ≤ p.2})
  have hA : ∀ i, Charted 3 (A i) := by
    rintro (- | - | ⟨i, n⟩)
    · exact charted_mono charted_seg
    · exact ⟨isClosed_univ_point, fun _ ↦ 0, continuousOn_const,
        fun K hK L hL _ ↦ ext_val (Eq.trans hK (Eq.symm hL))⟩
    · fin_cases i
      · exact charted_mono (charted_ray n)
      · exact charted_ext n
      · exact charted_mono (charted_two n)
  refine not_injective_of_charted (by norm_num) hA hf fun x ↦ ?_
  rcases cases_hyper (f x) with ⟨p, hp, h⟩ | ⟨p, h1, h2, h3, h⟩ | ⟨p, hp, h1, h2, h⟩ |
    ⟨p, h1, h2, h3, h⟩ | h
  · exact ⟨none, p, hp, h.symm⟩
  · obtain ⟨n, hn⟩ := exists_small (lt_min h1 (sub_pos.2 h3))
    exact ⟨some (some (0, n)), p, ⟨(hn.trans_le (min_le_left _ _)).le, h2,
      by linarith [hn.trans_le (min_le_right _ _)]⟩, h.symm⟩
  · obtain ⟨n, hn⟩ := exists_small (sub_pos.2 h2)
    exact ⟨some (some (1, n)), p, ⟨hp, show p.2.2 ≤ 1 - small n by linarith⟩, h.symm⟩
  · obtain ⟨n, hn⟩ := exists_small (sub_pos.2 h2)
    exact ⟨some (some (2, n)), p, ⟨⟨h1, h2.le, h3.le⟩, show p.1 + small n ≤ p.2 by linarith⟩,
      h.symm⟩
  · exact ⟨some none, h⟩

/-- Three-cells do not consist of parts of the bar and arcs of the open ray. -/
public theorem not_injective_three {f : (Fin 3 → ℝ) → SubcontinuumHyperspace Loop}
    (hf : Continuous f) (h : ∀ x, (f x ∈ cSeg '' PSeg) ∨
      ∃ p : ℝ × ℝ, 0 < p.1 ∧ p.1 ≤ p.2 ∧ p.2 < 1 ∧ f x = cRay p) : ¬ Function.Injective f := by
  let A : Option ℕ → Set (SubcontinuumHyperspace Loop) := fun i ↦ match i with
    | none => cSeg '' PSeg
    | some n => cRay '' rayPart n
  have hA : ∀ i, Charted 2 (A i) := by
    rintro (- | n)
    · exact charted_seg
    · exact charted_ray n
  refine not_injective_of_charted (by norm_num) hA hf fun x ↦ ?_
  rcases h x with h | ⟨p, h1, h2, h3, h⟩
  · exact ⟨none, h⟩
  · obtain ⟨n, hn⟩ := exists_small (lt_min h1 (sub_pos.2 h3))
    exact ⟨some n, p, ⟨(hn.trans_le (min_le_left _ _)).le, h2,
      by linarith [hn.trans_le (min_le_right _ _)]⟩, h.symm⟩

end TopologyByExample.OpenProblems.Resolved.SineLoop
