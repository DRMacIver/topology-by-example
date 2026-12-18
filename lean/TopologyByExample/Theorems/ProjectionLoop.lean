/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionAssembly
public import TopologyByExample.Theorems.ProjectionGenerators
import TopologyByExample.Theorems.ProjectionLoopHomology
import TopologyByExample.Theorems.ProjectionLoopMultiplication
import Mathlib.Tactic.FinCases
import TopologyByExample.Spaces.LongSpaceCardinalities
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.Compactness
import all TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroMore
import TopologyByExample.Theorems.DiscreteKernels
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.OrderedBound
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle035
import TopologyByExample.Theorems.TinyBundle067
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Four local failures at the common end of the long line

Cozero sets not containing the added point are bounded in both directions.
The part left after covering both tails lies in a separable interval, so
the usual countable construction finishes a cozero complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal
open scoped OnePoint

namespace TopologyByExample.IndependentProjection

namespace LoopEnds

open CozeroMore

private theorem cozero : CozeroComplementedSpace Space := by
  constructor
  intro U hu
  have tail : ∃ V : Set Space, IsCozero V ∧ Disjoint U V ∧ ∞ ∈ U ∪ V := by
    by_cases h : ∞ ∈ U
    · exact ⟨∅, clopen_zero isClopen_empty.compl, disjoint_empty _, Or.inl h⟩
    obtain ⟨b, hb⟩ := bounded (A := LongLine)
      (fun _ hc ↦ (LongLine.bddAbove_bddBelow_of_countable hc).1) hu OnePoint.some
      (fun K hk hs ↦ bounded_infty hk fun hx ↦ h (hs hx))
    obtain ⟨a, ha⟩ := bounded (A := LongLineᵒᵈ)
      (fun _ hc ↦ (LongLine.bddAbove_bddBelow_of_countable hc).2) hu OnePoint.some
      (fun K hk hs ↦ bounded_infty hk fun hx ↦ h (hs hx))
    have hs : U ⊆ OnePoint.some '' Icc (OrderDual.ofDual a) b := by
      rintro (_ | x) hx
      · exact (h hx).elim
      exact ⟨x, ⟨ha hx, hb hx⟩, rfl⟩
    obtain ⟨V, hv, he, hV⟩ := separate
      (isCompact_Icc.image (OnePoint.continuous_coe (X := LongLine))).isClosed
      (isClosed_singleton (x := (∞ : Space))) (by simp [disjoint_singleton_right])
    exact ⟨V, hv, he.mono_left hs, Or.inr (hV rfl)⟩
  obtain ⟨V, hv, he, h⟩ := tail
  obtain ⟨K, ⟨_, hk⟩, hK⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp
    ((hu.isOpen.union hv.isOpen).mem_nhds h)
  obtain ⟨a, ha⟩ := hk.bddBelow
  obtain ⟨b, hb⟩ := hk.bddAbove
  obtain ⟨c, hc⟩ := exists_gt b
  obtain ⟨D, hD, hd⟩ := LongLine.exists_countable_dense a c
  refine finish hv he (hD.image OnePoint.some) (dense_iff_inter_open.mpr ?_)
  intro W hw hn
  obtain ⟨_, hx, x, rfl⟩ := OnePoint.denseRange_coe.inter_open_nonempty _ hw hn
  by_cases hx' : x ∈ K
  · obtain ⟨y, hy, hyw⟩ := exists_Ico_subset_of_mem_nhds'
      ((hw.preimage OnePoint.continuous_coe).mem_nhds hx) ((hb hx').trans_lt hc)
    obtain ⟨d, hd, h1, h2⟩ := hd x y (ha hx') hy.1 hy.2
    exact ⟨_, hyw ⟨h1.le, h2⟩, Or.inr ⟨d, hd, rfl⟩⟩
  exact ⟨_, hx, Or.inl (hK (Or.inl ⟨x, hx', rfl⟩))⟩

end LoopEnds

open LoopEnds CompactHausdorff PolishSpaces in
/-- The one-point compactification of the two-sided long line changes exactly
the two local connectedness conditions, semilocal contractibility and countable π-character. -/
theorem inputs_loop_ends : Inputs (Generators.changes [3, 4, 20, 21]) := by
  have := generalizedOrdered_of_orderable LongLine.exists_linearOrder_orderTopology
  have := GeneralizedOrderedSpace.dimAtMostOne (X := LongLine)
  have := SatV2.monotonicallyNormal_of_generalizedOrdered (X := LongLine)
  have := GeneralizedOrderedSpace.countableDimensional (X := LongLine)
  have := dimAtMostOne_finiteDimensional (X := LongLine)
  have := para_of_lindelof (X := Space)
  have hs := LongSpaceCardinalities.longLine.le
  refine ⟨Space, inferInstance, finiteClopens_of_preconnected Space,
    fun _ ↦ finite_rational, fun i hi ↦ ?_⟩
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, Generators.changes,
      not_false_eq_true, not_true_eq_false, iff_true, iff_false] at hi ⊢
  · exact collectionwiseNormalSpace_of_paracompactSpace
  · exact onePoint_finiteDimensional
  · exact fun h ↦ not_paths (LocalHomotopy.paths_of_weak h)
  · change ¬ LocallyInjectivelyPathConnectedSpace Space
    intro _
    exact not_paths LocalHomotopy.paths_of_local
  · exact closedRetracts_of_t2
  · exact meta_of_para
  · exact VanDouwenDSpace.of_compact_t0
  · exact radial
  · exact abelian
  · exact shrinking_of_normal_paracompact
  · exact Alpha.two_three (Alpha.one_two alpha)
  · exact not_hspace
  · exact (onePoint_cardinalityAtMostContinuum_iff.mpr hs).trans_lt (cantor _)
  · exact fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le h
      (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)
  · exact onePoint_weightAtMostContinuum_iff_of_locallyCompact_t2.mpr
      (firstCountable_cardAtMostContinuum_weightAtMostContinuum hs)
  · exact (inferInstance : BaireSpace Space)
  · exact not_semi
  · exact not_pi
  · exact trivial_first
  · exact cozero
  · exact torsion_free
  · exact WeaklyLindelofSpace.of_lindelof
  · exact completelyNormalSpace_onePoint
  · exact (inferInstance : CompactlyCoherentSpace Space)
  · exact finitely_generated
  · exact onePoint_countableDimensional
  · exact HomeoGroups.compact_t2_compactOpenHomeoGroup

end TopologyByExample.IndependentProjection
