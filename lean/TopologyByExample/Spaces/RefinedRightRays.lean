/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Theorems.VolterraSpaces
public import Mathlib.Topology.Order.LowerUpperTopology
public import Mathlib.Analysis.Real.Cardinality

/-!
# Cocountable refinement of the real right rays

Every nonempty Gδ set contains a right ray with countable deletions.
The space is nevertheless meagre, since countably many closed initial
segments with empty interior cover the line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.RefinedRightRays

open CocountableRefinement

/-- Real right rays with countable deletions. -/
abbrev Space := CocountableRefinement (WithUpper ℝ)

theorem nontrivial : Nontrivial Space := by
  refine ⟨ofOrig (WithUpper.toUpper 0), ofOrig (WithUpper.toUpper 1), ?_⟩
  exact fun h ↦ zero_ne_one (α := ℝ) (congrArg (fun x : Space ↦ WithUpper.ofUpper x.val) h)

theorem nonempty : Nonempty Space := by
  have := nontrivial
  infer_instance

private theorem outside (a : WithUpper ℝ) {E : Set (WithUpper ℝ)} (he : E.Countable) :
    ∃ t > a, t ∉ E := by
  by_contra! h
  have hc : (Ioi a).Countable := he.mono fun _ hx ↦ h _ hx
  have h' : (Ioi (WithUpper.ofUpper a)).Countable := hc
  rw [← le_aleph0_iff_set_countable, mk_Ioi_real] at h'
  exact aleph0_lt_continuum.not_ge h'

private theorem tail {U : Set Space} (hu : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ E : Set (WithUpper ℝ), E.Countable ∧
      {y : Space | y.val ∈ Ioi x.val \ E} ⊆ U := by
  obtain ⟨V, hv, E, he, h, hs⟩ := hu x hx
  exact ⟨E, he, fun y hy ↦ hs y ⟨IsUpper.isUpperSet_of_isOpen hv
    (le_of_lt hy.1) h.1, hy.2⟩⟩

/-- Tails meet even after countable deletions. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  refine (preirreducibleSpace_iff_open_dense _).mpr ?_
  rintro U hu ⟨x, hx⟩
  refine dense_iff_inter_open.mpr ?_
  rintro V hv ⟨y, hy⟩
  obtain ⟨A, ha, hU⟩ := tail hu hx
  obtain ⟨B, hb, hV⟩ := tail hv hy
  obtain ⟨t, ht, he⟩ := outside (max x.val y.val) (ha.union hb)
  exact ⟨ofOrig t, hV ⟨(max_lt_iff.mp ht).2, fun h ↦ he (.inr h)⟩,
    hU ⟨(max_lt_iff.mp ht).1, fun h ↦ he (.inl h)⟩⟩

/-- A common point supplies a uniform lower bound for a right ray. -/
theorem almostP : AlmostPSpace Space := by
  intro A ha hn
  obtain ⟨U, ho, rfl⟩ := ha.eq_iInter_nat
  obtain ⟨x, hx⟩ := hn
  choose E he hs using fun n ↦ tail (ho n) (mem_iInter.mp hx n)
  obtain ⟨t, ht, hte⟩ := outside x.val (countable_iUnion he)
  refine ⟨ofOrig t, interior_maximal ?_ (isOpen_sdiff_countable
    (isOpen_Ioi (a := x.val)) (countable_iUnion he)) ⟨ht, hte⟩⟩
  exact fun y hy ↦ mem_iInter.mpr fun n ↦
    hs n ⟨hy.1, fun h ↦ hy.2 (mem_iUnion.mpr ⟨n, h⟩)⟩

/-- The ordinary initial segments form a meagre cover. -/
theorem meagre : IsMeagre (univ : Set Space) := by
  have := hyperconnected
  let U (n : ℕ) := toOrig ⁻¹' Ioi (WithUpper.toUpper (n : ℝ))
  have hn (n : ℕ) : IsNowhereDense (U n)ᶜ := by
    have ho : IsOpen (U n) := isOpen_Ioi.preimage continuous_toOrig
    have he : (U n).Nonempty :=
      ⟨ofOrig (WithUpper.toUpper ((n : ℝ) + 1)), show (n : ℝ) < n + 1 by simp⟩
    rw [ho.isClosed_compl.isNowhereDense_iff, interior_eq_empty_iff_dense_compl, compl_compl]
    exact ho.dense he
  refine (isMeagre_iUnion fun n ↦ (hn n).isMeagre).mono fun x _ ↦ ?_
  obtain ⟨n, h⟩ := exists_nat_gt (WithUpper.ofUpper x.val)
  exact mem_iUnion.mpr ⟨n, not_lt_of_ge h.le⟩

end TopologyByExample.RefinedRightRays
