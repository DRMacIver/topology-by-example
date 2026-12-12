/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.Blocks

/-!
# Prescribing ordinal records after finite Vietoris tests

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by
Claude agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Filter Topology TopologicalSpace Function

noncomputable section

open WijsmanBaire PiNat

/-- Beyond a sufficiently long prefix, one may prescribe any sufficiently large common
record at a specified level without leaving a given nonempty Vietoris open set. -/
theorem record_refine (i : ℕ) {U : Set (VietorisHyperspace (Block i))}
    (ho : IsOpen U) (hU : U.Nonempty) : ∃ L : ℕ, ∀ m ≥ L, ∃ b : CTK, ∀ d > b,
      (U ∩ recordSet i m d).Nonempty := by
  classical
  obtain ⟨A, ha⟩ := hU
  obtain ⟨O, V, hO, hAO, hfin, hV, hin⟩ := exists_basic_nhd ho ha
  let T := insert O V
  have ht : T.Finite := hfin.insert O
  let := ht.fintype
  have hit (W : ↥T) : ∃ x : Block i, x ∈ W.val ∩ O := by
    obtain ⟨W, hw⟩ := W
    rcases hw with rfl | hw
    · obtain ⟨x, hx⟩ := A.property.2
      exact ⟨x, hAO hx, hAO hx⟩
    · obtain ⟨x, hx, hxw⟩ := (hV W hw).2
      exact ⟨x, hxw, hAO hx⟩
  have opened (W : ↥T) : IsOpen W.val := by
    rcases W.property with e | h
    · simpa [e] using hO
    · exact (hV _ h).1
  choose a hA using hit
  choose len hlen using fun W ↦ exists_cylinder_subset ((opened W).inter hO) (hA W)
  refine ⟨Finset.univ.sup len, fun m hm ↦ ?_⟩
  let old := (fun p : ↥T × ℕ ↦ ((a p.1).val p.2).fv) '' (univ ×ˢ Iio m)
  obtain ⟨b, hb⟩ := exists_gt_of_finite (s := old) ((finite_univ.prod (finite_Iio m)).image _)
  refine ⟨b, fun d hd ↦ ?_⟩
  let word (W : ↥T) := Function.update (a W).val m (⟨0, d⟩ : Letter CTK)
  choose pt hpt using fun W ↦ extend_prefix i (word W) (m + 1)
  have near (W : ↥T) : pt W ∈ W.val ∩ O := by
    apply hlen W
    intro j hj
    have hjm : j < m := hj.trans_le ((Finset.le_sup (Finset.mem_univ W)).trans hm)
    simpa [word, hjm.ne] using hpt W j (by omega)
  let F : VietorisHyperspace (Block i) :=
    ⟨range pt, (finite_range pt).isClosed, ⟨_, mem_range_self (⟨O, mem_insert O V⟩ : ↥T)⟩⟩
  refine ⟨F, hin F ?_ ?_, ?_⟩
  · rintro _ ⟨W, rfl⟩
    exact (near W).2
  · intro W hw
    let j : ↥T := ⟨W, mem_insert_of_mem _ hw⟩
    exact ⟨pt j, mem_range_self _, (near j).1⟩
  · rintro _ ⟨W, rfl⟩
    refine ⟨?_, fun j hj ↦ ?_⟩
    · simpa [fOf, word] using congrArg Letter.fv (hpt W m (by omega))
    · have e := hpt W j (by omega)
      change ((pt W).val j).fv < d
      rw [e]
      simp only [word, Function.update_of_ne hj.ne]
      exact (hb _ ⟨(W, j), ⟨mem_univ _, hj⟩, rfl⟩).trans hd

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

