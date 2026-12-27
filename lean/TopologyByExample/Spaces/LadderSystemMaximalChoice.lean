/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemMaximal
public import Mathlib.Order.Zorn

/-!
# Maximal ladder systems

Take a maximal family of injections whose ranges have pairwise
finite intersections. The index set of any maximal system on
uncountable nodes is itself uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems

open Set

variable {N : Type}

/-- A maximal family of sequences whose ranges meet pairwise in finite sets. -/
theorem maximal_sequences (N : Type) :
    ∃ S : Set (ℕ ↪ N), S.Pairwise (fun u v ↦ (range u ∩ range v).Finite) ∧
      ∀ D : Set N, D.Infinite → ∃ u ∈ S, (D ∩ range u).Infinite := by
  let R (u v : ℕ ↪ N) := (range u ∩ range v).Finite
  obtain ⟨S, hp, hm⟩ := zorn_subset {S : Set (ℕ ↪ N) | S.Pairwise R} (by
    intro c hc hchain
    refine ⟨⋃₀ c, ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
    rintro u ⟨A, hA, hu⟩ v ⟨B, hB, hv⟩ hne
    rcases hchain.total hA hB with hab | hba
    · exact hc hB (hab hu) hv hne
    exact hc hA hu (hba hv) hne)
  refine ⟨S, hp, fun D hd ↦ ?_⟩
  let u : ℕ ↪ N := (hd.natEmbedding D).trans (Function.Embedding.subtype _)
  have hu : range u ⊆ D := range_subset_iff.mpr fun n ↦ (hd.natEmbedding D n).property
  by_contra! he
  have hs (v) (hv : v ∈ S) : R u v := (he v hv).subset (inter_subset_inter_left _ hu)
  have hS : (insert u S).Pairwise R := by
    rintro v (rfl | hv) w (rfl | hw) hne
    · exact (hne rfl).elim
    · exact hs w hw
    · unfold R
      rw [inter_comm]
      exact hs v hv
    exact hp hv hw hne
  have hm' := hm hS (subset_insert _ _)
  exact infinite_range_of_injective u.injective
    ((he u (hm' (mem_insert _ _))).subset fun _ h ↦ ⟨hu h, h⟩)

/-- The chosen sequences as a ladder system. -/
def maximalFamily (N : Type) :
    Data (maximal_sequences N).choose N where
  s i := i.val
  inj i := i.val.injective
  apart {i j} h := by
    have hf := (maximal_sequences N).choose_spec.1 i.property j.property (mt Subtype.ext h)
    obtain ⟨k, hk⟩ := (hf.preimage i.val.injective.injOn).bddAbove
    exact ⟨k + 1, fun n hn he ↦ Nat.not_succ_le_self k
      (hn.trans (hk (show i.val n ∈ range i.val ∩ range j.val from ⟨mem_range_self _, he⟩)))⟩

theorem maximal_chosen (N : Type) : (maximalFamily N).Maximal := by
  intro D hd
  obtain ⟨u, hu, hi⟩ := (maximal_sequences N).choose_spec.2 D hd
  exact ⟨⟨u, hu⟩, hi⟩

theorem Data.Maximal.uncountable {I : Type} {A : Data I N} (h : A.Maximal) (hn : ¬ Countable N) :
    ¬ Countable I := by
  intro _
  let D := ⋃ i, range (A.s i)
  have hc : D.Countable := countable_iUnion fun _ ↦ countable_range _
  have hi : Dᶜ.Infinite := by
    intro hf
    have he := hc.union hf.countable
    rw [union_compl_self, countable_univ_iff] at he
    exact hn he
  obtain ⟨i, hi⟩ := h _ hi
  obtain ⟨x, hx, hxi⟩ := hi.nonempty
  exact hx (mem_iUnion.mpr ⟨i, hxi⟩)

end TopologyByExample.LadderSystems
