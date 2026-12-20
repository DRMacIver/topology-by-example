/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerConsequencesGamma
public import TopologyByExample.Theorems.GammaSelection
import TopologyByExample.Theorems.LeafBundle006

/-!
# Linear comparison of cover membership modulo finite sets

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SelectionPrinciples

/-- In an open τ-cover each point belongs to infinitely many members.
The families containing two given points are comparable modulo finite sets. -/
@[expose] def tauCovers (X : Type*) [TopologicalSpace X] : Set (Set (Set X)) :=
  {U | IsOpenCover U ∧ (∀ x : X, {u ∈ U | x ∈ u}.Infinite) ∧
    ∀ x y : X, {u ∈ U | x ∈ u ∧ y ∉ u}.Finite ∨ {u ∈ U | y ∈ u ∧ x ∉ u}.Finite}

variable {X : Type*} [TopologicalSpace X] {U : Set (Set X)}

/-- An open γ-cover is a τ-cover. -/
theorem gammaCovers_subset_tauCovers : gammaCovers X ⊆ tauCovers X := by
  intro U h
  refine ⟨h.1, fun x ↦ ?_, fun _ y ↦ Or.inl ((h.2.finite_missing y).subset ?_)⟩
  · exact (h.2.infinite.sdiff (h.2.finite_missing x)).mono
      fun u (hu : u ∈ U \ {v ∈ U | x ∉ v}) ↦
        ⟨hu.1, by_contra fun hxu ↦ hu.2 ⟨hu.1, hxu⟩⟩
  exact fun _ hu ↦ ⟨hu.1, hu.2.2⟩

/-- Among finitely many membership families one is almost contained
in each of the others. -/
private theorem least_membership (h : U ∈ tauCovers X) (s : Finset X) :
    ∃ x : X, ∀ y ∈ s, {u ∈ U | x ∈ u ∧ y ∉ u}.Finite := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    obtain ⟨v, hv⟩ := h.1.nonempty
    obtain ⟨x, _⟩ := not_forall.mp (fun h' ↦ h.1.not_univ
      ((eq_univ_of_forall (s := v) h') ▸ hv))
    exact ⟨x, by simp⟩
  | @insert z s _ ih =>
    obtain ⟨x, hx⟩ := ih
    rcases h.2.2 x z with hsmall | hsmall
    · exact ⟨x, fun y hy ↦ (Finset.mem_insert.mp hy).elim
        (fun he ↦ he.symm ▸ hsmall) (hx y)⟩
    refine ⟨z, fun y hy ↦ ?_⟩
    rcases Finset.mem_insert.mp hy with rfl | hy
    · simp
    refine (hsmall.union (hx y hy)).subset ?_
    rintro u ⟨hu, hz, hn⟩
    by_cases hxu : x ∈ u
    · exact Or.inr ⟨hu, hxu, hn⟩
    exact Or.inl ⟨hu, hz, hxu⟩

/-- Every finite set is contained in infinitely many members of a τ-cover. -/
theorem infinite_of_mem_tauCovers (h : U ∈ tauCovers X) (s : Finset X) :
    {u ∈ U | (s : Set X) ⊆ u}.Infinite := by
  obtain ⟨x, hx⟩ := least_membership h s
  have hf := s.finite_toSet.biUnion fun y hy ↦ hx y hy
  refine ((h.2.1 x).sdiff hf).mono ?_
  rintro u ⟨⟨hu, hxu⟩, hn⟩
  exact ⟨hu, fun y hy ↦ by_contra fun hne ↦ hn
    (mem_iUnion₂.mpr ⟨y, hy, hu, hxu, hne⟩)⟩

/-- An open τ-cover is an open ω-cover. -/
theorem tauCovers_subset_omegaCovers : tauCovers X ⊆ omegaCovers X := by
  intro U h
  exact mem_omegaCovers_of_forall_finset_subset h.1.isOpen h.1.not_univ fun s ↦
    (infinite_of_mem_tauCovers h s).nonempty

end TopologyByExample.SelectionPrinciples

namespace TopologyByExample.CoverGames.MengerProductive

open SelectionPrinciples TopologicalSpace

/-- Under productivity, selection from open γ-covers to ω-covers
suffices for finite ω-selection on Lindelöf metrizable spaces. -/
theorem omega_of_gammaOmega (hp : MengerProductive) {X : Type} [TopologicalSpace X]
    [MetrizableSpace X] [LindelofSpace X] (h : SFinite (gammaCovers X) (omegaCovers X)) :
    Wins .omega .fin .sequence X :=
  hp.omega_iff.mpr (of_menger_selection (menger_of_sFinite_gamma_omega h))

end TopologyByExample.CoverGames.MengerProductive
