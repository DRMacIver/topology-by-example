/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InfiniteChainExtension

/-!
# Neighbourhoods in an infinite-chain extension

Pulling back neighbourhoods by projection suffices at every old point.
At a chain point, one further open set imposes the lower bound on
the level and removes the old marked point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} [TopologicalSpace Z] [PreirreducibleSpace Z] (o : Z)

/-- The extra restriction at each point, trivial on the original space. -/
def window : Space o → Set (Space o) := Sum.elim (fun _ ↦ univ) (P o)

omit [TopologicalSpace Z] [PreirreducibleSpace Z] in
/-- Every point satisfies its own level restriction. -/
theorem mem_window (y : Space o) : y ∈ window o y := by
  rcases y with z | n
  · exact mem_univ _
  exact le_refl n

/-- The pullback of the old trace of an open set lies in that set. -/
theorem old_open_lift {U : Set (Space o)} (hu : IsOpen U) :
    proj o ⁻¹' (mu o ⁻¹' U) ⊆ U := by
  rintro (z | n) hz
  · exact hz
  exact ((isOpen_iff o).mp hu).full hz n

variable [CompactSpace Z]

/-- At an old point neighbourhoods pull back under projection. -/
theorem nhds_mu (z : Z) : 𝓝 (mu o z) = comap (proj o) (𝓝 z) := by
  refine le_antisymm (map_le_iff_le_comap.mp ((continuous_proj o).tendsto _)) ?_
  intro U hu
  obtain ⟨V, hv, ho, hz⟩ := mem_nhds_iff.mp hu
  exact mem_comap.mpr ⟨mu o ⁻¹' V, (ho.preimage (continuous_mu o)).mem_nhds hz,
    (old_open_lift o ho).trans hv⟩

variable [T1Space Z] [Nontrivial Z]

omit [CompactSpace Z] in
/-- Each level restriction defines an open set. -/
theorem isOpen_window (y : Space o) : IsOpen (window o y) := by
  rcases y with z | n
  · exact isOpen_univ
  exact isOpen_tail o n

omit [CompactSpace Z] [T1Space Z] [Nontrivial Z] in
/-- Open neighbourhoods are refined by pullbacks with the level restriction. -/
theorem refine_open (h : ClosedResiduals o) {U : Set (Space o)} (hu : IsOpen U)
    {y : Space o} (hy : y ∈ U) :
    ∃ V : Set Z, IsOpen V ∧ proj o y ∈ V ∧ proj o ⁻¹' V ∩ window o y ⊆ U := by
  rcases y with z | n
  · exact ⟨_, hu.preimage (continuous_mu o), hy, inter_subset_left.trans (old_open_lift o hu)⟩
  have ht := (isOpen_iff o).mp hu
  obtain ⟨hne, hc⟩ := ht.residual n hy
  refine ⟨mu o ⁻¹' U ∪ {o}, isClosed_compl_iff.mp (h _ ht.isOpen_trace hne hc),
    Or.inr rfl, ?_⟩
  rintro (z | m) ⟨hz, hw⟩
  · exact hz.resolve_right hw
  exact ht.upper hw hy

/-- A neighbourhood consists of a projection test and one level restriction. -/
theorem nhds_eq (h : ClosedResiduals o) (y : Space o) :
    𝓝 y = comap (proj o) (𝓝 (proj o y)) ⊓ 𝓟 (window o y) := by
  refine le_antisymm (le_inf (map_le_iff_le_comap.mp ((continuous_proj o).tendsto _))
    (le_principal_iff.mpr ((isOpen_window o y).mem_nhds (mem_window o y)))) ?_
  intro U hu
  obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp hu
  obtain ⟨W, hw, hp, hs⟩ := refine_open o h ho hy
  exact mem_of_superset (inter_mem_inf (preimage_mem_comap (hw.mem_nhds hp))
    (mem_principal_self _)) (hs.trans hv)

/-- The first countability test reduces to the seed space. -/
theorem firstCountable_iff (h : ClosedResiduals o) :
    FirstCountableTopology (Space o) ↔ FirstCountableTopology Z := by
  refine ⟨fun _ ↦ (isEmbedding_mu o).firstCountableTopology, fun _ ↦ ⟨fun y ↦ ?_⟩⟩
  rw [nhds_eq o h]
  infer_instance

/-- The second countability test reduces to the seed space. -/
theorem secondCountable_iff (h : ClosedResiduals o) :
    SecondCountableTopology (Space o) ↔ SecondCountableTopology Z := by
  refine ⟨fun _ ↦ (isEmbedding_mu o).secondCountableTopology, fun _ ↦ ?_⟩
  obtain ⟨B, hb, -, ht⟩ := exists_countable_basis Z
  have hw : (range (window o)).Countable := by
    refine ((countable_range (P o)).insert univ).mono ?_
    rintro _ ⟨z | n, rfl⟩
    · exact Or.inl rfl
    exact Or.inr ⟨n, rfl⟩
  let f (V : Set Z × Set (Space o)) := proj o ⁻¹' V.1 ∩ V.2
  refine IsTopologicalBasis.secondCountableTopology ?_ ((hb.prod hw).image f)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨⟨V, W⟩, ⟨hV, y, rfl⟩, rfl⟩
    exact ((ht.isOpen hV).preimage (continuous_proj o)).inter (isOpen_window o y)
  intro y U hy hu
  obtain ⟨V, hv, hp, hs⟩ := refine_open o h hu hy
  obtain ⟨W, hW, hyW, hWV⟩ := ht.exists_subset_of_mem_open hp hv
  exact ⟨_, ⟨⟨W, window o y⟩, ⟨hW, y, rfl⟩, rfl⟩, ⟨hyW, mem_window o y⟩,
    (inter_subset_inter_left _ (preimage_mono hWV)).trans hs⟩

end TopologyByExample.InfiniteChain
