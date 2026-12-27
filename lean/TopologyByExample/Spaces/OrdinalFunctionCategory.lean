/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionFresh

/-!
# Meagreness of the ordinal function spaces

Fix a sequence of distinct labels. For every tail the condition
that some label in that tail has a large jump is open dense, but
no function meets all those conditions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

variable (α : Ordinal.{0}) (G : Type) [TopologicalSpace G] [MetrizableSpace G] [Nontrivial G]

theorem meagre : IsMeagre (univ : Set (Space α G)) := by
  let := metrizableSpaceMetric G
  obtain ⟨ε, hε, y, z, ht⟩ := scale G
  let e := Infinite.natEmbedding (Index α)
  let U (n : ℕ) : Set (Space α G) := ⋃ m > n, jump ε (e m)
  have ho (n : ℕ) : IsOpen (U n) :=
    isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ jump_open _ _
  have hd (n : ℕ) : Dense (U n) := by
    intro f
    refine mem_closure_iff.mpr fun V hv hf ↦ ?_
    have ha := (jump_often ht hv ⟨f, hf⟩).preimage e.injective.injOn
    obtain ⟨m, hm⟩ := (ha.union (finite_Iic n)).exists_notMem
    obtain ⟨hg, hn⟩ := not_or.mp hm
    obtain ⟨g, hgv, hgj⟩ := not_not.mp
      (show ¬¬ (V ∩ jump ε (e m)).Nonempty from hg)
    exact ⟨g, hgv, mem_iUnion₂.mpr ⟨m, lt_of_not_ge hn, hgj⟩⟩
  have hm (n : ℕ) : IsMeagre (U n)ᶜ :=
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho n, hd n⟩).2.isMeagre
  refine (isMeagre_iUnion hm).mono ?_
  intro f _
  obtain ⟨n, hn⟩ := ((jump_finite hε f).preimage e.injective.injOn).bddAbove
  refine mem_iUnion.mpr ⟨n, fun hf ↦ ?_⟩
  obtain ⟨m, hm, hj⟩ := mem_iUnion₂.mp hf
  exact hm.not_ge (hn (show m ∈ e ⁻¹' {i | f ∈ jump ε i} from hj))

end TopologyByExample.OrdinalFunction
