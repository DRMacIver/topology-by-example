/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Density
public import TopologyByExample.Forcing.MarkedTree.Club.First

/-!
# Intervals meeting a lower level

For each commitment above a given height only finitely many forbidden intervals
start below the height. A selection above their starting points must be above
their endpoints too.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel

/-- The lower part of the intervals of a commitment. -/
def pieces (T S e k d : ZFSet.{u}) : Set ZFSet.{u} :=
  {z | ∃ n ∈ ZFSet.omega, n ∉ k ∧ ∃ i ∈ d, Mark T e i n ∧
    ∃ a, First T S e i a ∧ z = ZFSet.pair i a}

/-- The intervals from all commitments above `d` that start below `d`. -/
def intervals (κ T S p d : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ e k, ZFSet.pair e k ∈ p ∧ k ∈ e ∧ d ∈ e ∧ z ∈ pieces T S e k d)
    (ZFSet.prod κ κ)

variable {κ T S p d e k i a x y z : ZFSet.{u}}

theorem finite_pieces (ht : Labels κ T) (he : e ∈ κ) (hd : d ∈ e) :
    (pieces T S e k d).Finite := by
  have hf := ht.2.2 e he
  have hv := (ZFSet.pair_mem_prod.mp (hf.1.1 (pair_apply_mem_of_isFunc hf.1 hd))).2
  have hb : {n | n ∈ apply (apply T e) d}.Finite := by
    obtain ⟨m, hm⟩ := mem_omega_iff.mp hv
    rw [hm]
    exact finite_zfNat m
  refine finite_of_relation hb (fun n z ↦ ∃ i, Mark T e i n ∧
    ∃ a, First T S e i a ∧ z = ZFSet.pair i a) ?_ ?_
  · rintro n _ _ _ ⟨i, hi, a, ha, rfl⟩ ⟨j, hj, b, hb, rfl⟩
    obtain rfl := hf.eq_of_pair_mem hi.1 hj.1
    rw [ha.unique hb]
  · rintro _ ⟨n, hn, -, i, hi, hm, a, ha, rfl⟩
    exact ⟨n, mark_bound ht he hd hn hm hi, i, hm, a, ha, rfl⟩

theorem finite_intervals (ht : Labels κ T) (hp : Cond κ T S p) :
    {z | z ∈ intervals κ T S p d}.Finite := by
  let C := {u : ZFSet.{u} × ZFSet.{u} | ZFSet.pair u.1 u.2 ∈ p ∧ d ∈ u.1}
  have hc : C.Finite :=
    hp.fin.of_injOn (f := fun x ↦ ZFSet.pair x.1 x.2) (fun _ h ↦ h.1)
      fun _ _ _ _ h ↦ Prod.ext (ZFSet.pair_inj.mp h).1 (ZFSet.pair_inj.mp h).2
  refine (hc.biUnion (t := fun u ↦ pieces T S u.1 u.2 d)
    fun u h ↦ finite_pieces ht (hp.coords h.1).1 h.2).subset ?_
  intro z hz
  obtain ⟨-, e, k, he, -, hd, h⟩ := ZFSet.mem_sep.mp hz
  exact Set.mem_iUnion₂.mpr ⟨(e, k), ⟨he, hd⟩, h⟩

theorem mem_intervals (hκ : ZFSet.IsOrdinal κ) (hp : Cond κ T S p) :
    ZFSet.pair i a ∈ intervals κ T S p d ↔
      i ∈ d ∧ ∃ e k, ZFSet.pair e k ∈ p ∧ k ∈ e ∧ d ∈ e ∧ First T S e i a ∧
        ∃ n ∈ ZFSet.omega, n ∉ k ∧ Mark T e i n := by
  rw [intervals, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, e, k, h, hk, hd, n, hn, hnk, j, hj, hm, b, hb, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hj, e, k, h, hk, hd, hb, n, hn, hnk, hm⟩
  · rintro ⟨hi, e, k, h, hk, hd, ha, n, hn, hnk, hm⟩
    have hs := hκ.isTransitive _ (hp.coords h).1
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hκ.isTransitive _ (hs hd) hi, hs ha.1⟩,
      e, k, h, hk, hd, n, hn, hnk, i, hi, hm, a, ha, rfl⟩

theorem permits_intervals (hκ : ZFSet.IsOrdinal κ) (hp : Cond κ T S p)
    (h : ZFSet.pair i a ∈ intervals κ T S p d) (hz : ZFSet.pair z z ∈ p) (hi : i ∈ z) :
    a ∈ z := by
  obtain ⟨-, e, k, hk, hke, -, ha, n, hn, hnk, hm⟩ := (mem_intervals hκ hp).mp h
  have he := hκ.mem (hp.coords hk).1
  exact ha.lt he (hκ.mem (hp.coords hz).1)
    ((hp.permits hk hz).2 hke i (he.isTransitive _ ha.1 ha.2.1.2.1) n hn hnk hm hi)

theorem intervals_below (hκ : ZFSet.IsOrdinal κ) (hp : Cond κ T S p)
    (hd : ZFSet.pair d d ∈ p) : intervals κ T S p d ⊆ ZFSet.prod d d := by
  intro z hz
  obtain ⟨i, -, a, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
  have hi := ((mem_intervals hκ hp).mp hz).1
  exact ZFSet.pair_mem_prod.mpr ⟨hi, permits_intervals hκ hp hz hd hi⟩

end TopologyByExample.Forcing.MarkedTree.Club
