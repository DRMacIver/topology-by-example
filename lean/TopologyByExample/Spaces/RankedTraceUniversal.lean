/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceEmbedding
public import TopologyByExample.Spaces.RankedTraceHomogeneous

/-!
# Closed embeddings into countable dense homogeneous lines

Any continuous injection into Cantor space can be filled out to a bijection by adjoining
the unused points as a second summand.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem extend {f : X → Branch} (hf : Continuous f) (hi : Injective f) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (s : Y ≃ Branch), Continuous s ∧
      ∃ g : X → Space s, IsClosedEmbedding g := by
  classical
  let Y := X ⊕ ((range f)ᶜ : Set Branch)
  let s : Y ≃ Branch := (Equiv.sumCongr (Equiv.ofInjective f hi) (Equiv.refl _)).trans
    (Equiv.sumCompl (· ∈ range f))
  have hc : Continuous s := continuous_sum_dom.mpr ⟨hf, continuous_subtypeVal⟩
  exact ⟨Y, inferInstance, s, hc, embed s Motion.unit ∘ Sum.inl,
    (closed_embedding hc Motion.unit).comp .inl⟩

end TopologyByExample.RankedTrace
