/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottIncidenceOrder
public import TopologyByExample.Spaces.ScottIncidenceCovers
import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Topology.Constructions

/-!
# The Scott incidence space of binary sequences

Every branch has infinitely many tests among the countably many finite words,
while two distinct branches have only finitely many common tests. The former
prevents point-countable refinements, and the latter gives coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.ScottIncidence

/-- Above a given level lie the initial segments at least that long. -/
def prefixes : Pattern (ℕ → Bool) Word where
  tail i n := initial i '' Ici n
  antitone i _ _ h := image_mono (Ici_subset_Ici.mpr h)
  isOpen _ _ := isOpen_discrete _
  bounded s := by
    refine ⟨s.1 + 1, ?_⟩
    rintro i ⟨n, hn, rfl⟩
    exact Nat.not_succ_le_self n hn

/-- The space given by incidence between binary sequences and their initial segments. -/
abbrev Space := Point prefixes

/-- Compact open sets form a basis. -/
theorem prespectral : PrespectralSpace Space := prefixes.prespectral

/-- Sobriety follows from that of the discrete test space. -/
theorem sober : SoberSpace Space := by
  have := soberSpace_of_t2Space (X := Word)
  exact prefixes.sober

/-- The topology is the Scott topology of the specialisation order. -/
theorem scott : ScottTopologySpace Space := by
  have : BSpace Word := bSpace_of_alexandrovDiscrete
  have : CSpace Word := cSpace_of_bSpace
  have : DSpace Word := dSpace_of_t1Space
  have : SoberSpace Word := soberSpace_of_t2Space
  have : ScottTopologySpace Word := scottTopologySpace_of_cSpace_of_dSpace
  exact prefixes.scott

/-- Distinct branches share only finitely many tests, which gives coherence. -/
theorem coherent : CoherentSpace Space := by
  have : SoberSpace Word := soberSpace_of_t2Space
  refine prefixes.coherent (fun i j h n m ↦ ?_) (fun i n K _ hk ↦ ?_)
  · exact ((finite_shared h).subset (inter_subset_inter (image_subset_range _ _)
      (image_subset_range _ _))).isCompact
  exact ((isCompact_iff_finite.mp hk).subset inter_subset_right).isCompact

/-- The root yields a dense member in every cover. -/
theorem weaklyLindelof : WeaklyLindelofSpace Space := prefixes.weaklyLindelof

/-- Any test is eventually shorter than the thresholds in the refinements. -/
theorem submetacompact : SubmetacompactSpace Space := prefixes.submetacompact

/-- The countable set of tests meets every tail of each of uncountably many branches. -/
theorem not_metaLindelof : ¬MetaLindelofSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := prefixes.metaLindelof_iff.mp h
  have hc : (univ : Set (ℕ → Bool)).Countable :=
    (countable_iUnion hf).mono fun i _ ↦
      mem_iUnion.mpr ⟨initial i (f i), mem_image_of_mem _ (mem_Ici.mpr le_rfl)⟩
  have : Countable (ℕ → Bool) := countable_univ_iff.mp hc
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg (fun k ↦ !(g k k))
  exact (Bool.not_eq_self _).mp (congrFun hn n).symm

end TopologyByExample.ScottIncidence
