/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.MetricSpace.Defs

import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

/-!
# Fixed points from coordinatewise approximations

In the compact product, the closed sets of approximate fixed points have
nonempty intersection as the error bound tends to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set

/-- A continuous self-map of a compact product has a fixed point if the displacement in every
coordinate can be made simultaneously arbitrarily small. -/
theorem fixed_of_approx {X : Type*} [MetricSpace X] [CompactSpace X]
    {f : (ℕ → X) → (ℕ → X)} (hf : Continuous f)
    (ha : ∀ ε : ℝ, 0 < ε → ∃ x, ∀ i, dist (x i) (f x i) < ε) :
    ∃ x, f x = x := by
  have : Nonempty (Ioi (0 : ℝ)) := ⟨⟨1, zero_lt_one⟩⟩
  let A (ε : Ioi (0 : ℝ)) : Set (ℕ → X) :=
    ⋂ i : ℕ, {x | dist (x i) (f x i) ≤ ε.val}
  have hclosed (ε : Ioi (0 : ℝ)) : IsClosed (A ε) := by
    refine isClosed_iInter fun i => isClosed_le ?_ continuous_const
    exact (continuous_apply i).dist ((continuous_apply i).comp hf)
  have hnonempty (ε : Ioi (0 : ℝ)) : (A ε).Nonempty := by
    obtain ⟨x, hx⟩ := ha ε.val ε.property
    exact ⟨x, mem_iInter.mpr fun i => (hx i).le⟩
  have hdir : Directed (· ⊇ ·) A := by
    intro ε δ
    let r : Ioi (0 : ℝ) := ⟨min ε.val δ.val, lt_min ε.property δ.property⟩
    have hmono {a b : Ioi (0 : ℝ)} (h : a.val ≤ b.val) : A a ⊆ A b :=
      fun _ hx => mem_iInter.mpr fun i => (mem_iInter.mp hx i : _ ≤ a.val).trans h
    exact ⟨r, hmono (min_le_left _ _), hmono (min_le_right _ _)⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    A hdir hnonempty (fun ε => (hclosed ε).isCompact) hclosed
  refine ⟨x, funext fun i => (eq_of_forall_dist_le fun ε hε => ?_).symm⟩
  exact mem_iInter.mp (mem_iInter.mp hx ⟨ε, hε⟩) i

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension
