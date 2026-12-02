/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BrownMonotoneUnion
public import TopologyByExample.Theorems.CoherentOpenUnion

/-!
# Countable cofinal unions of coherent open cells

Brown's theorem applies to the assembled topology of a coherent family of open
stages whenever a countable cofinal sequence of those stages consists of open
cells. This includes the countable limit stages in a transfinite construction
by planar attachments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BrownMonotone

variable {X : Type*} {ι : Type*} {E : Type*} [LinearOrder ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

/-- A coherent union with a countable cofinal sequence of open cells is itself an open cell. -/
theorem nonempty_homeomorph_coherent_union_of_cofinal
    (D : CoherentOpenUnion.Data X ι) (c : ℕ → ι) (hc : Monotone c)
    (hcofinal : ∀ i, ∃ n, i ≤ c n) (e : ∀ n, D.Stage (c n) ≃ₜ E) :
    Nonempty (D.Space ≃ₜ E) := by
  let U : ℕ → Set D.Space := fun n ↦ range (D.inclusion (c n))
  have hU : ∀ n, IsOpen (U n) := fun n ↦ (D.isOpenEmbedding_inclusion (c n)).isOpen_range
  have hmono : Monotone U := by
    intro n m hnm x hx
    obtain ⟨y, rfl⟩ := hx
    exact ⟨D.transition (hc hnm) y, rfl⟩
  have hcover : ⋃ n, U n = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨i, y, rfl⟩ := D.exists_stage x
    obtain ⟨n, hn⟩ := hcofinal i
    exact mem_iUnion.2 ⟨n, D.transition hn y, rfl⟩
  let charts : ∀ n, U n ≃ₜ E := fun n ↦
    (D.isOpenEmbedding_inclusion (c n)).isEmbedding.toHomeomorph.symm.trans (e n)
  exact nonempty_homeomorph_of_open_exhaustion hU hmono hcover charts

/-- A coherent increasing sequence of open cells has union homeomorphic to the same cell. -/
theorem nonempty_homeomorph_coherent_union (D : CoherentOpenUnion.Data X ℕ)
    (e : ∀ n, D.Stage n ≃ₜ E) : Nonempty (D.Space ≃ₜ E) :=
  nonempty_homeomorph_coherent_union_of_cofinal D id monotone_id (fun n ↦ ⟨n, le_rfl⟩) e

end TopologyByExample.BrownMonotone
