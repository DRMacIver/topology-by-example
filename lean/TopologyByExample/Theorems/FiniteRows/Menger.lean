/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Finite row selections against compact Menger covers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open CoverGames

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- A sequence of rows with closed tails, each eventually outside every
compact set, rules out k-Menger when finite selections along all rows
simultaneously fit in a compact set. -/
theorem not_kMenger (p : ℕ → ℕ → X) (closed : ∀ i n, IsClosed (p i '' Ici n))
    (escape : ∀ K : Set X, IsCompact K → ∀ i, (p i ⁻¹' K).Finite)
    (fit : ∀ s : ℕ → Set ℕ, (∀ i, (s i).Finite) →
      ∃ K : Set X, IsCompact K ∧ ∀ i, p i '' s i ⊆ K) :
    ¬ Wins .compact .fin .sequence X := by
  let U (i n : ℕ) := (p i '' Ici n)ᶜ
  have leg (i) : Legal .compact (range (U i)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr (fun n ↦ (closed i n).isOpen_compl), ?_, ?_⟩
    · rintro _ ⟨n, he⟩
      have hn : p i n ∈ U i n := he.symm ▸ mem_univ _
      exact hn (mem_image_of_mem _ self_mem_Ici)
    · intro K hk
      obtain ⟨n, hn⟩ := (escape K hk i).bddAbove
      refine ⟨U i (n + 1), mem_range_self _, ?_⟩
      rintro _ hx ⟨m, hm, rfl⟩
      exact (not_lt_of_ge (hn hx)) hm
  intro h
  obtain ⟨F, -, hw⟩ := h.out
  let V := F (fun i ↦ range (U i))
  obtain ⟨hv, hc⟩ := hw _ leg
  have H (i) (W : V i) : ∃ n, U i n = W.val := (hv i).1 W.property
  choose f hf using H
  have Hf (i) : (range (f i)).Finite := by
    have hh : (V i).Finite := (hv i).2
    have := hh.to_subtype
    exact finite_range _
  obtain ⟨K, hk, hm⟩ := fit (fun i ↦ range (f i)) Hf
  obtain ⟨W, hw, hs⟩ := hc _ hk
  obtain ⟨i, hi⟩ := mem_iUnion.mp hw
  let v : V i := ⟨W, hi⟩
  have he : K ⊆ U i (f i v) := (hf i v).symm ▸ hs
  exact he (hm i (mem_image_of_mem _ (mem_range_self v))) (mem_image_of_mem _ self_mem_Ici)

end TopologyByExample.FiniteRows
