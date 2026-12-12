/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension

/-!
# A fixed-point-free map on a cone

The cone height follows a piecewise linear function. The angular coordinate switches from a
constant to a clipped translation where both prescriptions agree after passage to the
quotient.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Topology Set
open TopologyByExample.OpenProblems
namespace TopologyByExample.OpenProblems.Solutions.Knaster54

noncomputable section
/-- The height function of the cone map. It descends from one to zero at one third, rises to one
at two thirds, and then stays constant. -/
def tent (h : unitInterval) : unitInterval :=
  ⟨min 1 |3 * (h : ℝ) - 1|, le_min zero_le_one (abs_nonneg _), min_le_left ..⟩
theorem tent_cont : Continuous tent :=
  (continuous_const.min
      ((continuous_const.mul continuous_subtypeVal).sub continuous_const).abs).subtype_mk _

/-- A clipped translation on a compactification of the ray gives a map of its
cone without a fixed point. The cone projection identifies exactly the points at
height zero. The skirt weight is positive only near the finite endpoint. -/
theorem not_fpp_cone {A Y : Type} [TopologicalSpace A] [TopologicalSpace Y]
    (π : A × unitInterval → Y) (hq : IsQuotientMap π)
    (hker : ∀ p q, π p = π q ↔ p = q ∨ (p.2 = 0 ∧ q.2 = 0))
    (o : A) (w : A → unitInterval) (hw : Continuous w) (hwo : w o = 1)
    (u : A × unitInterval → A) (hu : Continuous u)
    (hseam : ∀ p : A × unitInterval, (p.2 : ℝ) = 1 / 3 → 0 < (w p.1 : ℝ) → u p = o)
    (hshift : ∀ p : A × unitInterval, 1 / 3 < (p.2 : ℝ) → (p.2 : ℝ) ≠ 2 / 3 →
      u p = p.1 → p.1 = o ∧ (p.2 : ℝ) < 2 / 3) :
    ¬ HasFixedPointProperty Y := by
  classical
  let ht : A × unitInterval → unitInterval := fun p => max (tent p.2) (w p.1)
  have htc : Continuous ht := (tent_cont.comp continuous_snd).max (hw.comp continuous_fst)
  let lo (p : A × unitInterval) := π (o, ht p)
  let hi (p : A × unitInterval) := π (u p, ht p)
  let f (p : A × unitInterval) := if (p.2 : ℝ) ≤ 1 / 3 then lo p else hi p
  have ht0 (p : A × unitInterval) (hp : p.2 = 0) : ht p = 1 := by
    apply Subtype.ext
    change max (min 1 |3 * (p.2 : ℝ) - 1|) (w p.1 : ℝ) = 1
    rw [hp]
    norm_num
    exact (w p.1).property.2
  have hto (p : A × unitInterval) (hp : p.1 = o) : ht p = 1 := by
    change max _ (w p.1) = 1
    rw [hp, hwo]
    exact max_eq_right (show tent p.2 ≤ 1 from (tent p.2).property.2)
  have seam (p : A × unitInterval) (hp : (p.2 : ℝ) = 1 / 3) : lo p = hi p := by
    by_cases hh : 0 < (w p.1 : ℝ)
    · exact congrArg (fun a => π (a, ht p)) (hseam p hp hh).symm
    · have h0 : ht p = 0 := by
        apply Subtype.ext
        change max (min 1 |3 * (p.2 : ℝ) - 1|) (w p.1 : ℝ) = 0
        rw [hp, le_antisymm (le_of_not_gt hh) (w p.1).property.1]
        norm_num
      exact (hker ..).2 (Or.inr ⟨h0, h0⟩)
  have hc : Continuous f := by
    have loC : Continuous lo := hq.continuous.comp (continuous_const.prodMk htc)
    have hiC : Continuous hi := hq.continuous.comp (hu.prodMk htc)
    have ch : Continuous (fun p : A × unitInterval => (p.2 : ℝ)) :=
      continuous_subtypeVal.comp continuous_snd
    let L := {p : A × unitInterval | (p.2 : ℝ) ≤ 1 / 3}
    let R := {p : A × unitInterval | 1 / 3 ≤ (p.2 : ℝ)}
    have hL : ContinuousOn f L := loC.continuousOn.congr fun x hx => by
        simp only [f, ite_eq_left (show (x.2 : ℝ) ≤ 1 / 3 from hx)]
    have hR : ContinuousOn f R := hiC.continuousOn.congr fun x hx => by
      by_cases hh : (x.2 : ℝ) ≤ 1 / 3
      · simpa only [f, ite_eq_left hh] using seam x (le_antisymm hh hx)
      · simp only [f, ite_eq_right hh]
    have he : L ∪ R = univ := eq_univ_of_forall fun x => le_total (x.2 : ℝ) (1 / 3)
    exact continuousOn_univ.mp (he ▸ hL.union_of_isClosed hR
      (isClosed_le ch continuous_const) (isClosed_le continuous_const ch))
  have at0 (p : A × unitInterval) (hp : p.2 = 0) : f p = π (o, 1) := by
    have hl : (p.2 : ℝ) ≤ 1 / 3 := by rw [hp]; norm_num
    simp only [f, ite_eq_left hl, lo, ht0 p hp]
  have liftable : Function.FactorsThrough f π := by
    intro p q he
    rcases (hker ..).mp he with h|⟨ha, hb⟩
    · exact congrArg f h
    · exact (at0 p ha).trans (at0 q hb).symm
  let proj : ContinuousMap (A × unitInterval) Y := ⟨π, hq.continuous⟩
  have hq' : IsQuotientMap proj := hq
  let g := hq'.lift (ContinuousMap.mk f hc) liftable
  have hg (p) : g (π p) = f p :=
      DFunLike.congr_fun (hq'.lift_comp (ContinuousMap.mk f hc) liftable) p
  intro H
  obtain ⟨y, hy⟩ := H g g.continuous
  obtain ⟨p, rfl⟩ := hq.surjective y
  rw [hg] at hy
  by_cases hl : (p.2 : ℝ) ≤ 1 / 3
  · rw [show f p = lo p from ite_eq_left hl] at hy
    rcases (hker ..).mp hy with eq|⟨htp, hp⟩
    · have hp : p.1 = o := (congrArg Prod.fst eq).symm
      have h1 : (1 : unitInterval) = p.2 := (hto p hp).symm.trans (congrArg Prod.snd eq)
      rw [← h1] at hl
      norm_num at hl
    · rw [ht0 p hp] at htp
      exact one_ne_zero htp
  · rw [show f p = hi p from ite_eq_right hl] at hy
    rcases (hker ..).mp hy with eq|⟨_, hp⟩
    · have hu' : u p = p.1 := congrArg Prod.fst eq
      have hh : ht p = p.2 := congrArg Prod.snd eq
      by_cases he : (p.2 : ℝ) = 2 / 3
      · have h1 : ht p = 1 := by
          apply Subtype.ext
          change max (min 1 |3 * (p.2 : ℝ) - 1|) (w p.1 : ℝ) = 1
          rw [he]; norm_num
          exact (w p.1).property.2
        exact (by norm_num : (1 : ℝ) ≠ 2 / 3) ((congrArg Subtype.val (h1.symm.trans hh)).trans he)
      · obtain ⟨ho, hs⟩ := hshift p (lt_of_not_ge hl) he hu'
        rw [← hh, hto p ho] at hs
        norm_num at hs
    · rw [hp] at hl
      norm_num at hl
end
end TopologyByExample.OpenProblems.Solutions.Knaster54
