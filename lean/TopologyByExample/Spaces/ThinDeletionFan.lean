/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionSequence
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CoverGames

/-!
# Failure of countable fan tightness

Punctured neighbourhoods retain their common closure point.
Finite selections from a shrinking base become closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [FirstCountableTopology X] [T2Space X]
  [PerfectSpace X] [BaireSpace X] [Nonempty X] {κ : Cardinal.{0}}

theorem no_fan : ¬FanTightness .fin (Space X κ) := by
  intro hf
  obtain ⟨p⟩ := ‹Nonempty X›
  let x : Space X κ := toBase.symm p
  obtain ⟨U, hu⟩ := (𝓝 p).exists_antitone_basis
  let A (n : ℕ) := U n \ {p}
  have h (n : ℕ) : x ∈ closure (toBase ⁻¹' A n) := by
    refine closure_iff.mpr (.inr fun V hv hx he ↦ ?_)
    obtain ⟨W, hw, hwo, hxw⟩ := _root_.mem_nhds_iff.mp (hu.mem n)
    obtain ⟨q, hq, hqp⟩ := (dense_compl_singleton p).inter_open_nonempty _
      (hv.inter hwo) ⟨p, hx, hxw⟩
    obtain ⟨r, ⟨⟨hr, hwr⟩, hrp⟩, hn⟩ := open_piece
      ((hv.inter hwo).sdiff isClosed_singleton) ⟨q, hq, hqp⟩ (mem_ideal.mp he).1
    exact hn (subset_closure ⟨hr, hw hwr, hrp⟩)
  obtain ⟨B, hb, hc, hx⟩ := hf.out x _ h
  have he : toBase '' (⋃ n, B n) ∈ ideal X κ := by
    rw [image_iUnion]
    refine small_choices hu (fun n ↦ (show (B n).Finite from hc n).image _) ?_
    exact fun n ↦ image_subset_iff.mpr (fun _ h ↦ (hb n h).1)
  have hclosed := isClosed_of_mem he
  rw [preimage_image_eq _ toBase.injective] at hclosed
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hclosed.closure_subset hx)
  exact (hb n hn).2 rfl

end TopologyByExample.ThinDeletion
