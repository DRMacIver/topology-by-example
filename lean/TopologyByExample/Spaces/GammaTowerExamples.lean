/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerGapCoding
public import TopologyByExample.Spaces.GammaTowerCutChain
public import TopologyByExample.Spaces.GammaTowerObstruction
public import TopologyByExample.Spaces.GammaTowerExtend

/-!
# Chains with a nonnormal successor subspace

The first construction reserves all odd integers. The second preserves
hitting under a common gap bound and hence keeps realisable chains
realisable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Filter Function Cardinal CardinalCharacteristics GammaTowers.Tree


/-- The binary obstruction using score thresholds on the canonical chain. -/
def sparse := canonical.scoreCoding.coloured

theorem sparse_missing : ¬ sparse.Hits := by
  have hi : Injective (fun k : ℕ ↦ 2 * k + 1) := by
    intro m n h
    dsimp at h
    omega
  intro h
  obtain ⟨i, hh⟩ := h _ (infinite_range_of_injective hi)
  refine hh (finite_empty.subset ?_)
  rintro _ ⟨⟨k, rfl⟩, ⟨t, _, he⟩ | ⟨n, _, he⟩⟩
  · exact (code_ne_odd t k he).elim
  exact (code_ne_odd (node _ n) k he).elim

theorem sparse_nonnormal : ¬ NormalSpace sparse.increments.Space :=
  canonical.scoreCoding.not_normal

theorem sparse_not_completelyNormal : ¬ CompletelyNormalSpace sparse.Space :=
  canonical.scoreCoding.not_completelyNormal

theorem sparse_realisable : sparse.Realisable ↔ 𝔱 ≠ ℵ₁ :=
  sparse.realise_iff.trans (or_iff_left sparse_missing)

theorem preserves_obstruction {C : Chain} {F : ℕ → ℕ} (h : C.Gaps F)
    (hr : C.Realisable) : (C.gapCoding h).coloured.Realisable ∧
      ¬ NormalSpace (C.gapCoding h).coloured.increments.Space ∧
      ¬ CompletelyNormalSpace (C.gapCoding h).coloured.Space := by
  refine ⟨(C.gapCoding h).coloured.realise_iff.mpr ?_, (C.gapCoding h).not_normal,
    (C.gapCoding h).not_completelyNormal⟩
  exact (C.realise_iff.mp hr).imp_right (C.gapCoding_hits h)

theorem exists_realisable (h : 𝔱 ≠ ℵ₁ ∨ ℵ₁ < boundingNumber ∨ ¬LargeQ) :
    ∃ C : Chain, C.Realisable ∧ ¬NormalSpace C.increments.Space ∧
      ¬CompletelyNormalSpace C.Space := by
  rcases h with h | h | h
  · exact ⟨sparse, sparse_realisable.mpr h, sparse_nonnormal, sparse_not_completelyNormal⟩
  · obtain ⟨_, hf⟩ := canonical.gaps_of_bounding h
    exact ⟨_, preserves_obstruction hf ⟨_, canonical_realises⟩⟩
  exact ⟨canonical, ⟨_, canonical_realises⟩, fun hn ↦ h (canonical.largeQ_of_normal hn),
    fun hn ↦ h (canonical.largeQ_of_completelyNormal hn)⟩

end TopologyByExample.GammaTowers
