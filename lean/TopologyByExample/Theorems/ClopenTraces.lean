/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.FunctionallyCountable
public import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.FiniteClopenFamilies
import TopologyByExample.Theorems.LeafBundle015
import TopologyByExample.Theorems.TinyBundle045
import TopologyByExample.Theorems.ClopenSeparators

/-!
# Traces of clopen sets on sequences

With only countably many clopens, no sequence can have every split separated by
disjoint zero sets in a strongly zero-dimensional space. If a perfectly normal T₁
image fails countable compactness, a closed discrete sequence supplies such splits.
In an F-space in the zero-set sense even a sequence of disjoint nonempty cozero
sets suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountablyManyClopenSets

open ZeroSets

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [CountablyManyClopenSets X]

private theorem not_all_traces (x : ℕ → X)
    (h : ∀ S : Set ℕ, ∃ U : Set X, IsClopen U ∧ x ⁻¹' U = S) : False := by
  have : Nonempty {U : Set X // IsClopen U} := ⟨⟨∅, isClopen_empty⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat {U : Set X // IsClopen U}
  refine cantor_surjective (fun n ↦ x ⁻¹' (e n).val) fun S ↦ ?_
  obtain ⟨U, hu, ht⟩ := h S
  obtain ⟨k, hk⟩ := he ⟨U, hu⟩
  refine ⟨k, ?_⟩
  change x ⁻¹' (e k).val = S
  rw [hk]
  exact ht

section StronglyZeroDimensional

variable [StronglyZeroDimensionalSpace X]

/-- Images in perfectly normal T₁ spaces are countably compact. -/
theorem countablyCompact_image [PerfectlyNormalSpace Y] [T1Space Y]
    {f : X → Y} (hf : Continuous f) : IsCountablyCompact (range f) := by
  apply isCountablyCompact_iff_countablyCompactSpace.mpr
  by_contra hn
  obtain ⟨y, hy⟩ := exists_isClosedEmbedding_nat_of_not_countablyCompact hn
  have hz (S : Set ℕ) : IsZeroSet (rangeFactorization f ⁻¹' (y '' S)) :=
    (isZeroSet_of_closed_perfectlyNormal
      (hy.isClosedMap S (isClosed_discrete _))).preimage hf.rangeFactorization
  choose x hx using fun n ↦ rangeFactorization_surjective (f := f) (y n)
  refine not_all_traces x fun S ↦
    StronglyZeroDimensionalSpace.exists_clopen_trace (hz S) (hz Sᶜ) ?_ ?_ ?_
  · exact ((disjoint_image_iff hy.injective).mpr disjoint_compl_right).preimage _
  · exact fun n hn ↦ ⟨n, hn, (hx n).symm⟩
  · exact fun n hn ↦ ⟨n, hn, (hx n).symm⟩

/-- Strong zero-dimensionality and countably many clopens force pseudocompactness. -/
theorem pseudocompact : PseudocompactSpace X := by
  refine ⟨fun f ↦ ?_⟩
  have hc := (countablyCompact_image f.continuous).isCompact
  exact ⟨hc.bddAbove, hc.bddBelow⟩

variable [ZeroSetFSpace X]

private theorem finite_image_of_completelyRegular [CompletelyRegularSpace Y] [T2Space Y]
    {f : X → Y} (hf : Continuous f) : (range f).Finite := by
  by_contra hi
  obtain ⟨x, hx⟩ := ZeroSetFSpace.exists_separated_sequence hf hi
  exact not_all_traces x hx

/-- Every perfectly normal Hausdorff image is finite under the zero-set F-space condition. -/
theorem finite_image [PerfectlyNormalSpace Y] [T2Space Y] {f : X → Y} (hf : Continuous f) :
    (range f).Finite :=
  finite_image_of_completelyRegular hf

/-- In particular every cozero set is closed. -/
theorem basicallyDisconnected : BasicallyDisconnectedSpace X :=
  basicallyDisconnected_of_finite_real_images fun _ hf ↦ finite_image hf

end StronglyZeroDimensional

variable [BasicallyDisconnectedSpace X]

/-- Basic disconnectedness gives both separation hypotheses for finite images. -/
theorem functionallyCountable_of_basicallyDisconnected : FunctionallyCountable X := by
  have : StronglyZeroDimensionalSpace X := stronglyZeroDimensional_of_basicallyDisconnected
  have : ZeroSetFSpace X := basicallyDisconnected_zeroSetF
  exact fun _ hf ↦ (finite_image hf).countable

/-- The image recording membership in all clopens is finite, so the clopen algebra is finite. -/
theorem finite_clopens : {U : Set X | IsClopen U}.Finite := by
  have : StronglyZeroDimensionalSpace X := stronglyZeroDimensional_of_basicallyDisconnected
  have : ZeroSetFSpace X := basicallyDisconnected_zeroSetF
  exact PointwiseFunctionSpace.finite_clopens_of_finite_clopenImage
    (finite_image_of_completelyRegular (PointwiseFunctionSpace.toClopenImage X).continuous)

/-- The intersection of the clopen neighbourhoods of each point is an open component. -/
theorem openComponents : LocalHomotopy.OpenComponents X := by
  apply LocalHomotopy.components_iff.mpr
  apply isOpen_connectedComponent_of_finite_clopens
  exact fun _ ↦ ⟨univ, Filter.univ_mem, fun _ _ h ↦
    finite_clopens.subset fun A ha ↦ (h A ha).1⟩

end TopologyByExample.CountablyManyClopenSets
