/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Builds
public import TopologyByExample.Forcing.MillerModels.Models
import TopologyByExample.Forcing.Boolean.Strict
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.QSet

/-!
# Forcing with one tree of a Souslin pair

The two immediate extensions of any node are incompatible. The generic
therefore witnesses a strict extension, even though there are no new reals.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel UniverseProfile

/-- Adding a branch through a Souslin tree gives a proper extension. -/
theorem strict_souslin {M : CTM.{u}} {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (souslinTreePoset S hS hT) G) :
    M.carrier ⊂ (M.extend _ hG).carrier :=
  (souslinTreePoset_splits hS hT).strict hG

theorem next_of_pair (W : CTM.{u}) {s b d c n B P : Bool}
    (h : (withTree false s b d c n B P).Cell W.carrier) (hT : SouslinPairIn W.carrier)
    (hB : B = true → b = true) (hP : P = false → d = true) :
    W.Next fun N ↦ TreeStep W N ∧ (withTree false s b d c n B P).Holds N.carrier := by
  obtain ⟨S, T, hS, hT, hSS, hTT, hc⟩ := hT
  refine ⟨souslinTreePoset S hS hSS, fun G hG ↦ ?_⟩
  have hN := RemovesQSets.of_pair W hS hSS hG hT hTT hc
  have ht : TowerNumberEqAleph1In (W.extend _ hG).carrier := by
    by_contra hn
    exact hN.noQSet (existsQSetIn_of_not_towerNumberEqAleph1In hn)
  refine ⟨strict_souslin hS hSS hG, .souslinTree hS hSS hG,
    (h.removesQSets hN hB fun hv ↦ ?_).holds hN.souslin hN.noQSet ht rfl rfl rfl rfl⟩
  exact not_closedPartitionIn_of_not_dominatingNumberEqAleph1In fun hd ↦
    h.largeDominating.mp (hP hv) (hN.dominating.mp hd)

end TopologyByExample.Forcing.Signed
