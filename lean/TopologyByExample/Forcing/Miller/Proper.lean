/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Fusion
public import TopologyByExample.Forcing.Miller.Antichain
public import TopologyByExample.Forcing.Miller.Spec

/-!
# Axiom A and properness of Miller forcing

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The Miller fusion relations witness Axiom A internally. -/
theorem millerPoset_isAxiomA : IsAxiomAIn M (millerPoset M) := by
  obtain ⟨s, hs, hf, hd, he⟩ := exists_millerLeSeq (M := M)
  refine ⟨s, hs, hf, hd, ?_, ?_, ?_⟩
  · intro n hn
    rw [he n hn, he _ (ZFSet.omega_succ hn)]
    simp only [pair_mem_millerLeAtSet]
    exact ⟨millerLeAtSet_subset n, fun _ ht ↦ .refl (mem_millerP.mp ht),
      fun _ _ _ h h' ↦ h.trans h', fun _ _ h ↦ h.le,
      fun _ _ h ↦ h.mono (fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx)⟩
  · intro r hr hr' hdesc
    obtain ⟨T, ht, h⟩ := miller_fusion hr hr' fun n hn ↦ by
      have hl := hdesc n hn
      rwa [he n hn, pair_mem_millerLeAtSet] at hl
    exact ⟨T, ht, fun n hn ↦ by rw [he n hn, pair_mem_millerLeAtSet]; exact h n hn⟩
  · intro T ht n hn A hA ha
    obtain ⟨S, hs', hl, hc⟩ := miller_axiomA_compat (mem_millerP.mp ht) hn hA ha
    exact ⟨S, hs', by rw [he n hn, pair_mem_millerLeAtSet]; exact hl, hc⟩

theorem millerPoset_isProper : IsProperIn M (millerPoset M) :=
  isProperIn_of_isAxiomA _ millerPoset_isAxiomA

variable (N : CTM.{u})

theorem millerIterSpec_allProper : CSIterAllProper N (millerIterSpec N) := by
  intro γ hγ K hK
  rw [millerIterStageQ_eval N hγ hK]
  exact millerPoset_isProper

/-- The countable-support Miller iteration is proper. -/
theorem millerIterPoset_isProper : IsProperIn N.carrier (millerIterPoset N) :=
  csIter_isProper _ (millerIterSpec_allProper N)

end TopologyByExample.Forcing
