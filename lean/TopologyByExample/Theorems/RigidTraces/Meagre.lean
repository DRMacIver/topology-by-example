/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Normal
public import TopologyByExample.Theorems.DiscreteCovers

/-!
# Meagre sets and countable covers by discrete subspaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {e : Y → X}

/-- For any embedded subspace, ambient meagreness in a nodec space
already gives a countable cover by closed discrete subspaces. -/
theorem sigma_of_meagre (hn : NodecSpace X) (he : IsEmbedding e) (hm : IsMeagre (range e)) :
    SigmaClosedDiscreteSpace Y := by
  obtain ⟨T, ht, hc, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  obtain ⟨D, hD⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  have hd (n) : IsNowhereDense (D n) := by
    have hm : D n ∈ insert ∅ T := hD.symm ▸ mem_range_self _
    rcases hm with h | h
    · rw [h]
      simp [IsNowhereDense]
    exact ht _ h
  refine ⟨fun n ↦ e ⁻¹' D n, eq_univ_of_forall fun y ↦ ?_,
    fun n ↦ ⟨(hn _ (hd n)).preimage he.continuous,
      (NodecSpace.iff_discrete.mp hn _ (hd n)).preimage he.continuous.continuousOn he.injective⟩⟩
  obtain ⟨V, hv, hy⟩ := hs (mem_range_self y)
  obtain ⟨n, rfl⟩ := (hD ▸ mem_insert_of_mem ∅ hv : V ∈ range D)
  exact mem_iUnion.mpr ⟨n, hy⟩

/-- In the absence of isolated points the converse holds even if the
discrete pieces were not assumed closed. -/
theorem sigma_tests [TDSpace X] (hn : NodecSpace X) (hi : ¬ HasIsolatedPoint X)
    (he : IsEmbedding e) :
    List.TFAE [IsMeagre (range e), SigmaClosedDiscreteSpace Y, SigmaDiscreteSpace Y] := by
  tfae_have 1 → 2 := sigma_of_meagre hn he
  tfae_have 2 → 3 := fun _ ↦ SigmaClosedDiscreteSpace.sigmaDiscrete
  tfae_have 3 → 1 := by
    intro h
    obtain ⟨D, hc, hd⟩ := h.out
    rw [← image_univ, ← hc, image_iUnion]
    exact isMeagre_iUnion fun n ↦ (TDSpace.nowhereDense_of_discrete
      ((hd n).image he.isInducing) fun x _ hx ↦ hi ⟨x, hx⟩).isMeagre
  tfae_finish

/-- A normal Borel subspace in the full refinement is σ-closed-discrete. -/
theorem normal_sigma {A : Set Full} [NormalSpace A]
    (ha : @MeasurableSet _ (borel Full) A) : SigmaClosedDiscreteSpace A := by
  apply sigma_of_meagre (nodec dense_univ) (IsEmbedding.subtypeVal (p := (· ∈ A)))
  rw [Subtype.range_val]
  exact meagre_of_normal ha

/-- Nonmeagre Borel sets contain large closed discrete sets, and Borel
subsets of normal subspaces are meagre. -/
theorem normal_category :
    (∀ A : Set Full, @MeasurableSet _ (borel Full) A → ¬ IsMeagre A →
      ∃ K ⊆ A, IsClosed K ∧ IsDiscrete K ∧ Cardinal.mk K = Cardinal.continuum) ∧
    ∀ A : Set Full, NormalSpace A →
      (∀ B ⊆ A, @MeasurableSet _ (borel Full) B → IsMeagre B) ∧
      (@MeasurableSet _ (borel Full) A → SigmaClosedDiscreteSpace A) := by
  refine ⟨fun A ha hn ↦
    thin_discrete ((borel_nodec (nodec dense_univ) A).mpr ha) hn, fun A _ ↦ ⟨?_, normal_sigma⟩⟩
  intro B hs hb
  refine inner_meagre (IsEmbedding.subtypeVal (p := (· ∈ A))) ?_
    ((borel_nodec (nodec dense_univ) B).mpr hb)
  rwa [Subtype.range_val]

end TopologyByExample.RigidTraces
