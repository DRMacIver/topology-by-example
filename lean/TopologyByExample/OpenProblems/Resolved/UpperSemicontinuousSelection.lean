/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.SelectionAndReals
import all TopologyByExample.OpenProblems.Resolved.ScheepersWqn
import TopologyByExample.OpenProblems.Resolved.LastPositions

/-!
# Upper semicontinuous domination implies Scheepers's conjecture

Apply the domination property to indicators of complements in each open
γ-cover. Continuous majorants admit a pointwise null diagonal by the wQN
property. A selected majorant eventually below one at a point puts that
point in the corresponding member of the cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ScheepersWqn

open RecentProgress3Part2

/-- The universal upper semicontinuous domination assertion of TBE-OP-3859
would imply the selection equivalence of TBE-OP-0577. -/
public theorem selection_of_usc (h : OhtaSakaiPerfectlyNormalWqnHasPropertyUscS) :
    SelectionAndReals.S1Gamma0Gamma0CpEquivS1GammaGamma := by
  classical
  apply wqn_iff_selection.mp
  intro X hx A hA
  refine select_gamma hA fun U hu ht ↦ ?_
  let I := Set.Icc (0 : ℝ) 1
  let f (n m : ℕ) (x : X) : I :=
    if x ∈ U n m then ⟨0, le_rfl, zero_le_one⟩ else ⟨1, zero_le_one, le_rfl⟩
  have ho (n m : ℕ) (r : ℝ) : IsOpen {x : X | (f n m x).val < r} := by
    rcases le_or_gt r 0 with hr | hr
    · have he : {x : X | (f n m x).val < r} = ∅ := by
        ext x
        exact iff_of_false (not_lt.mpr (hr.trans (f n m x).property.1)) (notMem_empty _)
      rw [he]
      exact isOpen_empty
    rcases le_or_gt r 1 with hr' | hr'
    · have he : {x : X | (f n m x).val < r} = U n m := by
        ext x
        by_cases hmem : x ∈ U n m <;> simp [f, hmem, hr, hr'.not_gt]
      rw [he]
      exact (hA n).1.isOpen _ (hu n m)
    have he : {x : X | (f n m x).val < r} = univ :=
      eq_univ_of_forall fun x ↦ (f n m x).property.2.trans_lt hr'
    rw [he]
    exact isOpen_univ
  have hf (n) (x : X) : Tendsto (fun m ↦ (f n m x).val) atTop (𝓝 0) :=
    tendsto_const_nhds.congr' ((ht n x).mono fun m hm ↦ by simp [f, hm])
  choose a g ha hle hg using fun n ↦ h X inferInstance hx (f n) (ho n) (hf n)
  let v (n m : ℕ) : CpSpace X :=
    ⟨fun x ↦ (g n m x).val, continuous_subtypeVal.comp (g n m).continuous⟩
  obtain ⟨k, hk⟩ := diagonal_of_wqn hx v (fun n ↦ (pointwise _).mpr (hg n))
  refine ⟨fun n ↦ a n (k n), fun x ↦ ?_⟩
  filter_upwards [((pointwise _).mp hk x).eventually (gt_mem_nhds zero_lt_one)] with n hn
  have hlt : (f n (a n (k n)) x).val < 1 := (hle n (k n) x).trans_lt hn
  by_contra hbad
  simp [f, hbad] at hlt

/-- Under CH some perfectly normal wQN space fails (USC)s. -/
public theorem not_op3859_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬OhtaSakaiPerfectlyNormalWqnHasPropertyUscS :=
  fun h ↦ not_op0577_of_ch hCH (selection_of_usc h)

end TopologyByExample.OpenProblems.Resolved.ScheepersWqn
