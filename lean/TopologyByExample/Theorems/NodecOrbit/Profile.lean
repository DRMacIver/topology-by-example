/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbit.Luzin
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.CountableChainCondition

/-!
# The common profile of remote Luzin refinements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch Free)
open CoverGames

/-- A fixed prescription on the annuli at zero. The results hold
for any such prescription. -/
def selected : Free := ⟨Ultrafilter.of atTop, Ultrafilter.of_le _⟩

/-- Properties that need no group structure on the subset. -/
def Core (X : Type) [TopologicalSpace X] : Prop :=
  T2Space X ∧ CompletelyNormalSpace X ∧ NormalSpace X ∧
    CountablePiWeight X ∧ SeparableSpace X ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    NodecSpace X ∧ ExtremallyDisconnected X ∧ ¬ HasIsolatedPoint X ∧
    PytkeevSpace X ∧ HereditarilyLindelofSpace X ∧ HereditarilySeparableSpace X ∧
    (∀ A : Set X, Wins .point .one .sequence A) ∧ StronglyParacompactSpace X ∧
    VanDouwenDSpace X ∧ ¬ SigmaLocallyFiniteNetwork X ∧ ¬ LocallyCountableNetwork X ∧
    ¬ CountableNetwork X ∧ ¬ CountableKNetwork X

theorem core {S : Set Branch} (hd : Dense S) (hl : IsLuzinSet S) (r : Free) :
    Core (Lift r S) := by
  have := perfectly_normal r hd hl
  have := pi_weight r hd
  have : SeparableSpace (Lift r S) := CountablePiWeight.separable
  have hh := hereditary r hd hl
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    countableChainCondition_of_separableSpace, nodec r hd, extremal r hd, no_isolated r hd,
    pytkeev r hd, hh.1, hh.2.1, hh.2.2.2, strongly_paracompact r hd hl, van_douwen r hd hl,
    no_sigma r hd hl, no_local r hd hl, no_network r hd hl,
    fun _ ↦ no_network r hd hl CountableKNetwork.network⟩

/-- A single Luzin set in Baire space already gives the common
profile, without any hypothesis on the size of the continuum. -/
theorem exists_core (h : SetTheory.ExistsLuzinSet) :
    ∃ S : Set Branch, Dense S ∧ IsLuzinSet S ∧ ∀ r, Core (Lift r S) := by
  obtain ⟨A, ha⟩ := h
  have hd : Dense (A ∪ seed) := seed_dense.mono subset_union_right
  have hl : IsLuzinSet (A ∪ seed) := by
    refine ⟨fun hc ↦ ha.1 (hc.mono subset_union_left), fun M hm ↦ ?_⟩
    rw [union_inter_distrib_right]
    exact (ha.2 M hm).union (seed_countable.mono inter_subset_left)
  exact ⟨_, hd, hl, core hd hl⟩

end TopologyByExample.NodecOrbit
