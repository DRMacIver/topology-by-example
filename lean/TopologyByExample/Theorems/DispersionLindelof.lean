/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionOrbitCover
public import TopologyByExample.Theorems.LindelofPartition
public import TopologyByExample.Theorems.DispersionIsolated

/-!
# Clopen Lindelöf sets containing a dispersion set

In a locally Lindelöf para-Lindelöf space the components that meet
a countable dispersion set all lie in a single clopen Lindelöf subset.
The complementary clopen subspace is totally disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DispersionNetwork

variable {X : Type*} [TopologicalSpace X] [LocallyLindelofSpace X] [ParaLindelofSpace X]


/-- Enclose any countable set in a clopen Lindelöf subspace. -/
theorem enclose {D : Set X} (hd : D.Countable) :
    ∃ U, D ⊆ U ∧ IsClopen U ∧ IsLindelof U := by
  obtain ⟨P, hp, hj, hc⟩ := LocallyLindelofSpace.clopen_partition (X := X)
  choose f hf hm using fun x : X ↦ mem_sUnion.mp (hp.ge (mem_univ x))
  let U := ⋃ x ∈ D, f x
  refine ⟨U, fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, hm x⟩, ⟨?_, ?_⟩,
    hd.isLindelof_biUnion fun x _ ↦ (hc _ (hf x)).2⟩
  · apply isOpen_compl_iff.mp
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨f x, ?_, (hc _ (hf x)).1.isOpen, hm x⟩
    intro y hy hu
    obtain ⟨z, hz, he⟩ := mem_iUnion₂.mp hu
    have eq : f x = f z := by_contra fun hn ↦
      disjoint_left.mp (hj (hf x) (hf z) hn) hy he
    exact hx (mem_iUnion₂.mpr ⟨z, hz, eq ▸ hm x⟩)
  exact isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ (hc _ (hf x)).1.isOpen

variable [HasCountableDispersionSet X]

/-- Outside a clopen Lindelöf subspace all components are singletons. -/
theorem split :
    ∃ U : Set X, IsClopen U ∧ IsLindelof U ∧ IsTotallyDisconnected Uᶜ := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨U, hs, hu, hl⟩ := enclose hd
  exact ⟨U, hu, hl, fun S hS ↦ ht S (hS.trans (compl_subset_compl.mpr hs))⟩

/-- In a homogeneous space with a nontrivial component, the complement is empty. -/
theorem homogeneous [HomogeneousSpace X] (ht : ¬ TotallyDisconnectedSpace X) :
    LindelofSpace X := by
  obtain ⟨U, hu, hl, hd⟩ := split (X := X)
  have he : U = univ :=
    eq_univ_of_forall fun x ↦ by_contra fun h ↦ clopen_nontrivial ht hu.compl ⟨x, h⟩ hd
  exact isLindelof_univ_iff.mp (he ▸ hl)

/-- With open components it is enough to count the clopen singletons. -/
theorem lindelof_of_clopen (ho : LocalHomotopy.OpenComponents X)
    (hc : {x : X | IsClopen ({x} : Set X)}.Countable) : LindelofSpace X := by
  obtain ⟨U, hu, hl, hd⟩ := split (X := X)
  have hh : Uᶜ.Countable := by
    refine hc.mono fun x hx ↦ ?_
    have hs : connectedComponent x ⊆ Uᶜ :=
      isPreconnected_connectedComponent.subset_isClopen hu.compl ⟨x, mem_connectedComponent, hx⟩
    have he : connectedComponent x = {x} :=
      Subset.antisymm (fun _ hy ↦ hd _ hs isPreconnected_connectedComponent hy
        mem_connectedComponent) (singleton_subset_iff.mpr mem_connectedComponent)
    change IsClopen ({x} : Set X)
    rw [← he]
    exact ⟨isClosed_connectedComponent, LocalHomotopy.components_iff.mp ho x⟩
  exact isLindelof_univ_iff.mp (union_compl_self U ▸ hl.union hh.isLindelof)

/-- There are no clopen singletons without isolated points. -/
theorem no_isolated (ho : LocalHomotopy.OpenComponents X) (hi : ¬ HasIsolatedPoint X) :
    LindelofSpace X :=
  lindelof_of_clopen ho (countable_empty.mono fun x hx ↦ (hi ⟨x, hx.isOpen⟩).elim)

/-- A restriction on the homeomorphism group gives only finitely many clopen singletons. -/
theorem restricted (ho : LocalHomotopy.OpenComponents X)
    (hr : CountableHomeomorphismGroup X ∨ TorsionHomeomorphismGroup X ∨
      AbelianHomeomorphismGroup X) : LindelofSpace X :=
  lindelof_of_clopen ho (DispersionIsolated.finite_clopen_points ho hr).countable

end TopologyByExample.DispersionNetwork
