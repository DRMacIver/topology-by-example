/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.PartialCover
import all TopologyByExample.Theorems.Transversal.FullCover

/-!
# Testing on countable or closed separable subspaces

For a hereditary dichotomy it suffices to find, around each countable
matrix, countably many test spaces covering all convergent subsets
modulo finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal

/-- On each countable support containing x, countably many subspaces
with property P at x suffice to absorb the converging sets. -/
def CoversConvergence {X : Type*} [TopologicalSpace X] (P : Set X → Prop) : Prop :=
  ∀ (x : X) (D : Set X), D.Countable → x ∈ D →
    ∃ K : ℕ → Set X, AbsorbsOn x D K ∧ ∀ n, x ∈ K n ∧ P (K n)

variable {X : Type*} [TopologicalSpace X] {P : Set X → Prop}

/-- Testing the full dichotomy on a class of subspaces. -/
theorem CoversConvergence.full (h : CoversConvergence P) :
    FullTransversalDichotomy X ↔ ∀ K : Set X, P K → FullTransversalDichotomy K := by
  refine ⟨fun ht _ _ ↦ ht.of_embedding IsEmbedding.subtypeVal, fun hk ↦ ⟨?_⟩⟩
  intro x
  apply fullAt_of_cover
  intro D hd hx
  obtain ⟨K, hc, hp⟩ := h x D hd hx
  exact ⟨K, hc, fun n ↦ ⟨(hp n).1, (hk _ (hp n).2).out _⟩⟩

/-- Testing the partial dichotomy on the same class. -/
theorem CoversConvergence.partialDichotomy (h : CoversConvergence P) :
    PartialTransversalDichotomy X ↔ ∀ K : Set X, P K → PartialTransversalDichotomy K := by
  refine ⟨fun ht _ _ ↦ ht.of_embedding IsEmbedding.subtypeVal, fun hk ↦ ⟨?_⟩⟩
  intro x
  apply partialAt_of_cover
  intro D hd hx
  obtain ⟨K, hc, hp⟩ := h x D hd hx
  exact ⟨K, hc, fun n ↦ ⟨(hp n).1, (hk _ (hp n).2).out _⟩⟩

/-- A single subspace per support suffices. -/
theorem coversConvergence_of_superset
    (h : ∀ D : Set X, D.Countable → ∃ K, D ⊆ K ∧ P K) : CoversConvergence P := by
  intro x D hd hx
  obtain ⟨K, hk, hp⟩ := h D hd
  refine ⟨fun _ ↦ K, fun A ha _ ↦ ⟨0, ?_⟩, fun _ ↦ ⟨hk hx, hp⟩⟩
  exact finite_empty.subset fun _ hz ↦ (hz.2 (hk (ha hz.1))).elim

/-- Either dichotomy is determined by countable subspaces. -/
theorem countable : CoversConvergence (X := X) (fun K ↦ K.Countable) :=
  coversConvergence_of_superset fun D hd ↦ ⟨D, Subset.rfl, hd⟩

/-- One may equally test just the closed separable subspaces. -/
theorem closed_separable : CoversConvergence (X := X) (fun K ↦ IsClosed K ∧ SeparableSpace K) := by
  apply coversConvergence_of_superset
  intro D hd
  have := hd.to_subtype
  exact ⟨closure D, subset_closure, isClosed_closure,
    ((denseRange_inclusion_iff (subset_closure (s := D))).mpr Subset.rfl).separableSpace'⟩

end TopologyByExample.Alpha.Transversal
