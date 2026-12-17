/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.SparseTwin085
import TopologyByExample.Theorems.TinyBundle010
import TopologyByExample.Theorems.TinyBundle036

/-!
# The sequentially compact Tychonoff corkscrew

The isolated points are dense and approach the upper ideal end along a sequence. Every
neighbourhood of that end contains a whole closed noncompact deleted square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6009

open Set Topology Filter TopologicalSpace RegularNotCompletelyRegular.SquareCorkscrew
open scoped _root_.OnePoint

theorem scatteredSpace : ScatteredSpace Corkscrew := by
  have : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  have : ScatteredSpace Plank := ScatteredSpace.of_injective Subtype.val_injective
    continuous_subtypeVal
  exact gluing.scatteredSpace

private theorem plank_not_compact : ¬ IsCompact (univ : Set Plank) := by
  intro h
  have hc := (h.image continuous_subtypeVal).isClosed
  let f : OnePoint OmegaOne → OnePoint OmegaOne × OnePoint OmegaOne := fun a ↦ (a, ∞)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  have hs : range ((↑) : OmegaOne → OnePoint OmegaOne) ⊆
      f ⁻¹' (Subtype.val '' (univ : Set Plank)) := by
    rintro _ ⟨a, rfl⟩
    exact ⟨Plank.top a, trivial, rfl⟩
  obtain ⟨z, _, hz⟩ := closure_minimal hs (hc.preimage hf)
    (OnePoint.denseRange_coe (∞ : OnePoint OmegaOne))
  exact z.property hz

private theorem pos_no_compact : ¬∃ K : Set Corkscrew, IsCompact K ∧ K ∈ 𝓝 .pos := by
  rintro ⟨K, hk, hm⟩
  obtain ⟨U, hs, ho, hu⟩ := mem_nhds_iff.mp hm
  obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp ho).2.2 hu
  have hpre : gluing.chart N ⁻¹' K = univ := eq_univ_of_forall fun y ↦ hs (hN N le_rfl y)
  exact plank_not_compact (hpre ▸ (gluing.closedEmbedding_chart N).isCompact_preimage hk)

private theorem isolated (n : ℤ) :
    IsOpen ({gluing.chart n (Plank.pt ⊥ ⊥)} : Set Corkscrew) := by
  have ho : IsOpen ({((⊥ : OmegaOne) : OnePoint OmegaOne)} : Set (OnePoint OmegaOne)) := by
    simpa using OnePoint.isOpen_image_coe.mpr (OmegaOne.isOpen_Iic ⊥)
  have hp : IsOpen ({Plank.pt ⊥ ⊥} : Set Plank) := by
    have he : ({Plank.pt ⊥ ⊥} : Set Plank) = Subtype.val ⁻¹'
        ({((⊥ : OmegaOne) : OnePoint OmegaOne)} ×ˢ {((⊥ : OmegaOne) : OnePoint OmegaOne)}) :=
      Set.ext fun _ ↦ ⟨fun h ↦ (show _ = Plank.pt ⊥ ⊥ from h) ▸ ⟨rfl, rfl⟩,
        fun h ↦ Subtype.ext (Prod.ext h.1 h.2)⟩
    rw [he]
    exact (ho.prod ho).preimage continuous_subtypeVal
  rw [← image_singleton (f := gluing.chart n) (a := Plank.pt ⊥ ⊥)]
  exact gluing.isOpen_chart_image hp
    (disjoint_singleton_left.mpr (OnePoint.coe_ne_infty _))
    (disjoint_singleton_left.mpr (OnePoint.coe_ne_infty _)) n

/-- The compact-open topology does not make the homeomorphisms a topological group. -/
theorem not_compactOpenHomeoGroup :
    ¬ CompactOpenHomeoGroup Corkscrew := by
  have := scatteredSpace
  refine HomeoGroups.not_compactOpenHomeoGroup_of_isolated_limit ?_ .pos pos_no_compact ?_
  · rw [dense_iff_inter_open]
    intro U hU ne
    obtain ⟨x, hx, W, hw, hs⟩ := ScatteredSpace.exists_isolated ne
    refine ⟨x, hx, ?_⟩
    change IsOpen ({x} : Set Corkscrew)
    apply isOpen_iff_mem_nhds.mpr
    rintro y (rfl : y = x)
    exact mem_of_superset (inter_mem hw (hU.mem_nhds hx)) hs
  · intro U ho hu
    obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp ho).2.2 hu
    refine ⟨fun n ↦ gluing.chart ((n : ℤ) + N) (Plank.pt ⊥ ⊥),
      fun n ↦ ⟨hN _ (by omega) _, isolated _⟩, ?_⟩
    apply (gluing.tendsto_pos fun _ ↦ Plank.pt ⊥ ⊥).comp
      (f := fun n : ℕ ↦ (n : ℤ) + N)
    refine tendsto_atTop.mpr fun b ↦ eventually_atTop.mpr ⟨(b - N).toNat, ?_⟩
    exact fun i hi ↦ by omega

end TopologyByExample.OpenProblems.Solutions.TbeOp6009
