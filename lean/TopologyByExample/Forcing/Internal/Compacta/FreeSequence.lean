/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.AvoidingNeighborhoods
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Free sequences from a failure of countable tightness

Choose a point outside an ω-closed set but adhering to it. Each countable
initial segment of the sequence has closure disjoint from some closed
neighbourhood of the point. At each step put the next term in all the
closed neighbourhoods chosen so far.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}

/-- A free sequence with a closed neighbourhood separating every final segment
from the closure of the preceding initial segment. -/
structure FreeSequence (S : Space M) where
  /-- The graph of the free sequence. -/
  graph : ZFSet.{u}
  mem : graph ∈ M
  func : ZFSet.IsFunc (aleph1In M) S.carrier graph
  separates : ∀ α ∈ aleph1In M, ∃ W ∈ S.opens,
    (∀ y ∈ S.carrier, Adherent S.opens W y →
      ¬ Adherent S.opens (ran (restrict graph α)) y) ∧
    ∀ β ∈ aleph1In M, α ⊆ β → Adherent S.opens W (apply graph β)

private theorem subset_of_mem_succ {α β : ZFSet.{u}} (ho : β.IsOrdinal)
    (ha : α ∈ insert β β) : α ⊆ β := by
  rcases ZFSet.mem_insert_iff.mp ha with rfl | h
  · exact subset_rfl
  · exact ho.subset_of_mem h

/-- Carry out the recursion at a boundary point of an ω-closed set. -/
theorem Space.Part.OmegaClosed.freeSequence {A : S.Part} {x : ZFSet.{u}}
    (ha : A.OmegaClosed) (hc : Compact M S.carrier S.opens)
    (hh : Hausdorff S.carrier S.opens) (hx : x ∈ A.closure.val) (hn : x ∉ A.val) :
    Nonempty (FreeSequence S) := by
  obtain ⟨hx', hax⟩ := A.mem_closure_val.mp hx
  obtain ⟨_, hy, -⟩ := hax _ S.topology.univ_open hx'
  obtain ⟨e⟩ := ha.avoidingNeighborhoods hc hh hx' hn
  let P (α r y : ZFSet.{u}) := ∀ β ∈ insert α α,
    Adherent S.opens (apply e.graph (ran (restrict r β))) y
  obtain ⟨f, hf, h⟩ := exists_ord_seq_of_step aleph1In_mem isOrdinal_aleph1In A.mem hy
    (Step := P) (by unfold P; in_model) fun α hα r hr hf _ ↦ by
      have hs := succ_mem_aleph1 hα
      refine ha.meet_closures hc hx (trans aleph1In_mem hs) (isCountableIn_of_mem_aleph1In hs)
        (V := fun β ↦ apply e.graph (ran (restrict r β))) ?_ (by in_model)
      intro β hb
      have hβ := isOrdinal_aleph1In.subset_of_mem hs hb
      have h := e.at_stage hβ (subset_of_mem_succ (isOrdinal_aleph1In.mem hα) hb) hr hf
      exact ⟨h.1, h.2.1⟩
  obtain ⟨hm, hf⟩ := (mem_funsIn aleph1In_mem A.mem).mp hf
  refine ⟨⟨f, hm, isFunc_mono hf A.subset, fun α hα ↦ ?_⟩⟩
  have ht := e.at_stage hα (isOrdinal_aleph1In.subset_of_mem hα) hm hf
  refine ⟨_, ht.1, ht.2.2, fun β hb hs ↦ ?_⟩
  have ha : α ∈ insert β β := by
    rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hb) with
      h | rfl | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (hs h)).elim
  have h' := h β hb α ha
  rwa [restrict_restrict_of_subset hs] at h'

/-- The free sequence supplied by a failure of countable tightness. -/
theorem freeSequence_of_not_countablyTight (hc : Compact M S.carrier S.opens)
    (hh : Hausdorff S.carrier S.opens) (ht : ¬ CountablyTight M S.carrier S.opens) :
    Nonempty (FreeSequence S) := by
  obtain ⟨A, ha, x, hx, hn⟩ := exists_omegaClosed_of_not_countablyTight ht
  exact ha.freeSequence hc hh hx hn

end TopologyByExample.Forcing.Internal
