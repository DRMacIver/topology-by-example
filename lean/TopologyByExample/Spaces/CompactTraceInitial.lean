/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceOrdinary

/-!
# Recovering the initial Franklin–Rajagopalan space

Its closed copy of ω₁ and isolated integers constitute a presentation.
Reconstruction gives an ordinary trace extension that is hitting exactly
when the tower number equals the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Topology TopologicalSpace Cardinal FranklinRajagopalanInitial
open scoped TopologyByExample

/-- The standard labels on the initial Franklin–Rajagopalan space. -/
def initial : Presentation OmegaOne FranklinRajagopalanInitial where
  old := indexPoint
  added := natPoint
  embedding := isClosedEmbedding_indexPoint
  inj := fun _ _ h ↦ natPoint_inj.mp h
  apart x n h := FranklinRajagopalan.nat_ne_index n _ (congrArg Subtype.val h.symm)
  covers y := by
    rcases natPoint_or_indexPoint y with ⟨n, rfl⟩ | ⟨x, rfl⟩
    · exact Or.inr (mem_range_self n)
    exact Or.inl (mem_range_self x)
  isolated n := isOpen_of_forall_eq_natPoint fun _ h ↦ ⟨n, h⟩
  dense := by
    refine (FranklinRajagopalan.dense_range_nat.preimage isOpenEmbedding_val.isOpenMap).mono ?_
    intro y hy
    obtain ⟨n, hn⟩ := hy
    exact ⟨n, Subtype.ext hn⟩

theorem initial_extension :
    ∃ M : OrdinalData, M.patches = usual ∧ Nonempty (M.Space ≃ₜ FranklinRajagopalanInitial) ∧
      (M.Hitting ↔ 𝔱 = ℵ₁) := by
  obtain ⟨M, hm, ⟨e⟩⟩ := ordinary_remainder initial
  have ho : M.patches.Ordinary := hm ▸ usual_ordinary
  have he := M.countably_compact_iff
  rw [and_iff_right ho] at he
  exact ⟨M, hm, ⟨e⟩, he.symm.trans ((Homeomorph.countablyCompactSpace_iff e).trans
    FranklinRajagopalanInitial.countablyCompactSpace_iff)⟩

end TopologyByExample.CompactTraces
