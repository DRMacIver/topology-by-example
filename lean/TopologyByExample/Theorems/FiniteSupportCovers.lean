/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness

/-!
# Hereditary metacompactness from finite supports

Assume distinct points carry distinct finite sets of marks, and require
each positive membership test to be open. At a point x one can insist
that all its marks remain present. Each point then lies in only finitely
many of the resulting neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X A : Type*} [TopologicalSpace X]

/-- Open positive membership tests on distinct finite supports suffice
for metacompactness, even for a finer topology. -/
theorem metacompact_of_finite_supports (s : X → Finset A)
    (hs : Function.Injective s) (ho : ∀ a, IsOpen {x | a ∈ s x}) :
    MetacompactSpace X := by
  classical
  constructor
  intro U hu hcover
  have hc (x : X) : ∃ V ∈ U, x ∈ V :=
    mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hcover]; trivial)
  choose V hv hx using hc
  let W (x : X) := V x ∩ ⋂ a ∈ s x, {y | a ∈ s y}
  refine ⟨range W, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (hu _ (hv x)).inter (isOpen_biInter_finset fun a _ ↦ ho a)
  · intro x
    exact mem_sUnion.mpr ⟨W x, mem_range_self _, hx x, mem_iInter₂.mpr fun _ ha ↦ ha⟩
  · intro y
    let P := s ⁻¹' (↑(s y).powerset : Set (Finset A))
    have hP : P.Finite := (s y).powerset.finite_toSet.preimage hs.injOn
    refine ((hP.image W).preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨_, x, rfl⟩ hy
    exact ⟨x, Finset.mem_powerset.mpr (fun a ha ↦ mem_iInter₂.mp hy.2 a ha), rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨V x, hv x, inter_subset_left⟩

/-- The same proof applies to every subspace by restricting the support map. -/
theorem hereditarily_metacompact_of_finite_supports (s : X → Finset A)
    (hs : Function.Injective s) (ho : ∀ a, IsOpen {x | a ∈ s x}) (T : Set X) :
    MetacompactSpace T :=
  metacompact_of_finite_supports (s ∘ Subtype.val) (hs.comp Subtype.val_injective)
    fun a ↦ (ho a).preimage continuous_subtypeVal

end TopologyByExample
