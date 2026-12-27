/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphOpenCovers
public import TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Rank of graph spaces

Removing the isolated points twice exhausts a graph space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Space

variable {V : Type} (A : Data V)

/-- No point remains after two derivatives. -/
theorem rank_two : cbDerivedSetIter 2 (univ : Set A.Space) = ∅ := by
  have h (e : A.Edge) : edge e ∉ cbDerivedSet univ := by
    intro he
    obtain ⟨p, hp, _, hn⟩ := mem_closure_iff.mp he.2 _ (A.isOpen_edge e) rfl
    exact hn hp
  refine eq_empty_iff_forall_notMem.mpr ?_
  rintro (x | e) hx
  · obtain ⟨y | e, hy, hz, hn⟩ := mem_closure_iff.mp hx.2 _
      (A.isOpen_star x 0) (vertex_mem_star.mpr rfl)
    · exact hn (congrArg vertex (vertex_mem_star.mp hy))
    exact h e hz
  exact h e hx.1

theorem finite_rank : FiniteCantorBendixsonRankSpace A.Space := ⟨2, A.rank_two⟩

end TopologyByExample.MooreGraphs.Data
