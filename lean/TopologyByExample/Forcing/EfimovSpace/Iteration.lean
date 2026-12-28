/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Bounded
public import TopologyByExample.Forcing.ColumnCover.Traces
public import TopologyByExample.Forcing.ColumnCover.Positive
public import TopologyByExample.Forcing.Sorted.Branches
public import TopologyByExample.Forcing.EfimovSpace.Model

/-!
# Separation for sorted iterations

At the first limit stage containing a branch, a Cohen step supplies stationary covering.
From then on we need only preserve the covering property for its separation matrix.
The refinement theorem already gives the bound on missed rows at every stage. This
allows countable traces at some steps and Laver-Prikry forcing at others.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs EfimovTree

/-- Preserve the covering property for old matrices with the two additional properties
of the separation matrix of a branch. -/
def PreservesColumns (N N' : Set ZFSet.{u}) [TransitiveModel N] [TransitiveModel N'] : Prop :=
  ∀ W ∈ N, LocalColumns (aleph1In N) W → BoundedMisses N' W → ColumnCover N W → ColumnCover N' W

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']

theorem HasOrdinalTraceCovers.preservesColumns (ht : HasOrdinalTraceCovers N N')
    (hN : N ⊆ N') (h1 : aleph1In N' = aleph1In N) : PreservesColumns N N' :=
  fun _ hW _ hb hc ↦ hc.of_traceCovers hW hb hN h1 ht

theorem preservesColumns_laver {D X F : ZFSet.{u}} {H : Set ZFSet.{u}}
    (hF : IsAssignments N (smallIdeal N D X) F)
    (hX : IsGenExt N N' (ZFSet.prod Hechler.FS F) (IndependentSplitting.laverLe F) H)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) : PreservesColumns N N' :=
  fun _ hW hl _ hc ↦ hc.laver hW hl hF hX hH

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {I W ζ β : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- Covering of one old matrix propagates through a finite support iteration. -/
theorem ColumnCover.top (hζ : ζ ∈ aleph2In M.carrier) (hW : W ∈ St hG (B.index_lt hζ))
    (hl : LocalColumns (aleph1In M.carrier) W) (hb : BoundedMisses (St hG B.index_top) W)
    (hc : ColumnCover (St hG (B.index_lt hζ)) W)
    (hst : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier,
      PreservesColumns (St hG (B.index_lt hβ)) (St hG (B.index_succ hβ))) :
    ColumnCover (St hG B.index_top) W := by
  have hall (β) (hβ : β ∈ aleph2In M.carrier) (hs : ζ ⊆ β) :
      ColumnCover (St hG (B.index_lt hβ)) W := by
    induction β using ZFSet.inductionOn with
    | _ β ih =>
    have hi := B.index_lt hβ
    have ho := B.index_ordinal hi
    rcases (B.index_ordinal (B.index_lt hζ)).mem_trichotomous ho with h | rfl | h
    · rcases isLim_or_succ ho with hlim | ⟨α, hα, rfl⟩
      · exact ColumnCover.limit hG hβ hlim h hW (hb.stage hG hi) fun ξ hξ hζξ ↦
          ih ξ hξ (B.index_subset hi hξ) (B.subset_of_mem (B.index_of_mem hi hξ) hζξ)
      have ha := B.index_subset hi hα
      have hai := B.index_lt ha
      have hz : ζ ⊆ α := (ZFSet.mem_insert_iff.mp h).elim (· ▸ fun _ h ↦ h)
        (B.subset_of_mem hai ·)
      exact hst α ha W (st_mono hG hai (B.index_lt hζ) hz hW)
        ((aleph1_st hG hai).symm ▸ hl) (hb.stage hG hi) (ih α hα ha hz)
    · exact hc
    · exact (ZFSet.mem_irrefl _ (hs h)).elim
  intro S hS hSs
  have h1 := aleph1_st hG B.index_top
  obtain ⟨α, hα, hs, hSa⟩ := exists_later_subset hG hζ aleph1In_mem
    (hasInjectionIn_refl aleph1In_mem) hS (h1 ▸ hSs.1)
  have hi := B.index_lt hα
  have hN := st_mono hG B.index_top hi (B.index_subset hi)
  have he := h1.trans (aleph1_st hG hi).symm
  exact (hall α hα hs).of_stationary hN he hSa
    (isStationaryIn_down hN he hSs (fun _ h ↦ h) (he ▸ hSs.1)) fun _ _ h ↦ h

namespace EfimovSpace

/-- A sorted iteration alternating fresh Cohen stages with orders preserving the covering
property for old matrices gives a system with refinements. -/
theorem refinedSplittingIn_of_columns (hCH : CHIn M.carrier) (S : Setup M)
    (hg : ∀ β ∈ aleph2In M.carrier, B.Good β)
    (hstep : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, Sorted.SortedAt hG hβ)
    (hC : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, IsLim β → CohenAt B S.c hβ)
    (hpres : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ¬ IsLim β →
      PreservesColumns (St hG (B.index_lt hβ)) (St hG (B.index_succ hβ))) :
    RefinedSplittingIn (M.extend _ hG).carrier := by
  obtain ⟨I, hM, hIe⟩ := exists_isNodeModel_of_sorted hG hCH S.indexing S.e_mem S.blocks
    S.code hg hstep hC
  refine refinedSplittingIn_of_separates hG hM (separates_of_columnCover hG ?_)
  intro s hs hsO C _ hside
  -- At the first limit containing the branch there is no induction hypothesis to check.
  obtain ⟨a, ha, hlev⟩ := exists_hasLevel_top hG hs hsO
  have hi := B.index_lt ha
  have hj := B.index_succ ha
  obtain ⟨hl, hsa, h₀, hmin⟩ := (isLevel_iff hG B.index_top hi (B.index_subset hi) hsO
    empty_subset_aleph1).mp hlev
  have hc := cohenStep_stationaryCoveringIn_of_noBranch hG S.indexing S.e_mem S.blocks S.code
    ha hl (hg a ha) (hC a ha hl) (fun b hb _ ↦
      ⟨hg b hb, (hstep b hb).noBranchAt hG hb, hC b hb⟩) hsO empty_subset_aleph1 hsa h₀
        fun b hb hlim hs h₀ ↦ (hmin b hb hlim ⟨hs, h₀⟩).elim
  have hdata : ∀ b ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u},
      ZFSet.pair b n ∈ dataSet M S.d S.c (gs (G := G) B.index_top) s ∅ ↔
        ¬ (ZFSet.pair b n ∈ realSet M S.d S.c (gs (G := G) B.index_top) s ↔ b ∈ s) :=
    fun b hb n hn ↦ (isDataSet_dataSet b hb n hn).trans (by rw [pair_mem_realSet hb hn])
  have h1 := aleph1_st hG hj
  have hW := sepMatrix_mem h1 hM.num hside (ground_subset hG hj hM.num_mem)
    (st_mono hG hj hi (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hsa)
    (dataSet_mem_succ hG S.blocks S.code ha hl hsO empty_subset_aleph1 hsa h₀) hdata
  have hb := boundedMisses_sepMatrix hG hM hs hside
    (st_mono hG B.index_top hj (B.index_subset hj) hW)
  refine ColumnCover.top hG (succ_mem_aleph2In ha) hW
    (localColumns isOrdinal_aleph1In hM.num hside) hb
    (columnCover_of_stationaryCovering h1 S.indexing hIe hside hdata hc) fun β hβ ↦ ?_
  by_cases hl : IsLim β
  · obtain ⟨H, hX, hH, -⟩ := hM.cohen β hβ hl
    exact fun _ hW _ hb hc ↦ hc.cohen hW hb hX hH
  exact hpres β hβ hl

end EfimovSpace

end TopologyByExample.Forcing
