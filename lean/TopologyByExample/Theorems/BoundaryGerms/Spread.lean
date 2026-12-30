/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Closed
public import TopologyByExample.Theorems.CountableSpread
import Mathlib.Tactic.TypeStar

/-!
# Countable spread under duplication

The two embeddings detect countable spread. In particular an
uncountable discrete family in the added space is retained.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Attachment

variable {P M : Type*} [TopologicalSpace P] [TopologicalSpace M] [T2Space M] (D : Attachment P M)

theorem spread : CountableSpread D.Space ↔ CountableSpread M ∧ CountableSpread P := by
  constructor
  · intro h
    exact ⟨countableSpread_of_embedding D.old_open.isEmbedding,
      countableSpread_of_embedding D.closed_extra.isEmbedding⟩
  rintro ⟨hm, hp⟩
  constructor
  intro s hd
  have ho := hm.out (D.old ⁻¹' s)
    (hd.preimage D.old_open.continuous.continuousOn D.old_open.injective)
  have he := hp.out (D.extra ⁻¹' s)
    (hd.preimage D.continuous_extra.continuousOn D.extra_injective)
  refine ((ho.image D.old).union (he.image D.extra)).mono ?_
  rintro (m | x) h
  · exact .inl ⟨m, h, rfl⟩
  exact .inr ⟨x, h, rfl⟩

end Attachment

end TopologyByExample.BoundaryGerms
