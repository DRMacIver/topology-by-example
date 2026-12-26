/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PixleyRoyLine
public import TopologyByExample.Theorems.Develop
import Mathlib.Tactic.TypeStar

/-!
# A development on the Pixley–Roy hyperspace

Only finitely many finite sets are contained in any given finite set.
For a first countable T₁ space a point-finite neighbourhood assignment
of this kind suffices for a development.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- First countability and a point-finite open neighbourhood assignment give a
development in a T₁ space. -/
theorem Develop.of_pointFinite_assignment {X : Type*} [TopologicalSpace X] [T1Space X]
    [FirstCountableTopology X] (U : X → Set X) (ho : ∀ x, IsOpen (U x))
    (hx : ∀ x, x ∈ U x) (hf : ∀ x, {y | x ∈ U y}.Finite) : Develop.Developable X := by
  choose B hb ha using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  let V (n : ℕ) (x : X) := U x ∩ B x n
  refine ⟨V, fun n x ↦ ⟨(ho x).inter (hb x n).2, hx x, (hb x n).1⟩, ?_⟩
  intro x W hw
  have he (y : X) : ∀ᶠ n in atTop, x ∈ V n y → V n y ⊆ W := by
    by_cases hy : y = x
    · subst y
      obtain ⟨k, _, hs⟩ := (ha x).toHasBasis.mem_iff.mp hw
      exact (eventually_ge_atTop k).mono fun _ hn _ ↦
        inter_subset_right.trans (((ha x).antitone hn).trans hs)
    obtain ⟨k, _, hs⟩ := (ha y).toHasBasis.mem_iff.mp
      ((isOpen_compl_singleton (x := x)).mem_nhds hy)
    exact (eventually_ge_atTop k).mono fun _ hn h ↦
      (hs ((ha y).antitone hn h.2) rfl).elim
  obtain ⟨n, hn⟩ := ((eventually_all_finite (hf x)).mpr fun y _ ↦ he y).exists
  exact ⟨n, fun y h ↦ hn y h.1 h⟩

namespace PixleyRoyLine

/-- The Pixley–Roy space on the real line is developable. -/
theorem developable : Develop.Developable Space := by
  apply Develop.of_pointFinite_assignment (fun F ↦ basic (points F) univ)
    (fun _ ↦ isOpen_basic _ isOpen_univ) (fun _ ↦ mem_basic_self (subset_univ _))
  intro G
  refine ((points G).powerset.finite_toSet.preimage points_injective.injOn).subset ?_
  exact fun _ h ↦ Finset.mem_coe.mpr (Finset.mem_powerset.mpr h.1)

end PixleyRoyLine

end TopologyByExample
