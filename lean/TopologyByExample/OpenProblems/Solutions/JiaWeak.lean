/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import TopologyByExample.Spaces.JiaDcpo
import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01

/-!
# A weak base on Jia's dcpo

At a finite element take its principal upper set. At the top of a column
take the principal upper sets of its finite elements. The resulting test
for openness says precisely that an upper set containing a column top
contains some finite element of that column.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems

open Set FrontierMined JiaDcpo

private theorem jia_weak : RadialMore.Weak JiaDcpo := by
  let B : JiaDcpo → ℕ → Set JiaDcpo
    | fin i j k, _ => Ici (fin i j k)
    | top i j, n => Ici (fin i j n)
  refine ⟨B, ?_, ?_, fun U ↦ ?_⟩
  · rintro (⟨i, j, k⟩ | ⟨i, j⟩) n <;> simp [B]
  · rintro (⟨i, j, k⟩ | ⟨i, j⟩) m n h
    · exact Subset.rfl
    exact Ici_subset_Ici.mpr (by simp [h])
  constructor
  · rintro ⟨hu, ht⟩ (⟨i, j, k⟩ | ⟨i, j⟩) hx
    · exact ⟨0, fun _ hy ↦ hu hy hx⟩
    obtain ⟨n, hn⟩ := ht i j hx
    exact ⟨n, fun _ hy ↦ hu hy hn⟩
  intro h
  constructor
  · intro x y he hx
    obtain ⟨n, hn⟩ := h x hx
    apply hn
    cases x with
    | fin => exact he
    | top i j => exact le_trans (show fin i j n ≤ top i j by simp) he
  · intro i j hx
    obtain ⟨n, hn⟩ := h _ hx
    exact ⟨n, hn (by simp [B])⟩

/-- Jia's dcpo is weakly first countable, well-filtered and not quasi-sober. -/
public theorem op11315 : RankedTriple0252 :=
  ⟨JiaDcpo, inferInstance, fun _ ↦ not_soberSpace sober_of_quasiSober, jia_weak, wellFilteredSpace⟩

end TopologyByExample.OpenProblems
