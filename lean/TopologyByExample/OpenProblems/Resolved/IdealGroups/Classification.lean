/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Dichotomy
public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Nowhere
public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Bounded
public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Network
public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Exclude

/-!
# Countable sequential groups under the ideal dichotomy

In the nonmetrizable case, capture by nowhere dense sets rules out
the network alternative for scattered sets. Capture by scattered sets
then rules out the network alternative for relatively compact sets.
The resulting countable family gives a determining compact cover.

This follows the argument of Hrušák and Shibakov, *Invariant Ideal
Axiom*, with the three ideals treated separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  [Countable G] [SequentialSpace G]

open QagtPartQ3 FrechetGroups AnalyticGroups

omit [IsTopologicalGroup G] [T2Space G] [Countable G] [SequentialSpace G] in
/-- A strict vD-network is a vD-network. -/
theorem of_strict {D : Set (Set G)} (h : IsStrictVDNetworkAt (1 : G) D) :
    IsVDNetworkAt (1 : G) D := by
  refine ⟨h.1, h.2.1, fun U hu h1 ↦ ?_⟩
  obtain ⟨A, ha, hf⟩ := h.2.2 U hu h1
  refine ⟨A, ha, fun hi ↦ (h.2.1 A ha).1 ?_⟩
  exact (hi.union hf).subset fun x hx ↦ by simp [hx]

/-- Scattered sets capture all the tails in the nonmetrizable case. -/
theorem scattered_capture (h : StrongDichotomy) (hm : ¬ MetrizableSpace G) :
    Captures (1 : G) ScatteredClosure := by
  have hd : ¬ DiscreteTopology G := fun _ ↦ hm inferInstance
  refine (dichotomy h (suitable_scattered hd)).resolve_right fun hn ↦ ?_
  obtain ⟨P, hc, ha, hd, ht⟩ := increasing (thin_capture h hm)
  obtain ⟨H, he, hn, hu⟩ := scattered_escapes hn
  exact incompatible remote_of_sequential P hc ha hd ht H he hn hu

/-- In particular, no vD-network is possible in this case. -/
theorem no_network (h : StrongDichotomy) (hm : ¬ MetrizableSpace G)
    {D : Set (Set G)} (hd : IsVDNetworkAt (1 : G) D) : False :=
  excluded_vD remote_of_sequential (scattered_capture h hm) hd

/-- The countable Hausdorff sequential group is metrizable or kω. -/
theorem classification (h : StrongDichotomy) :
    MetrizableSpace G ∨ IsKOmegaSpace G := by
  refine or_iff_not_imp_left.mpr fun hm ↦ ?_
  have cap : Captures (1 : G) Bounded := by
    by_cases hc : IsCompact (univ : Set G)
    · exact ⟨fun _ ↦ univ, fun _ ↦ by simpa [Bounded] using hc,
        fun _ _ ↦ ⟨0, .of_forall fun _ ↦ mem_univ _⟩⟩
    refine (dichotomy h (suitable_bounded hc)).resolve_right fun hn ↦ ?_
    obtain ⟨D, hd⟩ := strict_of_almost hn
    exact no_network h hm (of_strict hd)
  obtain ⟨A, ha, hs⟩ := cap
  have hk := core_of_capture (G := G)
    ⟨A, fun i ↦ ⟨univ, univ_mem, by rw [inter_univ]; exact ha i⟩, hs⟩
  rwa [core_eq] at hk

end TopologyByExample.OpenProblems.Resolved.IdealGroups
