/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsDerivative
public import TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Finite Cantor–Bendixson rank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} [Infinite D] {k n : ℕ}

/-- The intrinsic derivatives have the same level description. -/
theorem cb (r : ℕ) :
    cbDerivedSetIter r (univ : Set (Point D k n)) = {x | x.val.card + r ≤ n} := by
  induction r with
  | zero => exact Set.ext fun x ↦ iff_of_true (mem_univ _) x.upper
  | succ r ih =>
    rw [cbDerivedSetIter, ih, ← derivative, ← derivative, iterate_succ_apply']
    ext x
    change (x ∈ _ ∧ x ∈ closure (_ \ {x})) ↔ _
    rw [mem_derivedSet, accPt_iff_nhds, mem_closure_iff]
    constructor
    · intro ⟨_, hc⟩ U hu
      obtain ⟨V, hv, hvo, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨y, hy, hy', hne⟩ := hc V hvo hx
      exact ⟨y, ⟨hv hy, hy'⟩, hne⟩
    intro ha
    refine ⟨?_, fun U hu hx ↦ ?_⟩
    · have he : x ∈ derivedSet^[r.succ] (univ : Set (Point D k n)) := by
        rw [iterate_succ_apply', mem_derivedSet, accPt_iff_nhds]
        exact ha
      rw [derivative] at he ⊢
      exact le_trans (Nat.le_succ _) he
    obtain ⟨y, ⟨hy, hy'⟩, hne⟩ := ha U (hu.mem_nhds hx)
    exact ⟨y, hy, hy', hne⟩

theorem finite_rank : FiniteCantorBendixsonRankSpace (Point D k n) := by
  refine ⟨n + 1, ?_⟩
  rw [cb]
  exact eq_empty_of_forall_notMem fun x ↦ show ¬x.val.card + (n + 1) ≤ n by omega

end Point

end TopologyByExample.FiniteLevels
