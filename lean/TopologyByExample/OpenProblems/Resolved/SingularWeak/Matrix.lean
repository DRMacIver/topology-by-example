/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SingularWeak.Tables
import Mathlib.Tactic

/-!
# The matrix of prefix constraints

An entry requires the label prefix to be listed and all first
differences with listed prefixes to occur in the tag. A fixed
finite set of full labels therefore forces its required colors
outside a bounded set of levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeakPPoints.Singular

open Set Filter Topology
open Cardinal hiding univ

variable {κ : Cardinal.{0}}

/-- The tag prescribed at the given row. -/
def tag (i : Word κ) (x : Ground κ) : Finset (Index κ) :=
  (x.snd (cut x.fst i)).1.map (Function.Embedding.subtype _)

/-- The entry for each row and each full-length label. -/
def entry (i a : Word κ) : Set (Ground κ) :=
  {x | cut x.fst a ∈ (x.snd (cut x.fst i)).2 ∧
    ∀ b, cut x.fst b ∈ (x.snd (cut x.fst i)).2 →
      ∀ j < x.fst, Gap a b j → j ∈ tag i x}

/-- The matrix on the sum of all levels. -/
def matrix (κ : Cardinal.{0}) : Matrix (Word κ) (Ground κ) (Word κ) (Index κ) :=
  ⟨tag, entry⟩

theorem small (hG : Cardinals.GCH.{0}) (hs : κ.IsSingular) (i : Word κ)
    (p : Finset (Word κ)) :
    Below κ {x | (∀ a ∈ p, x ∈ entry i a) ∧ ¬colors κ p ⊆ tag i x} := by
  have : Nonempty (Index κ) := mk_ne_zero_iff.mp
    ((mk_index κ).trans_ne (aleph0_pos.trans_le hs.aleph0_le).ne')
  obtain ⟨b, hb⟩ := (colors κ p).finite_toSet.bddAbove
  refine (bounded hG hs b).mono fun x hx ↦ ?_
  change x.fst ≤ b
  refine le_of_not_gt fun h ↦ hx.2 ?_
  intro j hj
  obtain ⟨a, ha, c, hc, hg⟩ := color_iff.mp hj
  exact (hx.1 _ ha).2 c (hx.1 _ hc).1 j ((hb hj).trans_lt h) hg

theorem many_levels (hs : κ.IsSingular) (i : Index κ) : κ ≤ #(Ioi i) := by
  have h := large_sdiff (s := (univ : Set (Index κ))) hs.aleph0_le
    (by rw [mk_univ, mk_index]) (mk_closed_initial hs.aleph0_le i)
  exact h.trans (mk_le_mk_of_subset (fun _ hx ↦ mem_Ioi.mpr
    (lt_of_not_ge fun he ↦ hx.2 (mem_Iic.mpr he))))

end TopologyByExample.WeakPPoints.Singular
