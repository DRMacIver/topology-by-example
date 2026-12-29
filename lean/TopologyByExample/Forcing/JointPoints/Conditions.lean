/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Data

/-!
# Conditions for the joint order

The sequence in a condition has countable ordinal length. Its values are full
tuples of labels. Only the active coordinates are frozen. All commitments and
promises are determined by those coordinates, and the entries at each coordinate
are separated from the omitted point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J P T U W x i v C p δ a Φ α : ZFSet.{u}}

/-- A condition for the joint order. -/
structure Cond (V : Set ZFSet.{u}) [TransitiveModel V] (I J p : ZFSet.{u}) : Prop where
  /-- The given components assemble to the condition. -/
  eq : p = pack V I J (active p) (len p) (seq p) (commits p) (keep p)
  /-- The active coordinates form a countable set. -/
  coords : active p ∈ ctbl V I
  /-- The sequence has countable ordinal length. -/
  ord : len p ∈ aleph1In V
  /-- The sequence belongs to the model. -/
  table : seq p ∈ V
  /-- Its values are full tuples. -/
  func : ZFSet.IsFunc (len p) (tuples V I) (seq p)
  /-- At every coordinate the range is separated from the omitted point. -/
  small : ∀ i ∈ I, SmallAt V i (ran (seq p))
  /-- A countable set of commitments. -/
  commit : commits p ∈ ctbl V J
  /-- Each commitment uses only active coordinates. -/
  support : commits p ⊆ opens V I (active p)
  /-- A countable set of promises. -/
  pro : keep p ∈ ctbl V (promises V I J)
  /-- Every open in each promise uses only active coordinates. -/
  sides : ∀ P ∈ keep p, P ⊆ opens V I (active p)

/-- The set of conditions. -/
def conds (V : Set ZFSet.{u}) [TransitiveModel V] (I J : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ ZFSet.IsFunc (len p) (tuples V I) (seq p) ∧
    (∀ i ∈ I, SmallAt V i (ran (seq p))) ∧ (∀ U ∈ commits p, U ∈ opens V I (active p)) ∧
    ∀ P ∈ keep p, ∀ U ∈ P, U ∈ opens V I (active p))
    (ZFSet.prod (ZFSet.prod
      (ZFSet.prod (ctbl V I) (ZFSet.prod (aleph1In V)
        (powersetIn V (ZFSet.prod (aleph1In V) (tuples V I)))))
      (ZFSet.prod (ctbl V J) (ctbl V (promises V I J)))) {pars V I J})

/-- Construct a condition from its components. -/
theorem cond_pack (hv : v ∈ ctbl V I) (hδ : δ ∈ aleph1In V) (ha : a ∈ V)
    (hf : ZFSet.IsFunc δ (tuples V I) a) (hs : ∀ i ∈ I, SmallAt V i (ran a))
    (hc : C ∈ ctbl V J) (ho : C ⊆ opens V I v) (hp : Φ ∈ ctbl V (promises V I J))
    (ht : ∀ P ∈ Φ, P ⊆ opens V I v) : Cond V I J (pack V I J v δ a C Φ) := by
  constructor <;> simp only [active_pack, len_pack, seq_pack, commits_pack, keep_pack] <;>
    assumption

namespace Ideal

variable (H : Ideal V I J)
include H

theorem conds_mem : conds V I J ∈ V := by
  have hi := H.mem
  have hj := H.memJ
  have hx := tuples_mem hi
  have hp := promises_mem hi hj
  have ho := definable_opens hi
  have hd : Definable1 V (fun p ↦ ZFSet.IsFunc (len p) (tuples V I) (seq p)) :=
    .isFunc' (.app1 def_len (fun _ ↦ len_mem) (.var 0)) (.const hx)
      (.app1 def_seq (fun _ ↦ seq_mem) (.var 0))
  have hs : Definable1 V (fun p ↦ ∀ i ∈ I, SmallAt V i (ran (seq p))) :=
    .ball' (.const hi) (definable_smallAt.app (.var 0)
      (.ran (.app1 def_seq (fun _ ↦ seq_mem) (.var 1))))
  have ht : Definable2 V (fun p U ↦ U ∈ opens V I (active p)) :=
    ho.app (.app1 def_active (fun _ ↦ active_mem) (.var 0)) (.var 1)
  refine sep_mem_of_definable ?_
    (prod_mem (prod_mem (prod_mem (ctbl_mem hi) (prod_mem aleph1In_mem
      (powersetIn_mem (prod_mem aleph1In_mem hx)))) (prod_mem (ctbl_mem hj) (ctbl_mem hp)))
      (singleton_mem (pars_mem hi hj)))
  refine .and hd (.and hs (.and ?_ ?_))
  · exact .ball' (.app1 def_commits (fun _ ↦ commits_mem) (.var 0)) (ht.app (.var 1) (.var 0))
  · exact .ball' (.app1 def_keep (fun _ ↦ keep_mem) (.var 0))
      (.ball' (.var 0) (ht.app (.var 2) (.var 0)))

theorem cond_iff : p ∈ conds V I J ↔ Cond V I J p := by
  have hA := prod_mem (aleph1In_mem (M := V)) (tuples_mem H.mem)
  constructor
  · intro h
    obtain ⟨hp, hf, hs, ho, ht⟩ := ZFSet.mem_sep.mp h
    obtain ⟨q, hq, t, he, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain rfl := ZFSet.mem_singleton.mp he
    obtain ⟨b, hb, c, hc, rfl⟩ := ZFSet.mem_prod.mp hq
    obtain ⟨v, hv, s, hseq, rfl⟩ := ZFSet.mem_prod.mp hb
    obtain ⟨δ, hδ, a, ha, rfl⟩ := ZFSet.mem_prod.mp hseq
    obtain ⟨C, hC, Φ, hΦ, rfl⟩ := ZFSet.mem_prod.mp hc
    simp only [len, seq, active, commits, keep, fst_pair, snd_pair] at hf hs ho ht
    exact cond_pack hv hδ (trans (powersetIn_mem hA) ha) hf hs hC (fun _ h ↦ ho _ h) hΦ
      fun _ h _ h' ↦ ht _ h _ h'
  · intro hp
    refine ZFSet.mem_sep.mpr ⟨?_, hp.func, hp.small, fun _ h ↦ hp.support h,
      fun _ h _ h' ↦ hp.sides _ h h'⟩
    have ha : seq p ∈ powersetIn V (ZFSet.prod (aleph1In V) (tuples V I)) := by
      refine (mem_powersetIn hA).mpr ⟨hp.table, fun z hz ↦ ?_⟩
      obtain ⟨α, hα, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hp.func.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hp.ord hα, hx⟩
    rw [hp.eq]
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hp.coords, ZFSet.pair_mem_prod.mpr ⟨hp.ord, ha⟩⟩, ZFSet.pair_mem_prod.mpr
        ⟨hp.commit, hp.pro⟩⟩, ZFSet.mem_singleton.mpr rfl⟩

end Ideal

namespace Cond

variable (hp : Cond V I J p)
include hp

theorem mem (H : Ideal V I J) : p ∈ V := trans H.conds_mem (H.cond_iff.mpr hp)

theorem point (hα : α ∈ len p) : apply (seq p) α ∈ tuples V I :=
  apply_mem_codomain hp.func hα

theorem ordinal (hα : α ∈ len p) : α ∈ aleph1In V :=
  isOrdinal_aleph1In.isTransitive _ hp.ord hα

theorem promise (H : Ideal V I J) (h : P ∈ keep p) : P ∈ promises V I J :=
  ((mem_ctbl (promises_mem H.mem H.memJ)).mp hp.pro).2.1 h

theorem small_commit (H : Ideal V I J) (h : U ∈ commits p) : U ∈ J :=
  ((mem_ctbl H.memJ).mp hp.commit).2.1 h

end Cond

end TopologyByExample.Forcing.CompactPoints.Joint
