/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompanion.Seed
public import TopologyByExample.Theorems.AlphaCompanion.Height
public import TopologyByExample.Theorems.AlphaRigidity.Boundary
import TopologyByExample.Theorems.OnePointTransfers
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Fixing the geometry of the compact representatives

For any failure the compact representative may have height three
with a singleton second derivative and a continuum-sized first
derivative. It is sequential but fails Fréchet–Urysohn selection,
independently of which α-properties hold.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Companion

/-- Common topological features of the compacta used for comparison. -/
structure HeightThree (K : Type) [TopologicalSpace K] : Prop where
  /-- Compactness. -/
  compact : CompactSpace K
  /-- Hausdorff separation. -/
  hausdorff : T2Space K
  /-- A countable dense set. -/
  separable : SeparableSpace K
  /-- Cardinality of the whole space. -/
  size : #K = 𝔠
  /-- Cardinality of the first derivative. -/
  first : #(cbDerivedSet (univ : Set K)) = 𝔠
  /-- Exactly one point of the second derivative. -/
  second : ∃ z, cbDerivedSetIter 2 (univ : Set K) = {z}

namespace HeightThree

variable {K : Type} [TopologicalSpace K]

/-- In particular the third derivative is empty. -/
theorem third (h : HeightThree K) : cbDerivedSetIter 3 (univ : Set K) = ∅ := by
  obtain ⟨z, hz⟩ := h.second
  change cbDerivedSet (cbDerivedSetIter 2 (univ : Set K)) = ∅
  rw [hz]
  refine eq_empty_iff_forall_notMem.mpr fun y hy ↦ ?_
  obtain rfl : y = z := hy.1
  simpa only [sdiff_self, closure_empty, notMem_empty] using hy.2

/-- Finite height. -/
theorem rank (h : HeightThree K) : FiniteCantorBendixsonRankSpace K := ⟨3, h.third⟩

/-- In particular these compacta are scattered. -/
theorem scattered (h : HeightThree K) : ScatteredSpace K := by
  have := h.rank
  exact scatteredSpace_of_finiteCantorBendixsonRankSpace

/-- All have a clopen basis. -/
theorem zero (h : HeightThree K) : ZeroDimensionalSpace K := by
  have := h.compact
  have := h.hausdorff
  have := h.rank
  exact zeroDimensionalSpace_of_regularSpace_of_normalSpace_of_finiteCBRank

/-- All are sequential. -/
theorem sequential (h : HeightThree K) : SequentialSpace K := by
  have := h.compact
  have := h.hausdorff
  have := h.rank
  exact compact_sequential_of_finiteRank.2

/-- Compactifications of indexed systems with continuum many labels. -/
theorem of_data {I : Type} (A : PsiPartitions.Data I) (hi : #I = 𝔠) :
    HeightThree A.compactum := by
  have : Infinite I := aleph0_le_mk_iff.mp (hi.symm ▸ aleph0_le_continuum)
  have := A.t2Space
  have := A.separableSpace
  refine ⟨inferInstance, inferInstance, OnePointTransfers.separableSpace, ?_,
    A.first_cardinality.trans hi, ∞, A.second_derivative⟩
  change #(Option A.Space) = 𝔠
  rw [mk_option, A.cardinality_infinite, hi,
    add_eq_left aleph0_le_continuum (one_le_aleph0.trans aleph0_le_continuum)]

/-- The unindexed family formulation. -/
theorem of_family {A : Set (Set ℕ)} (ha : IsAlmostDisjointFamily A) (hm : #A = 𝔠) :
    HeightThree (OnePoint (PsiSpace A)) := by
  let B : PsiPartitions.Data A := ⟨Subtype.val, fun i ↦ ha.infinite_members _ i.property,
    fun i j he ↦ ha.finite_inter i.property j.property (fun h ↦ he (Subtype.ext h))⟩
  have he : range B.trace = A := Subtype.range_coe
  rw [← he]
  exact of_data B hm

end HeightThree

/-- Every nontrivial gap at a countable point admits a representative with
the same geometry and a fixed failure of the Fréchet–Urysohn property. -/
theorem large_representation {X : Type} [TopologicalSpace X] [T1Space X] [Countable X]
    {x : X} (ho : ∀ z ≠ x, IsOpen {z}) (hx : ¬Selects .one x) :
    ∃ A : Set (Set ℕ), IsAlmostDisjointFamily A ∧
      HeightThree (OnePoint (PsiSpace A)) ∧ ¬FrechetUrysohnSpace (OnePoint (PsiSpace A)) ∧
      Represents X (OnePoint (PsiSpace A)) := by
  obtain ⟨A, ha, hm, hn, ⟨c⟩⟩ := large_code hx
  exact ⟨A, ha, HeightThree.of_family ha hm, hn, c.represents ho⟩

end TopologyByExample.Alpha.Companion
