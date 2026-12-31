/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Avoid
public import TopologyByExample.Theorems.ChartDimension.Levels
import Mathlib.Tactic.FinCases

/-!
# A dimension bound from countable intersections of traces

Choose the first partition to have zero-dimensional projection. The
second one can avoid its slices over the intersection of the last two
traces. Consequently the last two traces are disjoint on the image of
the common part of the first two partitions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

variable {X J : Type*} [TopologicalSpace X] [NormalSpace X] [TopologicalSpace J]
    {p : X → J} {i : J → ℝ} {q : X → ℝ}

private theorem finish {A B Q : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hab : Disjoint A B) (hp : Continuous p) (hi : IsEmbedding i)
    (hc : IsClosed Q) (hd : Dense ((i ∘ p) '' Q)ᶜ)
    (hs : Disjoint Q (p ⁻¹' (closure (p '' A) ∩ closure (p '' B)))) :
    ∃ P, IsPartitionBetween P A B ∧ Disjoint P Q := by
  let Y := p '' Q
  let f (x : Q) : Y := ⟨p x.val, mem_image_of_mem p x.property⟩
  have hf : Continuous f := (hp.comp continuous_subtypeVal).subtype_mk _
  have he : IsEmbedding (i ∘ (Subtype.val : Y → J)) := hi.comp IsEmbedding.subtypeVal
  have hz : CoveringDimLe Y 0 := by
    apply zero_of_dense_compl he
    refine hd.mono (compl_subset_compl.mpr ?_)
    rintro _ ⟨⟨_, x, hx, rfl⟩, rfl⟩
    exact ⟨x, hx, rfl⟩
  refine avoid ha hb hab hc hz hf
    ((isClosed_closure (s := p '' A)).preimage continuous_subtypeVal)
    ((isClosed_closure (s := p '' B)).preimage continuous_subtypeVal) ?_
    (fun z hx ↦ subset_closure (mem_image_of_mem p hx))
    (fun z hx ↦ subset_closure (mem_image_of_mem p hx))
  refine disjoint_left.mpr ?_
  rintro ⟨_, x, hx, rfl⟩ hl hr
  exact disjoint_left.mp hs hx ⟨hl, hr⟩

/-- Three closed pairs can be separated with partitions having no
common point. The only global continuity needed is that of the
projection, not of the coordinates on its fibres. -/
theorem CountableTraces.partitions (h : CountableTraces p) (hp : Continuous p)
    (hi : IsEmbedding i) (hq : Coordinate p q) : Partitions X 2 := by
  intro A B hc
  let T := closure (p '' A 2) ∩ closure (p '' B 2)
  obtain ⟨ha, hb, hd⟩ := hc 2
  have ht : T.Countable := h ha hb hd
  obtain ⟨P, hP, hl, hr⟩ := h.level hi.injective hq (hc 0).1 (hc 0).2.1 (hc 0).2.2 ht
  let Z := P ∩ p ⁻¹' T
  have hz : IsClosed Z :=
    hP.1.inter ((isClosed_closure.inter isClosed_closure).preimage hp)
  have hz₀ : CoveringDimLe Z 0 := by
    have := hz.isClosedEmbedding_subtypeVal.normalSpace
    have := hi.t1Space
    refine zero_of_countable_range (hp.comp continuous_subtypeVal) (ht.mono ?_)
      (hq.restrict Z) (hr.mono (compl_subset_compl.mpr ?_))
    · rintro _ ⟨x, rfl⟩
      exact x.property.2
    rintro _ ⟨x, rfl⟩
    exact mem_image_of_mem q x.property
  obtain ⟨R, hR, hd'⟩ := avoid_zero (hc 1).1 (hc 1).2.1 (hc 1).2.2 hz hz₀
  obtain ⟨S, hS, he⟩ := finish ha hb hd hp hi (hP.1.inter hR.1)
    (hl.mono (compl_subset_compl.mpr (image_mono inter_subset_left)))
    (disjoint_left.mpr fun _ hx ht ↦ disjoint_left.mp hd' hx.2 ⟨hx.1, ht⟩)
  refine ⟨![P, R, S], fun j ↦ ?_, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · fin_cases j
    exacts [hP, hR, hS]
  exact disjoint_left.mp he (mem_iInter.mp hx 2)
    ⟨mem_iInter.mp hx 0, mem_iInter.mp hx 1⟩

/-- A normal space projecting continuously to a subspace of the real
line has covering dimension at most two if each fibre embeds in the
line and disjoint closed sets have countably intersecting traces. -/
theorem CountableTraces.dimension (h : CountableTraces p) (hp : Continuous p)
    (hi : IsEmbedding i) (hq : Coordinate p q) : CoveringDimLe X 2 :=
  (h.partitions hp hi hq).coveringDimLe

end TopologyByExample.ChartDimension
