/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.TallBase
public import TopologyByExample.Forcing.PaddedMartin.Dominating
import all TopologyByExample.Forcing.PaddedMartin.Dominating
import TopologyByExample.Forcing.FiniteNorm.Unbounded
import TopologyByExample.Forcing.LongMixedTower.WideQSet

/-!
# Strictness witnessed by one Hechler stage

The dominating real added there dominates every function in the initial
ground. If it were in that ground, its own successor would contradict
domination. This argument does not require any change to the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel

variable {M : CTM.{u}} {I : Frame M.carrier} {book : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book} {G : Set ZFSet.{u}}

theorem strict_of_hechler (hlim : IsLimitOrdinal I.L)
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    {β} {hβ : β ∈ I.L} (h : I.IsHechlerStage hb hbf hβ) :
    M.carrier ⊂ (M.extend _ hG).carrier := by
  refine ⟨subset_genericExtension _ hG.one_mem, fun hs ↦ ?_⟩
  obtain ⟨g, hg, hd⟩ := PaddedMartin.dominates_level hlim hG h
  obtain ⟨hgm, hgf⟩ := mem_omegaFunsIn.mp hg
  have hg' : g ∈ omegaFunsIn M.carrier := mem_omegaFunsIn.mpr ⟨hs hgm, hgf⟩
  obtain ⟨f, hf, hn⟩ := FiniteNorm.isUnboundedIn_omegaFunsIn.2 g hg'
  obtain ⟨hfm, hff⟩ := mem_omegaFunsIn.mp hf
  have hk := I.isGeneric_stage hb hbf hβ hG
  have hfβ : f ∈ I.level G β := subset_genericExtension _ hk.one_mem hfm
  exact hn (hd f hfβ hff)

end TopologyByExample.Forcing.Signed
