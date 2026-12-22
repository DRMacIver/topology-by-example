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

private theorem omits (hf : GapFilter.CofiniteBasis d.F) (i : ℕ) :
    ∃ x : Point d, ∀ j, x ∈ coordinate d j ↔ j ≠ i := by
  obtain ⟨a, ha⟩ := d.onto _ (hf.2 (finite_singleton i).compl_mem_cofinite)
  refine ⟨⟨a⟩, fun j ↦ ?_⟩
  change j ∈ d.label a ↔ _
  rw [ha]
  exact Iff.rfl

private theorem coordinate_cover (hf : GapFilter.CofiniteBasis d.F) :
    range (coordinate d) ∈ omegaCovers (Point d) := by
  have := hf.1
  refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun s ↦ ?_
  · rintro _ ⟨i, rfl⟩
    simpa only [Finset.coe_singleton, singleton_subset_iff, coordinate] using
      isOpen_test (d := d) {i}
  · rintro ⟨i, he⟩
    obtain ⟨x, hx⟩ := omits hf i
    exact (hx i).mp (he.symm ▸ mem_univ x) rfl
  have h : (⋂ x ∈ (s : Set (Point d)), d.label x.idx) ∈ d.F :=
    (biInter_mem s.finite_toSet).mpr fun x _ ↦ d.mem x.idx
  obtain ⟨i, hi⟩ := Filter.nonempty_of_mem h
  exact ⟨_, mem_range_self i, fun x hx ↦ mem_iInter₂.mp hi x hx⟩

/-- Filter gaps prevent every grouping of every subcover of the coordinate cover. -/
theorem not_groupable (hf : GapFilter.CofiniteBasis d.F) (hg : GapFilter.Gaps d.F) :
    ¬OmegaChooseGroupable (Point d) := by
  intro h
  obtain ⟨V, hv, -, B, hb, hd, he, hw⟩ := h _ (coordinate_cover hf)
  have hi : Function.Injective (coordinate d) := by
    intro i j h
    obtain ⟨x, hx⟩ := omits hf j
    exact by_contra fun hn ↦ (hx j).mp (h ▸ (hx i).mpr hn) rfl
  let S n := coordinate d ⁻¹' B n
  have hs (n) : (S n).Finite := (hb n).1.preimage hi.injOn
  choose j hj f hf' using GapFilter.late_block hs (fun _ _ hn ↦ Disjoint.preimage _ (hd hn))
  obtain ⟨A, ha, hm⟩ := hg f
  obtain ⟨a, rfl⟩ := d.onto A ha
  let x : Point d := ⟨a⟩
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hw {x})
  obtain ⟨n, hn, hgap⟩ := hm k
  obtain ⟨u, hu, hx⟩ := hk (j n) (hn.trans (hj n))
  obtain ⟨i, rfl⟩ := hv (he ▸ mem_iUnion.mpr ⟨j n, hu⟩)
  exact Set.disjoint_left.mp hgap (hx (Finset.mem_singleton_self x)) (hf' n hu)

/-- A winning strategy in the ordinary Menger game would give groupable subcovers. -/
theorem not_strategic (hf : GapFilter.CofiniteBasis d.F) (hg : GapFilter.Gaps d.F) :
    ¬Wins .point .fin .history (Point d) :=
  fun h ↦ not_groupable hf hg (OmegaChooseGroupable.of_strategicMenger h)

end TopologyByExample.LabelledLadders
