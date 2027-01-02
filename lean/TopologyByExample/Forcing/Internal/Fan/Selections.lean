/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Internal.Fan.Separation
public import TopologyByExample.Forcing.Internal.Subspace
public import TopologyByExample.Forcing.Internal.Unindexed
public import TopologyByExample.Forcing.Model.MultipleChoice
import Mathlib.Data.Set.Finite.Lattice

/-!
# Finite selections from a locally finite refinement

Remove infinity. Cover the remaining space by all opens which omit at
least one tip of each branch whose centre they contain. At a fixed
centre only finitely many members of a locally finite refinement can
contain it. Together their omitted tips give a nonempty finite subset.
Taking all omitted tips avoids choosing a member of the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal.Fan

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {A E D x y p q U V : ZFSet.{u}}

/-- The open sum, as an internal subspace of the fan. -/
def punctured (ha : A ∈ M) : (space ha).Part :=
  ⟨total A, total_mem ha, total_sub A⟩

/-- A condition on the individual members of the test cover. -/
def Omits (A U : ZFSet.{u}) : Prop :=
  ∀ E ∈ A, centre E ∈ U → ∃ x ∈ E, tip E x ∉ U

theorem Omits.subset (h : Omits A U) (hs : V ⊆ U) : Omits A V := by
  intro E he hc
  obtain ⟨x, hx, ht⟩ := h E he (hs hc)
  exact ⟨x, hx, fun hh ↦ ht (hs hh)⟩

theorem cover (ha : A ∈ M) (hn : ∀ E ∈ A, E ≠ ∅) :
    Covers (total A) (ZFSet.sep (Omits A) (punctured ha).traces) := by
  intro p hp
  obtain ⟨E, he, hp⟩ := mem_total.mp hp
  rcases mem_branch.mp hp with rfl | ⟨x, hx, rfl⟩
  · obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty E).resolve_left (hn E he)
    have hu := (topology ha).inter (branch_open ha he) (tip_closed ha he hx)
    have hc := branch_sub he (centre_mem E)
    refine ⟨_, ZFSet.mem_sep.mpr ⟨(punctured ha).trace_open hu, fun D _ hh ↦ ?_⟩,
      ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨centre_mem E, ZFSet.mem_sdiff.mpr
        ⟨total_sub _ hc, fun h ↦ tip_ne_centre _ _ _ (ZFSet.mem_singleton.mp h).symm⟩⟩, hc⟩⟩
    obtain rfl := same_branch ((ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hh).1).1) (centre_mem D)
    exact ⟨x, hx, fun h ↦ (ZFSet.mem_sdiff.mp
      (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp h).1).2).2 (ZFSet.mem_singleton.mpr rfl)⟩
  refine ⟨_, ZFSet.mem_sep.mpr ⟨(punctured ha).trace_open (tip_open ha he hx), ?_⟩,
    ZFSet.mem_inter.mpr ⟨ZFSet.mem_singleton.mpr rfl, branch_sub he (tip_mem hx)⟩⟩
  exact fun D _ h ↦ (tip_ne_centre _ _ D
    (ZFSet.mem_singleton.mp (ZFSet.mem_inter.mp h).1).symm).elim

/-- All tips omitted by at least one member of the refinement at a centre. -/
def missed (V E : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ U ∈ V, centre E ∈ U ∧ tip E x ∉ U) E

theorem missed_finite (ha : A ∈ M) (he : E ∈ A) (hv : V ∈ powersetIn M (punctured ha).traces)
    (hl : LocallyFinite M (total A) (punctured ha).traces V) :
    {x | x ∈ missed V E}.Finite := by
  obtain ⟨hm, hs⟩ := (mem_powersetIn (punctured ha).traces_mem).mp hv
  have hc := branch_sub he (centre_mem E)
  obtain ⟨W, _, hw, F, hf, hF⟩ := hl _ hc
  have hh : {U | U ∈ V ∧ centre E ∈ U}.Finite :=
    (finite_of_mem_finSubsetsIn hm hf).subset fun _ h ↦ hF _ h.1 ⟨_, h.2, hw⟩
  have each : ∀ U ∈ {U | U ∈ V ∧ centre E ∈ U}, {x | x ∈ E ∧ tip E x ∉ U}.Finite := by
    rintro U ⟨hu, hc⟩
    obtain ⟨O, ho, rfl⟩ := (punctured ha).mem_traces.mp (hs hu)
    obtain ⟨G, hg, hG⟩ := ((mem_opens ha).mp ho).2.2.2 E he (ZFSet.mem_inter.mp hc).1
    refine (finite_of_mem_finSubsetsIn (trans ha he) hg).subset fun x h ↦ ?_
    by_contra hn
    exact h.2 (ZFSet.mem_inter.mpr ⟨hG x h.1 hn, branch_sub he (tip_mem h.1)⟩)
  refine (hh.biUnion (t := fun U ↦ {x | x ∈ E ∧ tip E x ∉ U}) each).subset fun x h ↦ ?_
  obtain ⟨hx, U, hu, hc, hn⟩ := ZFSet.mem_sep.mp h
  exact Set.mem_biUnion ⟨hu, hc⟩ ⟨hx, hn⟩

/-- Paracompactness of this single subspace gives multiple choice for `A`. -/
theorem multiple (ha : A ∈ M) (hn : ∀ E ∈ A, E ≠ ∅)
    (hp : Paracompact M (total A) (punctured ha).traces) : MultipleChoiceOn M A := by
  have ht := (punctured ha).traces_mem
  have hu := sUnion_mem ha
  have hc : ZFSet.sep (Omits A) (punctured ha).traces ∈ powersetIn M (punctured ha).traces :=
    (mem_powersetIn ht).mpr ⟨by unfold Omits centre tip; in_model, ZFSet.sep_subset⟩
  obtain ⟨V, hv, hcov, hl, hr⟩ := (paracompact_iff_covers (total_mem ha) ht
    (punctured ha).traces_topology).mp hp _ hc (cover ha hn)
  have hm := trans (powersetIn_mem ht) hv
  have hk : ∀ E ∈ A, missed V E ∈ finSubsetsIn M (ZFSet.sUnion A) :=
    fun E he ↦ mem_finSubsetsIn_of_finite hu (missed_finite ha he hv hl)
      fun _ hx ↦ ZFSet.mem_sUnion.mpr ⟨E, he, (ZFSet.mem_sep.mp hx).1⟩
  have hf := finSubsetsIn_mem hu
  obtain ⟨f, hfm, hfn, he⟩ := exists_graph_of_definable ha hf
    (P := fun E B ↦ B = missed V E) (by unfold missed centre tip; in_model)
    (fun E he ↦ ⟨_, hk E he, rfl⟩) (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
  refine ⟨f, (mem_funsIn ha hf).mpr ⟨hfm, hfn⟩, fun E hE ↦ ?_⟩
  rw [he E hE]
  obtain ⟨W, hw, hc⟩ := hcov _ (branch_sub hE (centre_mem E))
  obtain ⟨U, hu, hs⟩ := hr _ hw
  obtain ⟨x, hx, hn⟩ := (ZFSet.mem_sep.mp hu).2.subset hs E hE hc
  have hx' : x ∈ missed V E := ZFSet.mem_sep.mpr ⟨hx, W, hw, hc, hn⟩
  exact ⟨ZFSet.sep_subset, fun h ↦ ZFSet.notMem_empty x (h ▸ hx')⟩

end TopologyByExample.Forcing.Internal.Fan
