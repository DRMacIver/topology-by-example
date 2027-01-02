/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Topology.Compactification.StoneCech

/-!
# A test for βℕ using just one sequence

For a compact Hausdorff space the existence of a copy of βℕ is equivalent
to separation of the two sides of every partition of one sequence. The
formulation on the right of `containsBetaNat_iff` has no quantifier over
ultrafilters and is particularly useful in forcing extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.Internal

open Set Topology Filter

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

private theorem extend_mem_closure {f : ℕ → X} {u : Ultrafilter ℕ} {A : Set ℕ} (h : A ∈ u) :
    Ultrafilter.extend f u ∈ closure (f '' A) := by
  have ht : Tendsto f (u : Filter ℕ) (𝓝 (Ultrafilter.extend f u)) :=
    ultrafilter_extend_eq_iff.mp rfl
  exact mem_closure_of_tendsto ht (mem_of_superset h fun n hn ↦ mem_image_of_mem f hn)

/-- A compact Hausdorff space contains βℕ just when the two sides of
every partition of one sequence have disjoint closures. -/
theorem containsBetaNat_iff : ContainsBetaNat X ↔
    ∃ f : ℕ → X, ∀ A : Set ℕ, Disjoint (closure (f '' A)) (closure (f '' Aᶜ)) := by
  constructor
  · rintro ⟨e, he⟩
    have hc := he.continuous.isClosedEmbedding he.injective
    let f (n : ℕ) := e (pure n)
    have hs (A : Set ℕ) : closure (f '' A) ⊆ e '' {u : Ultrafilter ℕ | A ∈ u} := by
      apply closure_minimal _ (hc.isClosedMap _ (ultrafilter_isClosed_basic A))
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨pure n, Ultrafilter.mem_pure.mpr hn, rfl⟩
    refine ⟨f, fun A ↦ Disjoint.mono (hs A) (hs Aᶜ) ?_⟩
    exact disjoint_image_of_injective he.injective
      (Set.disjoint_left.mpr fun _ hu hc ↦ (Ultrafilter.compl_mem_iff_notMem.mp hc) hu)
  · rintro ⟨f, hs⟩
    have h {u v : Ultrafilter ℕ} (he : Ultrafilter.extend f u = Ultrafilter.extend f v)
        {A : Set ℕ} (ha : A ∈ u) : A ∈ v := by
      by_contra hn
      exact disjoint_left.mp (hs A) (extend_mem_closure ha)
        (he.symm ▸ extend_mem_closure (Ultrafilter.compl_mem_iff_notMem.mpr hn))
    refine ⟨Ultrafilter.extend f,
      ((continuous_ultrafilter_extend f).isClosedEmbedding ?_).isEmbedding⟩
    exact fun _ _ he ↦ Ultrafilter.ext fun _ ↦ ⟨h he, h he.symm⟩

end TopologyByExample.Forcing.Internal
