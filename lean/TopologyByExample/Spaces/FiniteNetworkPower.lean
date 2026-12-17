/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FinitePointedPower
public import TopologyByExample.Spaces.NetworkWedge
public import Mathlib.Algebra.Group.TransferInstance

/-!
# Finitely supported powers of the sine continuum network

These powers combine local connectedness with absence of nonconstant paths.
A countable compact cover of the network also gives one for every such power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

local notation "B" => SineContinuumNetwork.Space

/-- A nonconstant distance function on the network covers a nondegenerate interval. -/
theorem networkCard : #B = 𝔠 := by
  refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
  obtain ⟨p, q, hp⟩ := exists_pair_ne B
  have h : Icc (0 : ℝ) (dist p q) ⊆ range (dist p) :=
    (isPreconnected_range (continuous_const.dist continuous_id)).Icc_subset
      ⟨p,dist_self p⟩ ⟨q,rfl⟩
  exact (mk_Icc_real (dist_pos.mpr hp)).symm.le.trans
    ((mk_le_mk_of_subset h).trans mk_range_le)

/-- Transport addition solely to choose zero and use the support API. -/
local instance : AddGroup B :=
  (Cardinal.eq.mp (networkCard.trans mk_real.symm)).some.addGroup

/-- The functions taking a fixed value outside a finite set of indices. -/
def FiniteNetworkPower (ι : Type) : Set (ι → B) := {x | (support x).Finite}

namespace FiniteNetworkPower

variable {ι : Type}

private def base : FiniteNetworkPower ι := ⟨0, by simp [FiniteNetworkPower]⟩

instance : Nonempty (FiniteNetworkPower ι) := ⟨base⟩

/-- Simultaneously bound the number of nonzero coordinates and the compact stage. -/
theorem sigmaCompactSpace : SigmaCompactSpace (FiniteNetworkPower ι) :=
  FinitePointedPower.sigmaCompactSpace

private theorem networkMeagre : IsMeagre (univ : Set B) := by
  have : NowhereLocallyCompactSpace B :=
    nowhereLocallyCompact_of_locallyConnected_pathless_noIsolated (by
      rintro ⟨x, hx⟩
      obtain ⟨y, hy⟩ := exists_ne x
      have h := IsClopen.eq_univ (show IsClopen {x} from ⟨isClosed_singleton, hx⟩)
        (singleton_nonempty x)
      exact hy (show y ∈ ({x} : Set B) by rw [h]; trivial))
  have : KCSpace B := kcSpace_of_t2Space
  exact meagre_of_sigmaCompact_kc_nowhere

/-- As a subspace of the countable-support product, the finite-support product
inherits the Fréchet–Urysohn property. -/
instance : FrechetUrysohnSpace (FiniteNetworkPower ι) :=
  inferInstanceAs (FrechetUrysohnSpace (FinitePointedPower B ι))

/-- The net of finite truncations converges to the original family. -/
theorem dense : Dense (FiniteNetworkPower ι) :=
  FinitePointedPower.dense

/-- A countable family of finitely supported points misses a coordinate. -/
theorem not_separable [Uncountable ι] : ¬ SeparableSpace (FiniteNetworkPower ι) :=
  FinitePointedPower.not_separable

/-- A finite list of indices and values determines each point. -/
theorem card [Infinite ι] : #(FiniteNetworkPower ι) = max #ι continuum :=
  (FinitePointedPower.card («B» := B) (ι := ι)).trans (by rw [networkCard])

/-- Splitting off a coordinate gives a network factor and a non-perfectly normal factor. -/
theorem not_completelyNormalSpace [Uncountable ι] :
    ¬CompletelyNormalSpace (FiniteNetworkPower ι) :=
  FinitePointedPower.not_completelyNormalSpace

/-- The countable chain condition follows from the compact metrizable envelope. -/
theorem ccc : ∀ S : Set (Set (FiniteNetworkPower ι)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable :=
  FinitePointedPower.ccc

/-- A coordinate projection pulls the meagreness of the network back to the power. -/
theorem meagre [Nonempty ι] : IsMeagre (univ : Set (FiniteNetworkPower ι)) :=
  FinitePointedPower.meagre networkMeagre

/-- Coordinate projections detect every nonconstant path. -/
theorem totallyPathDisconnected : TotallyPathDisconnectedSpace (FiniteNetworkPower ι) := by
  exact FinitePointedPower.totallyPathDisconnected

/-- Every pair of points belongs to a connected finite subproduct. -/
theorem connected : PreconnectedSpace (FiniteNetworkPower ι) :=
  FinitePointedPower.connected

/-- Connected cylinders form a neighbourhood base. -/
theorem locallyConnected : LocallyConnectedSpace (FiniteNetworkPower ι) := by
  exact FinitePointedPower.locallyConnected

/-- Countably many neighbourhoods of the origin contain a common nonzero spike. -/
theorem not_first [Uncountable ι] : ¬FirstCountableTopology (FiniteNetworkPower ι) :=
  FinitePointedPower.not_first

end FiniteNetworkPower

end TopologyByExample
