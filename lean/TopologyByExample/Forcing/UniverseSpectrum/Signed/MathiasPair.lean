/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Ground
public import TopologyByExample.Forcing.MillerModels.Models
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.SmallSplitting.PairRow
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.QSet

/-!
# Forcing with one tree of a Souslin pair

No filter in the ground meets the family of dense sets which asks
for a branch. Thus the generic witnesses a strict extension, even
though there are no new reals. The profile calculation adapts
`MillerModels.Models` by Claude (Anthropic's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel UniverseProfile

theorem strict_souslin {M : CTM.{u}} {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) :
    M.carrier ⊂ (M.extend _ hG).carrier := by
  let P := b3SouslinTreePoset S hS hT
  refine ⟨subset_genericExtension P hG.one_mem, fun hs ↦ ?_⟩
  obtain ⟨D, hD, -, hd, hno⟩ := hT.exists_not_filter hS
  have hmem : genericSet P G ∈ M.carrier := hs (genericSet_mem_genericExtension P hG.toIsFilter)
  refine hno _ hmem (fun _ hp ↦ hG.subset ((mem_genericSet hG.subset).mp hp)) ?_ ?_
  · intro p hp q hq
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed ((mem_genericSet hG.subset).mp hp)
      ((mem_genericSet hG.subset).mp hq)
    exact ⟨r, (mem_genericSet hG.subset).mpr hr, hrp, hrq⟩
  · intro d h
    obtain ⟨p, hp, hpd⟩ := hG.meets_dense d (trans hD h) (hd d h)
    exact ⟨p, (mem_genericSet hG.subset).mpr hp, hpd⟩

theorem next_of_pair (W : CTM.{u}) {s b d c n B P : Bool}
    (h : (withTree false s b d c n B P).Cell W.carrier) (hT : SouslinPairIn W.carrier)
    (hB : B = true → b = true) (hP : P = false → d = true) :
    W.Next fun N ↦ TreeStep W N ∧ (withTree false s b d c n B P).Holds N.carrier := by
  obtain ⟨S, T, hS, hT, hSS, hTT, hc⟩ := hT
  refine ⟨b3SouslinTreePoset S hS hSS, fun G hG ↦ ?_⟩
  have hN := RemovesQSets.of_pair W hS hSS hG hT hTT hc
  have ht : TowerNumberEqAleph1In (W.extend _ hG).carrier := by
    by_contra hn
    exact hN.noQSet (existsQSetIn_of_not_towerNumberEqAleph1In hn)
  refine ⟨strict_souslin hS hSS hG, .souslinTree hS hSS hG,
    (h.removesQSets hN hB fun hv ↦ ?_).holds hN.souslin hN.noQSet ht rfl rfl rfl rfl⟩
  exact not_closedPartitionIn_of_not_dominatingNumberEqAleph1In fun hd ↦
    h.largeDominating.mp (hP hv) (hN.dominating.mp hd)

end TopologyByExample.Forcing.Signed
