/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceForest.Generic
public import TopologyByExample.Forcing.FreeTower.Antichains
import TopologyByExample.Forcing.FreeBook.Capture
import TopologyByExample.Forcing.HechlerSplitting.Matched
import TopologyByExample.Forcing.HechlerSplitting.Shift

/-!
# Eliminating Souslin trees by colouring partial lifts

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open FreeTower Book

variable {M : CTM.{u}} {B : Book M} {A : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- In the last model every thin forest with bounded antichains admits
a countably coloured partial lift. No Souslin tree can have this property. -/
theorem Schedule.noTree (h : Schedule B A) (hl : FreeBook.Lists M A)
    (hg : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hg).carrier := by
  refine noTree_of_partlyColoured fun S hs ho ha ↦ ?_
  obtain ⟨α, hα, hf⟩ := hl.capture hg hs
  obtain ⟨β, hβ, hsβ, he⟩ :=
    (ProperIteration.exists_even_odd (M := M) (isLimitOrdinal_aleph2In.2.2 _ hα)).1
  have hi := B.index_lt hβ
  have hb := B.subset_of_mem B.index_top hβ
  have hk := res_generic B.index_top hi hb hg
  have hKN := Book.extend_mono B.index_top hi hb hg hk
  have hw := B.aleph1_stage B.index_top hg
  have hw' := B.aleph1_stage hi hk
  have h1 := hw.trans hw'.symm
  obtain ⟨hs', x, hx, hxe⟩ := hf β hβ (hsβ (ZFSet.mem_insert _ _)) hk
  obtain ⟨-, -, T, -, hc, π, hπ, hp⟩ := h.even β hβ he _ hk
  rw [h1] at ho
  obtain ⟨e, hme, hem⟩ := hc x hx S hs'.mem (by rwa [hw']) hs' ho (ha.down hKN h1)
  rw [hw'] at hp
  obtain ⟨Y, hy, hcol⟩ := hp.coloured hπ (subset_genericExtension _ hk.one_mem aleph1In_mem)
    hKN (coord_generic B.index_top hg hβ (h.good hβ)) (coord_mem_ext B.index_top hg hβ)
  refine ⟨T, e, hKN hme, h1.symm ▸ hem, Y, hy, ?_⟩
  rwa [hw]

end TopologyByExample.Forcing.TraceForest
