/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaLines
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Convergence by independent one-coordinate changes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

/-- Moving a different coordinate at each step gives a nonconstant
injective sequence converging to the base tuple. -/
theorem sequence {X I : Type} [TopologicalSpace X] [Nontrivial X] [Infinite I] :
    HasNontrivialConvergentSequence (Space X I) := by
  obtain ⟨a, z, haz⟩ := exists_pair_ne X
  let k := Infinite.natEmbedding I
  let e (n : ℕ) := (a, k n)
  let b := (Prod.fst : X × I → X)
  let f (n : ℕ) : Space X I := line (base b) (e n) z
  have hi : Function.Injective e := fun _ _ h ↦ k.injective (congrArg Prod.snd h)
  refine ⟨f, base b, ?_, tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun i ↦ ?_)⟩
  · intro m n h
    by_contra hne
    have he : (f m).val (e m) = (f n).val (e m) := congrArg (project (e m)) h
    exact haz ((line_away (base b) (e n) z (hi.ne hne)).symm.trans
      (he.symm.trans (project_line _ _ _)))
  refine tendsto_const_nhds.congr' ?_
  apply eventually_atTop.mpr
  by_cases h : i ∈ range e
  · obtain ⟨m, rfl⟩ := h
    exact ⟨m + 1, fun n hn ↦ (line_away (base b) (e n) z (hi.ne (Nat.ne_of_lt hn))).symm⟩
  exact ⟨0, fun n _ ↦ (line_away (base b) (e n) z (fun he ↦ h ⟨n, he.symm⟩)).symm⟩

end TopologyByExample.HomogeneousSigma
