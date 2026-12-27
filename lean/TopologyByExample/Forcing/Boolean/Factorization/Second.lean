/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.TwoStep
public import TopologyByExample.Forcing.Boolean.Factorization.Coordinate
public import TopologyByExample.Forcing.Boolean.Factorization.Refinement
public import TopologyByExample.Forcing.Boolean.Quotient.Poset

/-!
# The second stage is a dense image of the quotient by the first

A two-step condition survives in the first extension exactly when its
prefix lies in the first generic. Reading the second coordinate there is
a surjective complete embedding into the evaluated second forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TwoStep

open CompleteEmbedding

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {D : ForcedPosetData M P}
  {p σ : ZFSet.{u}}

/-- A valid pair lies below the image of its prefix. -/
theorem pair_le_first (hs : ZFSet.pair p σ ∈ twoStepP M P D) :
    (twoStepPoset M P D).Le (ZFSet.pair p σ) (apply (twoStepFstEmbedding M P D).fn p) := by
  have hl := le_first ((twoStepPoset M P D).cond _ hs)
  rw [first_pair hs] at hl
  exact hl

variable {G : Set ZFSet.{u}} (hG : IsGeneric P G)

theorem mem_first_quotient :
    ZFSet.pair p σ ∈ ((twoStepFstEmbedding M P D).quotient hG).P ↔
      ZFSet.pair p σ ∈ twoStepP M P D ∧ p ∈ G := by
  let j := twoStepFstEmbedding M P D
  rw [j.mem_quotient hG]
  refine and_congr_right fun hs ↦ ?_
  have hp := (mem_twoStepP.mp hs).1
  constructor
  · intro h
    refine hG.mem_of_compat hp fun r hr ↦ j.compat_of_apply (hG.subset hr) hp ?_
    obtain ⟨w, hw, hwr, hws⟩ := h r hr
    exact ⟨w, hw, hwr, hws.trans (pair_le_first hs)⟩
  · intro hg r hr
    obtain ⟨a, ha, har, hap⟩ := hG.directed hr hg
    have hl := strengthen hs hap
    exact ⟨_, hl.mem_left, (pair_le_first hl.mem_left).trans
      (j.mono _ (hG.subset ha) _ (hG.subset hr) har), hl⟩

theorem readPair_surjective {q : ZFSet.{u}} (hq : q ∈ (D.eval hG).P) :
    ∃ s ∈ ((twoStepFstEmbedding M P D).quotient hG).P, readPair D G s = q := by
  obtain ⟨p, hp, σ, hs, he⟩ := exists_pair_of_eval_mem hG hq
  exact ⟨_, (mem_first_quotient hG).mpr ⟨hs, hp⟩, (readPair_of_mem hs).trans he⟩

variable (D)

theorem readPair_denseMap : DenseMap ((twoStepFstEmbedding M P D).quotient hG)
    (D.eval hG) (readPair D G) where
  definable := readPair_definable D hG
  maps := by
    intro s hs
    obtain ⟨p, σ, rfl⟩ := pair_of_mem (((twoStepFstEmbedding M P D).mem_quotient hG).mp hs).1
    obtain ⟨hs, hp⟩ := (mem_first_quotient hG).mp hs
    rw [readPair_of_mem hs]
    exact eval_mem hG hs hp
  one := (readPair_eq P.one_mem_P D.Q_one_mem_B).trans (D.eval_one hG).symm
  mono := by
    intro s t hst
    obtain ⟨hs, hl⟩ := ((twoStepFstEmbedding M P D).quotient_le_iff hG).mp hst
    obtain ⟨p, σ, rfl⟩ := pair_of_mem hl.mem_left
    obtain ⟨q, τ, rfl⟩ := pair_of_mem hl.mem_right
    rw [readPair_of_mem hl.mem_left, readPair_of_mem hl.mem_right]
    exact eval_le hG hl ((mem_first_quotient hG).mp hs).2
  compatible := by
    intro s hs t ht hc
    let j := twoStepFstEmbedding M P D
    obtain ⟨p, σ, rfl⟩ := pair_of_mem ((j.mem_quotient hG).mp hs).1
    obtain ⟨q, τ, rfl⟩ := pair_of_mem ((j.mem_quotient hG).mp ht).1
    obtain ⟨hs, hp⟩ := (mem_first_quotient hG).mp hs
    obtain ⟨ht, hq⟩ := (mem_first_quotient hG).mp ht
    rw [readPair_of_mem hs, readPair_of_mem ht] at hc
    obtain ⟨r, hr, ν, ha, hb⟩ := lift_compat hG hs hp ht hq hc
    have hm := (mem_first_quotient hG).mpr ⟨ha.mem_left, hr⟩
    exact ⟨_, hm, (j.quotient_le_iff hG).mpr ⟨hm, ha⟩,
      (j.quotient_le_iff hG).mpr ⟨hm, hb⟩⟩
  dense := by
    intro q hq
    obtain ⟨s, hs, rfl⟩ := readPair_surjective hG hq
    exact ⟨s, hs, .refl hq⟩

/-- The comparison in `M[G]` from the quotient to the specified second forcing. -/
def secondEmbedding :
    CompleteEmbedding ((twoStepFstEmbedding M P D).quotient hG) (D.eval hG) :=
  (readPair_denseMap D hG).embedding

theorem secondEmbedding_dense : (secondEmbedding D hG).Dense :=
  (readPair_denseMap D hG).embedding_dense

theorem secondEmbedding_apply (hs : ZFSet.pair p σ ∈ twoStepP M P D) (hp : p ∈ G) :
    apply (secondEmbedding D hG).fn (ZFSet.pair p σ) = val G σ :=
  ((readPair_denseMap D hG).apply_graph ((mem_first_quotient hG).mpr ⟨hs, hp⟩)).trans
    (readPair_of_mem hs)

end TopologyByExample.Forcing.TwoStep
