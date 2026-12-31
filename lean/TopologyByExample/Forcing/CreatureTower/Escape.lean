/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Assembly
public import TopologyByExample.Forcing.SouslinFree.Countable.PairRows
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.Mathias.CoidealEscape
import TopologyByExample.Forcing.MeasuredModel.Rows
import TopologyByExample.Forcing.MeasuredModel.Slots.Separation

/-!
# Escaping pairs along a tower

The ground family has a digit identifying each index in any fixed
finite set of promises at all late levels. The splitting tasks therefore
preserve escapes, even when their levels are given by a generic member
of the tower. The prolongations preserve escapes by pure decision for
selective coideals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel ProperIteration TrivialInPowerRows CreatureQSet

variable {M : CTM.{u}}

/-- Under CH there are splitting posets along the tower that preserve escapes
together with any other iterands preserving escapes. -/
theorem exists_escaping_tower (hCH : CHIn M.carrier) :
    ∃ (D : Params M.carrier) (F : SplittingAlong D),
      ∀ {E b : ZFSet.{u}} (hE : E ∈ M.carrier) (hb : b ∈ M.carrier)
        {T : CSIterSpec M (aleph2In M.carrier)},
        (Supplies T fun N Q ↦ KeepsEscape N.carrier Q) →
        Supplies (mix (towerSpec M hE) (F.oddSpec hb T) hE) fun N Q ↦ KeepsEscape N.carrier Q := by
  obtain ⟨ι, r, U, hB⟩ := MeasuredModel.Slots.exists_ground hCH
  obtain ⟨D, -, hD, -⟩ := hB.toIsBase.exists_measured (M := M)
  obtain ⟨P, hP, hsep⟩ := hB.separated hD.functions
  obtain ⟨s, hs⟩ := D.exists_guardWidth
  obtain ⟨F, hF⟩ := (treeFacts D).exists_splittingAlong hs
  refine ⟨D, F, fun {_ _} hE hb {_} hT ↦ supplies_mix hE (supplies_towerSpec _ fun _ _ h ↦
    Mathias.coidealPoset_keepsEscape h) (supplies_mix _ (F.E.supplies_spec _ ?_) hT)⟩
  intro N hN c g hc hg
  rw [hF]
  exact hsep.keepsEscape_levels hP hN (levels_mem hc hg) (indices_mem (hN aleph1In_mem) hc hg)

end TopologyByExample.Forcing.CreatureTower
