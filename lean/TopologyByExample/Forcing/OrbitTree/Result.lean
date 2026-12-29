/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.DiamondCH
public import TopologyByExample.Forcing.OrbitTree.Codes
public import TopologyByExample.Forcing.OrbitTree.Coord
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.OrbitTree.Read
import TopologyByExample.Forcing.Universe.QSet

/-!
# A first coordinate with a symmetric branch

Present a merging Souslin tree from diamond, with one designated condition for
each node. Finite changes of bits act on conditions and on the corresponding
generic branches. The set of possible successor nodes is labelled by distinct reals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitTree

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Use any coded merging tree as the first coordinate. -/
theorem Codes.exists_start {T c e : ZFSet.{u}} (hc : Codes V T c e) :
    ∃ D π N z j, Start V (order (aleph1In V) e) D π N z j := by
  obtain ⟨π, a⟩ := hc.exists_action
  obtain ⟨j, hj, hi, hlt⟩ := hc.exists_numbering
  have hn := nodes_mem hc.mem
  obtain ⟨z, hz, hz'⟩ := hasInjectionIn_trans hn aleph1In_mem cantorRealsIn_mem ⟨_, hj, hi⟩
    (hasInjectionIn_aleph1_of_not_isCountableIn cantorRealsIn_mem not_isCountableIn_cantorRealsIn)
  refine ⟨table (aleph1In V) e, π, nodes V T, z, j,
    hc.order_mem, ?_, hc.isCountablePreorder, table_mem hc.decoding, a.action, a.func_action,
    fun _ hg ↦ a.zero hg, fun _ hi ↦ a.identity hi, fun _ hg _ hh _ hi ↦ a.mul hg hh hi,
    fun _ hg _ hi _ hk ↦ a.order_iff hg hi hk, fun _ hi ↦ a.fixed hi, hn, hz, hz', hj, hi, hlt,
    fun {_} hf {_} hg {_} hξ ↦ hc.node_mem hf hg hξ,
    fun {_} hg {_ _} hf hf' ↦ a.branch_flip hg hf hf'⟩
  intro x hx
  obtain ⟨i, hi, k, hk, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
  exact ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩

/-- Diamond supplies the tree order, decision table, action and labelled successor nodes. -/
theorem exists_start (hd : DiamondIn V) : ∃ R D π N z j, Start V R D π N z j := by
  obtain ⟨T, ht, hs, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hd
  have h : Merging V T := ⟨ht, hs, hm⟩
  obtain ⟨c, e, hc⟩ := h.exists_codes (diamondIn_implies_chIn hd)
  exact ⟨_, hc.exists_start⟩

end TopologyByExample.Forcing.OrbitTree
