/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ObservedMotion
import Mathlib.Tactic.Abel

/-!
# Moving ordered pairs of projective points by observed shears

The measurements separate all vectors. A vector off a given test axis
has a nonzero measurement at another index, so it can be moved onto a
fresh axis while preserving the given axis.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter
open TopologyByExample.OpenProblems.Resolved.Motion.Line hiding linear

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

variable {K : Type} [Field K]

private theorem first (x : POn I K) (m : ℕ) (hm : measure m x.rep = 0) :
    ∃ g : linear K, g • x = proj (basis K (m, (0 : ℝ))) := by
  obtain ⟨g, hg⟩ := normalize x.rep x.rep_ne_zero m hm
  refine ⟨g, ?_⟩
  exact (congrArg (fun p ↦ g • p) (proj_rep x)).symm.trans
    ((smul_proj g.val x.rep_ne_zero).trans (congrArg proj hg))

private theorem second (x : POn I K) (m n : ℕ)
    (hx : x ≠ proj (basis K (m, (0 : ℝ)))) (hmn : m ≠ n) (hn : measure n x.rep = 0) :
    ∃ g : linear K, g • proj (basis K (m, (0 : ℝ))) = proj (basis K (m, (0 : ℝ))) ∧
      g • x = proj (basis K (n, (0 : ℝ))) := by
  have hv : x.rep - measure m x.rep • basis K (m, (0 : ℝ)) ≠ 0 := by
    intro he
    apply hx
    rw [proj_ne (basis_ne K _), ← Projectivization.mk_rep x, Projectivization.mk_eq_mk_iff']
    exact ⟨measure m x.rep, (sub_eq_zero.mp he).symm⟩
  obtain ⟨i, hi⟩ := observe hv
  rw [map_sub, map_smul, axis] at hi
  have hmi : m ≠ i := by
    rintro rfl
    simp at hi
  rw [ite_eq_right hmi, smul_zero, sub_zero] at hi
  have hni : n ≠ i := fun h ↦ hi (h ▸ hn)
  obtain ⟨g, hg⟩ := shear i ((measure i x.rep)⁻¹ • basis K (n, (0 : ℝ)))
    (by rw [map_smul, axis, ite_eq_right hni, smul_zero])
  obtain ⟨h, hh⟩ := shear n (-x.rep) (by rw [map_neg, hn, neg_zero])
  refine ⟨h * g, ?_, ?_⟩
  · change (h * g).val • proj (basis K (m, (0 : ℝ))) = proj (basis K (m, (0 : ℝ)))
    rw [smul_proj _ (basis_ne K _)]
    apply congrArg proj
    change h.val.val • g.val.val • basis K (m, (0 : ℝ)) = _
    rw [hg, axis, ite_eq_right hmi, zero_smul, add_zero, hh, axis, ite_eq_right hmn, zero_smul,
      add_zero]
  · refine (congrArg (fun p ↦ (h * g) • p) (proj_rep x)).symm.trans ?_
    change (h * g).val • proj x.rep = proj (basis K (n, (0 : ℝ)))
    rw [smul_proj _ x.rep_ne_zero]
    apply congrArg proj
    change h.val.val • g.val.val • x.rep = _
    rw [hg, smul_inv_smul₀ hi, hh, map_add, hn, axis, ite_eq_left rfl, zero_add, one_smul]
    abel

/-- Double transitivity on the projective space. -/
public theorem line_pairs (x y u v : POn I K) (hxy : x ≠ y) (huv : u ≠ v) :
    ∃ g : linear K, g • x = u ∧ g • y = v := by
  obtain ⟨m, hx, hu⟩ := ((fresh x.rep).and (fresh u.rep)).exists
  obtain ⟨g, hg⟩ := first x _ hx
  obtain ⟨h, hh⟩ := first u _ hu
  have hay : g • y ≠ proj (basis K (2 * m, (0 : ℝ))) :=
    fun e ↦ hxy (MulAction.injective g (hg.trans e.symm))
  have hbv : h • v ≠ proj (basis K (2 * m, (0 : ℝ))) :=
    fun e ↦ huv (MulAction.injective h (hh.trans e.symm))
  obtain ⟨n, hn, ha, hb⟩ := ((eventually_gt_atTop m).and
    ((fresh (g • y).rep).and (fresh (h • v).rep))).exists
  have hmn : 2 * m ≠ 2 * n := by omega
  obtain ⟨a, ha, ha'⟩ := second _ _ _ hay hmn ha
  obtain ⟨b, hb, hb'⟩ := second _ _ _ hbv hmn hb
  refine ⟨(b * h)⁻¹ * (a * g), ?_, ?_⟩
  · rw [mul_smul, inv_smul_eq_iff, mul_smul, mul_smul, hg, hh, ha, hb]
  · rw [mul_smul, inv_smul_eq_iff, mul_smul, mul_smul, ha', hb']

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
