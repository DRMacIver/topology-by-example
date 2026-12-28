/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer071
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Failure of productivity for p-sequential groups

Every sequential space is p-sequential for any free ultrafilter p,
and p-sequentiality implies countable tightness. The Fréchet group
of TBE-OP-0473 therefore rules out both product principles, since its
square has uncountable tightness and is a retract of its countable power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ProfilePSequential

open Opit1GeneralContinuaAlgCp

variable {X : Type} [TopologicalSpace X] {p : BetaNatRemainder}

/-- A convergent sequence also converges along any free ultrafilter. -/
public theorem of_sequential [SequentialSpace X] (p : BetaNatRemainder) :
    IsPSequential p X := by
  intro A h
  apply IsSeqClosed.isClosed
  intro s y hs ht
  have hp : (p.val : Filter ℕ) ≤ cofinite := p.property
  exact h s y hs (ht.mono_left (hp.trans_eq Nat.cofinite_eq_atTop))

/-- The points approximated by countable subsets of a set are closed
under p-limits. -/
public theorem tight (h : IsPSequential p X) : CountablyTightSpace X := by
  constructor
  intro A x hx
  let D := {x | ∃ B ⊆ A, B.Countable ∧ x ∈ closure B}
  have hd : IsClosed D := by
    apply h
    intro s y hs ht
    choose B hb hc he using hs
    exact ⟨⋃ n, B n, iUnion_subset hb, countable_iUnion hc,
      isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun n ↦
        closure_mono (subset_iUnion B n) (he n))⟩
  have ha : A ⊆ D := fun y hy ↦ ⟨{y}, singleton_subset_iff.mpr hy,
    countable_singleton _, subset_closure rfl⟩
  exact closure_minimal ha hd hx

/-- The square is a continuous retract of the countable power. -/
public theorem square (h : IsPSequential p (ℕ → X)) : IsPSequential p (X × X) := by
  intro A ha
  let f (w : ℕ → X) := (w 0, w 1)
  let g (x : X × X) (i : ℕ) := if i = 0 then x.1 else x.2
  have hf : Continuous f := (continuous_apply 0).prodMk (continuous_apply 1)
  have hg : Continuous g := continuous_pi fun i ↦ by
    by_cases hi : i = 0
    · simpa [g, hi] using (continuous_fst (X := X) (Y := X))
    simpa [g, hi] using (continuous_snd (X := X) (Y := X))
  have he : IsClosed (f ⁻¹' A) := h _ fun s y hs ht ↦
    ha (f ∘ s) (f y) hs ((hf.tendsto y).comp ht)
  have eq : g ⁻¹' (f ⁻¹' A) = A := by ext x; simp [g, f]
  exact eq ▸ he.preimage hg

/-- No free ultrafilter enjoys Comfort's two-factor product property. -/
public theorem op2390 : ¬ ComfortPSequentialGroupsClosedUnderFiniteProducts := by
  rintro ⟨p, hp⟩
  obtain ⟨G, g, t, hg, ht, hf, hn⟩ := Solutions.TbeOp0473.square_uncountable_tightness
  exact hn (tight (hp G G hg ht (of_sequential p) hg ht (of_sequential p)))

/-- No free ultrafilter enjoys Comfort's countable product property. -/
public theorem op3259 : ¬ ComfortPSequentialGroupsClosedUnderCountableProducts := by
  rintro ⟨p, hp⟩
  obtain ⟨G, g, t, hg, ht, hf, hn⟩ := Solutions.TbeOp0473.square_uncountable_tightness
  exact hn (tight (square (hp (fun _ ↦ G) (fun _ ↦ ⟨hg, ht, of_sequential p⟩))))

assert_standard_axioms op2390
assert_standard_axioms op3259

end TopologyByExample.OpenProblems.Resolved.ProfilePSequential
