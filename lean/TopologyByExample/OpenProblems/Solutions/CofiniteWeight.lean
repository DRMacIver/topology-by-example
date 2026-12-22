/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import TopologyByExample.Spaces.CompactHausdorffFedorchuk
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.LeafBundle007
import TopologyByExample.Theorems.LeafBundle020
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01

/-!
# A cofinite point over Fedorchuk's compactum

Under diamond the compactum is zero-dimensional and hereditarily
separable, with cardinality greater than the continuum. Adjoin a
single point with cofinite neighbourhoods. Every old point is omitted
by some basic neighbourhood of the new point. Thus a base of size at
most continuum would cover the compactum by at most continuum many
finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems

open OrdinalCombinatorics CofinitePoint

private theorem cofinite_bound {X : Type} [TopologicalSpace X] [T1Space X]
    (h : WeightAtMostContinuum (CofinitePoint X)) : #X ≤ 𝔠 := by
  classical
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
  obtain ⟨B, hb, hsize⟩ := h.out
  let F (b : B) := {x : X | point ∈ b.val ∧ base x ∉ b.val}
  have hfin (b : B) : (F b).Finite := by
    by_cases hp : point ∈ b.val
    · exact (((hb.isOpen b.property).2 hp).preimage base_injective.injOn).subset
        fun _ hx ↦ hx.2
    exact finite_empty.subset fun _ hx ↦ hp hx.1
  have hcover : (⋃ b, F b) = Set.univ := by
    refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    have hp : (point : CofinitePoint X) ∈ ({base x} : Set (CofinitePoint X))ᶜ := by simp
    obtain ⟨b, hB, hpb, hs⟩ := hb.exists_subset_of_mem_open hp isClosed_singleton.isOpen_compl
    exact ⟨⟨b, hB⟩, hpb, fun hx ↦ hs hx rfl⟩
  have hm := mk_iUnion_le F
  rw [hcover, mk_univ] at hm
  exact hm.trans (mul_le_of_le aleph0_le_continuum hsize (ciSup_le' fun b ↦
    (le_aleph0_iff_set_countable.mpr (hfin b).countable).trans aleph0_le_continuum))

/-- Under diamond a countable-dimensional space of countable spread can
have weight greater than the continuum. -/
public theorem op11332 (h : Diamond) : FrontierMined.RankedTriple0340 := by
  have : HereditarilySeparableSpace (CofinitePoint (Fedorchuk.Space h)) :=
    hereditarilySeparable_iff.mpr inferInstance
  exact ⟨CofinitePoint (Fedorchuk.Space h), inferInstance,
    countableDimensional_iff.mpr PolishSpaces.zeroDimensional_countableDimensional,
    countableSpread_of_hereditarilySeparable,
    fun hh ↦ Fedorchuk.not_cardinalityAtMostContinuum (cofinite_bound hh)⟩

end TopologyByExample.OpenProblems
