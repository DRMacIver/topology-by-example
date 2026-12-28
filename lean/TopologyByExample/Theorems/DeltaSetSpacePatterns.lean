/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityFinite
public import TopologyByExample.Theorems.DeltaSetSpaceRank
public import TopologyByExample.Theorems.DiscreteCovers
import Mathlib.Data.Set.Card
import Mathlib.Tactic.TypeStar

/-!
# Basic neighbourhoods in Δ-spaces

An incidence pattern in a basis determines a finite set of points.
For a point-finite basis the number of basic neighbourhoods and a
label within that finite set then suffice for a discrete cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DeltaSetSpace

variable {X : Type*} [TopologicalSpace X]

private def pattern (B : Set (Set X)) (x : X) : Set (Set X) := {U ∈ B | x ∈ U}

private theorem finite_pattern (h : DeltaSetSpace X) {B : Set (Set X)}
    (hb : IsTopologicalBasis B) (I : Set (Set X)) : {x | pattern B x = I}.Finite := by
  rcases eq_empty_or_nonempty {x | pattern B x = I} with he | ⟨x, rfl⟩
  · rw [he]
    exact finite_empty
  refine (h.finite_closure x).subset fun y hy ↦ mem_closure_iff.mpr fun U ho hyu ↦ ?_
  obtain ⟨V, hv, hyv, hs⟩ := hb.exists_subset_of_mem_open hyu ho
  have hx : V ∈ pattern B x := (show pattern B y = pattern B x from hy) ▸
    (show V ∈ pattern B y from ⟨hv, hyv⟩)
  exact ⟨x, hs hx.2, rfl⟩

theorem locallyFinite (h : DeltaSetSpace X) (hl : HasLocallyFiniteBase X) :
    LocallyFiniteSpace X := by
  obtain ⟨B, hb, hf⟩ := hl
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨V, hv, hm⟩ := BasisMultiplicity.locallyFinite_iff.mpr hf x
  refine ⟨V, hv, (hm.powerset.biUnion
    (t := fun I ↦ {y | pattern B y = I}) fun I _ ↦ finite_pattern h hb I).subset ?_⟩
  intro y hy
  exact mem_iUnion₂.mpr ⟨pattern B y, fun U hu ↦ ⟨hu.1, y, hu.2, hy⟩, rfl⟩

theorem sigmaDiscrete (h : DeltaSetSpace X) (hp : HasPointFiniteBase X) :
    SigmaDiscreteSpace X := by
  obtain ⟨B, hb, hf⟩ := hp
  choose label hi using fun I ↦ countable_iff_exists_injOn.mp (finite_pattern h hb I).countable
  let r (x : X) := (pattern B x).ncard
  let c (x : X) := label (pattern B x) x
  let S (i j : ℕ) := {x | r x = i ∧ c x = j}
  refine ⟨fun n ↦ S n.unpair.1 n.unpair.2, ?_, ?_⟩
  · rw [Set.iUnion_unpair]
    exact eq_univ_of_forall fun x ↦ mem_iUnion₂.mpr ⟨r x, c x, rfl, rfl⟩
  intro n
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨⋂₀ pattern B x, (hf x).isOpen_sInter fun _ hu ↦ hb.isOpen hu.1, ?_⟩
  refine subset_antisymm ?_ (singleton_subset_iff.mpr ⟨mem_sInter.mpr fun _ hU ↦ hU.2, hx⟩)
  rintro y ⟨hy, hys⟩
  have hs : pattern B x ⊆ pattern B y := fun U hu ↦ ⟨hu.1, mem_sInter.mp hy U hu⟩
  have he := eq_of_subset_of_ncard_le hs (hys.1.trans hx.1.symm).le (hf y)
  have hc : label (pattern B y) y = label (pattern B x) x := hys.2.trans hx.2.symm
  rw [he] at hc
  exact hi (pattern B y) rfl he hc

end TopologyByExample.DeltaSetSpace
