/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
import all TopologyByExample.OpenProblems.Resolved.GeneralAndOrdered

/-!
# A dense connected irresolvable subspace of a Tychonoff cube

The space answering TBE-OP-0075 is a dense subspace of a cube of weight `2 ^ 𝔠` and has at most
`𝔠` points. Here this is stated as a theorem.

The construction was written by Codex (OpenAI's AI model) working under the direction of Deklan
Webster. This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0075

/-- Some dense subspace of a cube with `2 ^ 𝔠` coordinates is infinite, connected and irresolvable
and has at most `𝔠` points. -/
public theorem exists_dense_connected_irresolvable_cube :
    ∃ (I : Type) (X : Set (I → unitInterval)), #I = 2 ^ 𝔠 ∧ #X ≤ 𝔠 ∧ Dense X ∧ X.Infinite ∧
      IsConnected X ∧ ¬ IsResolvableSpace X := by
  obtain ⟨f, hf⟩ := enumerate
  obtain ⟨g, h⟩ := build f
  obtain ⟨hc, hd⟩ := connected_rows h
  obtain ⟨i, _⟩ := hf ∅
  have : Nonempty Index := ⟨i⟩
  refine ⟨Index, range (point g), ?_, ?_, hd, hd.infinite, hc, irresolvable_rows hf h hd⟩
  · simp
  · exact mk_range_le.trans mk_row.le

end TopologyByExample.OpenProblems.Solutions.TbeOp0075
