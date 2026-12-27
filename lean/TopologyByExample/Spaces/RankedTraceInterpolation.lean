/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceImages
public import TopologyByExample.Spaces.BernsteinGroupMatch

/-!
# Analytic matching on the real line

Use the subgroup matching theorem with no forbidden points and no generators.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

open BernsteinGroup

theorem interpolation {D E : Set ℝ} (hc : D.Countable) (hd : Dense D)
    (ht : E.Countable) (he : Dense E) : ∃ g : Motion, g.val '' D = E := by
  let A : Task := ⟨∅, ∅, D, E, countable_empty, countable_empty, hd, he⟩
  let S := D ∪ E
  have : Countable S := (hc.union ht).to_subtype
  have : Countable A.G := A.generators.to_subtype
  let X := range fun t : Term S A.G ↦ t.eval 0
  have ho : A.allowed X := by
    refine ⟨countable_range _, ⟨⟨.arg, rfl⟩, ?_,
      fun g hg ↦ (notMem_empty g hg).elim, fun g hg ↦ (notMem_empty g hg).elim⟩,
      Set.disjoint_empty _⟩
    rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩
    exact ⟨.sub u v, rfl⟩
  have hs : S ⊆ X := fun x hx ↦ ⟨.const ⟨x, hx⟩, rfl⟩
  obtain ⟨_, g, -, -, ha, hb, -, hde⟩ :=
    Task.matching ho (subset_union_left.trans hs) (subset_union_right.trans hs)
  exact ⟨⟨g, ha, hb⟩, hde⟩

end TopologyByExample.RankedTrace
