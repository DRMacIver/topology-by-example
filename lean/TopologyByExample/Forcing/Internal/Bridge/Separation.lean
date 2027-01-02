/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Bridge.Closure
public import TopologyByExample.Forcing.Internal.Separation
public import Mathlib.Topology.Separation.GDelta

/-!
# Normality and its variants in the full universe

For perfect normality we use the closed Gδ formulation, which includes
normality but imposes no further separation axiom. For complete normality
the hypothesis speaks about adherent points, including when neither
of the two sets is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.UniverseCode

open Set Internal TopologicalSpace Topology

variable {α : Type} [TopologicalSpace α] {X : ZFSet.{0}} (c : UniverseCode α X)
  {A B : Set α}

/-- Codes of closed sets are exactly the subsets with open complement. -/
theorem closed_iff : X \ c.subsetCode A ∈ c.opens ↔ IsClosed A := by
  rw [← c.subsetCode_compl, c.mem_opens, isOpen_compl_iff]

/-- Separation by open neighbourhoods in the full universe. -/
theorem separates_iff :
    Separates c.opens (c.subsetCode A) (c.subsetCode B) ↔ SeparatedNhds A B := by
  simp only [Separates, c.ex_open, c.subsetCode_subset_iff, c.disjoint_iff, SeparatedNhds]
  exact ⟨fun ⟨U, hu, V, hv, h⟩ ↦ ⟨U, V, hu, hv, h⟩, fun ⟨U, V, hu, hv, h⟩ ↦ ⟨U, hu, V, hv, h⟩⟩

/-- Internal normality recovers normality. -/
theorem normal_iff : Internal.Normal univ X c.opens ↔ NormalSpace α := by
  simp only [Internal.Normal, c.all_pow, c.closed_iff, c.disjoint_iff, c.separates_iff]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.normal⟩

/-- Countable intersections of opens in the full universe. -/
theorem gDelta_iff : GDelta univ X c.opens (c.subsetCode A) ↔ IsGδ A := by
  simp only [GDelta, c.ex_family, c.pow.isCountable_iff, c.all_iff, c.enc_mem,
    c.pow.all_subset_iff, c.pow_enc, IsGδ, Set.ext_iff, Set.mem_sInter]

/-- Internal perfect normality recovers perfect normality. -/
theorem perfectlyNormal_iff : PerfectlyNormal univ X c.opens ↔ PerfectlyNormalSpace α := by
  simp only [PerfectlyNormal, c.normal_iff, c.all_pow, c.closed_iff, c.gDelta_iff]
  exact ⟨fun ⟨_, hg⟩ ↦ ⟨hg⟩, fun h ↦ ⟨h.toNormalSpace, fun _ hc ↦ h.closed_gdelta hc⟩⟩

/-- Absence of adherent points is disjointness from the closure. -/
theorem avoids_closure_iff :
    (∀ x ∈ c.subsetCode A, ¬ Adherent c.opens (c.subsetCode B) x) ↔
      Disjoint A (closure B) := by
  simp only [c.all_subset_iff, c.adherent_iff]
  exact ⟨fun h ↦ Set.disjoint_left.mpr (fun _ ↦ h _), fun h _ hx ↦ Set.disjoint_left.mp h hx⟩

/-- Internal complete normality recovers complete normality. -/
theorem completelyNormal_iff : CompletelyNormal univ X c.opens ↔ CompletelyNormalSpace α := by
  simp only [CompletelyNormal, c.all_pow, c.avoids_closure_iff, c.separates_iff,
    separatedNhds_iff_disjoint]
  exact ⟨fun h ↦ ⟨fun _ _ hs ht ↦ h _ _ hs.symm ht⟩,
    fun h _ _ hs ht ↦ h.completely_normal hs.symm ht⟩

end TopologyByExample.Forcing.UniverseCode
