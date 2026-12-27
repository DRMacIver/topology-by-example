/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceBasic
public import TopologyByExample.Spaces.EscapingTraceRecursion
public import TopologyByExample.Spaces.MooreTraceCoding
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Coding a base and all integer subsets under CH

Both kinds of requirements fit into the same well-order with
countable initial segments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Function Filter Cardinal TopologicalSpace TransversalFans.Thinning

variable {X : Type} [TopologicalSpace X] [Nonempty X] {B : Set (Set X)}

theorem code_ch (he : continuum.{0} = ℵ₁) (hb : IsTopologicalBasis B) (hs : #B ≤ ℵ₁) :
    ∃ M : Data X, M.core.base = B := by
  obtain ⟨e⟩ : Nonempty (B ↪ First) := hs.trans_eq first_size.symm
  obtain ⟨d⟩ : Nonempty (Set ℕ ↪ First) := le_of_eq ((mk_set_nat.trans he).trans first_size.symm)
  let C : First → Set X := extend e Subtype.val (fun _ ↦ ∅)
  let S : First → Set ℕ := extend d id (fun _ ↦ ∅)
  have hC : C ∘ e = Subtype.val := funext fun i ↦
    e.injective.extend_apply Subtype.val (fun _ ↦ ∅) i
  have hS (T) : S (d T) = T := d.injective.extend_apply id _ _
  let u := assigned C S
  have h : Full C S u univ := assigned_full C S countable_initial
  have ht := h.1.represents.reindex e
  rw [hC] at ht
  let M : MooreTraces.Data X := ⟨B, hb, _, ht.traces⟩
  refine ⟨⟨M, First, Entry.support ∘ u, Entry.point ∘ u, fun i j ↦ ?_,
    fun i j ↦ ?_, fun T hT ↦ ?_⟩, rfl⟩
  · exact h.1.almost i (mem_univ _) j (mem_univ _)
  · have hp := h.1.decides i (mem_univ _) (e j) (mem_univ _)
    have hj : C (e j) = j.val := congrFun hC j
    rw [hj] at hp
    exact hp
  have hd : (S (d T)).Infinite := by rwa [hS]
  obtain ⟨i, _, hi⟩ := h.2 (d T) (mem_univ _) hd
  rw [hS] at hi
  exact ⟨i, hi⟩

end TopologyByExample.EscapingTraces
