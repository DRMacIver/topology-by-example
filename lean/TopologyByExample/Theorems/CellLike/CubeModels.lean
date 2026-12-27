/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Compactum
public import TopologyByExample.Theorems.CellLike.LimitSubset
public import Mathlib.Data.Nat.Pairing

/-!
# Hilbert cube models of the stages

Embed each compact metrizable space in the sequence in its
own cube. The product of these cubes continuously injects
into one Hilbert cube by a pairing of the coordinates.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set SequentialInverseLimit Topology TopologicalSpace

namespace Inverse

variable {X : ℕ → Type*} [∀ i, TopologicalSpace (X i)]
  (f : ∀ i, C(X (i + 1), X i))

/-- Enumerate the coordinates of a sequence of cubes in a single cube. -/
def flatten (z : ℕ → Cube) : Cube := fun k ↦ z k.unpair.1 k.unpair.2

theorem continuous_flatten : Continuous flatten :=
  continuous_pi fun k ↦ (continuous_apply k.unpair.2).comp (continuous_apply k.unpair.1)

theorem injective_flatten : Injective flatten := by
  intro x y h
  funext i j
  simpa [flatten] using congrFun h (Nat.pair i j)

/-- Embeddings of all the stages into the Hilbert cube. -/
structure Models (X : ℕ → Type*) [∀ i, TopologicalSpace (X i)] where
  /-- One embedding at each stage. -/
  e : ∀ i, X i → Cube
  embedding : ∀ i, IsEmbedding (e i)

namespace Models

theorem exists_models (X : ℕ → Type*) [∀ i, TopologicalSpace (X i)]
    [∀ i, CompactSpace (X i)] [∀ i, MetrizableSpace (X i)] :
    Nonempty (Models X) := by
  have h (i) : ∃ e : X i → Cube, IsEmbedding e := by
    let := metrizableSpaceMetric (X i)
    exact Metric.PiNatEmbed.exists_embedding_to_hilbert_cube
  choose e he using h
  exact ⟨⟨e, he⟩⟩

variable (M : Models X) (S : ∀ i, Set (X i))

/-- The cube coordinates of threads in the prescribed subsets. -/
def coordinates (x : threads f S) (i : ℕ) : Cube := M.e i (x.val.val i)

theorem continuous_coordinates : Continuous (M.coordinates f S) :=
  continuous_pi fun i ↦ (M.embedding i).continuous.comp
    ((projection f i).continuous.comp continuous_subtypeVal)

theorem injective_coordinates : Injective (M.coordinates f S) :=
  fun _ _ h ↦ Subtype.ext (Subtype.ext (funext fun i ↦
    (M.embedding i).injective (congrFun h i)))

end Models

end Inverse

end TopologyByExample.CellLike
