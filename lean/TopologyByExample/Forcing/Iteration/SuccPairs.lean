/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.SuccOrder

/-!
# The dense part with active last coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CSIterSucc

namespace Stage

variable (s : Stage.{u}) {p q r : ZFSet.{u}}

/-- With active last coordinate the associated pair is a condition. -/
theorem pair_mem (hp : p ∈ s.post.P) (ha : s.α ∈ dom p) : s.pair p ∈ s.two.P :=
  mem_twoStepP.mpr ⟨s.restrict_pre hp, s.coord hp ha⟩

/-- Inserting the last coordinate realizes any two-step condition. -/
theorem realize {z : ZFSet.{u}} (hz : z ∈ s.two.P) :
    ∃ p ∈ s.post.P, s.α ∈ dom p ∧ s.pair p = z := by
  change z ∈ twoStepP s.M s.pre s.Q at hz
  unfold twoStepP at hz
  obtain ⟨q, _, τ, _, rfl, _⟩ := (ZFSet.mem_sep.mp hz).2
  obtain ⟨hp, hr, ha⟩ := csIter_succ_insert s.S s.hα s.hi hz
  exact ⟨_, hp, mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩, by rw [pair, hr, ha]⟩

/-- The order agrees with the two-step order on the active conditions. -/
theorem pair_le (hp : p ∈ s.post.P) (ha : s.α ∈ dom p)
    (hq : q ∈ s.post.P) (hb : s.α ∈ dom q) :
    s.two.Le (s.pair p) (s.pair q) ↔ s.post.Le p q := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨_, _, hh, hf⟩ := twoStepPoset_le_iff.mp h
    have h₀ := csIter_le_restrict_self s.S s.lo s.hi s.lo_subset hp
    have h₁ := (csIter_le_iff_of_mem s.S s.lo s.hi s.lo_subset hh.mem_left hh.mem_right).mpr hh
    exact s.le_of_restrict hq (h₀.trans h₁) fun _ ↦ ⟨ha, hf⟩
  exact twoStepPoset_le_iff.mpr ⟨s.pair_mem hp ha, s.pair_mem hq hb,
    csIter_le_restrict s.S s.lo s.hi h,
    ((csIterPoset_le_iff s.S s.hi).mp h).2.2.2 _ (ZFSet.mem_insert _ _) hb⟩

/-- If necessary, add a top name to activate the last coordinate. -/
theorem active (hp : p ∈ s.post.P) :
    ∃ q ∈ s.post.P, s.α ∈ dom q ∧ s.post.Le q p := by
  by_cases ha : s.α ∈ dom p
  · exact ⟨p, hp, ha, .refl hp⟩
  obtain ⟨q, hq, hb, he⟩ := s.realize (pair_one_mem_twoStepP (s.restrict_pre hp))
  have h := csIter_le_restrict_self s.S s.lo s.hi s.lo_subset hq
  rw [(ZFSet.pair_inj.mp he).1] at h
  exact ⟨_, hq, hb, s.le_of_restrict hp h fun h ↦ (ha h).elim⟩

/-- The inverse image of an internal set of pairs is internal. -/
theorem preimage_mem {D : ZFSet.{u}} (hD : D ∈ s.M.carrier) :
    ZFSet.sep (fun p ↦ s.α ∈ dom p ∧ s.pair p ∈ D) s.post.P ∈ s.M.carrier := by
  let E (p : ZFSet.{u}) := ∃ r ∈ s.pre.P, ∃ τ ∈ s.Q.B,
    r = restrict p s.α ∧ ZFSet.pair s.α τ ∈ p ∧ ZFSet.pair r τ ∈ D
  have ht := s.M.model.trans
  have hn := TransitiveModel.nonempty (M := s.M.carrier)
  have hE : Definable1 s.M.carrier E := by
    have hd := Delta0Pred.bex_const ht s.pre.P_mem (Delta0Pred.bex_const ht s.Q.B_mem
      (((Delta0Pred.isRestrict ht hn 3 0 2).spec s.index_mem).and
        (((Delta0Pred.pair_mem ht hn 0 1 3).spec s.index_mem).and
          (Delta0Pred.pair_mem_const ht hn hD 1 0))))
    exact hd.toDefinable.of_iff fun _ _ => Iff.rfl
  have he : ZFSet.sep (fun p ↦ s.α ∈ dom p ∧ s.pair p ∈ D) s.post.P = ZFSet.sep E s.post.P := by
    ext p
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hp ↦ ?_
    have hfun := ((mem_csIterP s.S s.hi).mp hp).2.1
    constructor
    · rintro ⟨ha, hd⟩
      exact ⟨_, s.restrict_pre hp, _, (s.coord hp ha).1, rfl, pair_apply_mem hfun ha, hd⟩
    rintro ⟨r, _, τ, _, rfl, hτ, h⟩
    exact ⟨mem_dom.mpr ⟨_, hτ⟩, by rwa [pair, apply_eq_of_mem hfun hτ]⟩
  rw [he]
  exact TransitiveModel.sep_mem_of_definable hE s.post.P_mem

/-- The induced family meets every dense set of the two-step iteration. -/
theorem meets {D : ZFSet.{u}} (hD : D ∈ s.M.carrier) (hd : s.two.IsDense D) :
    ∃ z ∈ s.pairs, z ∈ D := by
  have h : s.post.IsDense (ZFSet.sep (fun p ↦ s.α ∈ dom p ∧ s.pair p ∈ D) s.post.P) := by
    intro p hp
    obtain ⟨q, hq, hb, hqp⟩ := s.active hp
    obtain ⟨z, hz, hzq⟩ := hd _ (s.pair_mem hq hb)
    obtain ⟨r, hr, ha, rfl⟩ := s.realize hzq.mem_left
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hr, ha, hz⟩, ((s.pair_le hr ha hq hb).mp hzq).trans hqp⟩
  obtain ⟨p, hp, h⟩ := s.hJ.meets_dense _ (s.preimage_mem hD) h
  obtain ⟨_, ha, hx⟩ := ZFSet.mem_sep.mp h
  exact ⟨_, ⟨p, hp, ha, rfl⟩, hx⟩

end Stage

end CSIterSucc

end TopologyByExample.Forcing
