/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.ClosedSequences
public import TopologyByExample.Forcing.Internal.Cube.ColumnMap
public import TopologyByExample.Forcing.Internal.Cube.TowerTrace

/-!
# The closure of a tower family's incidence sequence is sequentially compact

Outside the first few rows, almost inclusion and almost disjointness give implications
between two bits. These implications define closed conditions. If a sequence in the
closure has no convergent subsequence, it escapes each of the exceptional rows, so
its coordinate traces respect both relations. The diagonal argument now applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

open Internal TowerFamily

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B e : ZFSet.{u}} {hA : A ∈ M}
    {d : (cube hA).Sequence} {x : d.range.closure.subspace.Sequence}

/-- Transfer either polarity of the second coordinate, conditioned on the first. -/
private theorem ColumnMap.transfer (hc : ColumnMap A x.graph e)
    (hd : ∀ a ∈ A, Column d.graph a a) (hx : x.Escapes)
    {a b : ZFSet.{u}} (ha : a ∈ A) (hb : b ∈ A)
    (Q : Prop → Prop) (hq : OnTail a fun n ↦ Q (n ∈ b)) :
    OnTail (apply e a) fun n ↦ Q (n ∈ apply e b) := by
  let P (y : ZFSet.{u}) := a ∈ y → Q (b ∈ y)
  have hp : OnTail ZFSet.omega fun n ↦ P (apply d.graph n) := by
    obtain ⟨k, hk, ht⟩ := hq
    refine ⟨k, hk, fun n hn hkn h ↦ ?_⟩
    rw [← hd b hb n hn]
    exact ht n ((hd a ha n hn).mpr h) hkn
  have hl : ∀ y ∈ powersetIn M A, ∃ U ∈ opens M A, y ∈ U ∧ ∀ z ∈ U, P z → P y := by
    intro y hy
    have hF := insert_mem_finSubsetsIn hA ha (singleton_mem_finSubsetsIn hA hb)
    refine ⟨_, cylinder_open hA hF hy, self_mem_cylinder _ hy, fun z hz h ↦ ?_⟩
    have he := (mem_cylinder.mp hz).2
    unfold P
    rw [← he a (ZFSet.mem_insert _ _), ← he b
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))]
    exact h
  obtain ⟨k, hk, ht⟩ := hx.onTail_of_closure (hausdorff hA) hp hl
  refine ⟨k, hk, fun n hn hkn ↦ ?_⟩
  have hω := hc.subset a ha hn
  change Q (n ∈ apply e b)
  rw [hc.column b hb n hω]
  exact ht n hω hkn ((hc.column a ha n hω).mp hn)

/-- Taking coordinate traces of an escaping sequence preserves both almost relations. -/
theorem ColumnMap.respectsTower (hc : ColumnMap A x.graph e)
    (hd : ∀ a ∈ A, Column d.graph a a) (hx : x.Escapes) : RespectsTower A e :=
  ⟨fun _ ha _ hb ↦ hc.transfer hd hx ha hb id,
    fun _ ha _ hb ↦ hc.transfer hd hx ha hb Not⟩

/-- The desired compactum has convergent subsequences in the same model. -/
theorem tower_seqCompact (hT : IsTowerFamilyIn M A B) (hd : ∀ a ∈ A, Column d.graph a a) :
    Internal.SeqCompact M d.range.closure.val d.range.closure.traces := by
  refine Space.seqCompact_iff (S := d.range.closure.subspace) |>.mpr fun x ↦ ?_
  by_contra hn
  obtain ⟨e, he, h⟩ := exists_columnMap hA x.mem
  have hs : SplittingMap M A e :=
    (ColumnMap.splittingMap_iff (d := d.range.closure.lift x) h).mpr
      fun hc ↦ hn (d.range.isClosed_closure.of_lift hc)
  exact (h.respectsTower hd (Space.Sequence.escapes hn)).not_splittingMap hA he hT hs

end TopologyByExample.Forcing.InternalCube
