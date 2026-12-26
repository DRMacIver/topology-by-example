/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.TrefoilRetract
import Mathlib.Tactic

/-!
# A compact absolute retract with a point which is not pointed

A point `p` of a space `M` is pointed if there is a homotopy from the identity to the constant map
with value `p` which fixes `p` and moves no other point to `p` before the end. We refute the
statement that all points of compact metrizable absolute retracts are pointed. Let `M` be the
complement in the three-dimensional sphere of an open cell around the trefoil knot
`Y ^ 2 = X ^ 3` such that only one point `p` of the knot lies in `M`. A homotopy as above moves the
loop of the points `(0, Y)` in the complement of the knot to a small neighbourhood of `p`. But the
polynomials `z ^ 3 - 3 * X * z + 2 * Y` have a continuous root near `p`, and none along the loop.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TrefoilMembrane

/-- Not every point of a compact metrizable absolute retract is pointed. -/
theorem op4698 : ¬ PearlTopologyProceedings1.PearlO01EveryPointCompactArIsPointed := by
  intro h
  have : CompactSpace membrane := isCompact_iff_compactSpace.1 isCompact_membrane
  obtain ⟨H, hH, hH0, hH1, -, hHp⟩ := h membrane ⟨(1, 1), one_mem_membrane⟩ inferInstance
    inferInstance fun Y _ e _ he ↦ by
      let _ : MetricSpace Y := metrizableSpaceMetric Y
      obtain ⟨F, hF, hFs, hFe⟩ := exists_extension he
      refine ⟨fun y ↦ ⟨retr (F y), retr_mem (hFs y).1 (hFs y).2⟩,
        (continuousOn_retr.comp_continuous hF fun y ↦ ⟨(hFs y).1, (hFs y).2⟩).subtype_mk _,
        fun x ↦ Subtype.ext ?_⟩
      change retr (F (e x)) = x
      rw [hFe, retr_eq x.property]
  obtain ⟨O, hO, h1O, s, hs, hsc⟩ := exists_section
  let k : Circle → membrane := fun z ↦ ⟨_, loop_mem z⟩
  have hk : Continuous k := Continuous.subtype_mk (by fun_prop) _
  have hev : ∀ᶠ t in 𝓝 (1 : unitInterval), ∀ z ∈ (univ : Set Circle), (H (k z, t)).val ∈ O := by
    refine isCompact_univ.eventually_forall_of_forall_eventually fun z _ ↦ ?_
    have hc : Continuous fun p : unitInterval × Circle ↦ (H (k p.2, p.1)).val := by fun_prop
    refine hc.continuousAt.eventually_mem (hO.mem_nhds ?_)
    rw [hH1]
    exact h1O
  have hne : (𝓝[<] (1 : unitInterval)).NeBot := nhdsLT_neBot_of_exists_lt ⟨0, zero_lt_one⟩
  obtain ⟨t, ht, ht1⟩ := ((hev.filter_mono (nhdsWithin_le_nhds (s := Iio 1))).and
    self_mem_nhdsWithin).exists
  have ht1 : t < 1 := ht1
  refine not_homotopy (G := fun p ↦ (H (k p.2, unitInterval.symm p.1 * t)).val) (by fun_prop)
    (fun p ↦ ?_) (fun z ↦ ?_) (s := fun z ↦ s (H (k z, t)).val)
    (hs.comp_continuous (by fun_prop) fun z ↦ ht z (mem_univ z)) fun z ↦ ?_
  · by_contra hr
    have h2 := hHp (k p.2) _ (unitInterval.mul_le_right.trans_lt ht1)
      (Subtype.ext (eq_one_of_mem (H (k p.2, unitInterval.symm p.1 * t)).property hr))
    have h3 : (0 : ℂ) = 1 := congrArg (fun x : membrane ↦ x.val.1) h2
    exact zero_ne_one h3
  · simp only [unitInterval.symm_one, zero_mul, hH0]
    rfl
  · simp only [unitInterval.symm_zero, one_mul]
    exact hsc _ (ht z (mem_univ z))

end TopologyByExample.OpenProblems.Resolved.TrefoilMembrane
