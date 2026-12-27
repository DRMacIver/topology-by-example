/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.WeakCoverDegrees
public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Theorems.StarSeparated
import Mathlib.Tactic.TypeStar

/-!
# Weak extent and the star-Lindelöf degree

Weak extent bounds the number of points needed for a star to cover.
The star-Lindelöf degree counts members of the given open cover whose
union has full star. We use the least infinite bound in each case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

open StarCover

universe u

variable {X Z : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}

/-- A bound on the size of selections satisfying a cover-dependent test. -/
def starSelection (P : Set (Set X) → Set Z → Prop) : Cardinal.{u} :=
  max ℵ₀ (sInf {k | ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
    ∃ A : Set Z, #A ≤ k ∧ P U A})

private theorem starSelection_le_iff (P : Set (Set X) → Set Z → Prop)
    (w : ∀ U : Set (Set X), ⋃₀ U = univ → ∃ A, P U A) (hκ : ℵ₀ ≤ κ) :
    starSelection P ≤ κ ↔ ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ A : Set Z, #A ≤ κ ∧ P U A := by
  let S : Set Cardinal.{u} := {k | ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
    ∃ A : Set Z, #A ≤ k ∧ P U A}
  constructor
  · intro h U ho hu
    have hS : S.Nonempty := by
      refine ⟨#Z, fun V _ hv ↦ ?_⟩
      obtain ⟨A, ha⟩ := w V hv
      exact ⟨A, Cardinal.mk_set_le A, ha⟩
    obtain ⟨A, ha, he⟩ := csInf_mem hS U ho hu
    exact ⟨A, ha.trans ((le_max_right _ _).trans h), he⟩
  exact fun h ↦ max_le hκ (csInf_le (OrderBot.bddBelow _) h)

/-- Weak extent, the star covering bound for sets of points. -/
def weakExtent (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  starSelection (fun (U : Set (Set X)) (A : Set X) ↦ star A U = univ)

/-- The star-Lindelöf degree, the corresponding bound for subfamilies. -/
def starLindelofDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  starSelection (fun (U : Set (Set X)) V ↦ V ⊆ U ∧ star (⋃₀ V) U = univ)

/-- The infinite floor for weak extent. -/
theorem aleph0_le_weakExtent (X : Type u) [TopologicalSpace X] :
    ℵ₀ ≤ weakExtent X := le_max_left _ _

/-- The infinite floor for the star-Lindelöf degree. -/
theorem aleph0_le_starLindelofDegree (X : Type u) [TopologicalSpace X] :
    ℵ₀ ≤ starLindelofDegree X := le_max_left _ _

omit [TopologicalSpace X] in
private theorem star_univ {U : Set (Set X)} (hu : ⋃₀ U = univ) :
    star univ U = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨u, hv, hx⟩ := covered hu x
  exact mem_star.mpr ⟨u, hv, hx, x, mem_univ _, hx⟩

/-- Test weak extent against an infinite bound. -/
theorem weakExtent_le_iff (hκ : ℵ₀ ≤ κ) :
    weakExtent X ≤ κ ↔ ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ A : Set X, #A ≤ κ ∧ star A U = univ :=
  starSelection_le_iff (fun U A ↦ star A U = univ)
    (fun _ hu ↦ ⟨univ, star_univ hu⟩) hκ

/-- Test the star-Lindelöf degree against an infinite bound. -/
theorem starLindelofDegree_le_iff (hκ : ℵ₀ ≤ κ) :
    starLindelofDegree X ≤ κ ↔ ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ V : Set (Set X), #V ≤ κ ∧ V ⊆ U ∧ star (⋃₀ V) U = univ :=
  starSelection_le_iff (fun U V ↦ V ⊆ U ∧ star (⋃₀ V) U = univ)
    (fun U hu ↦ ⟨U, subset_rfl, by rw [hu, star_univ hu]⟩) hκ

/-- Countable weak extent is the strongly star-Lindelöf property. -/
theorem weakExtent_eq_aleph0_iff :
    weakExtent X = ℵ₀ ↔ StronglyStarLindelof X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_weakExtent X), weakExtent_le_iff le_rfl]
  simp only [le_aleph0_iff_set_countable]
  rfl

/-- Countable star-Lindelöf degree is the star-Lindelöf property. -/
theorem starLindelofDegree_eq_aleph0_iff :
    starLindelofDegree X = ℵ₀ ↔ StarLindelof X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_starLindelofDegree X),
    starLindelofDegree_le_iff le_rfl]
  simp only [le_aleph0_iff_set_countable]
  constructor
  · intro h U ho hu
    obtain ⟨V, hm, hs, he⟩ := h U ho hu
    exact ⟨V, hs, hm, he⟩
  intro h U ho hu
  obtain ⟨V, hs, hm, he⟩ := h U ho hu
  exact ⟨V, hm, hs, he⟩

end TopologyByExample.Cardinals
