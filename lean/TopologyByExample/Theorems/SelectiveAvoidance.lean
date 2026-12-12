/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DistanceRamsey
public import TopologyByExample.Theorems.TallIdeal.Main

/-!
# Avoiding selective points of the Stone–Čech remainder

A family of free ultrafilters determines the ideal of subsets of ℕ missed
by every member. Nowhere density gives tallness, while selectivity gives the
hereditary positive Ramsey property. Mira's theorem then rules out analyticity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter MeasureTheory

namespace TopologyByExample.UltrafilterProperties
open StoneCechRemainder

/-- The sets whose corresponding basic clopen misses a family of free ultrafilters. -/
def avoidanceIdeal (F : Set StoneCechRemainder) : Set (Set ℕ) :=
  {A | ∀ p ∈ F, A ∉ p.val}

/-- A nonempty family gives a proper ideal containing all finite sets. -/
theorem avoidanceIdeal_law {F : Set StoneCechRemainder} (hne : F.Nonempty) :
    TallIdeal.Law (avoidanceIdeal F) where
  proper := by
    obtain ⟨p, hp⟩ := hne
    exact fun h ↦ h p hp univ_mem
  lower := fun hst ht p hp hs ↦ ht p hp (mem_of_superset hs hst)
  union := fun hs ht p hp h ↦ (Ultrafilter.union_mem_iff.mp h).elim (hs p hp) (ht p hp)
  finite := fun hs p _ ↦ notMem_of_finite p hs

/-- Every infinite set can be thinned to avoid a nowhere dense family. -/
theorem avoidanceIdeal_tall {F : Set StoneCechRemainder} (hd : IsNowhereDense F) :
    TallIdeal.Tall (avoidanceIdeal F) := by
  intro A hA
  obtain ⟨ho, hden⟩ := isClosed_isNowhereDense_iff_compl.mp ⟨isClosed_closure, hd.closure⟩
  obtain ⟨p, hp, hp'⟩ := hden.inter_open_nonempty (basicSet A)
    (isClopen_basicSet A).isOpen (basic_nonempty_of_infinite hA)
  obtain ⟨_, ⟨B, rfl⟩, hb, hsub⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp (ho.mem_nhds hp')
  refine ⟨A ∩ B, inter_subset_left, (basicSet_nonempty_iff _).mp ⟨p, inter_mem hp hb⟩, ?_⟩
  exact fun q hq h ↦ hsub (show q ∈ basicSet B from mem_of_superset h inter_subset_right)
    (subset_closure hq)

/-- A positive set belongs to one of the selective ultrafilters. Use diagonal
selection there to find a homogeneous subset that is still positive. -/
theorem avoidanceIdeal_ramsey {F : Set StoneCechRemainder} (hs : ∀ p ∈ F, IsSelective p.val) :
    TallIdeal.Ramsey (avoidanceIdeal F) := by
  classical
  intro A hA c
  simp only [avoidanceIdeal, mem_ofPred_eq, not_forall, not_not] at hA
  obtain ⟨p, hp, ha⟩ := hA
  choose d hd using fun i ↦ exists_constant_member (U := p.val) (c i)
  obtain ⟨b, hb⟩ := exists_constant_member (U := p.val) d
  obtain ⟨H, hH, hdiag⟩ := (hs p hp).diagonalSelection (fun i ↦ {j | c i j = d i}) hd
  refine ⟨A ∩ ({i | d i = b} ∩ H), inter_subset_left,
    fun h ↦ h p hp (inter_mem ha (inter_mem hb hH)), b, ?_⟩
  intro i hi j hj hij
  exact (show c i j = d i from hdiag i hi.2.2 j hj.2.2 hij).trans hi.2.1

/-- A nonempty nowhere dense family of selective points has a nonanalytic
avoidance ideal, coded by characteristic functions in Cantor space. -/
theorem avoidanceIdeal_not_analytic {F : Set StoneCechRemainder}
    (hne : F.Nonempty) (hd : IsNowhereDense F) (hs : ∀ p ∈ F, IsSelective p.val) :
    ¬ AnalyticSet (TallIdeal.codes (avoidanceIdeal F)) :=
  fun ha ↦ TallIdeal.noTallAnalyticRamsey ⟨_, avoidanceIdeal_law hne, avoidanceIdeal_tall hd,
    ha, avoidanceIdeal_ramsey hs⟩

/-- The ideal of sets missed by a nonempty nowhere dense family of distance
Ramsey points cannot be Borel. -/
theorem avoidanceIdeal_not_borel_of_distanceRamsey {F : Set StoneCechRemainder}
    (hne : F.Nonempty) (hd : IsNowhereDense F) (hr : ∀ p ∈ F, IsDistanceRamsey p.val) :
    ¬ MeasurableSet (TallIdeal.codes (avoidanceIdeal F)) :=
  fun hb ↦ avoidanceIdeal_not_analytic hne hd (fun p hp ↦ (hr p hp).isSelective)
    (TallIdeal.codes_analytic hb)

end TopologyByExample.UltrafilterProperties
