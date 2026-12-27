/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.RigidTreeAttachment
import TopologyByExample.Spaces.DoubleArrow
import Mathlib.Topology.Compactness.SigmaCompact

/-!
# A rigid perfectly normal space that is not submetrizable

Attach a dense open copy of the countable rigid tree of finite sequences to the double arrow space.
The result is rigid. It is a zero-dimensional σ-compact Hausdorff space, hence normal, and its
closed sets are countable intersections of open sets, because this holds in the double arrow space
and only countably many points were added. The double arrow space is compact and not metrizable, so
it has no coarser metrizable topology, and this carries over to the larger space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RigidArrow

open FrontierMined RigidTreeAttachment

private instance : Nonempty DoubleArrow := ⟨DoubleArrow.upper 0 zero_lt_one⟩

private abbrev X : Type := Space DoubleArrow

private instance : Countable Tree := RigidTreeLayer.countableX

private theorem normalSpace : NormalSpace X := inferInstance

private theorem perfectlyNormalSpace : PerfectlyNormalSpace X where
  toNormalSpace := normalSpace
  closed_gdelta C hC := by
    have h1 : IsGδ (Space.base ⁻¹' C : Set DoubleArrow) := (hC.preimage continuous_base).isGδ
    obtain ⟨U, hU, hCU⟩ := h1.eq_iInter_nat
    have h2 : C = (⋂ n, (proj ⁻¹' U n ∪ range (Space.tree : Tree → X))) ∩
        ⋂ t : {t : Tree // Space.tree t ∉ C}, ({Space.tree t.val} : Set X)ᶜ := by
      ext x
      rcases x with z | t
      · have h3 : z ∈ (Space.base ⁻¹' C : Set DoubleArrow) ↔ ∀ n, z ∈ U n := by
          rw [hCU, mem_iInter]
        refine ⟨fun hz ↦ ⟨mem_iInter.mpr fun n ↦ .inl (h3.mp hz n), mem_iInter.mpr fun t h ↦ ?_⟩,
          fun hz ↦ h3.mpr fun n ↦ ?_⟩
        · cases h
        · rcases mem_iInter.mp hz.1 n with h | ⟨t, h⟩
          · exact h
          · cases h
      · refine ⟨fun ht ↦ ⟨mem_iInter.mpr fun n ↦ .inr ⟨t, rfl⟩, mem_iInter.mpr fun t' h ↦ ?_⟩,
          fun ht ↦ ?_⟩
        · exact t'.property (mem_singleton_iff.mp h ▸ ht)
        · by_contra h
          exact mem_iInter.mp ht.2 ⟨t, h⟩ rfl
    rw [h2]
    exact (IsGδ.iInter_of_isOpen fun n ↦ ((hU n).preimage continuous_proj).union
      tree_openEmbedding.isOpen_range).inter
        (.iInter_of_isOpen fun _ ↦ isOpen_compl_singleton)

private theorem not_submetrizableSpace : ¬ SubmetrizableSpace X := by
  intro h
  obtain ⟨t, hle, ht⟩ := h.exists_metrizable_le
  refine DoubleArrow.not_metrizableSpace ?_
  have h1 : Continuous[_, t] (Space.base : DoubleArrow → X) :=
    continuous_le_rng hle continuous_base
  exact (@Continuous.isClosedEmbedding _ _ _ t _ _ _ h1 fun _ _ h ↦ Space.base.inj h
    ).isEmbedding.metrizableSpace

/-- There is a rigid perfectly normal space without a coarser metrizable topology. -/
public theorem op10608 : Curated100Frontier10608 :=
  ⟨X, inferInstance, perfectlyNormalSpace, inferInstance, not_submetrizableSpace⟩

end TopologyByExample.OpenProblems.Resolved.RigidArrow
