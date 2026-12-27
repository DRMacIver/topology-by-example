/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinSeries
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Avoiding a Menger subspace by perfect sets

In a second countable normal Hausdorff space, the complement of a dense
Menger subspace, if dense and nonempty, contains a nonempty perfect set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CDHBernstein

open CoverGames

variable {V : Type} [TopologicalSpace V] [T4Space V] {X : Set V}

/-- Enlarge closed subsets of the remainder to open sets whose closures
still have intersection disjoint from the Menger subspace. -/
theorem enlarge (h : Wins .point .fin .sequence X) {F : ℕ → Set V}
    (hc : ∀ n, IsClosed (F n)) (hs : ∀ n, F n ⊆ Xᶜ) :
    ∃ W : ℕ → Set V, (∀ n, IsOpen (W n)) ∧ (∀ n, F n ⊆ W n) ∧
      ∀ x ∈ X, ∃ n, x ∉ closure (W n) := by
  let U (n : ℕ) := {u : Set X | ∃ W : Set V,
    IsOpen W ∧ F n ⊆ W ∧ u = Subtype.val ⁻¹' (closure W)ᶜ}
  have hu (n : ℕ) : Legal .point (U n) := by
    refine ⟨⟨_, univ, isOpen_univ, subset_univ _, rfl⟩, ?_, fun he ↦ (he rfl).elim, ?_⟩
    · rintro _ ⟨W, _, _, rfl⟩
      exact isClosed_closure.isOpen_compl.preimage continuous_subtypeVal
    rintro _ ⟨x, rfl⟩
    have ht : F n ⊆ {x.val}ᶜ := fun y hy (he : y = x.val) ↦ hs n hy (he.symm ▸ x.property)
    obtain ⟨W, hw, hF, he⟩ := normal_exists_closure_subset (hc n) isOpen_compl_singleton ht
    exact ⟨_, ⟨W, hw, hF, rfl⟩, singleton_subset_iff.mpr fun ha ↦ he ha rfl⟩
  obtain ⟨S, _, hS⟩ := h.out
  obtain ⟨hsub, hcov⟩ := hS U hu
  choose! W hw using fun n u (h : u ∈ S U n) ↦
    (show ∃ W : Set V, IsOpen W ∧ F n ⊆ W ∧ u = Subtype.val ⁻¹' (closure W)ᶜ
      from (hsub n).1 h)
  refine ⟨fun n ↦ ⋂ u ∈ S U n, W n u, fun n ↦
    (show (S U n).Finite from (hsub n).2).isOpen_biInter (fun u hu ↦ (hw n u hu).1),
    fun n x hx ↦ mem_iInter₂.mpr fun u hu ↦ (hw n u hu).2.1 hx, ?_⟩
  intro x hx
  obtain ⟨u, hu, he⟩ := hcov _ ⟨⟨x, hx⟩, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  have hx' := he (mem_singleton _)
  rw [(hw n u hn).2.2] at hx'
  exact ⟨n, fun hh ↦ hx' (closure_mono (iInter₂_subset u hn) hh)⟩

/-- The dense complement of a dense Menger subspace contains a
nonempty perfect set. -/
theorem remainder [SecondCountableTopology V] [Nonempty V]
    (h : Wins .point .fin .sequence X) (hx : Dense X) (hy : Dense Xᶜ) :
    ∃ K : Set V, Perfect K ∧ K.Nonempty ∧ K ⊆ Xᶜ := by
  obtain ⟨F, hf, hc, hs, hn, ha⟩ := series hy (by simpa only [compl_compl] using hx) hy.nonempty
  obtain ⟨W, ho, hw, he⟩ := enlarge h hc hs
  obtain ⟨K, hk, hne, hK⟩ := through hf hn ha ho hw
  refine ⟨K, hk, hne, fun x hm hx ↦ ?_⟩
  obtain ⟨n, hl⟩ := he x hx
  exact hl (hK n hm)

end TopologyByExample.CDHBernstein
