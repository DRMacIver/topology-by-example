/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.SuccPairs

/-!
# Generic splitting at a successor stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CSIterSucc

namespace Stage

variable (s : Stage.{u}) {p q r : ZFSet.{u}}

open TransitiveModel

/-- The pairs from the successor filter form a generic filter on the two-step forcing. -/
theorem hPairs : IsGeneric s.two s.pairs := by
  have hsub : s.pairs ⊆ (s.two.P : Set ZFSet.{u}) := by
    rintro _ ⟨p, hp, ha, rfl⟩
    exact s.pair_mem (s.hJ.subset hp) ha
  have hup : ∀ ⦃p q⦄, p ∈ s.pairs → q ∈ s.two.P → s.two.Le p q → q ∈ s.pairs := by
    rintro _ z ⟨p, hp, ha, rfl⟩ hz h
    obtain ⟨q, hq, hb, rfl⟩ := s.realize hz
    exact ⟨q, s.hJ.upward hp hq ((s.pair_le (s.hJ.subset hp) ha hq hb).mp h), hb, rfl⟩
  refine ⟨⟨hsub, ?_, hup, ?_⟩, fun _ hD hd ↦ s.meets hD hd⟩
  · obtain ⟨z, hz, hm⟩ := s.meets s.two.P_mem (fun p hp ↦ ⟨p, hp, .refl hp⟩)
    exact hup hz s.two.one_mem_P (ForcingPoset.le_one' hm)
  rintro _ _ ⟨p, hp, ha, rfl⟩ ⟨q, hq, hb, rfl⟩
  obtain ⟨r, hr, hrp, hrq⟩ := s.hJ.directed hp hq
  have hc := ((csIterPoset_le_iff s.S s.hi).mp hrp).2.2.1 ha
  exact ⟨_, ⟨r, hr, hc, rfl⟩, (s.pair_le hrp.mem_left hc hrp.mem_right ha).mpr hrp,
    (s.pair_le hrq.mem_left hc hrq.mem_right hb).mpr hrq⟩

private theorem le_top_pair (hp : p ∈ s.post.P) (ha : s.α ∈ dom p)
    (hh : s.pre.Le (restrict p s.α) q) : s.two.Le (s.pair p) (ZFSet.pair q s.Q.qOne) := by
  obtain ⟨ht, hf⟩ := s.coord hp ha
  have htM := s.M.model.trans s.Q.B_mem ht
  have htN := s.Q.B_names _ ht
  refine twoStepPoset_le_iff.mpr ⟨s.pair_mem hp ha, pair_one_mem_twoStepP hh.mem_right,
    hh, (forcesMem_iff_forall_generic s.M s.pre hh.mem_left
      (opairName_mem s.pre.one_mem htM s.Q.Q_one_mem) s.Q.Q_le_mem
      (isName_opairName s.pre.one_mem_P htN s.Q.Q_one_name) s.Q.Q_le_name).mpr ?_⟩
  intro G hG hrG
  rw [val_opairName hG.one_mem, ← s.Q.eval_le hG, ← s.Q.eval_one hG]
  apply (s.Q.eval hG).le_one
  rw [s.Q.eval_P hG]
  exact (truth_mem hG htM s.Q.Q_P_mem htN s.Q.Q_P_name).mpr ⟨_, hrG, hf⟩

/-- The generic on the first factor coincides with restriction. -/
theorem fst : (twoStepFstEmbedding s.M s.pre s.Q).preimage s.pairs = s.K := by
  ext p
  change p ∈ s.pre.P ∧ apply _ p ∈ s.pairs ↔ p ∈ s.pre.P ∧ p ∈ s.J
  refine and_congr_right fun hp ↦ ?_
  rw [twoStepFstEmbedding_apply hp]
  constructor
  · rintro ⟨q, hq, _, e⟩
    exact (ZFSet.pair_inj.mp e).1 ▸ (s.restrict_mem hq).2
  intro hpJ
  obtain ⟨q, hq, ha, _⟩ := s.hPairs.one_mem
  obtain ⟨r, hr, hrq, hrp⟩ := s.hJ.directed hq hpJ
  have hb := ((csIterPoset_le_iff s.S s.hi).mp hrq).2.2.1 ha
  have hle := s.le_top_pair hrq.mem_left hb (s.le_old hp hrp)
  exact s.hPairs.upward ⟨r, hr, hb, rfl⟩ hle.mem_right hle

/-- The evaluations of the active last coordinates are generic over the earlier extension. -/
theorem hH : IsGeneric (s.Q.eval s.hK) s.H := by
  have h := twoStep_generic_split s.M s.pre s.Q s.hPairs
  dsimp only at h
  rw [s.fst] at h
  obtain ⟨_, hg⟩ := h
  have he : {y | ∃ p ∈ s.K, ∃ τ, ZFSet.pair p τ ∈ s.pairs ∧ val s.K τ = y} = s.H := by
    ext y
    constructor
    · rintro ⟨q, _, τ, ⟨p, hp, ha, e⟩, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
      exact ⟨p, hp, ha, rfl⟩
    rintro ⟨p, hp, ha, rfl⟩
    exact ⟨_, s.restrict_mem hp, _, ⟨p, hp, ha, rfl⟩, rfl⟩
  rw [he] at hg
  exact hg

/-- The iterated extension using the two generic filters. -/
abbrev step := s.before.extend (s.Q.eval s.hK) s.hH

end Stage

end CSIterSucc

end TopologyByExample.Forcing
