/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Bridge.CorsonFamily
public import TopologyByExample.Forcing.Internal.Bridge.Indices
public import TopologyByExample.Forcing.Internal.Bridge.Separation
public import TopologyByExample.Forcing.Internal.Paracompact

/-!
# Interpreting the Corson condition in the full universe

The pair criterion is used only under the compact Hausdorff hypotheses.
Both families of sets use a common index type.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.UniverseCode

open Set Internal

variable {α ι : Type} [TopologicalSpace α] {X I : ZFSet.{0}} (c : UniverseCode α X)
  (d : UniverseCode ι I)

/-- The internal family separates and has countable support in exactly the required sense. -/
theorem corsonFamily_iff {F U : ι → Set α} :
    CorsonFamily univ X c.opens I (d.graph c.pow F) (d.graph c.pow U) ↔
      SeparatingFamily F U := by
  simp only [CorsonFamily, d.all_iff, d.apply_graph, c.pow_enc, c.closed_iff, c.mem_opens,
    c.subsetCode_subset_iff, c.all_iff, d.ex_pow, d.isCountable_iff, c.enc_mem, d.enc_mem,
    countable_support_iff, ne_eq, c.inj.eq_iff, d.ex_iff, SeparatingFamily]

/-- The pair criterion recovers the Σ-product definition on compact Hausdorff spaces. -/
theorem hasCorsonFamily_iff [CompactSpace α] [T2Space α] :
    HasCorsonFamily univ X c.opens ↔ CorsonCompactSpace α := by
  have he : CorsonCompactSpace α ↔
      ∃ (ι : Type) (F U : ι → Set α), SeparatingFamily F U :=
    ⟨separatingFamily_of_corson, fun ⟨_, _, _, h⟩ ↦ h.corson⟩
  rw [he, HasCorsonFamily]
  apply exists_type_iff
  intro ι I d
  simp only [d.ex_maps c.pow, c.corsonFamily_iff d]

end TopologyByExample.Forcing.UniverseCode
