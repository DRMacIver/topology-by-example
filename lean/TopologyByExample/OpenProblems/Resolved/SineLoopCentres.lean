/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SineLoopCells
import all TopologyByExample.OpenProblems.Resolved.SineLoopCells
import all TopologyByExample.OpenProblems.Resolved.SineLoopFamilies
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Tactic

/-!
# Centres of two-cells in the hyperspace of the sine loop

Every subcontinuum of the sine loop which is not a point, not contained in the bar and not the whole
space is the centre of a two-cell in the hyperspace. The parts of the bar with an arc attached are
limits of three-cells.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

open Hyperspaces

/-- The set `K` is the centre of a two-cell. -/
@[expose] public def IsCentre (K : SubcontinuumHyperspace Loop) : Prop :=
  ∃ f : (Fin 2 → ℝ) → SubcontinuumHyperspace Loop, Continuous f ∧ Function.Injective f ∧ f 0 = K

theorem isCentre_ray {p : ℝ × ℝ} (h1 : 0 < p.1) (h2 : p.1 < p.2) (h3 : p.2 < 1) :
    IsCentre (cRay p) := by
  have hO : IsOpen {p : ℝ × ℝ | 0 < p.1 ∧ p.1 < p.2 ∧ p.2 < 1} :=
    (isOpen_lt continuous_const continuous_fst).inter
      ((isOpen_lt continuous_fst continuous_snd).inter (isOpen_lt continuous_snd continuous_const))
  have hm1 : {p : ℝ × ℝ | 0 < p.1 ∧ p.1 < p.2 ∧ p.2 < 1} ⊆ PRay :=
    fun q hq ↦ ⟨hq.1.le, hq.2.1.le, hq.2.2.le, hq.2.1.trans hq.2.2⟩
  have hm2 : {p : ℝ × ℝ | 0 < p.1 ∧ p.1 < p.2 ∧ p.2 < 1} ⊆ {p | 0 < p.1 ∧ p.1 ≤ p.2 ∧ p.2 < 1} :=
    fun q hq ↦ ⟨hq.1, hq.2.1.le, hq.2.2⟩
  exact exists_cell_two hO ⟨h1, h2, h3⟩ (continuousOn_cRay.mono hm1) (injOn_cRay.mono hm2)

theorem isCentre_two {p : ℝ × ℝ} (h1 : 0 < p.1) (h2 : p.1 < p.2) (h3 : p.2 < 1) :
    IsCentre (cTwo p) := by
  have hO : IsOpen {p : ℝ × ℝ | 0 < p.1 ∧ p.1 < p.2 ∧ p.2 < 1} :=
    (isOpen_lt continuous_const continuous_fst).inter
      ((isOpen_lt continuous_fst continuous_snd).inter (isOpen_lt continuous_snd continuous_const))
  have hm1 : {p : ℝ × ℝ | 0 < p.1 ∧ p.1 < p.2 ∧ p.2 < 1} ⊆ PTwo :=
    fun q hq ↦ ⟨hq.1.le, hq.2.1.le, hq.2.2.le⟩
  have hm2 : {p : ℝ × ℝ | 0 < p.1 ∧ p.1 < p.2 ∧ p.2 < 1} ⊆ {p | 0 ≤ p.1 ∧ p.1 < p.2 ∧ p.2 ≤ 1} :=
    fun q hq ↦ ⟨hq.1.le, hq.2.1, hq.2.2.le⟩
  exact exists_cell_two hO ⟨h1, h2, h3⟩ (continuousOn_cTwo.mono hm1) (injOn_cTwo.mono hm2)

theorem cRay_one {b : ℝ} (h1 : 0 ≤ b) (h2 : b < 1) : cRay (b, 1) = cTwo (0, b) := by
  refine ext_val ?_
  rw [cRay_val ⟨h1, h2.le, le_rfl, h2⟩, cTwo_val ⟨le_rfl, h1, h2.le⟩]
  refine (union_eq_right.2 fun x hx ↦ ?_).symm
  obtain ⟨β, hβ, h⟩ := hx
  have h3 : β = 0 := le_antisymm hβ.2 hβ.1
  subst h3
  rw [(at_iff ⟨le_rfl, one_pos⟩ x).1 h, phi_zero]
  exact ⟨1, ⟨h2.le, le_rfl⟩, at_one_bar 0⟩

theorem isCentre_tail {b : ℝ} (h1 : 0 < b) (h2 : b < 1) : IsCentre (cTwo (0, b)) := by
  classical
  let O : Set (ℝ × ℝ) := {p | (0 < p.2 ∧ p.2 < 1) ∧ p.1 < p.2 ∧ p.2 < 1 + p.1}
  have hcs : Continuous fun p : ℝ × ℝ ↦ 1 + p.1 := by fun_prop
  have hO : IsOpen O := ((isOpen_lt continuous_const continuous_snd).inter
    (isOpen_lt continuous_snd continuous_const)).inter
    ((isOpen_lt continuous_fst continuous_snd).inter (isOpen_lt continuous_snd hcs))
  let F : ℝ × ℝ → SubcontinuumHyperspace Loop := fun p ↦
    if 0 ≤ p.1 then cTwo p else cRay (p.2, 1 + p.1)
  have hF1 : ∀ p : ℝ × ℝ, 0 ≤ p.1 → F p = cTwo p := fun p hp ↦ ite_eq_left hp
  have hF2 : ∀ p ∈ O, p.1 ≤ 0 → F p = cRay (p.2, 1 + p.1) := by
    intro p hp h
    rcases h.lt_or_eq with h | h
    · exact ite_eq_right h.not_ge
    · obtain ⟨u, v⟩ := p
      dsimp only at h
      subst h
      rw [hF1 _ le_rfl, add_zero, cRay_one hp.1.1.le hp.1.2]
  have hc1 : ContinuousOn F (O ∩ {p | 0 ≤ p.1}) := by
    refine (continuousOn_cTwo.mono fun p hp ↦ ?_).congr fun p hp ↦ hF1 p hp.2
    exact ⟨hp.2, hp.1.2.1.le, hp.1.1.2.le⟩
  have hc2 : ContinuousOn F (O ∩ {p | p.1 ≤ 0}) := by
    refine (continuousOn_cRay.comp (f := fun p : ℝ × ℝ ↦ (p.2, 1 + p.1)) (by fun_prop)
      fun p hp ↦ ?_).congr fun p hp ↦ hF2 p hp.1 hp.2
    have h3 : p.1 ≤ 0 := hp.2
    exact ⟨hp.1.1.1.le, hp.1.2.2.le, show 1 + p.1 ≤ 1 by linarith, hp.1.1.2⟩
  have hc : ContinuousOn F O := by
    intro p hp
    have h3 : O = O ∩ {p | 0 ≤ p.1} ∪ O ∩ {p | p.1 ≤ 0} := by
      rw [← inter_union_distrib_left]
      exact (inter_eq_left.2 fun p _ ↦ le_total 0 p.1).symm
    have hcl1 : IsClosed {p : ℝ × ℝ | 0 ≤ p.1} := isClosed_le continuous_const continuous_fst
    have hcl2 : IsClosed {p : ℝ × ℝ | p.1 ≤ 0} := isClosed_le continuous_fst continuous_const
    have key : ∀ A : Set (ℝ × ℝ), IsClosed A → ContinuousOn F (O ∩ A) →
        ContinuousWithinAt F (O ∩ A) p := by
      intro A hA h
      by_cases hpA : p ∈ A
      · exact h p ⟨hp, hpA⟩
      · refine continuousWithinAt_of_notMem_closure fun h4 ↦ hpA ?_
        exact hA.closure_eq ▸ closure_mono inter_subset_right h4
    rw [h3]
    exact (key _ hcl1 hc1).union (key _ hcl2 hc2)
  have hmix : ∀ p ∈ O, ∀ q ∈ O, 0 ≤ p.1 → q.1 < 0 → F p ≠ F q := by
    intro p hp q hq h3 h4 h
    have h5 := val_eq h
    rw [hF1 p h3, hF2 q hq h4.le, cTwo_val ⟨h3, hp.2.1.le, hp.1.2.le⟩,
      cRay_val ⟨hq.1.1.le, hq.2.2.le, show 1 + q.1 ≤ 1 by linarith, hq.1.2⟩] at h5
    have h6 : bar 0 ∈ ray q.2 (1 + q.1) := h5.subset (Or.inr ⟨1, ⟨hp.1.2.le, le_rfl⟩, at_one_bar 0⟩)
    obtain ⟨β, hβ, h7⟩ := h6
    have h8 : β ∈ Ioo (0 : ℝ) 1 := ⟨hq.1.1.trans_le hβ.1, hβ.2.trans_lt (by linarith)⟩
    exact not_at_one h8 ((at_iff ⟨h8.1.le, h8.2⟩ _).1 h7 ▸ at_one_bar 0)
  have hi : InjOn F O := by
    intro p hp q hq h
    rcases le_or_gt 0 p.1 with h3 | h3 <;> rcases le_or_gt 0 q.1 with h4 | h4
    · rw [hF1 p h3, hF1 q h4] at h
      exact injOn_cTwo ⟨h3, hp.2.1, hp.1.2.le⟩ ⟨h4, hq.2.1, hq.1.2.le⟩ h
    · exact absurd h (hmix p hp q hq h3 h4)
    · exact absurd h.symm (hmix q hq p hp h4 h3)
    · rw [hF2 p hp h3.le, hF2 q hq h4.le] at h
      have h5 := injOn_cRay ⟨hp.1.1, hp.2.2.le, show 1 + p.1 < 1 by linarith⟩
        ⟨hq.1.1, hq.2.2.le, show 1 + q.1 < 1 by linarith⟩ h
      simp only [Prod.mk.injEq] at h5
      exact Prod.ext (by linarith [h5.2]) h5.1
  have h3 := exists_cell_two hO (p := (0, b)) ⟨⟨h1, h2⟩, h1, by simpa using h2⟩ hc hi
  rwa [hF1 (0, b) le_rfl] at h3

theorem isCentre_ext {p : ℝ × ℝ × ℝ} (hp : p ∈ PExt) (h1 : 0 < p.2.2) (h2 : p.2.2 < 1) :
    IsCentre (cExt p) := by
  obtain ⟨c, d, b⟩ := p
  obtain ⟨⟨hc, hc'⟩, ⟨hd, hd'⟩, -, -⟩ := hp
  dsimp only at *
  obtain ⟨s, hs, hsc⟩ : ∃ s : ℝ, s ≠ 0 ∧
      ∀ t ∈ Ico (0 : ℝ) (1 / 2), -1 ≤ c + s * t ∧ c + s * t ≤ 0 := by
    rcases lt_or_ge c (-(1 / 2)) with h | h
    · exact ⟨1, one_ne_zero, fun t ht ↦ ⟨by linarith [ht.1], by linarith [ht.2]⟩⟩
    · exact ⟨-1, by norm_num, fun t ht ↦ ⟨by linarith [ht.2], by linarith [ht.1]⟩⟩
  obtain ⟨r, hr, hrd⟩ : ∃ s : ℝ, s ≠ 0 ∧
      ∀ t ∈ Ico (0 : ℝ) (1 / 2), 0 ≤ d + s * t ∧ d + s * t ≤ 1 := by
    rcases lt_or_ge d (1 / 2) with h | h
    · exact ⟨1, one_ne_zero, fun t ht ↦ ⟨by linarith [ht.1], by linarith [ht.2]⟩⟩
    · exact ⟨-1, by norm_num, fun t ht ↦ ⟨by linarith [ht.2], by linarith [ht.1]⟩⟩
  let O : Set (ℝ × ℝ) := {p | (-(1 / 2) < p.1 ∧ p.1 < 1 / 2) ∧ 0 < p.2 ∧ p.2 < 1}
  have hO : IsOpen O := ((isOpen_lt continuous_const continuous_fst).inter
    (isOpen_lt continuous_fst continuous_const)).inter
    ((isOpen_lt continuous_const continuous_snd).inter (isOpen_lt continuous_snd continuous_const))
  let G : ℝ × ℝ → ℝ × ℝ × ℝ := fun p ↦ (c + s * max p.1 0, d + r * max (-p.1) 0, p.2)
  have hG : Continuous G := by fun_prop
  have hGm : MapsTo G O (PExt ∩ {p | p.2.2 < 1}) := by
    intro p hp
    exact ⟨⟨hsc _ ⟨le_max_right _ _, max_lt hp.1.2 (by norm_num)⟩,
      hrd _ ⟨le_max_right _ _, max_lt (by linarith [hp.1.1]) (by norm_num)⟩, hp.2.1.le, hp.2.2.le⟩,
      hp.2.2⟩
  have hGi : Function.Injective G := by
    intro p q h
    simp only [G, Prod.mk.injEq] at h
    have h3 := mul_left_cancel₀ hs (add_left_cancel h.1)
    have h4 := mul_left_cancel₀ hr (add_left_cancel h.2.1)
    refine Prod.ext ?_ h.2.2
    have h5 : ∀ x : ℝ, x = max x 0 - max (-x) 0 := by
      intro x
      rcases le_total 0 x with h | h
      · rw [max_eq_left h, max_eq_right (by linarith), sub_zero]
      · rw [max_eq_right h, max_eq_left (by linarith)]
        ring
    rw [h5 p.1, h3, h4, ← h5 q.1]
  have h3 := exists_cell_two hO (p := (0, b)) (F := cExt ∘ G) ⟨by norm_num, h1, h2⟩
    ((continuousOn_cExt.mono inter_subset_left).comp hG.continuousOn hGm)
    (injOn_cExt.comp hGi.injOn hGm)
  have h4 : (cExt ∘ G) (0, b) = cExt (c, d, b) := by
    simp only [G, Function.comp_apply, neg_zero, max_self, mul_zero, add_zero]
  rwa [h4] at h3

/-- The centres of two-cells. -/
public theorem isCentre {K : SubcontinuumHyperspace Loop} (h1 : K.val.val.Nontrivial)
    (h2 : ¬ ∀ x ∈ K.val.val, At 1 x) (h3 : K.val.val ≠ univ) : IsCentre K := by
  rcases cases_hyper K with ⟨p, hp, rfl⟩ | ⟨p, h4, h5, h6, rfl⟩ | ⟨p, hp, h4, h5, rfl⟩ |
    ⟨⟨a, b⟩, h4, h5, h6, rfl⟩ | h
  · refine absurd (fun x hx ↦ ?_) h2
    rw [cSeg_val hp] at hx
    exact hx.1
  · rcases h5.lt_or_eq with h5 | h5
    · exact isCentre_ray h4 h5 h6
    · obtain ⟨x, hx, y, hy, hxy⟩ := h1
      rw [cRay_val ⟨h4.le, h5.le, h6.le, h5 ▸ h6⟩, ← h5] at hx hy
      obtain ⟨β, hβ, hx⟩ := hx
      obtain ⟨γ, hγ, hy⟩ := hy
      have h7 : p.1 ∈ Ico (0 : ℝ) 1 := ⟨h4.le, h5 ▸ h6⟩
      rw [le_antisymm hβ.2 hβ.1, at_iff h7] at hx
      rw [le_antisymm hγ.2 hγ.1, at_iff h7] at hy
      exact absurd (hx.trans hy.symm) hxy
  · exact isCentre_ext hp h4 h5
  · dsimp only at *
    rcases h4.eq_or_lt with rfl | h4
    · exact isCentre_tail h5 h6
    · exact isCentre_two h4 h5 h6
  · exact absurd h h3

/-- An arc of the ray which begins at the bar is a limit of three-cells. -/
public theorem exists_three {u v s : ℝ} (hu : 0 ≤ u) (huv : u < v) (hv : v < 1) (hs : s ∈ Icc u v)
    {𝒰 : Set (SubcontinuumHyperspace Loop)} (h𝒰 : 𝒰 ∈ 𝓝 (cExt (0, 0, s))) :
    ∃ f : (Fin 3 → ℝ) → SubcontinuumHyperspace Loop, Continuous f ∧ Function.Injective f ∧
      ∀ x, f x ∈ 𝒰 ∧ ∃ p ∈ PExt, p.2.2 ∈ Icc u v ∧ f x = cExt p := by
  have hp : ((0 : ℝ), (0 : ℝ), s) ∈ PExt :=
    ⟨⟨by norm_num, le_rfl⟩, ⟨le_rfl, zero_le_one⟩, hu.trans hs.1, (hs.2.trans_lt hv).le⟩
  obtain ⟨W, hW, hpW, hWU⟩ := mem_nhdsWithin.1 (continuousOn_cExt _ hp h𝒰)
  let B : Set (ℝ × ℝ × ℝ) := Ioo (-1) 0 ×ˢ Ioo 0 1 ×ˢ Ioo u v
  have hB : IsOpen B := isOpen_Ioo.prod (isOpen_Ioo.prod isOpen_Ioo)
  have hBP : B ⊆ PExt ∩ {p | p.2.2 < 1} := fun p hp ↦ ⟨⟨⟨hp.1.1.le, hp.1.2.le⟩,
    ⟨hp.2.1.1.le, hp.2.1.2.le⟩, hu.trans hp.2.2.1.le, (hp.2.2.2.trans hv).le⟩, hp.2.2.2.trans hv⟩
  have h1 : ((0 : ℝ), (0 : ℝ), s) ∈ closure B := by
    rw [closure_prod_eq, closure_prod_eq, closure_Ioo (by norm_num), closure_Ioo (by norm_num),
      closure_Ioo huv.ne]
    exact ⟨⟨by norm_num, le_rfl⟩, ⟨le_rfl, zero_le_one⟩, hs⟩
  obtain ⟨f, hf, hfi, h2⟩ := exists_cell_three (hW.inter hB) (mem_closure_iff.1 h1 W hW hpW)
    (continuousOn_cExt.mono fun p hp ↦ (hBP hp.2).1) (injOn_cExt.mono fun p hp ↦ hBP hp.2)
  refine ⟨f, hf, hfi, fun x ↦ ?_⟩
  obtain ⟨p, hp, hpx⟩ := h2 x
  exact ⟨hpx ▸ hWU ⟨hp.1, (hBP hp.2).1⟩, p, (hBP hp.2).1, ⟨hp.2.2.2.1.le, hp.2.2.2.2.le⟩, hpx.symm⟩

end TopologyByExample.OpenProblems.Resolved.SineLoop
