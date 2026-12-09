/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.Spaces.CombSpace
import TopologyByExample.Theorems.MillerLocalSubcontinua

/-!
# Superstability in the comb continuum

At the midpoint of the limiting tooth the identity can be approximated by maps omitting
the entire tooth. Yet every connected family based at the identity has another member
whose image contains that midpoint. The proof uses boundary bumping in the parameter
continuum and the intermediate value theorem on part of the limiting tooth.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Metric Topology Filter TopologicalSpace
open TopologyByExample.CombSpace
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4445.Comb

/-- The midpoint of the nonisolated tooth of the comb. -/
noncomputable def midpoint : CombSpace :=
  ⟨(0, 1 / 2), Or.inr ⟨zero_mem_teeth, by constructor <;> norm_num⟩⟩

/-- The comb is a nondegenerate compact connected metric space. -/
theorem continuum : IsMetricContinuum CombSpace :=
  ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

/-- Truncate horizontal coordinates from below at the abscissa of the nth tooth. -/
private noncomputable def push (n : ℕ) (p : CombSpace) : CombSpace :=
  let r := 1 / ((n : ℝ) + 1)
  ⟨(max p.val.1 r, p.val.2), by
    rcases p.property with h | h
    · exact Or.inl ⟨⟨h.1.1.trans (le_max_left ..), max_le h.1.2 (one_div_succ_mem_Icc n).2⟩, h.2⟩
    · refine Or.inr ⟨?_, h.2⟩
      change max p.val.1 r ∈ teeth
      rcases max_choice p.val.1 r with hmax | hmax
      · simpa only [hmax] using h.1
      · exact hmax.symm ▸ one_div_succ_mem_teeth n⟩

/-- There are arbitrarily small perturbations of the identity missing the midpoint. -/
theorem unstable : IsUnstableMapAt id midpoint := by
  refine ⟨continuous_id, fun ε hε => ?_⟩
  obtain ⟨n, hn⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat.eventually
    (gt_mem_nhds hε)).exists
  let r := 1 / ((n : ℝ) + 1)
  have hr : 0 < r := by dsimp [r]; positivity
  have hrε : r < ε := hn
  refine ⟨push n, ?_, ?_, ?_⟩
  · exact (((continuous_fst.comp continuous_subtypeVal).max continuous_const).prodMk
      (continuous_snd.comp continuous_subtypeVal)).subtype_mk _
  · intro x
    change max (dist x.val.1 (max x.val.1 r)) (dist x.val.2 x.val.2) < ε
    have hx : 0 ≤ x.val.1 := x.property.elim (fun h => h.1.1) (fun h => (teeth_subset_Icc h.1).1)
    rw [max_lt_iff, dist_self, Real.dist_eq, abs_lt]
    exact ⟨⟨by grind, by grind⟩, hε⟩
  · rintro ⟨x, hx⟩
    have he : max x.val.1 r = 0 := congrArg (fun z : CombSpace => z.val.1) hx
    exact hr.not_ge (le_max_right x.val.1 r |>.trans he.le)

private noncomputable def segment (t : unitInterval) : CombSpace :=
  ⟨(0, 1 / 4 + (t : ℝ) / 2), Or.inr ⟨zero_mem_teeth, by
    constructor <;> linarith [t.property.1, t.property.2]⟩⟩

private theorem continuous_segment : Continuous segment := by
  unfold segment
  fun_prop

/-- A connected family of perturbations starting at the identity cannot miss the midpoint
at every other parameter. -/
theorem superstable : ¬ IsPseudoUnstablePoint midpoint := by
  rintro ⟨C, tC, a, F, hC, hF, ha, hmiss⟩
  have : Nontrivial C := hC.1.1
  have : CompactSpace C := hC.1.2.1
  have : ConnectedSpace C := hC.1.2.2.1
  have : MetrizableSpace C := hC.2
  let : MetricSpace C := metrizableSpaceMetric C
  obtain ⟨δ, hδ, hclose⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hF) (1 / 8 : ℝ) (by norm_num)
  have hball (x : CombSpace) {z : C} (hz : z ∈ ball a δ) :
      dist (F (x, z)).val.2 x.val.2 < 1 / 8 := by
    have hh := @hclose (x, z) (x, a) (by simpa [Prod.dist_eq] using hz)
    rw [ha x] at hh
    exact (le_max_right _ _).trans_lt hh
  obtain ⟨D, haD, hDsub, _, hDc, hDn⟩ :=
    MillerTheory.exists_local_subcontinuum isClosed_univ isPreconnected_univ
      (fun h => not_subsingleton C (Set.subsingleton_of_univ_subsingleton h)) (mem_univ a)
      (ball_mem_nhds a hδ)
  have : PreconnectedSpace D := isPreconnected_iff_preconnectedSpace.mp hDc
  obtain ⟨b, hbD, hba⟩ : ∃ b ∈ D, b ≠ a := by
    by_contra! hall
    exact hDn (fun x hx y hy => (hall x hx).trans (hall y hy).symm)
  let G (z : unitInterval × D) := (F (segment z.1, z.2.val)).val
  have hG : Continuous G := continuous_subtypeVal.comp (hF.comp
    ((continuous_segment.comp continuous_fst).prodMk (continuous_subtypeVal.comp continuous_snd)))
  have hheight (t : unitInterval) (z : D) :
      |(G (t, z)).2 - (1 / 4 + (t : ℝ) / 2)| < 1 / 8 :=
    hball _ (hDsub z.property).2
  have hfst (t : unitInterval) (z : D) : (G (t, z)).1 = 0 := by
    have he := fst_eq_of_isPreconnected (isPreconnected_range hG)
      (fun _ ⟨w, hw⟩ => hw ▸ (F (segment w.1, w.2.val)).property) (by
        rintro _ ⟨⟨u, v⟩, rfl⟩
        linarith [(abs_lt.mp (hheight u v)).1, u.property.1])
      (mem_range_self (t, z)) (mem_range_self (0, ⟨a, haD⟩))
    simpa [G, ha, segment] using he
  let b' : D := ⟨b, hbD⟩
  let g (t : unitInterval) := (G (t, b')).2
  have hg : Continuous g := continuous_snd.comp (hG.comp (continuous_id.prodMk continuous_const))
  have hlo := (abs_lt.mp (hheight 0 b')).2
  have hhi := (abs_lt.mp (hheight 1 b')).1
  have hmid : (1 / 2 : ℝ) ∈ Set.Icc (g 0) (g 1) := by
    change (G (0, b')).2 ≤ 1 / 2 ∧ 1 / 2 ≤ (G (1, b')).2
    norm_num at hlo hhi
    constructor <;> linarith
  obtain ⟨u, hu⟩ := (isPreconnected_range hg).Icc_subset (mem_range_self 0) (mem_range_self 1) hmid
  exact hmiss (segment u) b hba (Subtype.ext (Prod.ext (hfst u b') hu))

end TopologyByExample.OpenProblems.Solutions.TbeOp4445.Comb
