/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedGrid
public import TopologyByExample.Theorems.PolarizedDiagonal
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# A sufficient condition for polarized partitions

Splitting the diagonal collection of windows assigns all rows to one
part and all columns to the other.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X]

private theorem project (A B : ℕ → Set (Set X)) (I : Set ℕ)
    (hc : Covers .omega (⋃ n ∈ I, pairs (A n) (B n))) :
    Covers .omega (⋃ n ∈ I, A n) ∧ Covers .omega (⋃ n ∈ I, B n) := by
  constructor
  · intro F hF
    obtain ⟨w, hw, hFw⟩ := hc F hF
    obtain ⟨n, hi, hn⟩ := mem_iUnion₂.mp hw
    obtain ⟨u, hu, v, -, rfl⟩ := mem_pairs.mp hn
    exact ⟨u, mem_iUnion₂.mpr ⟨n, hi, hu⟩, hFw.trans inter_subset_left⟩
  · intro F hF
    obtain ⟨w, hw, hFw⟩ := hc F hF
    obtain ⟨n, hi, hn⟩ := mem_iUnion₂.mp hw
    obtain ⟨u, -, v, hv, rfl⟩ := mem_pairs.mp hn
    exact ⟨v, mem_iUnion₂.mpr ⟨n, hi, hv⟩, hFw.trans inter_subset_right⟩

/-- The ω-Menger property and splitting finite blocks suffice for the
polarized partition relation, without any separation hypothesis. -/
theorem sufficient (hs : Wins .omega .fin .sequence X) (ht : Splits X) : Polarized X := by
  intro k _ U hu V hv c
  obtain ⟨U', hU, hu', hw⟩ := countable_sub hs.countable hu
  obtain ⟨V', hV, hv', hz⟩ := countable_sub hs.countable hv
  obtain ⟨g⟩ := grid hw hu' hz hv' c
  obtain ⟨m, hm, hc⟩ := g.windows.diagonal hs
  let A (n) := g.A (m n) (m (n + 1))
  let B (n) := g.B (m n) (m (n + 1))
  obtain ⟨I, hl, hr⟩ := ht (fun n ↦ pairs (A n) (B n))
    (fun n ↦ g.finite (m n) (m (n + 1))) (g.windows.legal_seq m hc)
  have hA : (⋃ n ∈ I, A n) ⊆ U :=
    iUnion₂_subset fun n _ ↦ (g.left (m n) (m (n + 1))).trans hU
  have hB : (⋃ n ∈ Iᶜ, B n) ⊆ V :=
    iUnion₂_subset fun n _ ↦ (g.right (m n) (m (n + 1))).trans hV
  refine ⟨_, _, g.a, g.b, hA, legal_sub hu hA (project A B I hl).1,
    hB, legal_sub hv hB (project A B Iᶜ hr).2, ?_⟩
  intro u hU' v hV'
  obtain ⟨i, hi, hu''⟩ := mem_iUnion₂.mp hU'
  obtain ⟨j, hj, hv''⟩ := mem_iUnion₂.mp hV'
  rcases lt_or_gt_of_ne (show i ≠ j from fun he ↦ hj (he ▸ hi)) with he | he
  · exact Or.inl (g.forward (hm.monotone (Nat.succ_le_of_lt he)) u hu'' v hv'')
  · exact Or.inr (g.backward (hm.monotone (Nat.succ_le_of_lt he)) u hu'' v hv'')

end TopologyByExample.PolarizedCovers
