/-
Copyright (c) 2026 Sohail Farhangi, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Sohail Farhangi, Evgenii Pavlov

Adapted from Sohail Farhangi's Lean-Certificates, produced by OpenAI Codex.
Modified for Topology by Example by OpenAI Codex (GPT-6) under the direction
of Evgenii Pavlov. See README.md for the source revision and port details.
-/
module
public import Katznelson.Smooth
public import Katznelson.Split
public import Katznelson.Shifted

@[expose] public section
noncomputable section
namespace Katznelson.FiniteRotation.Stage
open Spin

variable {m n d : ℕ} {κ : ℝ} {O : Outer m κ} (A : Stage O n)

theorem smooth_shift (hk : 0 < κ) (hk' : κ < 1)
    (hn : (d:ℝ) < (n:ℝ)*O.S.ν^2) :
    ∃ f : (Fin (A.M+n) → Torus) → Spin, Continuous f ∧
      ∀ L : Submodule ℝ (Fin (A.M+n) → ℝ), Module.finrank ℝ ((Fin (A.M+n) → ℝ) ⧸ L) ≤ d →
      ∃ u ∈ L, ∀ x, dist (f (x + dropT u)) (twist m 1 * f x) ≤ ((d:ℝ)+5)*κ := by
  obtain ⟨f,hf,h⟩ := smooth_cover dropT drop_onto A.screen hk' A.budget_pos A.screen_close
  refine ⟨f,hf,fun L hL => ?_⟩
  obtain ⟨u,hu,hw⟩ := A.screen_move hk hn L hL
  refine ⟨u,hu,fun x => ?_⟩
  obtain ⟨v,rfl⟩ := drop_onto x
  rw [← drop_add]
  apply (dist_triangle _ (A.screen (v+u)) _).trans
  apply (add_le_add (h _) (dist_triangle _ (twist m 1 * A.screen v) _)).trans
  rw [spin_left,dist_comm (A.screen v)]
  linarith [hw v,h v]

end Katznelson.FiniteRotation.Stage
end
