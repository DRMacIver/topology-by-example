/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Iteration
public import TopologyByExample.Forcing.EfimovSpace.SortedBook
import TopologyByExample.Forcing.EfimovSpace.Cohen
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.HechlerQSet.Preserve
import TopologyByExample.Forcing.IndependentSplitting.Ideals

/-!
# Preservation in the mixed iteration

For sorting there are two cases, the orders with explicit sorting witnesses
and the centred orders. For preservation of the splitting family and the
covering property the useful distinction is different. There we group the
Cohen stages with the explicitly sorted stages, since both have countable
traces.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace.SortedSteps

open TransitiveModel Book Hechler Sorted IndependentSplitting

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {G : Set ZFSet.{u}} {s : Bool}
  {β : ZFSet.{u}} {L : Book.Rule M} (hG : IsGeneric (B.poset B.index_top) G)

/-- Outside stages supplied by the given rule all iterands have countable traces. -/
theorem traces_or_rule (hB : SortedSteps S s B L (SomeSet WithSort) ZFSet.omega)
    (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
    CountableTraces (aleph1In M.carrier) (B.rel hβ K) ∨
      ∃ F ∈ fsNicePreorders M.carrier, L B F (apply B.f β) β hβ := by
  by_cases hl : IsLim β
  · exact .inl (countableTraces_cohen (hB.lim β hβ hl K hK))
  rcases hB.succ β hβ hl with ⟨-, hs⟩ | ⟨F, hF, hc⟩
  · obtain ⟨Y, -, h⟩ := hs K hK
    exact .inl h.1.traces
  exact .inr ⟨F, hF, hc⟩

/-- A stage is sorted if it comes equipped with a sorting or a countable decomposition
into linked sets. -/
theorem sortedAt_of (hG : IsGeneric (B.poset B.index_top) G)
    (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β)
    (h : Sorts B hβ ∨ CentredAt hG hβ) : SortedAt hG hβ := by
  have hi := B.index_lt hβ
  have hK := res_gen hG hi
  rcases h with hs | hc
  · have h : SomeSet WithSort (St hG hi)
        (FSBook.env (B.rel hβ (B.res G β)) (aleph1In M.carrier) ZFSet.omega) := hs _ hK
    rw [← aleph1_st hG hi] at h
    have hsort := isSorted_of_withSort h
    rw [aleph1_st] at hsort
    exact ⟨_, _, _, isGenExt_succ hG hβ hg, exists_filter_succ hG hβ, hsort⟩
  exact sortedAt_of_centredAt hG hβ hg hc

variable (hB : SortedSteps S s B (avoiding S) (SomeSet WithSort) ZFSet.omega)
include hB

/-- The two kinds of stages which preserve the splitting family. -/
theorem traces_or_avoiding (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
    CountableTraces (aleph1In M.carrier) (B.rel hβ K) ∨
      ∃ X ∈ (M.extend _ hK).carrier, ∃ e ∈ (M.extend _ hK).carrier,
        Avoid.IsCopy (Avoid.small (M.extend _ hK).carrier S.fam X) (B.rel hβ K)
          (aleph1In M.carrier) e :=
  (hB.traces_or_rule hβ hK).imp_right fun ⟨_, hF, hc⟩ ↦
    ⟨_, B.listed_mem _ hF hK, hc K hK⟩

include hG

/-- All steps admit sorted presentations. -/
theorem sortedAt (hβ : β ∈ aleph2In M.carrier) : SortedAt hG hβ := by
  refine sortedAt_of hG hβ (hB.good hβ) ?_
  rcases hB.sort_or_centring hβ (res_gen hG (B.index_lt hβ)) with ⟨-, hs⟩ | ⟨_, _, hc⟩
  · exact .inl hs
  exact .inr (hc.exists_map (ground_subset hG _ aleph1In_mem))

omit hB in
/-- Countable traces and copies of avoiding orders both preserve column covers. -/
theorem preservesColumns_of (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β)
    {D : ZFSet.{u}} (hD : D ∈ M.carrier)
    (h : CountableTraces (aleph1In M.carrier) (B.rel hβ (B.res G β)) ∨
      ∃ X ∈ St hG (B.index_lt hβ), ∃ e ∈ St hG (B.index_lt hβ),
        Avoid.IsCopy (Avoid.small (St hG (B.index_lt hβ)) D X) (B.rel hβ (B.res G β))
          (aleph1In M.carrier) e) :
    PreservesColumns (St hG (B.index_lt hβ)) (St hG (B.index_succ hβ)) := by
  have hi := B.index_lt hβ
  have hj := B.index_succ hβ
  have h1 := aleph1_st hG hi
  have hX := isGenExt_succ hG hβ hg
  rcases h with ht | ⟨X, hXN, k, hk, hcp⟩
  · exact (ordinalTraceCovers hG hβ hg ht).preservesColumns
      hX.subset_model ((aleph1_st hG hj).trans h1.symm)
  have hH := exists_filter_succ hG hβ
  have hF := isAssignments_small (ground_subset hG hi hD) hXN
  rw [← h1] at hX hH hcp
  obtain ⟨_, hX', hH'⟩ := hX.laver_copy hH hF hcp hk
  exact preservesColumns_laver hF hX' hH'

/-- All steps preserve covering of the separation matrices. -/
theorem preservesColumns (hβ : β ∈ aleph2In M.carrier) :
    PreservesColumns (St hG (B.index_lt hβ)) (St hG (B.index_succ hβ)) :=
  preservesColumns_of hG hβ (hB.good hβ) S.codes.B_mem
    (hB.traces_or_avoiding hβ (res_gen hG _))

/-- A ground-model eventually splitting family survives the whole iteration. -/
theorem splittingNumberEqAleph1In (hCH : CHIn M.carrier) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  obtain ⟨A, hA, hs⟩ := exists_eventuallySplits hCH
  have h := Avoid.eventuallySplits_mixed M B.mem B.func hA hs (fun β hβ ↦
    ⟨hB.good hβ, fun K hK ↦ ?_⟩) _ B.index_top G hG
  · rw [← ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG] at h
    exact EventuallySplits.splittingNumberEqAleph1In (subset_genericExtension _ hG.one_mem hA) h
  · exact (hB.traces_or_avoiding hβ hK).imp_right fun h ↦
      .inr ⟨_, subset_genericExtension _ hK.one_mem S.codes.B_mem, h⟩

/-- A system of nodes with refinements in the last extension. -/
theorem refinedSplittingIn (hCH : CHIn M.carrier) :
    RefinedSplittingIn (M.extend _ hG).carrier :=
  refinedSplittingIn_of_columns hG hCH S (fun _ ↦ hB.good) (fun _ ↦ hB.sortedAt hG)
    (fun _ ↦ hB.cohenAt) (fun _ hβ _ ↦ hB.preservesColumns hG hβ)

end TopologyByExample.Forcing.EfimovSpace.SortedSteps
