/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1750.Pullback
public import TopologyByExample.OpenProblems.Solutions.TbeOp2156.Weights

/-!
# Restrictions on Bernoulli parameters topologically equivalent to the cubic root

A homeomorphism carrying `μ(s)` to `μ(r)` makes each of the two measures a continuous image of
the other, so the classification of mutual continuous images at the cubic root
(`TbeOp2156.classify_images`, problem TBE-OP-2156) bounds the topological equivalence class.

The argument was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean; the reduction to `TbeOp2156.classify_images` was made during integration.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1750

/-- If a homeomorphism `h` pushes `μ(s)` forward to `μ(r)`, then its inverse pushes `μ(r)`
forward to `μ(s)`. -/
theorem preserves_symm {r s : ℝ} (h : Stream ≃ₜ Stream) (hp : Preserves r s h) :
    Preserves s r h.symm := by
  intro t
  obtain ⟨n, E, he, -⟩ := t.presentation
  have hS : IsClopen {x : Stream | t.run (h.symm x) = true} := by
    have hw : IsClopen {y : Stream | initial n y ∈ E} :=
      (isClopen_discrete (E : Set (Word n))).preimage
        (continuous_pi fun i ↦ continuous_apply i.val)
    have : {x : Stream | t.run (h.symm x) = true} = h.symm ⁻¹' {y | initial n y ∈ E} := by
      ext x
      exact he _
    rw [this]
    exact hw.preimage h.symm.continuous
  obtain ⟨m, F, hF⟩ := clopen_words hS
  let u := Test.fromWords m F
  have hu (x : Stream) : u.run x = t.run (h.symm x) :=
    Bool.eq_iff_iff.mpr ((Test.run_fromWords m F x).trans (hF x).symm)
  obtain ⟨v, hv, hm⟩ := hp u
  refine ⟨u, hu, ?_⟩
  rw [← hm]
  exact Test.mass_congr s fun x ↦ (hv x).trans ((hu (h x)).trans (by simp))

/-- Only four parameters can be topologically equivalent to the specified cubic root. -/
theorem upper_bound {r s : ℝ} (hr0 : 0 < r) (hr1 : r < 1) (hr : r ^ 3 + r ^ 2 - 1 = 0)
    (hs0 : 0 ≤ s) (hs1 : s ≤ 1) (he : BernoulliHomeomorphic r s) :
    s = r ∨ s = 1 - r ∨ s = r ^ 2 ∨ s = 1 - r ^ 2 := by
  obtain ⟨h, hp⟩ := he
  obtain ⟨-, hp'⟩ := pushforward_iff.mp hp
  have hsr : BernoulliContinuousImage s r :=
    ⟨h.symm, pushforward_iff.mpr ⟨h.symm.continuous, preserves_symm h hp'⟩⟩
  exact TbeOp2156.classify_images hr0 hr1 hr hs0 hs1 ⟨h, hp⟩ hsr

end TopologyByExample.OpenProblems.Solutions.TbeOp1750
