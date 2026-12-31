/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteHitting.Possible
public import TopologyByExample.Forcing.LongHitting.Stages

/-!
# Possible members of a set in the earlier stages

Given a table at a limit stage `β`, let `W δ` consist of the integers allowed by a condition
whose restriction to `δ` is in the filter. The same formula works at all earlier stages, with
the filter cut off at either `δ` or `β`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

open FiniteHitting IndependentSplitting

namespace Schedule

variable {M : CTM.{u}} {B β δ ξ D A i : ZFSet.{u}} (s : Schedule M B)
  {G : Set ZFSet.{u}} (hG : IsGeneric s.poset G)

/-- A table for the integers in `A`. -/
abbrev Table (G : Set ZFSet.{u}) (hβ : β ∈ (frame M).L) (A D : ZFSet.{u}) :=
  IsTable (s.part hβ).P (s.part hβ).le ((frame M).res G β) (aleph1In M.carrier) A D

/-- The approximation at an earlier stage. -/
def possibleAt (G : Set ZFSet.{u}) (hβ : β ∈ (frame M).L) (D δ : ZFSet.{u}) :=
  earlier ((frame M).conds β) (s.filterSet G hβ) D δ

/-- These approximations are definable together at `β`. -/
theorem possibleAt_def (hβ : β ∈ (frame M).L) (hD : D ∈ M.carrier) :
    DefTerm (s.model hG hβ).carrier (fun ρ ↦ s.possibleAt G hβ D (ρ 0)) :=
  earlier_def ((s.extension hG hβ).subset_model (s.part hβ).P_mem)
    (s.filterSet_mem hG hβ) ((s.extension hG hβ).subset_model hD)

include hG in
theorem mem_possibleAt {hβ : β ∈ (frame M).L} (hd : δ ∈ β) :
    i ∈ s.possibleAt G hβ D δ ↔ i ∈ ZFSet.omega ∧
      ∃ p ∈ (frame M).conds β, restrict p δ ∈ (frame M).res G δ ∧ ZFSet.pair p i ∈ D := by
  let I := frame M
  have hδ := I.L_ord.isTransitive.mem_trans hd hβ
  have hδM := trans I.L_mem hδ
  have hβM := trans I.L_mem hβ
  have hs := (I.L_ord.mem hβ).isTransitive _ hd
  refine mem_possible.trans (and_congr_right fun _ ↦ exists_congr fun p ↦ ?_)
  rw [ZFSet.mem_sep, s.mem_filterSet hG hβ]
  exact ⟨fun ⟨⟨hp, hg, _⟩, hi⟩ ↦ ⟨hp, ⟨hg, I.restrict_mem_conds hβM hδM hs hp⟩, hi⟩,
    fun ⟨hp, hg, hi⟩ ↦ ⟨⟨hp, hg.1, I.conds_mono hδM hβM hs hg.2⟩, hi⟩⟩

/-- Each approximation belongs to the earlier extension. -/
theorem possibleAt_mem {hβ : β ∈ (frame M).L} (hd : δ ∈ β) (hD : D ∈ M.carrier) :
    s.possibleAt G hβ D δ ∈
      (s.model hG ((frame M).L_ord.isTransitive.mem_trans hd hβ)).carrier := by
  let I := frame M
  have hδ := I.L_ord.isTransitive.mem_trans hd hβ
  have hs := (s.extension hG hδ).subset_model
  have he : s.possibleAt G hβ D δ = earlier (I.conds β) (s.filterSet G hδ) D δ := by
    ext i
    rw [s.mem_possibleAt hG hd, earlier, mem_possible]
    refine and_congr_right fun _ ↦ exists_congr fun p ↦ ?_
    rw [ZFSet.mem_sep, s.mem_filterSet hG hδ]
    exact and_assoc.symm
  rw [he]
  have hf := earlier_def (hs (s.part hβ).P_mem) (s.filterSet_mem hG hδ) (hs hD)
  exact hf.mem (fun _ ↦ δ) fun _ ↦ hs (trans I.L_mem hδ)

include hG in
/-- The approximations decrease with the stage. -/
theorem possibleAt_anti {hβ : β ∈ (frame M).L} (hd : δ ∈ β) (hx : ξ ∈ δ) :
    s.possibleAt G hβ D δ ⊆ s.possibleAt G hβ D ξ := by
  let I := frame M
  have hδ := I.L_ord.isTransitive.mem_trans hd hβ
  have hξ := I.L_ord.isTransitive.mem_trans hx hδ
  have hs := (I.L_ord.mem hδ).isTransitive _ hx
  intro i hi
  obtain ⟨hiω, p, hp, hg, hpi⟩ := (s.mem_possibleAt hG hd).mp hi
  refine (s.mem_possibleAt hG ((I.L_ord.mem hβ).isTransitive.mem_trans hx hd)).mpr
    ⟨hiω, p, hp, ?_, hpi⟩
  have h := I.restrict_mem_res s.mem s.func (s.generic hG hδ) hs (ZFSet.mem_insert_of_mem _ hξ) hg
  rw [restrict_restrict_of_subset hs, I.res_res (ZFSet.mem_insert_of_mem _ hξ)
    (ZFSet.mem_insert_of_mem _ hδ) hs] at h
  exact h

include hG in
/-- Every approximation contains the set from the table. -/
theorem possibleAt_infinite {hβ : β ∈ (frame M).L} (hd : δ ∈ β) (hi : IsInfiniteSubOmega A)
    (ht : s.Table G hβ A D) : IsInfiniteSubOmega (s.possibleAt G hβ D δ) := by
  let I := frame M
  have hδ := I.L_ord.isTransitive.mem_trans hd hβ
  have hs := (I.L_ord.mem hβ).isTransitive _ hd
  refine ⟨fun _ h ↦ ((s.mem_possibleAt hG hd).mp h).1, fun n hn ↦ ?_⟩
  obtain ⟨i, hiA, hni⟩ := hi.2 n hn
  have hiω := hi.1 hiA
  obtain ⟨p, hp, hpi⟩ := (ht.mem_iff i (omega_subset_aleph1In hiω)).mp hiA
  refine ⟨i, (s.mem_possibleAt hG hd).mpr ⟨hiω, p, hp.2, ?_, hpi⟩, hni⟩
  have h := I.restrict_mem_res s.mem s.func (s.generic hG hβ) hs (ZFSet.mem_insert_of_mem _ hδ) hp
  rw [I.res_res (ZFSet.mem_insert_of_mem _ hδ) (ZFSet.mem_insert_of_mem _ hβ) hs] at h
  exact h

end Schedule

end TopologyByExample.LongHitting
