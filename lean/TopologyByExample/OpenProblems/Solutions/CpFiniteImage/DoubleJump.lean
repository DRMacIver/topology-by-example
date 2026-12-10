/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpFiniteImage.FiniteCoordinates
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# A noncosmic σ-compact image from the double arrow

Threshold the jumps of a real-valued function across the adjacent pairs. To see that only
finitely many jumps remain, cover the compact set of ordered pairs with a large increase by
open rectangles that straddle an adjacent cut. An adjacent pair belongs to precisely one
such rectangle. A finite sum of continuous step functions realizes any finite profile.

This file was written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.FiniteCoordinates

private abbrev I := unitInterval
private abbrev K := DoubleArrow
private def label (d : I) : I := ⟨((d:ℝ) + 1) / 3, by
  constructor <;> linarith [d.property.1, d.property.2]⟩

private theorem label_pos (d : I) : 0 < label d := show (0:ℝ) < _ by
  change 0 < ((d:ℝ) + 1) / 3
  linarith [d.property.1]

private theorem label_lt (d : I) : label d < 1 := show _ < (1:ℝ) by
  change ((d:ℝ) + 1) / 3 < 1
  linarith [d.property.2]

private theorem label_inj : Injective label := by
  intro a b h
  apply Subtype.ext
  have he := congrArg Subtype.val h
  change ((a:ℝ) + 1) / 3 = ((b:ℝ) + 1) / 3 at he
  linarith

private abbrev lo (d : I) := DoubleArrow.lower (label d) (label_pos d)
private abbrev hi (d : I) := DoubleArrow.upper (label d) (label_lt d)
private theorem gap (d : I) : lo d ⋖ hi d := DoubleArrow.lower_covBy_upper

private theorem finite_jumps (f : CpSpace K) :
    {d : I | 1 ≤ f.val (hi d) - f.val (lo d)}.Finite := by
  classical
  let A : Set (K × K) := {q | q.1 ≤ q.2} ∩ {q | f.val q.1 + 1 ≤ f.val q.2}
  have hc : IsCompact A := ((isClosed_le continuous_fst continuous_snd).inter
    (isClosed_le ((f.property.comp continuous_fst).add continuous_const)
      (f.property.comp continuous_snd))).isCompact
  let Cut := {c : K × K // c.1 ⋖ c.2}
  let rect (c : Cut) : Set (K × K) := Iio c.val.2 ×ˢ Ioi c.val.1
  have cov : A ⊆ ⋃ c : Cut, rect c := by
    rintro ⟨a, b⟩ ⟨hab, hf⟩
    have hlt : a < b := hab.lt_of_ne (by
      rintro rfl
      change f.val a + 1 ≤ f.val a at hf
      linarith)
    obtain ⟨c, d, hac, hcd, hdb⟩ := DoubleArrow.exists_covBy_between hlt
    exact mem_iUnion.mpr ⟨⟨(c, d), hcd⟩, hac.trans_lt hcd.lt, hcd.lt.trans_le hdb⟩
  obtain ⟨T, hT⟩ := hc.elim_finite_subcover rect (fun _ ↦ isOpen_Iio.prod isOpen_Ioi) cov
  have hlo : Injective lo := fun i j h ↦ label_inj (congrArg DoubleArrow.proj h)
  refine ((T.finite_toSet.image (fun c : Cut ↦ c.val.1)).preimage hlo.injOn).subset ?_
  intro i h
  have ha : (lo i, hi i) ∈ A := ⟨(gap _).le, by
    change f.val (lo i) + 1 ≤ f.val (hi i)
    change 1 ≤ f.val (hi i) - f.val (lo i) at h
    linarith⟩
  obtain ⟨c, hc, hm⟩ := mem_iUnion₂.mp (hT ha)
  exact ⟨c, hc, le_antisymm ((gap i).le_of_lt hm.2) (c.property.le_of_lt hm.1)⟩

private def step (d : I) (x : K) : ℝ := if lo d < x then 1 else 0

private theorem continuous_step (d : I) : Continuous (step d) := by
  have hcl : IsClosed (Ioi (lo d)) := (gap d).Ioi_eq ▸ isClosed_Ici
  apply continuous_if _ continuous_const.continuousOn continuous_const.continuousOn
  intro z hz
  change z ∈ frontier (Ioi (lo d)) at hz
  rw [(show IsClopen (Ioi (lo d)) from ⟨hcl, isOpen_Ioi⟩).frontier_eq] at hz
  exact hz.elim

private theorem step_diff (i j : I) :
    step i (hi j) - step i (lo j) = if i=j then 1 else 0 := by
  change (if lo i < hi j then (1:ℝ) else 0) - (if lo i < lo j then 1 else 0) = _
  by_cases h : i=j
  · subst j
    simp [(gap i).lt]
  · have hl := label_inj.ne h
    rcases lt_or_gt_of_ne hl with hh|hh <;> simp [lo, hi, hh, hh.le, hh.not_gt, hh.not_ge, h]

/-- The finite-support cube is also a continuous image of functions on the double arrow. -/
theorem double_surjection :
    ∃ φ : CpSpace DoubleArrow → Y unitInterval, Continuous φ ∧ Surjective φ := by
  classical
  let φ (f : CpSpace K) : Y I := ⟨fun d ↦ clip (f.val (hi d) - f.val (lo d)),
    (finite_jumps f).subset (fun d h ↦ le_of_not_ge (fun h' ↦ h (clip_zero h')))⟩
  have ev (x : K) : Continuous fun f : CpSpace K ↦ f.val x :=
    (continuous_apply x).comp continuous_subtypeVal
  refine ⟨φ, (continuous_pi fun d : I ↦ continuous_clip.comp ((ev (hi d)).sub
    (ev (lo d)))).subtype_mk _, ?_⟩
  intro y
  let T := y.property.toFinset
  let f (x : K) := ∑ i ∈ T, ((y.val i : ℝ) + 1) * step i x
  have hf : Continuous f :=
    continuous_finsetSum _ fun i _ ↦ continuous_const.mul (continuous_step i)
  refine ⟨⟨f, hf⟩, Subtype.ext (funext fun d ↦ ?_)⟩
  change clip ((∑ i ∈ T, _ * step i (hi d)) - ∑ i ∈ T, _ * step i (lo d)) = _
  rw [← Finset.sum_sub_distrib]
  simp_rw [← mul_sub, step_diff, mul_ite, mul_one, mul_zero]
  by_cases hd : d ∈ T
  · simpa [hd] using clip_shift (y.val d)
  · have hy : y.val d = 0 := by
      by_contra h
      exact hd (y.property.mem_toFinset.mpr h)
    simp [hd, hy, clip_zero (by norm_num : (0:ℝ) ≤ 1)]

/-- Tkachuk's perfectly normal compact example question. -/
theorem not_perfect_countableNetwork :
    ¬ TkachukCpOpenProblems.PerfectlyNormalCompactCpSigmaCompactImageCountableNetwork := by
  obtain ⟨φ, hφ, hs⟩ := double_surjection
  intro h
  exact no_network I (h K (Y I) φ inferInstance inferInstance inferInstance inferInstance
    inferInstance (sigmaCompact I) hφ hs)

/-- The same question is repeated in Tkachuk’s survey. -/
theorem not_perfect_cosmic :
    ¬ QagtPartQ2.TkachukPerfectlyNormalCompactCpOntoSigmaCompactCosmic := by
  obtain ⟨φ, hφ, hs⟩ := double_surjection
  intro h
  exact no_network I (h K (Y I) φ inferInstance inferInstance inferInstance inferInstance
    (sigmaCompact I) hφ hs)

end TopologyByExample.OpenProblems.Solutions.FiniteCoordinates
