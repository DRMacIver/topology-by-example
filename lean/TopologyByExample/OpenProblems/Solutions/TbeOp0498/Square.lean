/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0498.Base
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# A two-dimensional obstruction on the square of the pseudo-arc

A nonvanishing field pointing out on all four sides of the pseudo-arc
square would descend, at the level of signs, to a forbidden open cover of
the ordinary square. The last step adapts the Brouwer argument for finite
cubes used in the Rubin–Schori–Walsh–Pol space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0498

open TopologyByExample.PseudoArcConstruction

private abbrev I₂ := Fin 2 → unitInterval

private theorem crossing (A B : Fin 2 → Set I₂)
    (hA : ∀ i, IsClosed (A i)) (hB : ∀ i, IsClosed (B i))
    (hc : ∀ i x, x ∈ A i ∨ x ∈ B i)
    (hr : ∀ i (x : I₂), x i = 1 → x ∈ A i)
    (hl : ∀ i (x : I₂), x i = 0 → x ∈ B i) :
    ∃ x, ∀ i, x ∈ A i ∩ B i := by
  let d := fun (i : Fin 2) (x : I₂) => Metric.infDist x (A i) - Metric.infDist x (B i)
  have hd (i) : Continuous (d i) :=
    (Metric.continuous_infDist_pt _).sub (Metric.continuous_infDist_pt _)
  let f := fun (x : I₂) i => Set.projIcc (0 : ℝ) 1 zero_le_one ((x i : ℝ) + d i x)
  have hf : Continuous f := continuous_pi fun i => continuous_projIcc.comp
    ((continuous_subtypeVal.comp (continuous_apply i)).add (hd i))
  obtain ⟨x, hx⟩ := (TopologyByExample.PolishSpaces.fixedPointProperty_fin_unitInterval 2).out f hf
  refine ⟨x, fun i => ?_⟩
  have he : (f x i : ℝ) = (x i : ℝ) := congrArg (fun y : I₂ => (y i : ℝ)) hx
  simp only [f, coe_projIcc] at he
  constructor
  · by_contra hn
    have h1 : (x i : ℝ) < 1 :=
      lt_of_le_of_ne (x i).property.2 fun h => hn (hr i x (Subtype.ext h))
    have ha : (A i).Nonempty := ⟨fun _ => 1, hr i _ rfl⟩
    have hd' : 0 < d i x := by
      simp only [d, Metric.infDist_zero_of_mem ((hc i x).resolve_left hn), sub_zero]
      exact ((hA i).notMem_iff_infDist_pos ha).mp hn
    exact he.symm.not_lt (lt_max_of_lt_right (lt_min h1 (lt_add_of_pos_right _ hd')))
  · by_contra hn
    have h0 : 0 < (x i : ℝ) :=
      lt_of_le_of_ne (x i).property.1 fun h => hn (hl i x (Subtype.ext h.symm))
    have hb : (B i).Nonempty := ⟨fun _ => 0, hl i _ rfl⟩
    have hd' : d i x < 0 := by
      simp only [d, Metric.infDist_zero_of_mem ((hc i x).resolve_right hn), zero_sub, neg_lt_zero]
      exact ((hB i).notMem_iff_infDist_pos hb).mp hn
    exact he.not_lt (max_lt h0 (min_lt_of_right_lt (add_lt_of_neg_right _ hd')))

/-- A continuous vector field on the pseudo-arc square cannot avoid zero while
pointing outwards on the four endpoint sides. -/
theorem square (F : (Fin 2 → Space) → Fin 2 → ℝ) (hF : Continuous F) (hn : ∀ x, F x ≠ 0)
    (hl : ∀ x i, x i = p → F x i < 0) (hr : ∀ x i, x i = q → 0 < F x i) : False := by
  obtain ⟨r, hpos, hbound⟩ := compact_gap isCompact_univ hF.norm
    (fun x _ => norm_pos_iff.mpr (hn x))
  obtain ⟨δ, hd, ht⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hF) r hpos
  obtain ⟨f, hf, hp, hq, hsmall⟩ := charts hd
  let π : (Fin 2 → Space) → I₂ := fun x i => f (x i)
  have hπ : IsClosedMap π :=
    (continuous_pi fun i => f.continuous.comp (continuous_apply i)).isClosedMap
  have hs : Surjective π := by
    intro x
    choose y hy using fun i => hf (x i)
    exact ⟨y, funext hy⟩
  let A := fun i => π '' {x | 0 ≤ F x i}
  let B := fun i => π '' {x | F x i ≤ 0}
  have hc (i) : Continuous (fun x => F x i) := (continuous_apply i).comp hF
  have hA (i) : IsClosed (A i) := hπ _ (isClosed_le continuous_const (hc i))
  have hB (i) : IsClosed (B i) := hπ _ (isClosed_le (hc i) continuous_const)
  have hab (i x) : x ∈ A i ∨ x ∈ B i := by
    obtain ⟨y, rfl⟩ := hs x
    exact (le_total 0 (F y i)).imp (fun h => ⟨y, h, rfl⟩) (fun h => ⟨y, h, rfl⟩)
  have hface (i : Fin 2) (x : I₂) (z : Space) (hz : x i = f z) :
      ∃ y : Fin 2 → Space, y i = z ∧ π y = x := by
    obtain ⟨y, rfl⟩ := hs x
    refine ⟨update y i z, update_self .., ?_⟩
    ext j : 1
    by_cases hij : j = i
    · subst j
      simpa [π] using hz.symm
    · simp [π, hij]
  have hright (i) (x : I₂) (hx : x i = 1) : x ∈ A i := by
    obtain ⟨y, hy, he⟩ := hface i x q (hx.trans hq.symm)
    exact ⟨y, (hr y i hy).le, he⟩
  have hleft (i) (x : I₂) (hx : x i = 0) : x ∈ B i := by
    obtain ⟨y, hy, he⟩ := hface i x p (hx.trans hp.symm)
    exact ⟨y, (hl y i hy).le, he⟩
  obtain ⟨w, hw⟩ := crossing A B hA hB hab hright hleft
  obtain ⟨x, hx⟩ := hs w
  have hclose (i : Fin 2) (y) (hy : π y = w) : |F x i - F y i| < r := by
    have he := hx.trans hy.symm
    have hxy := (dist_pi_lt_iff hd).mpr (fun j => hsmall (x j) (y j) (congrFun he j))
    exact (Real.dist_eq _ _).symm.trans_lt ((dist_pi_lt_iff hpos).mp (ht hxy) i)
  apply (hbound x (mem_univ _)).not_gt
  rw [pi_norm_lt_iff hpos]
  intro i
  obtain ⟨⟨y, hy, hy'⟩, ⟨z, hz, hz'⟩⟩ := hw i
  change 0 ≤ F y i at hy
  change F z i ≤ 0 at hz
  rw [Real.norm_eq_abs, abs_lt]
  constructor <;> linarith [(abs_lt.mp (hclose i y hy')).1, (abs_lt.mp (hclose i z hz')).2]

end TopologyByExample.OpenProblems.Solutions.TbeOp0498
