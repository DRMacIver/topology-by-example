/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PartialLabels
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.CompleteMetrizable
import TopologyByExample.Theorems.Category

/-!
# Baire property of the partial label quotient

The sequences without blanks form a dense subspace carrying the product
topology of countably many copies of the discrete label set. This product
is completely metrizable even for uncountably many choices of label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.PartialLabels

variable {G : Type*}

private def full (f : ℕ → G) : Total G :=
  ⟨fun n ↦ some (f n), 0, f 0, rfl⟩

private theorem full_inducing [TopologicalSpace G] [DiscreteTopology G] :
    IsInducing (full (G := G)) := by
  have hp (n : ℕ) (a : G) : full ⁻¹' slice n a = (fun f : ℕ → G ↦ f n) ⁻¹' {a} := by
    ext f
    simp [full, slice]
  refine ⟨le_antisymm (continuous_iff_le_induced.mp ?_) ?_⟩
  · apply (continuous_generateFrom_iff (b := {s | ∃ n a, s = slice n a})).mpr
    rintro _ ⟨n, a, rfl⟩
    rw [hp]
    exact (isOpen_discrete _).preimage (continuous_apply n)
  · let : TopologicalSpace (ℕ → G) := induced full inferInstance
    refine le_iInf fun n ↦ continuous_iff_le_induced.mp (continuous_discrete_rng.mpr ?_)
    exact fun a ↦ isOpen_induced_iff.mpr ⟨slice n a, open_slice n a, hp n a⟩

private theorem full_dense [One G] : DenseRange (full (G := G)) := by
  intro x
  let f : ℕ → G := fun n ↦ (x.val n).getD 1
  apply closure_mono (singleton_subset_iff.mpr (mem_range_self f))
  rw [← specializes_iff_mem_closure, specializes_iff_pure, nhds_generateFrom]
  refine le_iInf₂ fun s hs ↦ le_principal_iff.mpr (mem_pure.mpr ?_)
  obtain ⟨hx, n, a, rfl⟩ := hs
  change x.val n = some a at hx
  change some ((x.val n).getD 1) = some a
  simp [hx]

/-- The Baire property passes from the fully labelled sequences to the
total space by density and then to its orbit space by the open projection. -/
theorem baire [Group G] : BaireSpace (Space G) := by
  let : TopologicalSpace G := ⊥
  have : DiscreteTopology G := ⟨rfl⟩
  have : BaireSpace (Total G) := baireSpace_of_isInducing_of_denseRange full_inducing full_dense
  exact quotient_covering.isOpenQuotientMap.baireSpace

end TopologyByExample.PartialLabels
