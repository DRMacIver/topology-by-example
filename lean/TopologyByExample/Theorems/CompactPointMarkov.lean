/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointFiniteness
public import TopologyByExample.Theorems.CompactPointOne
public import TopologyByExample.Theorems.CompactPointSigma

/-!
# Characterizing finite-memory Markov wins by σ-metacompactness

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X]

/-- A point in a sufficiently late round forbids the corresponding
compact envelopes on all subsequent moves. -/
theorem Bounds.forbidden (B : Bounds X) {p : ℕ → X} (hp : B.one.Plays p)
    {i n m : ℕ} (hi : i ≤ n) (hm : n < m) : p m ∉ B.atPoint i (p n) := by
  have h := hp m (n + 1) hm
  change p m ∉ B.one.response (n + 1) ((initial p (n + 1)).drop (n + 1 - 1)) at h
  rw [Nat.add_sub_cancel, last_move] at h
  exact fun hx ↦ h (mem_iUnion.mpr ⟨⟨i, Nat.lt_succ_of_le hi⟩, hx⟩)

theorem one_of_sigmaMetacompact [WeaklyLocallyCompactSpace X] (hs : SigmaMetacompact X) :
    ∃ t : Strategy X, t.depth = 1 ∧ t.Wins := by
  obtain ⟨F, hf, hc⟩ := hs (patches X) (fun _ h ↦ h.1) patches_cover
  have hb (i) (U : Set X) (hu : U ∈ F i) : ∃ K : Set X, IsCompact K ∧ U ⊆ K := by
    obtain ⟨W, hw, hs⟩ := ((hf i).1 U hu).2
    obtain ⟨K, hk, he⟩ := hw.2
    exact ⟨K, hk, hs.trans he⟩
  choose C hk he using fun i x ↦ compact_envelope (F i) x ((hf i).2 x) (hb i)
  let B : Bounds X := ⟨C, hk⟩
  refine ⟨B.one, rfl, ?_⟩
  intro p hp x
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x)
  obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hi
  exact ⟨U, ((hf i).1 U hu).1, hx, at_most_one_late i fun n hn hm m hmn hy ↦
    B.forbidden hp hn hmn (he i (p n) U hu hm hy)⟩

theorem markov_iff [WeaklyLocallyCompactSpace X] [T2Space X] :
    (∃ s : Strategy X, s.Wins) ↔ SigmaMetacompact X := by
  refine ⟨fun ⟨_, hw⟩ ↦ hw.sigmaMetacompact, fun hs ↦ ?_⟩
  obtain ⟨t, -, ht⟩ := one_of_sigmaMetacompact hs
  exact ⟨t, ht⟩

end TopologyByExample.CompactPoint
