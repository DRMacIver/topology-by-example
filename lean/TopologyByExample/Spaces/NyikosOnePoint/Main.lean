/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosOnePoint.Criterion
public import TopologyByExample.Spaces.NyikosOnePoint.Countable
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.ParacompactScattered
import TopologyByExample.Theorems.TinyBundle001

/-!
# Nyikos's one-point compactification

The one-point compactification of Nyikos's diamond Dowker space is a scattered,
hereditarily separable and hereditarily normal compact Hausdorff space. It is
Fréchet–Urysohn and has character exactly ℵ₁ at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics CompactHausdorff CardinalFunctions
open _root_.OnePoint
open Cardinal hiding univ

/-- Nyikos's one-point compactification is Fréchet–Urysohn for all construction data. -/
theorem physical_frechetUrysohn_onePoint (E : StripEnumeration) (G : GuessingLadderSystem) :
    FrechetUrysohnSpace (OnePoint (PhysicalSpace E G)) :=
  frechetUrysohn_onePoint_iff.mpr (physical_compact_of_countablyCompact E G)

variable (h : Diamond)

/-- The one-point compactification of Nyikos's diamond Dowker space is Fréchet–Urysohn. -/
theorem frechetUrysohn_onePoint : FrechetUrysohnSpace (OnePoint (Space h)) :=
  physical_frechetUrysohn_onePoint _ _

/-- Every closed set missing the point at infinity is countable. -/
theorem countable_of_closed_away {A : Set (OnePoint (Space h))}
    (ha : IsClosed A) (hn : ∞ ∉ A) : A.Countable := by
  have hp := (isClosed_iff_of_notMem hn).mp ha
  have hc := physical_countable_of_countablyCompact _ _ hp.2.isCountablyCompact
  refine (hc.image ((↑) : Space h → OnePoint (Space h))).mono fun y hy ↦ ?_
  obtain ⟨x, rfl⟩ : y ∈ range ((↑) : Space h → OnePoint (Space h)) := by
    exact Classical.byContradiction fun h ↦ hn ((notMem_range_coe_iff.mp h) ▸ hy)
  exact ⟨x, hy, rfl⟩

/-- The original space is not σ-compact. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace (Space h) := by
  rintro ⟨K, hk, he⟩
  have hc := countable_iUnion fun n ↦
    physical_countable_of_countablyCompact _ _ (hk n).isCountablyCompact
  rw [he, countable_univ_iff] at hc
  have hle := mk_le_aleph0 (α := Space h)
  rw [cardinal_space] at hle
  exact aleph0_lt_aleph_one.not_ge hle

/-- The character at infinity is exactly ℵ₁. -/
theorem localCharacter_infty : localCharacter (∞ : OnePoint (Space h)) = ℵ₁ := by
  apply le_antisymm
  · refine localCharacter_le_of_iInter_eq_singleton (aleph0_le_aleph 1) (cardinal_space h).le
      (fun x ↦ ({(x : OnePoint (Space h))}ᶜ)) (fun _ ↦ isClosed_singleton.isOpen_compl) ?_
    ext y
    rw [mem_iInter, mem_singleton_iff]
    constructor
    · intro hy
      exact notMem_range_coe_iff.mp fun ⟨x, hx⟩ ↦ hy x hx.symm
    · rintro rfl x
      exact (coe_ne_infty x).symm
  · rw [aleph_one_le_iff]
    by_contra! hsmall
    have := (localCharacter_le_aleph0_iff_isCountablyGenerated _).mp hsmall
    exact not_sigmaCompact h sigmaCompactSpace_of_isCountablyGenerated_nhds_infty

/-- The compactification is not first countable. -/
theorem not_firstCountable_onePoint : ¬FirstCountableTopology (OnePoint (Space h)) :=
  fun _ ↦ not_sigmaCompact h sigmaCompactSpace_of_isCountablyGenerated_nhds_infty

/-- Adjoining infinity preserves the cardinality ℵ₁. -/
theorem cardinal_onePoint : #(OnePoint (Space h)) = ℵ₁ := by
  change #(Option (Space h)) = ℵ₁
  rw [mk_option, cardinal_space]
  exact add_eq_left (aleph0_le_aleph 1) (one_le_aleph0.trans (aleph0_le_aleph 1))

/-- Hereditary separability of Nyikos's compactification. -/
theorem hereditarilySeparable_onePoint : HereditarilySeparableSpace (OnePoint (Space h)) :=
  onePoint_hereditarilySeparable_iff.mpr ⟨physical_separableSpace_subspace _ _⟩

/-- Complete normality of Nyikos's compactification. -/
theorem completelyNormal_onePoint : CompletelyNormalSpace (OnePoint (Space h)) :=
  completelyNormalSpace_onePoint

/-- Scatteredness of Nyikos's compactification. -/
theorem scattered_onePoint : ScatteredSpace (OnePoint (Space h)) :=
  scatteredSpace_onePoint_iff.mpr inferInstance

/-- Zero-dimensionality of Nyikos's compactification. -/
theorem zeroDimensional_onePoint : ZeroDimensionalSpace (OnePoint (Space h)) := by
  have := scattered_onePoint h
  exact zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace

end TopologyByExample.NyikosDowker
