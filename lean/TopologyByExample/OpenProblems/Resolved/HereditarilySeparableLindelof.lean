/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.Theorems.HereditaryCovering

/-!
# Hereditarily separable spaces: not hereditarily Lindelöf versus not Lindelöf

In a class of spaces closed under subspaces, a hereditarily separable member that is not
hereditarily Lindelöf exists exactly when a hereditarily separable member that is not Lindelöf
exists: a space that is not hereditarily Lindelöf has a non-Lindelöf subspace, and that subspace
is again hereditarily separable (and regular, completely regular or zero-dimensional when the
ambient space is). This identifies three pairs of frontier existence questions.

This file was written by Claude Fable (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open TopologicalSpace Topology Set

namespace TopologyByExample.OpenProblems.Resolved.HereditarilySeparableLindelof

open FrontierMined

/-- A space that is not hereditarily Lindelöf has a subspace that is not Lindelöf. -/
private theorem exists_not_lindelofSpace_subtype {X : Type} [TopologicalSpace X]
    (h : ¬ HereditarilyLindelofSpace X) : ∃ S : Set X, ¬ LindelofSpace S := by
  by_contra hc
  exact h ⟨fun t _ ↦ isLindelof_iff_lindelofSpace.mpr (not_not.mp fun ht ↦ hc ⟨t, ht⟩)⟩

/-- TBE-OP-7331 ↔ TBE-OP-7156 (regular hereditarily separable spaces). -/
public theorem op7331_iff_op7156 : Curated100Frontier7331 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, _, hs, hr, hnot⟩
    obtain ⟨S, hS⟩ := exists_not_lindelofSpace_subtype hnot
    exact ⟨S, inferInstance, HereditarilySeparableSpace.subtype S, inferInstance, hS⟩
  · rintro ⟨X, _, hs, hr, hnot⟩
    exact ⟨X, _, hs, hr, fun h ↦ hnot inferInstance⟩

/-- TBE-OP-7352 ↔ TBE-OP-7184 (completely regular hereditarily separable spaces). -/
public theorem op7352_iff_op7184 : Curated100Frontier7352 ↔ Curated100Frontier7184 := by
  constructor
  · rintro ⟨X, _, hr, hs, hnot⟩
    obtain ⟨S, hS⟩ := exists_not_lindelofSpace_subtype hnot
    exact ⟨S, inferInstance, inferInstance, HereditarilySeparableSpace.subtype S, hS⟩
  · rintro ⟨X, _, hr, hs, hnot⟩
    exact ⟨X, _, hr, hs, fun h ↦ hnot inferInstance⟩

/-- Every subspace of a zero-dimensional space is zero-dimensional. -/
private theorem zeroDimensionalSpace_subtype {X : Type} [TopologicalSpace X]
    [ZeroDimensionalSpace X]
    (S : Set X) : ZeroDimensionalSpace S := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).1 inferInstance
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun _ hU ↦ hU.isOpen) (fun x U hxU hUo ↦ ?_)
  rw [isOpen_induced_iff] at hUo
  obtain ⟨W, hWo, hWU⟩ := hUo
  have hxW : x.val ∈ W := by
    have : x ∈ Subtype.val ⁻¹' W := hWU.symm ▸ hxU
    exact this
  obtain ⟨C, hCcl, hxC, hCW⟩ := hbas.exists_subset_of_mem_open hxW hWo
  exact ⟨Subtype.val ⁻¹' C, hCcl.preimage continuous_subtypeVal, hxC,
    fun y hy ↦ by rw [← hWU]; exact hCW hy⟩

/-- TBE-OP-8612 ↔ TBE-OP-7847 (zero-dimensional hereditarily separable spaces). -/
public theorem op8612_iff_op7847 : Curated100Frontier8612 ↔ Curated100Frontier7847 := by
  constructor
  · rintro ⟨X, _, hs, hz, hnot⟩
    obtain ⟨S, hS⟩ := exists_not_lindelofSpace_subtype hnot
    exact ⟨S, inferInstance, HereditarilySeparableSpace.subtype S,
      zeroDimensionalSpace_subtype S, hS⟩
  · rintro ⟨X, _, hs, hz, hnot⟩
    exact ⟨X, _, hs, hz, fun h ↦ hnot inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.HereditarilySeparableLindelof
