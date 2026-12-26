/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.SineLoopUnique
import Mathlib.Analysis.SpecialFunctions.Sigmoid
import Mathlib.Tactic

/-!
# A compactification of the real line which is determined by its hyperspace

The sine loop is a compactification of the real line whose remainder is a segment. The right end of
the line converges to the whole segment and the left end converges to the middle point of the
segment. Every continuum with a homeomorphic hyperspace of subcontinua is homeomorphic to the sine
loop. Hence it is not true that each compactification of the line with connected nondegenerate
remainder and different end remainders shares its hyperspace of subcontinua with another continuum.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.RealCompactifications

open SineLoop PearlTopologyProceedings1

/-- The real line in the sine loop. -/
noncomputable def line (t : ℝ) : Loop := phi (Real.sigmoid t)

theorem sigmoid_mem (t : ℝ) : Real.sigmoid t ∈ Ioo (0 : ℝ) 1 :=
  ⟨Real.sigmoid_pos t, Real.sigmoid_lt_one t⟩

theorem exists_sigmoid {β : ℝ} (h : β ∈ Ioo (0 : ℝ) 1) : ∃ t, Real.sigmoid t = β := by
  rw [← Real.range_sigmoid] at h
  exact h

theorem mem_range_line (x : Loop) : x ∈ range line ↔ ¬ At 1 x := by
  constructor
  · rintro ⟨t, rfl⟩
    exact not_at_one (sigmoid_mem t)
  · intro hx
    obtain ⟨β, hβ⟩ := exists_at x
    have h1 : β < 1 := hβ.mem.2.lt_of_ne fun h ↦ hx (h ▸ hβ)
    have h2 : x = phi β := (at_iff ⟨hβ.mem.1, h1⟩ x).1 hβ
    have h3 : 0 < β := hβ.mem.1.lt_of_ne fun h ↦ hx (by
      rw [h2, ← h, phi_zero]
      exact at_one_bar 0)
    obtain ⟨t, ht⟩ := exists_sigmoid ⟨h3, h1⟩
    exact ⟨t, by rw [line, ht, h2]⟩

theorem isEmbedding_line : IsEmbedding line := by
  have h1 : Continuous line := continuousOn_phi.comp_continuous (by fun_prop) fun t ↦
    Real.sigmoid_lt_one t
  have h2 : Function.Injective line := by
    intro s t h
    have h3 := (at_iff ⟨(sigmoid_mem s).1.le, (sigmoid_mem s).2⟩ (line s)).2 rfl
    have h4 := (at_iff ⟨(sigmoid_mem t).1.le, (sigmoid_mem t).2⟩ (line s)).2 h
    exact Real.sigmoid_injective (h4.eq h3 (sigmoid_mem t).1 (sigmoid_mem t).2)
  refine (IsOpenEmbedding.of_continuous_injective_isOpenMap h1 h2 fun U hU ↦ ?_).isEmbedding
  refine isOpen_iff_forall_mem_open.2 ?_
  rintro _ ⟨t, ht, rfl⟩
  obtain ⟨a, b, hab, h3⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hU.mem_nhds ht)
  refine ⟨{x | ∃ β ∈ Ioo (Real.sigmoid a) (Real.sigmoid b), x = phi β}, ?_,
    isOpen_ray (sigmoid_mem a).1.le (sigmoid_mem b).2.le,
    ⟨_, ⟨Real.sigmoid_strictMono hab.1, Real.sigmoid_strictMono hab.2⟩, rfl⟩⟩
  rintro _ ⟨β, hβ, rfl⟩
  obtain ⟨s, rfl⟩ := exists_sigmoid ⟨(sigmoid_mem a).1.trans hβ.1, hβ.2.trans (sigmoid_mem b).2⟩
  exact ⟨s, h3 ⟨Real.sigmoid_lt_iff.1 hβ.1, Real.sigmoid_lt_iff.1 hβ.2⟩, rfl⟩

theorem mem_closure_line {x : Loop} (hx : At 1 x) (r : ℝ) : x ∈ closure (line '' Ioi r) := by
  refine mem_closure_iff.2 fun O hO hxO ↦ ?_
  obtain ⟨β, hβ, h1⟩ := exists_phi_mem hO hx hxO (sigmoid_mem r).2
  obtain ⟨s, rfl⟩ := exists_sigmoid ⟨(le_max_left _ _).trans_lt hβ.1, hβ.2⟩
  exact ⟨_, h1, s, Real.sigmoid_lt_iff.1 ((le_max_right _ _).trans_lt hβ.1), rfl⟩

theorem isMetricContinuum_loop : IsMetricContinuum Loop := by
  have h1 : IsConnected (univ : Set Loop) := by
    convert! isConnected_ray (a := 0) (b := 1) le_rfl zero_le_one le_rfl using 1
    refine (eq_univ_of_forall fun x ↦ ?_).symm
    obtain ⟨β, hβ⟩ := exists_at x
    exact ⟨β, hβ.mem, hβ⟩
  have h2 : Nontrivial Loop := by
    refine ⟨bar 0, bar 1, fun h ↦ ?_⟩
    have h3 := congrArg height h
    rw [height_bar ⟨by norm_num, zero_le_one⟩, height_bar ⟨by norm_num, le_rfl⟩] at h3
    exact zero_ne_one h3
  exact ⟨⟨h2, inferInstance, connectedSpace_iff_univ.2 h1, inferInstance⟩, inferInstance⟩

/-- A compactification of the real line with connected nondegenerate remainder and different end
remainders may be determined by its hyperspace of subcontinua. -/
public theorem op4478 : ¬ PearlP52CompactRealDistinctEndsNonUniqueHyper := by
  intro H
  have hrem : (range line)ᶜ = seg (-1) 1 := by
    ext x
    rw [mem_compl_iff, mem_range_line, not_not]
    exact ⟨fun h ↦ ⟨h, height_mem x⟩, fun h ↦ h.1⟩
  have hb0 : height (bar 0) = 0 := height_bar ⟨by norm_num, zero_le_one⟩
  have hb1 : height (bar 1) = 1 := height_bar ⟨by norm_num, le_rfl⟩
  obtain ⟨Y, _, hY, hn, ⟨h⟩⟩ := H Loop line isMetricContinuum_loop ⟨isEmbedding_line, fun x ↦ by
    by_cases hx : At 1 x
    · exact closure_mono (image_subset_range _ _) (mem_closure_line hx 0)
    · exact subset_closure ((mem_range_line x).2 hx)⟩
    (by rw [hrem]; exact isConnected_seg le_rfl (by norm_num) le_rfl)
    (by
      rw [hrem]
      refine ⟨bar 0, bar_mem_seg ⟨by norm_num, zero_le_one⟩ ⟨by norm_num, zero_le_one⟩, bar 1,
        bar_mem_seg ⟨by norm_num, le_rfl⟩ ⟨by norm_num, le_rfl⟩, fun h ↦ ?_⟩
      have h3 := congrArg height h
      rw [hb0, hb1] at h3
      exact zero_ne_one h3)
    (by
      intro h
      have h1 : bar 1 ∈ ⋂ n : ℕ, closure (line '' Ioi (n : ℝ)) :=
        mem_iInter.2 fun n ↦ mem_closure_line (at_one_bar 1) n
      rw [← h] at h1
      have h2 : closure (line '' Iio (-((0 : ℕ) : ℝ))) ⊆ ray 0 (Real.sigmoid 0) := by
        refine closure_minimal ?_ (isClosed_ray _ _)
        rintro _ ⟨t, ht, rfl⟩
        have ht' : t < 0 := by simpa using ht
        exact mem_ray ⟨(sigmoid_mem t).1.le, (sigmoid_mem t).2⟩
          ⟨(sigmoid_mem t).1.le, Real.sigmoid_le ht'.le⟩
      obtain ⟨β, hβ, h3⟩ := h2 (mem_iInter.1 h1 0)
      have hβ1 : β < 1 := hβ.2.trans_lt (sigmoid_mem 0).2
      rcases hβ.1.eq_or_lt with rfl | h4
      · have h5 := congrArg height ((at_iff ⟨le_rfl, one_pos⟩ _).1 h3)
        rw [phi_zero, hb0, hb1] at h5
        exact one_ne_zero h5
      · exact not_at_one ⟨h4, hβ1⟩ ((at_iff ⟨h4.le, hβ1⟩ _).1 h3 ▸ at_one_bar 1))
  obtain ⟨⟨hnt, hcY, hconY, -⟩, hmY⟩ := hY
  exact hn (nonempty_homeomorph_loop h)

end TopologyByExample.OpenProblems.Resolved.RealCompactifications
