/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableClopenExtension
public import TopologyByExample.Theorems.StoneCechRemainderCopies

/-!
# Closures of countable clopen-separated families

Countable clopen separation extends every subset of the discrete family to a
clopen of the ambient space. Its closure is therefore the full ultrafilter
compactification of the indexing set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X ι : Type*} [TopologicalSpace X]

/-- Every subset of a countable clopen-separated family is cut out by an ambient clopen. -/
theorem exists_clopen_trace [Countable ι] [Nonempty ι] (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) (S : Set ι) :
    ∃ C : Clopens X, f ⁻¹' (C : Set X) = S := by
  classical
  let L (i : ι) : Clopens X := if i ∈ S then U i else ⊥
  let R (i : ι) : Clopens X := if i ∈ S then ⊥ else U i
  have hd : Disjoint (⋃ i, (L i : Set X)) (⋃ j, (R j : Set X)) := by
    apply disjoint_iUnion_left.mpr
    intro i
    apply disjoint_iUnion_right.mpr
    intro j
    by_cases hi : i ∈ S
    · by_cases hj : j ∈ S
      · simp [R, hj]
      · have hij : i ≠ j := fun he ↦ hj (he ▸ hi)
        simpa only [L, R, ite_eq_left hi, ite_eq_right hj] using hU hij
    · simp [L, hi]
  obtain ⟨C, hLC, hRC⟩ := hS.indexed L R hd
  refine ⟨C, ?_⟩
  ext i
  constructor
  · intro hiC
    by_contra hi
    have hiR : f i ∈ R i := by simpa only [R, ite_eq_right hi] using hf i
    exact hRC (mem_iUnion.mpr ⟨i, hiR⟩) hiC
  · intro hi
    have hiL : f i ∈ L i := by simpa only [L, ite_eq_left hi] using hf i
    exact hLC (mem_iUnion.mpr ⟨i, hiL⟩)

variable [CompactSpace X] [T2Space X]

/-- The extended value belongs to a clopen exactly when its inverse image
belongs to the ultrafilter. -/
theorem extend_mem_clopen_iff (f : ι → X) (u : Ultrafilter ι) (C : Clopens X) :
    Ultrafilter.extend f u ∈ C ↔ f ⁻¹' (C : Set X) ∈ u := by
  have ht : Tendsto f (u : Filter ι) (𝓝 (Ultrafilter.extend f u)) :=
    ultrafilter_extend_eq_iff.mp rfl
  exact ⟨fun h ↦ ht (C.isOpen.mem_nhds h), fun h ↦ C.isClosed.mem_of_tendsto ht h⟩

/-- The extension of a countable clopen-separated family is a closed embedding. -/
theorem isClosedEmbedding_extend [Countable ι] [Nonempty ι] (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) :
    IsClosedEmbedding (Ultrafilter.extend f) := by
  apply (continuous_ultrafilter_extend f).isClosedEmbedding
  intro u v huv
  apply Ultrafilter.ext
  intro S
  obtain ⟨C, hC⟩ := exists_clopen_trace hS f U hf hU S
  rw [← hC, ← extend_mem_clopen_iff, ← extend_mem_clopen_iff, huv]

/-- The extension has exactly the closure of the original family's image as its range. -/
theorem range_extend_eq_closure (f : ι → X) : range (Ultrafilter.extend f) = closure (range f) := by
  apply Subset.antisymm
  · rintro _ ⟨u, rfl⟩
    have ht : Tendsto f (u : Filter ι) (𝓝 (Ultrafilter.extend f u)) :=
      ultrafilter_extend_eq_iff.mp rfl
    exact mem_closure_of_tendsto ht (Filter.Eventually.of_forall mem_range_self)
  · apply closure_minimal
    · rintro _ ⟨i, rfl⟩
      exact ⟨pure i, ultrafilter_extend_pure f i⟩
    · exact (isCompact_range (continuous_ultrafilter_extend f)).isClosed

/-- A countable clopen-separated family's closure is homeomorphic to its ultrafilter space. -/
def closureHomeomorph [Countable ι] [Nonempty ι] (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) :
    Ultrafilter ι ≃ₜ closure (range f) := by
  let g : Ultrafilter ι → closure (range f) := fun u ↦
    ⟨Ultrafilter.extend f u, (range_extend_eq_closure f) ▸ mem_range_self u⟩
  have hg : Continuous g := (continuous_ultrafilter_extend f).subtype_mk _
  have hi : Function.Injective g := fun u v h ↦
    (isClosedEmbedding_extend hS f U hf hU).injective (congrArg Subtype.val h)
  have hs : Function.Surjective g := by
    intro y
    have hy : y.val ∈ range (Ultrafilter.extend f) := by
      rw [range_extend_eq_closure]
      exact y.property
    obtain ⟨u, hu⟩ := hy
    exact ⟨u, Subtype.ext hu⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g ⟨hi, hs⟩) hg

/-- The closure identification agrees with the original family on principal ultrafilters. -/
@[simp] theorem closureHomeomorph_pure [Countable ι] [Nonempty ι] (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) (i : ι) :
    (closureHomeomorph hS f U hf hU (pure i)).val = f i := ultrafilter_extend_pure f i

end TopologyByExample.ClopenPatterns
