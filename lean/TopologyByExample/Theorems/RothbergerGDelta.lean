/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GDeltaCover
public import TopologyByExample.Theorems.RothbergerCompact
import all TopologyByExample.Theorems.RothbergerCompact
import TopologyByExample.Theorems.AdaptiveSelections

/-!
# Rothberger selection on Gδ covers of compact sets

A compact subset of a Rothberger space can be covered by countably
many members of each Gδ cover of the ambient space. Otherwise the
uncovered part can always stay large under adaptive open selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.GDeltaCover

open CoverGames

variable {X : Type*} [TopologicalSpace X] {G : Set (Set X)} {A K : Set X}

private theorem next_open (ho : ∀ U ∈ G, IsGδ U) (he : ⋃₀ G = univ)
    (ha : ¬CountablyCovered G A) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ¬CountablyCovered G (A \ U) := by
  obtain ⟨B, hb, hx⟩ := mem_sUnion.mp (he.symm ▸ mem_univ x)
  obtain ⟨V, hv, rfl⟩ := (ho _ hb).eq_iInter_nat
  by_contra! h
  have hc := CountablyCovered.iUnion fun i ↦ h (V i) (hv i) (mem_iInter.mp hx i)
  refine ha (((CountablyCovered.of_mem hb).union hc).mono fun y hy ↦ ?_)
  by_cases hm : y ∈ ⋂ i, V i
  · exact Or.inl hm
  obtain ⟨i, hi⟩ := not_forall.mp (mt mem_iInter.mpr hm)
  exact Or.inr (mem_iUnion.mpr ⟨i, hy, hi⟩)

/-- A set finitely covered by every countable open cover is countably
covered by every Gδ cover of a Rothberger space. -/
theorem countablyCovered_of_small (hw : Wins .point .one .sequence X)
    (ho : ∀ U ∈ G, IsGδ U) (he : ⋃₀ G = univ) (hk : RothbergerCompact.Small K) :
    CountablyCovered G K := by
  classical
  by_contra h
  have hne {A : Set X} (ha : ¬CountablyCovered G A) : A.Nonempty :=
    ne_empty_iff_nonempty.mp fun h ↦ ha ⟨∅, empty_subset _, countable_empty, by rw [h]; simp⟩
  obtain ⟨x, -⟩ := hne h
  have : LindelofSpace X := menger_lindelof hw.finite
  let S := {A : Set X // ¬CountablyCovered G A}
  have step (s : S) : ∃ (U : ℕ → Set X) (V : ℕ → S), (∀ n, IsOpen (U n)) ∧
      (∀ y, ∃ n, y ∈ U n) ∧ ∀ n, (V n).val = s.val \ U n := by
    choose W hop hp hn using next_open ho he s.property
    obtain ⟨I, hi, hc⟩ := isLindelof_univ.elim_countable_subcover W hop
      (fun y _ ↦ mem_iUnion.mpr ⟨y, hp y⟩)
    obtain ⟨y, hy, -⟩ := mem_iUnion₂.mp (hc (mem_univ x))
    obtain ⟨f, rfl⟩ := hi.exists_eq_range ⟨y, hy⟩
    refine ⟨W ∘ f, fun n ↦ ⟨_, hn (f n)⟩, fun _ ↦ hop _, fun z ↦ ?_, fun _ ↦ rfl⟩
    obtain ⟨_, ⟨n, rfl⟩, hz⟩ := mem_iUnion₂.mp (hc (mem_univ z))
    exact ⟨n, hz⟩
  choose U V hop hc ht using step
  obtain ⟨s, j, h₀, hs, hcov⟩ := adaptive_selection hw ⟨x⟩ U hop hc (by simp) ⟨K, h⟩ V
  have hm : Antitone (fun n ↦ (s n).val) := antitone_nat_of_succ_le fun n ↦ by
    rw [hs, ht]
    exact sdiff_subset
  obtain ⟨F, hf⟩ := hk (fun n ↦ U (s n) (j n)) (fun _ ↦ hop _ _)
    (fun z ↦ mem_iUnion.mpr (hcov z))
  obtain ⟨N, hN⟩ := F.finite_toSet.bddAbove
  obtain ⟨z, hz⟩ := hne (s (N + 1)).property
  have hzk : z ∈ K := by
    have hzt : z ∈ (s 0).val := hm (Nat.zero_le _) hz
    rwa [h₀] at hzt
  obtain ⟨n, hn, hu⟩ := mem_iUnion₂.mp (hf hzk)
  have hzn : z ∈ (s (n + 1)).val := hm (Nat.succ_le_succ (hN hn)) hz
  rw [hs, ht] at hzn
  exact hzn.2 hu

/-- Countable subcovers on compact subsets need no separation axiom. -/
theorem countablyCovered_of_compact (hw : Wins .point .one .sequence X)
    (ho : ∀ U ∈ G, IsGδ U) (he : ⋃₀ G = univ) (hk : IsCompact K) :
    CountablyCovered G K :=
  countablyCovered_of_small hw ho he
    (fun V hv hc ↦ hk.elim_finite_subcover V hv fun x _ ↦ hc x)

end TopologyByExample.GDeltaCover
