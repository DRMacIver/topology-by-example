/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinAim
public import TopologyByExample.Spaces.LeptinRecords
import all TopologyByExample.Theorems.CoverGames

/-!
# Strategies for the three single-choice games on finite powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open CoverGames

variable {I J : Type}

/-- For points, finite subsets or compact subsets, one response per
inning with full information suffices. -/
theorem strategic [Finite J] (k : Kind) : Wins k .one .history (Power I J) := by
  classical
  choose V L hc hv hh using aim (I := I) (J := J) k
  choose t ht using requests (I := I) (J := J)
  let F (U : ℕ → Set (Set (Power I J))) (n : ℕ) :=
    V (U n) (t (record L U n.unpair.1) n.unpair.2)
  refine ⟨fun U n ↦ {F U n}, fun U W n he ↦ ?_, fun U hu ↦ ⟨?_, ?_⟩⟩
  · have h : record L U n.unpair.1 = record L W n.unpair.1 :=
      record_old _ fun i hi ↦ he i (hi.le.trans (Nat.unpair_left_le _))
    simp only [F, he n le_rfl, h]
  · exact fun n ↦ ⟨singleton_subset_iff.mpr (hv _ _ (hu n)), _, rfl⟩
  intro S hS
  let A := ⋃ n, record L U n
  let g (x : Power I J) := (retract A x).val
  let T := g '' S
  have hp : k.target T := target_map hS g
  have hf : T.Finite := target_finite hp
  have hs : T ⊆ onColumns J A := by
    rintro _ ⟨x, _, rfl⟩
    exact (retract A x).property
  obtain ⟨m, hm⟩ := stage_support (record_mono (L := L) (U := U)) hf hs
  obtain ⟨l, hl⟩ := ht _ (record_countable hc m) T hf hm
  let n := Nat.pair m l
  have he : F U n = V (U n) T := by simp only [F, n, Nat.unpair_pair, hl]
  refine ⟨F U n, mem_iUnion.mpr ⟨n, rfl⟩, ?_⟩
  rw [he]
  intro x hx
  refine hh _ _ (hu n) hp (g x) (mem_image_of_mem g hx) x ?_
  exact Match.mono (A := A) (fun j ↦ (match_retract A x j).symm)
    (record_includes (Nat.left_le_pair m l) hf hm)

end TopologyByExample.Leptin
