/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubOstaszewski.Tree
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondSpace
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# A Souslin tree and a compact countably tight space which is not sequential

The nodes of a normal binary Souslin tree carry systems of neighbourhoods in which each node of
limit level is a limit of its predecessors, and in which all later nodes are limits of the nodes of
a limit level above a given node. We call such a system a *Souslin compactum* if its topology is
countably compact. Its one-point compactification is then a hereditarily separable, and so
countably tight, compact Hausdorff space. It is not sequential, since the nodes form a sequentially
closed set which is not closed.

Under the continuum hypothesis every Souslin tree carries such a system. The other conditions on a
system are statements about its finite subsystems and about the tree. So in an extension of the
universe in which the tree is still a Souslin tree, the system still gives a compact space of this
kind if its topology is still countably compact.

## Main results

* `IsSouslinCompactum.exists_compact_not_sequential`: a Souslin compactum gives a compact Hausdorff
  space which is countably tight and not sequential.
* `exists_isSouslinCompactum_of_ch`: under the continuum hypothesis, each Souslin tree carries a
  Souslin compactum.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.NeighbourhoodSystem

namespace TopologyByExample

namespace SuslinLine.BinarySouslinTree

variable (T : BinarySouslinTree)

/-- A system of neighbourhoods on the nodes of a Souslin tree which satisfies the requirements of
the construction on trees, and whose topology is countably compact. -/
@[expose] def IsSouslinCompactum (N : T.Listed → ℕ → Set T.Listed) : Prop :=
  ∃ hN : IsSystem N, (∀ d, IsTreeStage (fun s t : T.Listed ↦ T.Prefix s t)
    (fun t ↦ T.height t) (fun _ ↦ ∅) N d (N d)) ∧
      @CountablyCompactSpace T.Listed (NeighbourhoodSystem.topology N hN)

variable {T} {N : T.Listed → ℕ → Set T.Listed}

/-- The topology of a Souslin compactum is that of a countably compact sub-Ostaszewski space. -/
theorem IsSouslinCompactum.existsCountablyCompactSubOstaszewskiSpace
    (h : T.IsSouslinCompactum N) : ExistsCountablyCompactSubOstaszewskiSpace := by
  obtain ⟨hN, hS, hc⟩ := h
  have := T.uncountable_listed
  exact ⟨T.Listed, NeighbourhoodSystem.topology N hN, inferInstance,
    (T.isDenseSystem hN hS).isSubOstaszewski T.isLevelTree.countable_Iio, hc⟩

/-- **A Souslin compactum gives a compact Hausdorff space which is countably tight and not
sequential.** -/
theorem IsSouslinCompactum.exists_compact_not_sequential (h : T.IsSouslinCompactum N) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      CountablyTightSpace X ∧ ¬ SequentialSpace X := by
  obtain ⟨X, _, hc, h2, _, hn⟩ :=
    h.existsCountablyCompactSubOstaszewskiSpace.exists_compact_not_sequential
  exact ⟨X, _, hc, h2, CompactHausdorff.hereditarilySeparable_countablyTight, hn⟩

variable (T) in
/-- **Under the continuum hypothesis each Souslin tree carries a Souslin compactum.** -/
theorem exists_isSouslinCompactum_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ N, T.IsSouslinCompactum N := by
  obtain ⟨E, hE⟩ := T.exists_list hCH
  obtain ⟨N, hN, hS⟩ := T.isLevelTree.exists_isSystem E
  exact ⟨N, hN, fun d ↦ ⟨(hS d).stage, (hS d).tail, (hS d).sep,
    fun _ _ _ hE ↦ (hE Set.finite_empty).elim⟩, T.countablyCompactSpace hN hS hE⟩

end SuslinLine.BinarySouslinTree

/-- **The continuum hypothesis and a Souslin tree give a compact Hausdorff space which is countably
tight and not sequential.** -/
theorem exists_compact_countablyTight_not_sequential_of_ch
    (h : SuslinLine.ExistsBinarySouslinTree) (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      CountablyTightSpace X ∧ ¬ SequentialSpace X := by
  obtain ⟨T⟩ := h
  obtain ⟨N, hN⟩ := T.exists_isSouslinCompactum_of_ch hCH
  exact hN.exists_compact_not_sequential

end TopologyByExample
