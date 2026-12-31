/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Stages
import TopologyByExample.Forcing.FilledTowers.Good
import TopologyByExample.Forcing.FilledTowers.Orbit.Centring
import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Colours
import TopologyByExample.Forcing.Preservation.CCC

/-!
# Goodness of the stages of the iteration

All free stages except those reserved for specialisation are σ-centred.
The specialisation stages instead use the thin order argument for the
countable chain condition. Neither argument requires the existence or
uniqueness of the translated filters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Book Hechler

namespace Follows

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {β : ZFSet.{u}}
  (h : Follows c B)
include h

theorem centred (hs : ¬ c.Special β) (hβ : β ∈ aleph2In M.carrier) (ht : β ∉ c.D.T)
    (hp : FSIsPreorder M.carrier β (fsIterLe M.carrier B.f β) (apply B.f β))
    (G) (hg : IsGeneric (B.poset (B.index_lt hβ)) G) :
    IsSigmaCentredIn (M.extend _ hg).carrier (fsStagePoset M B.mem B.func (B.index_lt hβ)
      (name_mem hβ) hp hg) := by
  have := ext_model (B.index_lt hβ) hg
  by_cases ho : β ∈ aleph1In M.carrier
  · exact ((h.coin β hβ ht ho G hg).centred (rel_mem_ext _ hg)
      omega_subset_aleph1In).isSigmaCentredIn rfl rfl
  by_cases hq : c.Task β
  · obtain ⟨R, hr, X, hx, -, hw⟩ := h.coding β hβ ⟨ht, ho, hq⟩ G hg
    have hm := subset_ext (B.index_lt hβ) hg
    have hi := (ccc_aleph1In_eq M _ (B.hasCCC (B.index_lt hβ)) hg).symm
    obtain ⟨I, D, hd⟩ := (hw.separate hs).centring h.table hi (hm h.group) (hm h.codes)
      (zeroth_mem (hm aleph1In_mem) (hm h.group) hr) hx (h.bound.mono hm)
    exact hd.isSigmaCentredIn rfl rfl
  obtain ⟨e, he, hc⟩ := h.always hβ ht ho hq G hg
  exact hc.isSigmaCentredIn rfl rfl he

theorem good (hβ : β ∈ aleph2In M.carrier) : B.Good β := by
  by_cases ht : β ∈ c.D.T
  · exact MixedTower.good h.ok h.tower ht
  by_cases ho : β ∈ aleph1In M.carrier
  · exact (h.coin β hβ ht ho).good
  by_cases hq : c.Task β
  · have hi := B.index_lt hβ
    have hf := name_mem (B := B) hβ
    have hp : FSIsPreorder M.carrier β (fsIterLe M.carrier B.f β) (apply B.f β) := by
      refine (fsIter_isPreorder_iff M B.mem B.func hi hf).mpr fun G hg ↦ ?_
      obtain ⟨R, -, X, -, -, hw⟩ := h.coding β hβ ⟨ht, ho, hq⟩ G hg
      have he : Hechler.IsPre (aleph1In M.carrier) (B.rel hβ G) := by
        by_cases hs : c.Special β
        · exact (hw.special hs).pre h.table (B.rel_subset hβ G)
        exact (hw.separate hs).pre h.table (B.rel_subset hβ G)
      exact ⟨he.refl, he.top, he.trans⟩
    refine ⟨hp, (fsIter_isCCC_iff M B.mem B.func hi hf hp (B.hasCCC hi)).mpr ?_⟩
    intro G hg
    by_cases hs : c.Special β
    · have := ext_model hi hg
      obtain ⟨R, hr, X, -, -, hw⟩ := h.coding β hβ ⟨ht, ho, hq⟩ G hg
      have hm := subset_ext hi hg
      have h₁ := (ccc_aleph1In_eq M _ (B.hasCCC hi) hg).symm
      exact (hw.special hs).ccc h.table h.layout.stage h₁ (hm h.group) (hm h.inside.stage)
        (hm h.codes) hr _ rfl rfl
    exact isSigmaCentredIn_implies_hasCCC _ (h.centred hs hβ ht hp G hg)
  exact (AlwaysCopy.stageGood M B.mem B.func (name_mem hβ) (h.always hβ ht ho hq)).choose

end Follows

end TopologyByExample.Forcing.MixedTower.Orbit
