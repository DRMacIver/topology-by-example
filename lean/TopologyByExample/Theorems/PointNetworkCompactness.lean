/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NetworkHemicompact
import Mathlib.Tactic.TypeStar

/-!
# A compact cover from an ordinary network and k-Menger selections

Apply the compact bound lemma at each singleton, listing the network members
through that point. The possible finite intersections form a countable family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A k-Menger space with a countable network is σ-compact. -/
theorem sigmaCompact_of_countableNetwork [CountableNetwork X]
    (h : Wins .compact .fin .sequence X) : SigmaCompactSpace X := by
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := X)
  let T := {s : Set (Set X) | (s.Finite ∧ s ⊆ N) ∧ ∃ C : Set X, IsCompact C ∧ ⋂₀ s ⊆ C}
  have ht : T.Countable := (countable_ofPred_finite_subset hc).mono fun _ hs ↦ hs.1
  have cover (x : X) : ∃ s ∈ T, x ∈ ⋂₀ s := by
    let D := {b ∈ N | x ∈ b}
    obtain ⟨b, hb, hx, -⟩ := hn x univ isOpen_univ (mem_univ x)
    obtain ⟨f, hf⟩ := (hc.mono (show D ⊆ N from sep_subset ..)).exists_eq_range ⟨b, hb, hx⟩
    let s (n : ℕ) := f '' Iic n
    have hsub (n) : s n ⊆ D := hf.symm ▸ image_subset_range _ _
    have he (U : Set X) (hu : IsOpen U) (hs : {x} ⊆ U) :
        ∀ᶠ n in atTop, ⋂₀ s n ⊆ U := by
      obtain ⟨a, ha, hxa, hau⟩ := hn x U hu (hs rfl)
      obtain ⟨i, rfl⟩ := show a ∈ range f from hf ▸ (show a ∈ D from ⟨ha, hxa⟩)
      exact (eventually_ge_atTop i).mono fun n hle ↦
        (sInter_subset_of_mem (mem_image_of_mem f hle)).trans hau
    obtain ⟨n, C, hk, hs⟩ := compact_bound_of_eventually_subset h isCompact_singleton _ he
    exact ⟨s n, ⟨⟨(finite_Iic n).image f, (hsub n).trans (sep_subset ..)⟩, C, hk, hs⟩,
      mem_sInter.mpr fun _ ha ↦ (hsub n ha).2⟩
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨⟨fun _ ↦ ∅, fun _ ↦ isCompact_empty, eq_univ_of_forall isEmptyElim⟩⟩
  obtain ⟨s, hs, -⟩ := cover (Classical.choice hX)
  obtain ⟨f, hf⟩ := ht.exists_eq_range ⟨s, hs⟩
  choose C hk hsub using fun n ↦ (show f n ∈ T from hf.symm ▸ mem_range_self n).2
  refine ⟨⟨C, hk, eq_univ_of_forall fun y ↦ ?_⟩⟩
  obtain ⟨s, hs, hy⟩ := cover y
  obtain ⟨n, rfl⟩ := show s ∈ range f from hf ▸ hs
  exact mem_iUnion.mpr ⟨n, hsub n hy⟩

/-- A σ-locally finite network suffices for the k-Menger compact cover theorem. -/
theorem sigmaCompact_of_sigmaLocallyFiniteNetwork [SigmaLocallyFiniteNetwork X]
    (h : Wins .compact .fin .sequence X) : SigmaCompactSpace X := by
  have := menger_lindelof h.point_finite
  have := SigmaLocallyFiniteNetwork.countable_of_lindelof (X := X)
  exact sigmaCompact_of_countableNetwork h

end TopologyByExample.CoverGames
