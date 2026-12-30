/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.RegularOpenFiniteness
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Sober
import TopologyByExample.Theorems.BasisMultiplicityFeeble
import TopologyByExample.Theorems.GenericPointsChoquet
import Mathlib.Order.Filter.Finite

/-!
# Countably many regular open sets and generic points

In a semiregular space the regular open sets form a base. In a quasi-sober
space the generic points of the irreducible components give a different
way to exploit finiteness of the regular open algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountablyManyRegularOpenSets

variable {X : Type*} [TopologicalSpace X] [h : CountablyManyRegularOpenSets X]

/-- The regular open base in a semiregular space is finite as soon as it is countable. -/
theorem finiteOpens_of_semiregular [SemiregularSpace X] : Finite (Opens X) :=
  finite_opens_of_finite_basis (semiregularSpace_iff_isRegularOpen.mp inferInstance) finite

variable [QuasiSober X]

/-- A finite dense set of generic points witnesses separability. -/
theorem separable_of_quasiSober : SeparableSpace X := by
  obtain ⟨D, hf, hd⟩ := finite_dense_of_quasiSober (X := X)
  exact ⟨⟨D, hf.countable, hd⟩⟩

/-- In a neighbourhood avoiding all components missing the base point, paths
through generic points join the base point to every other point. -/
theorem locallyPathConnected_of_quasiSober : LocallyPathConnectedSpace X := by
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  intro x U ho hx
  let F := {C ∈ irreducibleComponents X | x ∉ C}
  have hf : F.Finite := (countablyManyRegularOpenSets_iff_components.mp h).subset (sep_subset _ _)
  have hc : IsClosed (⋃₀ F) :=
    hf.isClosed_sUnion fun C hC ↦ isClosed_of_mem_irreducibleComponents C hC.1
  have hnot : x ∉ ⋃₀ F := fun ⟨_, hC, hxC⟩ ↦ hC.2 hxC
  refine mem_of_superset ((ho.sdiff hc).mem_nhds (show x ∈ U \ ⋃₀ F from ⟨hx, hnot⟩)) ?_
  rintro y ⟨hy, hy'⟩
  have hC := irreducibleComponent_mem_irreducibleComponents y
  have hxC : x ∈ irreducibleComponent y :=
    by_contra fun hn ↦ hy' ⟨_, ⟨hC, hn⟩, mem_irreducibleComponent⟩
  obtain ⟨p, hp⟩ := QuasiSober.sober hC.1 (isClosed_of_mem_irreducibleComponents _ hC)
  have hpU := (hp.specializes hxC).mem_open ho hx
  exact ((hp.specializes hxC).joinedIn hpU hx).symm.trans
    ((hp.specializes mem_irreducibleComponent).joinedIn hpU hy)

/-- Choosing from a finite dense set makes a constant subsequence available. -/
theorem selectivelySequentiallyPseudocompact_of_quasiSober :
    SelectivelySequentiallyPseudocompactSpace X := by
  obtain ⟨D, hf, hd⟩ := finite_dense_of_quasiSober (X := X)
  intro U ho hn
  choose u hu hm using fun n ↦ hd.inter_open_nonempty _ (ho n) (hn n)
  have hfreq : ∃ᶠ n in atTop, ∃ x ∈ D, u n = x :=
    (Eventually.of_forall fun n ↦ ⟨u n, hm n, rfl⟩).frequently
  obtain ⟨x, _, hx⟩ := hf.frequently_exists.mp hfreq
  obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hx
  refine ⟨u, hu, x, φ, hφ, ?_⟩
  rw [show u ∘ φ = fun _ ↦ x from funext he]
  exact tendsto_const_nhds

end TopologyByExample.CountablyManyRegularOpenSets
