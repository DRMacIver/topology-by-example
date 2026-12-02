/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanDouwenSequences
public import TopologyByExample.Theorems.MADPartition
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.SierpinskiContinuum
public import TopologyByExample.Theorems.Compactness

/-!
# Further properties of van Douwen's compact space

Unique sequential limits preclude first countability in this non-Hausdorff
space. Two complementary positive sets are dense and hence connected, giving
a nondegenerate connected partition. Countability supplies the existing path
and sequential-compactness consequences.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology

namespace TopologyByExample.VanDouwen

open MADSlicing

/-- A first-countable space with unique sequential limits is Hausdorff. -/
theorem t2Space_of_unique_sequential_limits {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X]
    (h : ∀ (u : ℕ → X) (x y : X), Tendsto u atTop (𝓝 x) → Tendsto u atTop (𝓝 y) → x = y) :
    T2Space X := by
  apply t2_iff_nhds.mpr
  intro x y hxy
  let : NeBot (𝓝 x ⊓ 𝓝 y) := hxy
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝 x ⊓ 𝓝 y)
  exact h u x y (hu.mono_right inf_le_left) (hu.mono_right inf_le_right)

/-- The infinite hyperconnected space is not Hausdorff. -/
theorem not_t2Space (d : LabelledFamily) : ¬T2Space (Space d) := by
  intro h
  let : T2Space (Space d) := h
  have : Subsingleton (Space d) := subsingleton_of_preirreducibleSpace_of_t2Space
  exact _root_.not_finite (Space d)

/-- Van Douwen's space is not first countable. -/
theorem not_firstCountableTopology (d : LabelledFamily) : ¬FirstCountableTopology (Space d) := by
  intro h
  let : FirstCountableTopology (Space d) := h
  exact not_t2Space d (t2Space_of_unique_sequential_limits
    (fun _ _ _ hx hy ↦ unique_sequential_limits d hx hy))

/-- Every positive set is dense. -/
theorem dense_of_positive (d : LabelledFamily) {S : Set (Space d)}
    (hS : Positive d.family S) : Dense S := by
  intro x
  obtain ⟨A, hA⟩ := (d.captures x S (subset_univ S) hS).nonempty
  obtain ⟨f, _, hf, ht⟩ := exists_injective_sequence_of_supported d hA.1.1 hA.2
  have hlim : Tendsto f atTop (𝓝 x) := by simpa only [hA.1.2] using ht
  exact mem_closure_of_tendsto hlim (Eventually.of_forall hf)

/-- Positive sets are preconnected in the generated topology. -/
theorem isPreconnected_of_positive (d : LabelledFamily) {S : Set (Space d)}
    (hS : Positive d.family S) : IsPreconnected S := by
  apply IsPreirreducible.isPreconnected
  rw [← isPreirreducible_iff_closure, (dense_of_positive d hS).closure_eq]
  exact PreirreducibleSpace.isPreirreducible_univ

/-- Two complementary positive sets give a partition into nondegenerate connected sets. -/
theorem not_biconnectedSpace (d : LabelledFamily) : ¬BiconnectedSpace (Space d) := by
  obtain ⟨S, hS, hSc⟩ := exists_positive_compl d.maximal.toIsAlmostDisjointFamily d.infinite
  exact not_biconnectedSpace_of_partition
    (isPreconnected_of_positive d hS) (isPreconnected_of_positive d hSc)
    disjoint_compl_right (union_compl_self S)
    (fun h ↦ hS.infinite h.finite) (fun h ↦ hSc.infinite h.finite)

/-- Countability and compactness give sequential compactness. -/
theorem seqCompactSpace (d : LabelledFamily) : SeqCompactSpace (Space d) :=
  seqCompactSpace_of_compactSpace_of_countable

/-- All paths in the countable T1 space are constant. -/
theorem pathComponent_eq_singleton (d : LabelledFamily) (x : Space d) : pathComponent x = {x} :=
  pathComponent_eq_singleton_of_countable x

end TopologyByExample.VanDouwen
