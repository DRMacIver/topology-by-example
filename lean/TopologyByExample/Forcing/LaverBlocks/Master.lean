/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Table
public import TopologyByExample.Forcing.LaverHitting.Master
public import TopologyByExample.Forcing.SouslinFree.Countable.Requirements

/-!
# A master condition for families closed under admissible unions

The two types of requirements are dense sets and tables of blocks. Both
have supported pure refinements, so the ordinary Laver fusion suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel IndexedRows PPointLimit LaverHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D C H : ZFSet.{u}}

/-- Laver forcing retains a set of codes closed under admissible unions. -/
theorem retains (h : Blocks D) (hc : IsInjection D ZFSet.omega C)
    (hj : Joins D (decode D C H)) :
    Retains ZFSet.omega V (laverPoset V) (rows D C) (ZFSet.pair D C) H := by
  intro θ N T hθ hr h1 _ hN hP hle hw he hpair _ hh hit ht hTP
  have M : Model V θ N := ⟨hθ, hr, h1, hN⟩
  obtain ⟨hD, hC⟩ := elemSubmodel_pair_proj_mem hθ hr hN.2.2 hpair
  have hT := mem_laverP.mp hTP
  have E : Context V θ N := ⟨hθ, hr, M.omega, hN, hP, hle⟩
  have hhits := hits_of_codes M hC hc hit
  obtain ⟨A, ha, hca, hA⟩ := collect_dense (laverPoset V) hN.1 hN.2.1
  obtain ⟨B, hb, hcb, hB⟩ := collect_setTables (Q := laverPoset V) hN.1 hN.2.1
    (M.trans hw) (M.trans he) hh
  obtain ⟨S, hs, hp⟩ := fusion hT ht hN.1 E.cones (union_mem ha hb)
    (isCountableIn_union ha hb hca hcb) (fun U hu W hw hW w hw' ↦ by
      rcases ZFSet.mem_union.mp hu with hu | hu
      · obtain ⟨L, hl, ⟨_, hden⟩, rfl⟩ := (hA _).mp hu
        exact E.dense hl hden hw hW hw'
      obtain ⟨L, hl, htab, rfl⟩ := (hB _).mp hu
      exact table M hP hle h hc hD hC hh hhits hj hl htab hw hW hw')
  exact ⟨S, hs, ⟨hs.mem_left, fun L hl hsub hden ↦ hp _
    (ZFSet.mem_union.mpr (.inl ((hA _).mpr ⟨L, hl, ⟨hsub, hden⟩, rfl⟩)))⟩,
    fun L hl hu ↦ hp _ (ZFSet.mem_union.mpr (.inr ((hB _).mpr ⟨L, hl, hu, rfl⟩)))⟩

end TopologyByExample.Forcing.LaverBlocks
