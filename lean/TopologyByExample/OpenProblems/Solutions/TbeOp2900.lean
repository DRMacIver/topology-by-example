/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Solutions.TbeOp2900.CircleShrinks
import TopologyByExample.OpenProblems.Solutions.TbeOp2900.Latitudes
import TopologyByExample.OpenProblems.Solutions.TbeOp2900.OpenDiameter
import TopologyByExample.OpenProblems.Solutions.TbeOp2900.SphereTopology
import TopologyByExample.OpenProblems.Solutions.TbeOp2900.SuspensionHomeo
import Mathlib.Tactic

/-!
# An open diameter map on every sphere of dimension at least two

Problem TBE-OP-2900 (W. J. Charatonik and A. Samulewicz; A. Illanes, *Hyperspaces of
continua*, Open Problems in Topology II, Ch. 32, Problem 3) asks whether, for every `n ≥ 2`, the
sphere `Sⁿ` admits a compatible metric for which the diameter map from the hyperspace of nonempty
closed sets onto `[0, diam Sⁿ]` is open. It does. The metrics are built by repeated suspension
inside a sup-metric cube, with the suspension of a model `X` embedded by the coordinates
`t ± λ min(t, 1 - t) xⱼ` for a small weight `λ` chosen at each stage. By induction on the
dimension, every finite configuration of diameter `D` can be moved, each point by at most `C h`,
to one of diameter at most `D - h`; every submaximal configuration can be enlarged by moving
points apart in height. Approximating a closed set by a finite net, these two perturbations show
that diameter takes all nearby values on every connected neighbourhood in the hyperspace.

This settles the case of spheres asked about in the catalogue statement; the question for more
general suspensions is not addressed.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

private noncomputable def weight (C : ℝ) := 1 / (128 * (C + 1))

private theorem weight_spec {C : ℝ} (h : 0 ≤ C) :
    0 < weight C ∧ weight C < 1 ∧ weight C * (C + 1) ≤ 1 / 128 := by
  dsimp [weight]
  have hp : 0 < 128 * (C + 1) := by positivity
  refine ⟨by positivity, (div_lt_one hp).2 (by linarith), ?_⟩
  rw [div_mul_eq_mul_div, div_le_div_iff₀ hp (by norm_num)]
  linarith

private theorem model_exists (n : ℕ) :
    ∃ (J : Type) (_ : Fintype J) (_ : Nonempty J) (S : Set (J → ℝ)) (C : ℝ),
      0 ≤ C ∧ BoundedCoords S ∧ Shrinks S C ∧ Nonempty (S ≃ₜ OnePoint (Fin (n + 1) → ℝ)) := by
  induction n with
  | zero =>
    have hb : BoundedCoords base := by
      intro x hx j
      cases j
      rcases hx with h | h <;> simp [h]
    exact ⟨Bool × Unit, inferInstance, inferInstance, susp circleWeight base, 257, by norm_num,
      bounded_susp hb (by norm_num [circleWeight]) (by norm_num [circleWeight]), circle_shrinks,
      ⟨suspHomeo (by norm_num [circleWeight]) baseHomeo⟩⟩
  | succ n ih =>
    obtain ⟨J, _, _, S, C, hC, hb, hg, ⟨e⟩⟩ := ih
    obtain ⟨hl, hl', hs⟩ := weight_spec hC
    refine ⟨Bool × J, inferInstance, inferInstance, susp (weight C) S, _, ?_,
      bounded_susp hb hl.le hl'.le, shrinks_susp hC hb hg hl hs, ⟨suspHomeo hl e⟩⟩
    dsimp [motionBound]
    positivity

/-- Every sphere of dimension at least two admits a compatible metric whose diameter map on
the hyperspace of nonempty closed subsets is open. -/
theorem proved : Opit2Ch18To37.CharatonikSamulewiczSphereOpenDiameterMap := by
  intro n hn
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  obtain ⟨J, _, _, S, C, hC, hb, hg, ⟨e⟩⟩ := model_exists k
  obtain ⟨hl, hl', hs⟩ := weight_spec hC
  let E := suspHomeo hl e
  have := sphereConnected (k + 1)
  have := sphereLocallyConnected ((k + 1) + 1)
  have := E.symm.compactSpace
  have := E.symm.surjective.connectedSpace E.symm.continuous
  have := E.isOpenEmbedding.locallyConnectedSpace
  rw [show 2 + k = k + 1 + 1 by omega]
  exact ⟨susp (weight C) S, inferInstance, ⟨E⟩, open_diameter_susp hl hl' hb
    (shrinks_susp hC hb hg hl hs)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2900
