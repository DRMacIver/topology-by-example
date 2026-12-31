/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Requests
public import TopologyByExample.Forcing.SplittingLimit.Build.Activation
import TopologyByExample.Forcing.Cardinals.CountableCovers

/-!
# Countably many new records at a splitting

A record is needed when the centre has already split or is the projection of
the impending split, and no existing record supplies the request there. For
each request the projection to its low level is injective on the designated
points, so only countably many records are needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a H K R Q N t q s z : ZFSet.{u}}

/-- A bound on the set of individual requests. -/
def targets (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.prod (aleph1In V) (ZFSet.prod (aleph1In V)
    (ZFSet.prod (powersetIn V (aleph1In V)) (powersetIn V (books V))))

theorem targets_mem : targets V ∈ V :=
  prod_mem aleph1In_mem (prod_mem aleph1In_mem
    (prod_mem (powersetIn_mem aleph1In_mem) (powersetIn_mem books_mem)))

theorem Form.bounded_focus (hq : Form V a H q) (h : Frame V a H)
    (hm : q ∈ V) (hz : z ∈ pin q) : focus q z ∈ targets V := by
  have hs := below_small h.small hq.hi
  have hp : z ∈ powersetIn V (aleph1In V) :=
    (mem_powersetIn aleph1In_mem).mpr ⟨trans (pin_mem hm) hz,
      fun _ hx ↦ mem_aleph1_trans (h.subset hq.hi (hq.sub hz) hx) hs⟩
  exact ZFSet.pair_mem_prod.mpr ⟨below_small h.small hq.lo, ZFSet.pair_mem_prod.mpr
    ⟨hs, ZFSet.pair_mem_prod.mpr ⟨hp, (mem_powersetIn books_mem).mpr ⟨book_mem hm, hq.2.1⟩⟩⟩⟩

/-- The request is outstanding and its centre has split, or now splits. -/
def Need (K R s q t : ZFSet.{u}) : Prop :=
  (∃ z ∈ pin q, t = focus q z) ∧ (Fork K (low t) (centre t) ∨ s ∩ low t = centre t) ∧
    ¬ ∃ r ∈ R, Supplies r t

/-- All outstanding requests to activate before this split. -/
def needed (V : Set ZFSet.{u}) [TransitiveModel V] (K R Q s : ZFSet.{u}) :=
  ZFSet.sep (fun t ↦ ∃ q ∈ Q, Need K R s q t) (targets V)

theorem need_definable (hk : K ∈ V) (hr : R ∈ V) (hs : s ∈ V) :
    Definable2 V (Need K R s) := by
  unfold Need focus
  zfdef

theorem needed_mem (hk : K ∈ V) (hr : R ∈ V) (hQ : Q ∈ V) (hs : s ∈ V) :
    needed V K R Q s ∈ V :=
  sep_mem_of_definable (by zfdef [need_definable hk hr hs]) targets_mem

theorem needed_count (h : Frame V a H) (hr : R ∈ V) (hs : s ∈ V)
    (hQ : Q ∈ V) (hc : IsCountableIn V Q) (hv : ∀ q ∈ Q, Form V a H q) :
    IsCountableIn V (needed V (apply H a) R Q s) := by
  have hd := need_definable h.km hr hs
  refine isCountableIn_biUnion hQ targets_mem hc hd fun q hq ↦ ?_
  have hf := hv q hq
  have hb := h.at_mem hf.lo
  have hm := trans hQ hq
  have he : ZFSet.sep (Need (apply H a) R s q) (targets V) ∈ V :=
    sep_mem_of_definable (by zfdef [hd]) targets_mem
  have hz := inter_mem hs hb
  have hj := forked_mem h.mem h.am hb
  refine SouslinPair.countable_of_relation he (insert_mem hz hj)
    (isCountableIn_insert hz hj (h.forks _ hf.lo)) (R := fun t d ↦ d = centre t) (by zfdef)
    (fun t ht ↦ ?_) (fun t ht u hu d _ he he' ↦ ?_)
  · obtain ⟨-, ⟨z, hZ, rfl⟩, hfork, -⟩ := ZFSet.mem_sep.mp ht
    rw [low_focus] at hfork
    exact ⟨_, ZFSet.mem_insert_iff.mpr (hfork.elim
      (fun h' ↦ .inr (mem_forked.mpr ⟨by
        simpa only [low_focus] using (hf.present hZ).centre_mem h, h'⟩))
      (fun h' ↦ .inl h'.symm)), rfl⟩
  obtain ⟨-, ⟨x, hx, rfl⟩, -⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨-, ⟨y, hy, rfl⟩, -⟩ := ZFSet.mem_sep.mp hu
  rw [centre_focus] at he he'
  exact congrArg (focus q) (hf.inj h hx hy (he.symm.trans he'))

/-- Add all outstanding records needed after registering N and splitting s. -/
theorem activate_at (h : Frame V a H) (hs : s ∈ apply H a)
    (hr : Active V a (apply H a) R) (he : Engaged (apply H a) R)
    (hQ : Q ∈ V) (hc : IsCountableIn V Q) (hv : ∀ q ∈ Q, Valid V a H q)
    (hg : Served (apply H a) R Q)
    (hN : N ∈ V) (hn : IsCountableIn V N) (hf : ∀ q ∈ N, Fresh V a H R q) :
    ∃ S, Active V a (apply H a) S ∧
      Adds R (needed V (apply H a) R (Q ∪ N) s) S := by
  have hsm := trans h.km hs
  have hqn := union_mem hQ hN
  have hu : ∀ q ∈ Q ∪ N, Form V a H q := fun q hq ↦
    (ZFSet.mem_union.mp hq).elim (fun h ↦ (hv q h).1) (fun h ↦ (hf q h).1)
  refine hr.activate h.am h.ac h.km (needed_mem h.km hr.mem hqn hsm)
    (needed_count h hr.mem hsm hqn (isCountableIn_union hQ hN hc hn) hu) ?_ ?_
  · intro t ht
    obtain ⟨_, q, hq, ⟨z, hz, rfl⟩, _⟩ := ZFSet.mem_sep.mp ht
    exact ((hu q hq).present hz).target h
  intro t ht
  obtain ⟨_, q, hq, ⟨z, hz, rfl⟩, _, hneed⟩ := ZFSet.mem_sep.mp ht
  rcases ZFSet.mem_union.mp hq with hq | hq
  · exact (hv q hq).stock h hr.mem he hz (fun hfork ↦ hneed (hg q hq z hz hfork))
  exact (hf q hq).2 z hz

end TopologyByExample.Forcing.SplittingLimit.Build
