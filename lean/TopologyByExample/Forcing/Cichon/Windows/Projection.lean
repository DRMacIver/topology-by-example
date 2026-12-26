/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Restriction
public import TopologyByExample.Forcing.Boolean.Retraction

/-!
# Projection to a window of an iteration

Project a principal value by retaining only the tests in the smaller
window. Embedding and projection across two overlapping windows
commute when their intersection is used for the common base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation

universe u

open BooleanForcing Assignment

namespace Engine

variable {I L : Type u} [Zero L] {d : Layout I} {s t v : Window d} (E : Engine d L)

theorem retract_basic (h : s ≤ t) (p : Assignment I L) :
    retract (E.emb h) (E.basic t p) = E.basic s p := by
  apply eq_of_forall_ge_iff
  intro a
  rw [retract_le_iff, basic_emb]

theorem keep_inf (s t : Window d) (p : Assignment I L) :
    E.basic s (p.keep t) = E.basic s (p.keep (s ⊓ t : Window d)) := by
  have he : Set.EqOn (p.keep t).val (p.keep (↑(s ⊓ t) : Set I)).val s := by
    intro i hi
    by_cases ht : i ∈ t
    · exact (keep_in p ht).trans (keep_in p (Window.mem_inf.mpr ⟨hi, ht⟩)).symm
    · exact (keep_out p ht).trans
        (keep_out p (fun h => ht (Window.mem_inf.mp h).2)).symm
  exact le_antisymm (le_of_eqOn he).basic (le_of_eqOn he.symm).basic

theorem project_basic (hs : s ≤ v) (ht : t ≤ v) (p : Assignment I L) :
    retract (E.emb hs) (E.emb ht (E.basic t p)) =
      E.emb inf_le_left (retract (E.emb (inf_le_right : s ⊓ t ≤ t)) (E.basic t p)) := by
  rw [emb_basic, retract_basic, retract_basic, emb_basic, keep_inf]

/-- Compute a projection after extending a value from another window. -/
theorem project_emb (hs : s ≤ v) (ht : t ≤ v) (a : E.Val t) :
    retract (E.emb hs) (E.emb ht a) =
      E.emb inf_le_left (retract (E.emb (inf_le_right : s ⊓ t ≤ t)) a) := by
  rw [← RO.iSup_principal a]
  simp only [map_iSup, retract_iSup]
  exact iSup_congr fun p => iSup_congr fun _ => E.project_basic hs ht p

end Engine

end TopologyByExample.Forcing.Preparation
