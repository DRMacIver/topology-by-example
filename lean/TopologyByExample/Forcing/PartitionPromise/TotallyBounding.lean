/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
public import TopologyByExample.Forcing.TreePoset.Iterand
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperPreservation.TotallyProper

/-!
# Totally proper posets are bounding

Below each condition of a totally proper poset there is one deciding all values of a given function
on the natural numbers. So the poset adds no such functions, and its extensions are bounding. This
applies to the poset of countable trees which destroys Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing PartitionForcing.Different ProperIteration RowHitting

/-- Extensions by totally proper posets are bounding. -/
theorem givesBounding_of_totallyProper {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : TotallyProper N.carrier Q) : GivesBounding N Q := fun _ hH ↦ by
  refine bounding_of_hit hH fun X p D hD hp ↦ ?_
  obtain ⟨q, hq, hd⟩ := ProperPreservation.exists_decides h hD hp
  have hDm := hD.mem
  have hqV : q ∈ N.carrier := trans Q.P_mem hq.mem_left
  let S := ZFSet.pairSep (fun n x ↦ ZFSet.pair q (ZFSet.pair n x) ∈ D) ZFSet.omega X
  have hi {n x} : ZFSet.pair n x ∈ S ↔ ZFSet.pair q (ZFSet.pair n x) ∈ D := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact h
    · intro h
      exact ZFSet.mem_pairSep.mpr ⟨_, (hD.sub _ _ _ h).2.1, _, (hD.sub _ _ _ h).2.2, rfl, h⟩
  refine ⟨q, hq, S, ⟨pairSep_mem (by zfdef) omega_mem hD.set, fun z hz ↦ ?_, fun n ↦ ?_⟩,
    fun n hn s hs ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · have : (slice S n).Subsingleton := fun x hx y hy ↦ hD.uniq _ _ _ _ (hi.mp hx) (hi.mp hy)
    exact this.finite
  · obtain ⟨x, hx⟩ := hd n hn
    exact ⟨s, .refl hs.mem_left, x, hD.down _ _ _ _ hx hs, hi.mpr hx⟩

/-- The iterands which destroy Souslin trees give bounding extensions. -/
theorem supplies_treePoset_givesBounding {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) : Supplies (TreePoset.iterSpec M hκ ho) GivesBounding :=
  (supplies_treePoset_totallyProper hκ ho).mono fun _ _ ↦ givesBounding_of_totallyProper

end TopologyByExample.Forcing.PartitionPromise
