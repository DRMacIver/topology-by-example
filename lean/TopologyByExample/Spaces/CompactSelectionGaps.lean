/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactSelectionSpace
public import TopologyByExample.Theorems.StrategicGroupable
public import TopologyByExample.Theorems.GapFilterCH
import all TopologyByExample.Spaces.PairAlphaGapFilter

/-!
# Failure of groupability for labelled ladders

A single-coordinate membership cover detects prescribed gaps in the labels.
A gap missing a late block defeats the proposed grouping.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace

namespace TopologyByExample.LabelledLadders

open SelectionPrinciples CoverGames

variable {d : System}

private def coordinate (d : System) (i : ℕ) : Set (Point d) :=
  {x | i ∈ d.label x.idx}

private theorem coordinate_cover (hf : GapFilter.CofiniteBasis d.F) :
    range (coordinate d) ∈ omegaCovers (Point d) := by
  have := hf.1
  refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun s ↦ ?_
  · rintro _ ⟨i, rfl⟩
    simpa only [Finset.coe_singleton, singleton_subset_iff, coordinate] using
      isOpen_test (d := d) {i}
  · rintro ⟨i, he⟩
    obtain ⟨a, ha⟩ := d.base _ (hf.2 (finite_singleton i).compl_mem_cofinite)
    exact ha (show Point.mk a ∈ coordinate d i from he.symm ▸ mem_univ _) rfl
  have h : (⋂ x ∈ (s : Set (Point d)), d.label x.idx) ∈ d.F :=
    (biInter_mem s.finite_toSet).mpr fun x _ ↦ d.mem x.idx
  obtain ⟨i, hi⟩ := Filter.nonempty_of_mem h
  exact ⟨_, mem_range_self i, fun x hx ↦ mem_iInter₂.mp hi x hx⟩

/-- Filter gaps prevent every grouping of every subcover of the coordinate cover. -/
theorem not_groupable (hf : GapFilter.CofiniteBasis d.F) (hg : GapFilter.Gaps d.F) :
    ¬OmegaChooseGroupable (Point d) := by
  intro h
  obtain ⟨V, hv, -, B, hb, hd, he, hw⟩ := h _ (coordinate_cover hf)
  -- Distinct coordinates may now determine the same open set.
  choose! r hr using fun u (hu : u ∈ V) ↦ show ∃ i, coordinate d i = u from hv hu
  have sub (n) : B n ⊆ V := (subset_iUnion B n).trans he.subset
  let S n := r '' B n
  have hs (n) : (S n).Finite := (hb n).1.image r
  have dis : Pairwise (fun i j ↦ Disjoint (S i) (S j)) := by
    intro i j hij
    apply Set.disjoint_left.mpr
    rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, heq⟩
    have e : v = u := (hr v (sub j hv)).symm.trans
      ((congrArg (coordinate d) heq).trans (hr u (sub i hu)))
    exact Set.disjoint_left.mp (hd hij) hu (e ▸ hv)
  choose j hj f hf' using GapFilter.late_block hs dis
  obtain ⟨A, ha, hm⟩ := hg f
  obtain ⟨a, hsub⟩ := d.base A ha
  let x : Point d := ⟨a⟩
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hw {x})
  obtain ⟨n, hn, hgap⟩ := hm k
  obtain ⟨u, hu, hx⟩ := hk (j n) (hn.trans (hj n))
  have hx' : x ∈ coordinate d (r u) := by
    rw [hr u (sub _ hu)]
    exact hx (Finset.mem_singleton_self x)
  exact Set.disjoint_left.mp hgap (hsub hx') (hf' n (mem_image_of_mem r hu))

/-- A winning strategy in the ordinary Menger game would give groupable subcovers. -/
theorem not_strategic (hf : GapFilter.CofiniteBasis d.F) (hg : GapFilter.Gaps d.F) :
    ¬Wins .point .fin .history (Point d) :=
  fun h ↦ not_groupable hf hg (OmegaChooseGroupable.of_strategicMenger h)

end TopologyByExample.LabelledLadders
