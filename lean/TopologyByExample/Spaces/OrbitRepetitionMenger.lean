/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionSparse
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# A sequence of open covers witnessing failure of Menger

For a nonhomogeneous T₁ factor, requiring prescribed entries to avoid
one fixed point gives open covers that defeat any finite selections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Require all entries indexed by F to differ from a. -/
def avoids (a : X) (F : Finset ℕ) : Set (Space X) :=
  {x | ∀ i ∈ F, x.val i ≠ a}

/-- On turn n the test may use any n+1 indices. -/
def tests (a : X) (n : ℕ) : Set (Set (Space X)) :=
  avoids a '' {F : Finset ℕ | F.card = n + 1}

variable [T1Space X] [Nonempty (Space X)]

theorem legal_tests (h : ¬ HomogeneousSpace X) (a : X) (n : ℕ) :
    Legal .point (tests a n) := by
  have hc (x : Space X) : ∃ U ∈ tests a n, x ∈ U := by
    obtain ⟨F, hf, hn⟩ := (infinite_diff h x a).exists_subset_card_eq (n + 1)
    exact ⟨_, ⟨F, hn, rfl⟩, fun _ hi ↦ hf hi⟩
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  obtain ⟨U, hu, _⟩ := hc x
  refine ⟨⟨U, hu⟩, ?_, fun hn ↦ (hn rfl).elim, ?_⟩
  · rintro _ ⟨F, _, rfl⟩
    have he : avoids a F = ⋂ i ∈ F, project i ⁻¹' {a}ᶜ := by
      ext x
      simp [avoids, project]
    rw [he]
    exact isOpen_biInter_finset fun i _ ↦
      isClosed_singleton.isOpen_compl.preimage (continuous_project i)
  rintro _ ⟨y, rfl⟩
  obtain ⟨V, hv, hy⟩ := hc y
  exact ⟨V, hv, singleton_subset_iff.mpr hy⟩

/-- Every finite selection misses some sparse repetition. -/
theorem not_menger (h : ¬ HomogeneousSpace X) : ¬Wins .point .fin .sequence (Space X) := by
  classical
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  let a := x.val 0
  rintro ⟨G, -, hg⟩
  obtain ⟨hm, hc⟩ := hg (tests a) (legal_tests h a)
  let R := G (tests a)
  have hf (n : ℕ) : (R n).Finite := (hm n).2
  have hu (n : ℕ) (U : Set (Space X)) (hU : U ∈ R n) :
      ∃ F : Finset ℕ, F.card = n + 1 ∧ avoids a F = U := (hm n).1 hU
  choose! F hn he using hu
  let S (n : ℕ) := ⋃ U ∈ R n, (↑(F n U) : Set ℕ)
  have hs (n : ℕ) : (S n).Finite := (hf n).biUnion fun _ _ ↦ Finset.finite_toSet _
  obtain ⟨y, hy⟩ := sparse a hs
  obtain ⟨U, hU, hyU⟩ := hc {y} ⟨y, rfl⟩
  obtain ⟨n, hmU⟩ := mem_iUnion.mp hU
  have hsub : ↑(F n U) ⊆ S n := fun _ hi ↦ mem_iUnion₂.mpr ⟨U, hmU, hi⟩
  have hya : y ∈ avoids a (F n U) := (he n U hmU).symm ▸ singleton_subset_iff.mp hyU
  have hle := hy n (F n U) hsub hya
  rw [hn n U hmU] at hle
  exact (Nat.not_succ_le_self n) hle

end TopologyByExample.OrbitRepetition
