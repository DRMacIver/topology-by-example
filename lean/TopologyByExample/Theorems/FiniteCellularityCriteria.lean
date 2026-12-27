/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteCellularity
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.NodecUniqueLimits
import Mathlib.Tactic.TypeStar

/-!
# Finite cellularity and separation

Quasi-regularity makes a finite irreducible decomposition into a
partition by indiscrete summands. Under unique sequential limits,
finiteness of all discrete subspaces instead forces finiteness of the
whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A space with unique sequential limits is finite if all discrete subspaces are finite. -/
theorem NoInfiniteDiscreteSubspace.finite_of_unique [h : NoInfiniteDiscreteSubspace X]
    [UniqueSequentialLimitsSpace X] : Finite X := by
  by_contra! hinf
  obtain ⟨D, -, hd, hdis⟩ := UniqueSequentialLimitsSpace.infinite_discrete
    (Set.infinite_univ (α := X))
  exact hd (h.out _ hdis)

namespace CountablyManyRegularOpenSets

variable [h : CountablyManyRegularOpenSets X]

private theorem subset_of_meets (hq : QuasiRegularSpace X) {U Z : Set X}
    (hu : IsOpen U) (hz : Z ∈ irreducibleComponents X) (hne : (Z ∩ U).Nonempty) :
    Z ⊆ U := by
  have hfin := countablyManyRegularOpenSets_iff_components.mp h
  let G := (⋃₀ (irreducibleComponents X \ {Z}))ᶜ
  have hg : IsOpen G := (hfin.sdiff.isClosed_sUnion fun W hw ↦
    isClosed_of_mem_irreducibleComponents W hw.1).isOpen_compl
  have he : closure G = Z := closure_sUnion_irreducibleComponents_sdiff_singleton hfin Z hz
  obtain ⟨x, hx, hx'⟩ := hne
  have hxg : x ∈ closure G := he.symm ▸ hx
  obtain ⟨V, hv, ⟨v, hvv⟩, hs⟩ := hq _ (hu.inter hg)
    (mem_closure_iff_nhds.mp hxg U (hu.mem_nhds hx'))
  have hvz : v ∈ Z := he ▸ subset_closure (hs (subset_closure hvv)).2
  exact (subset_closure_inter_of_isPreirreducible_of_isOpen hz.1.2 hv ⟨v, hvz, hvv⟩).trans
    ((closure_mono inter_subset_right).trans (hs.trans inter_subset_left))

/-- Each open set in a quasi-regular space of finite cellularity is clopen. -/
theorem partition (hq : QuasiRegularSpace X) : PartitionTopologySpace X := by
  constructor
  intro U hu
  have hfin := countablyManyRegularOpenSets_iff_components.mp h
  let F := {Z ∈ irreducibleComponents X | (Z ∩ U).Nonempty}
  have hs : F ⊆ irreducibleComponents X := sep_subset _ _
  have he : U = ⋃₀ F := by
    refine subset_antisymm (fun x hx ↦ ?_) (sUnion_subset fun Z hz ↦
      subset_of_meets hq hu hz.1 hz.2)
    exact mem_sUnion.mpr ⟨irreducibleComponent x,
      ⟨irreducibleComponent_mem_irreducibleComponents x, x, mem_irreducibleComponent, hx⟩,
      mem_irreducibleComponent⟩
  rw [he]
  exact (hfin.subset hs).isClosed_sUnion fun Z hz ↦ isClosed_of_mem_irreducibleComponents Z (hs hz)

/-- The topology of a quasi-regular space of finite cellularity is finite. -/
theorem finite_opens (hq : QuasiRegularSpace X) : Finite (Opens X) := by
  have : Finite {U : Set X | IsRegularOpen U} := (finite (X := X)).to_subtype
  let f : Opens X → {U : Set X | IsRegularOpen U} := fun U ↦
    ⟨U, IsClopen.isRegularOpen ⟨(partition hq).closed U U.isOpen, U.isOpen⟩⟩
  exact Finite.of_injective f fun _ _ e ↦ SetLike.coe_injective (congrArg Subtype.val e)

end CountablyManyRegularOpenSets

end TopologyByExample
