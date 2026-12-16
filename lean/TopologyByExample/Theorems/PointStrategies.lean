/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.Compactness.NhdsKer

/-!
# Point targets of a Markov strategy

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Every inning has a point whose neighbourhoods contain all points guaranteed at that turn. -/
theorem pointTargets [Nonempty X] (h : Wins .point .one .current X) :
    ∃ a : ℕ → X, ⋃ n, nhdsKer {a n} = univ := by
  obtain ⟨F, hg, hw⟩ := h.out
  let s (n : ℕ) := {x : X | ∀ U, Legal .point U → x ∈ ⋃₀ F (fun _ ↦ U) n}
  have bound (n : ℕ) : ∃ a : X, s n ⊆ nhdsKer {a} := by
    by_contra! hn
    let U := {u : Set X | IsOpen u ∧ ¬ s n ⊆ u}
    have cover (a : X) : ∃ u ∈ U, {a} ⊆ u := by
      by_contra! he
      apply hn a
      intro x hx
      refine mem_nhdsKer_singleton.mpr (specializes_iff_forall_open.mpr fun u hu ha ↦ ?_)
      by_contra hxu
      exact he u ⟨hu, fun hs ↦ hxu (hs hx)⟩ (singleton_subset_iff.mpr ha)
    obtain ⟨v, hv, _⟩ := cover (Classical.arbitrary X)
    have hl : Legal .point U := by
      refine ⟨⟨_, hv⟩, fun _ hu ↦ hu.1, fun hne ↦ (hne rfl).elim, ?_⟩
      rintro _ ⟨a, rfl⟩
      exact cover a
    obtain ⟨hsub, u, he⟩ := (hw (fun _ ↦ U) fun _ ↦ hl).1 n
    refine (hsub (he.symm ▸ mem_singleton u)).2 fun x hx ↦ ?_
    simpa only [he, sUnion_singleton] using hx U hl
  choose a ha using bound
  refine ⟨a, eq_univ_of_forall fun x ↦ ?_⟩
  suffices ∃ n, x ∈ s n by
    obtain ⟨n, hn⟩ := this
    exact mem_iUnion.mpr ⟨n, ha n hn⟩
  by_contra hx
  simp only [s, mem_ofPred_eq] at hx
  push Not at hx
  choose U hu hmiss using hx
  obtain ⟨u, hv, hxu⟩ := (hw U hu).2 {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  have he := hg U (fun _ ↦ U n) n fun i hi ↦ congrArg U hi
  exact hmiss n (mem_sUnion.mpr ⟨u, he ▸ hn, hxu (mem_singleton x)⟩)

/-- Each point target accounts for a compact set, even without separation. -/
theorem sigmaCompact_of_markovRothberger (h : Wins .point .one .current X) :
    SigmaCompactSpace X := by
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨isCompact_univ.isSigmaCompact⟩
  | inr he =>
    obtain ⟨a, ha⟩ := pointTargets h
    exact ⟨_, fun _ ↦ isCompact_singleton.nhdsKer, ha⟩

/-- Enumerating finite sets of point targets handles the omega game. -/
theorem omega_of_markovRothberger (h : Wins .point .one .current X) :
    Wins .omega .one .sequence X := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    refine ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hu ↦ ?_⟩
    obtain ⟨v, hv⟩ := (hu 0).1
    exact ((hu 0).2.2.1 (by intro hne; cases hne)
      ((eq_univ_of_forall (fun x ↦ isEmptyElim x) : v = _) ▸ hv)).elim
  | inr he =>
    obtain ⟨a, ha⟩ := pointTargets h
    obtain ⟨f, hf⟩ := exists_surjective_nat (Finset ℕ)
    let K (n : ℕ) := a '' (f n : Set ℕ)
    choose! g hg hs using fun n U (hu : Legal .omega U) ↦
      hu.2.2.2 (K n) ((f n).finite_toSet.image a)
    refine ⟨fun U n ↦ {g n (U n)}, fun U V n heq ↦ ?_, fun U hu ↦ ⟨?_, ?_⟩⟩
    · simp only [heq n trivial]
    · exact fun n ↦ ⟨singleton_subset_iff.mpr (hg n _ (hu n)), _, rfl⟩
    · intro s hfin
      obtain ⟨t, ht, hst⟩ := finite_subset_iUnion (t := fun i ↦ nhdsKer {a i}) hfin
        (by rw [ha]; exact subset_univ _)
      obtain ⟨n, hn⟩ := hf ht.toFinset
      refine ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, fun x hx ↦ ?_⟩
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hst hx)
      apply specializes_iff_forall_open.mp (mem_nhdsKer_singleton.mp hxi) _
        ((hu n).2.1 _ (hg n _ (hu n)))
      apply hs n _ (hu n)
      exact mem_image_of_mem _ (by rwa [hn, Finite.coe_toFinset])

end TopologyByExample.CoverGames
