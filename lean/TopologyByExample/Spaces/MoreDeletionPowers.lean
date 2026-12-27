/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionLists
public import TopologyByExample.Spaces.MoreDeletionProtection
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Topology.Compactness.SigmaCompact
import all TopologyByExample.Theorems.CoverGames

/-!
# Finite selections over compact powers

The chosen sets contain a common finite subset. Each tuple from the
compact power is contained in a chosen set apart from points appearing
on an increasing schedule of exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open CoverGames

variable {X : Type} [TopologicalSpace X] {U : Set (Set (CountableDeletion X))}

/-- Compactness of the old power yields finitely many refined sets
catching all m-tuples, except for a common countable set. -/
theorem protect_power (hu : Legal .omega U) {A : Set (CountableDeletion X)}
    (ha : A.Finite) {K : Set X} (hk : IsCompact K) (m : ℕ) :
    ∃ (W : Set (Set (CountableDeletion X))) (C : Set (CountableDeletion X)),
      W ⊆ U ∧ W.Finite ∧ C.Countable ∧
      ∀ x : Fin m → X, (∀ i, x i ∈ K) →
        ∃ u ∈ W, A ⊆ u ∧ ∀ i, mk (x i) ∉ C → mk (x i) ∈ u := by
  choose V hv hx u hm hs hc using fun x : Fin m → X ↦
    protect_finite hu ha (finite_range x)
  let P (x : Fin m → X) := ⋂ i : Fin m, (fun y : Fin m → X ↦ y i) ⁻¹' V x
  have ho (x) : IsOpen (P x) :=
    isOpen_iInter_of_finite fun i ↦ (hv x).preimage (continuous_apply i)
  have hh := isCompact_univ_pi (fun _ : Fin m ↦ hk)
  obtain ⟨F, hf⟩ := hh.elim_finite_subcover P ho fun x _ ↦
    mem_iUnion.mpr ⟨x, mem_iInter.mpr fun i ↦ hx x (mem_range_self i)⟩
  let C := ⋃ y ∈ F, out ⁻¹' V y \ u y
  refine ⟨u '' F, C, image_subset_iff.mpr (fun x _ ↦ hm x), F.finite_toSet.image _,
    F.finite_toSet.countable.biUnion fun y _ ↦ hc y, ?_⟩
  intro x h
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hf (show x ∈ univ.pi (fun _ ↦ K) from fun i _ ↦ h i))
  refine ⟨u y, mem_image_of_mem _ hy, hs y, fun i he ↦ ?_⟩
  by_contra hn
  exact he (mem_iUnion₂.mpr ⟨y, hy, mem_iInter.mp hxy i, hn⟩)

/-- The compact-cover version of finite protection with an explicit
schedule for the common exceptional set. -/
theorem protect_stage [SigmaCompactSpace X]
    (n : ℕ) (hu : Legal .compact U) {A : Set (CountableDeletion X)} (ha : A.Finite) :
    ∃ (W : Set (Set (CountableDeletion X))) (F : ℕ → Set (CountableDeletion X)),
      W ⊆ U ∧ W.Finite ∧ (∀ k, (F k).Finite) ∧
      ∀ x : Fin n.unpair.2 → X, (∀ i, x i ∈ compactCovering X n) →
        ∃ u ∈ W, A ⊆ u ∧ ∀ i, mk (x i) ∉ u → ∀ᶠ k in atTop, mk (x i) ∈ F k := by
  have hl : Legal .omega U :=
    ⟨hu.1, hu.2.1, fun _ ↦ hu.2.2.1 (by simp), fun B hb ↦
      hu.2.2.2 B (show B.Finite from hb).isCompact⟩
  obtain ⟨W, C, hw, hf, hc, he⟩ :=
    protect_power hl ha (isCompact_compactCovering X n) n.unpair.2
  obtain ⟨F, hF, _, h⟩ := finite_lists hc
  refine ⟨W, F, hw, hf, hF, fun x hx ↦ ?_⟩
  obtain ⟨u, hm, hs, ht⟩ := he x hx
  exact ⟨u, hm, hs, fun i hn ↦ h _ (by_contra fun e ↦ hn (ht i e))⟩

end TopologyByExample.CountableDeletion
