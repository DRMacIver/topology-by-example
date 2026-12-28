/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Operators.IdealRefinement
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.Pracompactness
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.DenseSplitting
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# The long line with finite colour deletions

A dense colour partition permits bounded sets of colours to be
discarded while preserving connectedness. The colour classes become
closed discrete. Convergence in the original line persists along
sequences whose colours go to infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.ColouredLongLine

/-- A countable partition into dense sets on the ordinary long line. -/
theorem partition : ∃ c : LongLine → ℕ, ∀ n, Dense {x | c x = n} := by
  have : ConnectedSpace LongLine := ⟨inferInstance⟩
  have : TDSpace LongLine := tdSpace_of_t1Space
  have : CountablePiCharacter LongLine := CountablePiCharacter.of_first
  obtain ⟨D, hd, hj⟩ := exists_disjoint_dense_sequence (X := LongLine) fun h ↦
    (hasIsolatedPoint_iff_not_perfectSpace.mp h) inferInstance
  have mem (x : LongLine) : ∃ n, ∀ m, x ∈ D m → n = m := by
    by_cases h : ∃ n, x ∈ D n
    · obtain ⟨n, hn⟩ := h
      exact ⟨n, fun m hm ↦ by_contra fun hne ↦ disjoint_left.mp (hj hne) hn hm⟩
    exact ⟨0, fun m hm ↦ (h ⟨m, hm⟩).elim⟩
  choose c hc using mem
  exact ⟨c, fun n ↦ (hd n).mono fun x hx ↦ hc x n hx⟩

/-- A fixed colouring with all colours dense. -/
def colour : LongLine → ℕ := partition.choose

/-- Any set with bounded colours can be removed from an ordinary open set. -/
def deletions : Order.Ideal (Set LongLine) where
  carrier := {A | ∃ n, ∀ x ∈ A, colour x ≤ n}
  lower' := fun _ _ h ⟨n, hm⟩ ↦ ⟨n, fun x hx ↦ hm x (h hx)⟩
  nonempty' := ⟨∅, 0, by simp⟩
  directed' := by
    rintro A ⟨n, hn⟩ B ⟨m, hm⟩
    exact ⟨A ∪ B, ⟨max n m, fun x hx ↦ hx.elim
      (fun h ↦ le_max_of_le_left (hn x h)) (fun h ↦ le_max_of_le_right (hm x h))⟩,
      subset_union_left, subset_union_right⟩

/-- Refine the long line by finite colour deletions. -/
abbrev Space := IdealRefinement deletions

/-- The identity on the underlying set with the two topologies. -/
abbrev point : Space ≃ LongLine := IdealRefinement.toBase

instance : Nonempty Space := point.nonempty

instance : Nontrivial Space := point.symm.injective.nontrivial

private theorem high {U : Set LongLine} (hu : IsOpen U) (hn : U.Nonempty)
    {E : Set LongLine} (he : E ∈ deletions) (n : ℕ) :
    ∃ x ∈ U \ E, n < colour x := by
  obtain ⟨m, hm⟩ := he
  obtain ⟨x, hx, hc⟩ := (partition.choose_spec (max n m + 1)).inter_open_nonempty _ hu hn
  have hh : colour x = max n m + 1 := hc
  refine ⟨x, ⟨hx, fun h ↦ ?_⟩, by omega⟩
  have := hm x h
  omega

private theorem codense : IdealRefinement.Codense deletions := by
  intro E he U hu hn
  obtain ⟨x, hx, -⟩ := high hu hn he 0
  exact ⟨x, hx⟩

/-- Each colour class is closed discrete. -/
theorem sigmaClosed : SigmaClosedDiscreteSpace Space := by
  let D (n : ℕ) := {x : Space | colour (point x) = n}
  have hc (n : ℕ) {A : Set Space} (h : A ⊆ D n) : IsClosed A := by
    have hm : point.symm ⁻¹' A ∈ deletions :=
      ⟨n, fun x hx ↦ le_of_eq (h (show point.symm x ∈ A from hx))⟩
    exact IdealRefinement.isClosed_of_mem hm
  refine ⟨D, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, rfl⟩, fun n ↦
    ⟨hc n subset_rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr ?_⟩⟩
  exact fun A h ↦ ⟨A, hc n h, inter_eq_left.mpr h⟩

/-- The long line stays connected. Its original rays still separate
the complement of each point. -/
theorem cut : CutPointSpace Space := by
  have : ConnectedSpace Space := codense.connectedSpace_iff.mpr ⟨inferInstance⟩
  refine ⟨fun p h ↦ ?_⟩
  obtain ⟨a, ha⟩ := exists_lt (point p)
  obtain ⟨b, hb⟩ := exists_gt (point p)
  have ha' : point.symm a ≠ p := fun e ↦ ha.ne (congrArg point e)
  have hb' : point.symm b ≠ p := fun e ↦ hb.ne' (congrArg point e)
  have hc : Continuous (point : Space → LongLine) := IdealRefinement.continuous_toBase
  obtain ⟨x, hx, he⟩ := h.intermediate_value ha' hb' hc.continuousOn
    (show point p ∈ Icc a b from ⟨ha.le, hb.le⟩)
  exact hx (point.injective he)

/-- Choose points with colours tending to infinity and use a convergent
subsequence in the original topology. -/
theorem selective : SelectivelySequentiallyPseudocompactSpace Space := by
  intro U ho hn
  have pick (n : ℕ) : ∃ x ∈ U n, n < colour (point x) := by
    obtain ⟨x, hx⟩ := hn n
    obtain ⟨V, hv, hxv, E, he, hs⟩ := IdealRefinement.isOpen_iff.mp (ho n) _ hx
    obtain ⟨z, hz, hzn⟩ := high hv ⟨_, hxv⟩ he n
    exact ⟨point.symm z, hs hz, hzn⟩
  choose x hx hh using pick
  obtain ⟨z, φ, hm, ht⟩ := SeqCompactSpace.tendsto_subseq (point ∘ x)
  refine ⟨x, hx, point.symm z, φ, hm, tendsto_def.mpr fun V hv ↦ ?_⟩
  obtain ⟨W, hw, hzw, E, ⟨m, he⟩, -, hs⟩ := IdealRefinement.mem_nhds_iff.mp hv
  filter_upwards [ht (hw.mem_nhds hzw), eventually_ge_atTop m] with n hn hmn
  exact hs ⟨hn, fun h ↦ ((hmn.trans (hm.id_le n)).trans_lt (hh (φ n))).not_ge (he _ h)⟩

end TopologyByExample.ColouredLongLine
