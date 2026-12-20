/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameAlgebraBasis
public import TopologyByExample.Spaces.CWFrameTraces

/-!
# Nonvanishing of the trace sum for four squares

A pair of endomorphisms preserving the four quadratic evaluations gives
a sparse matrix with integer coefficients. Its weighted relation prevents
the two traces from adding to negative one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.CWFrame

/-- Preserving the evaluations with integral coordinates in degree two
forces a nonzero Lefschetz number in degrees zero, two and four. -/
public theorem algebra {V W : Type} [AddCommGroup V] [Module ℚ V] [AddCommGroup W] [Module ℚ W]
    (e : V ≃ₗ[ℚ] (Fin 3 → ℚ)) (hd : Module.finrank ℚ W = 4)
    (A : V →ₗ[ℚ] V) (B : W →ₗ[ℚ] W) (v : Fin 4 → V) (w : Fin 4 → W)
    (hv : ∀ i, e (v i) = vector i)
    (hi : ∀ i j, ∃ z : ℤ, e (A (v i)) j = (z : ℚ))
    (he : ∀ l : V →ₗ[ℚ] ℚ, ∃ m : W →ₗ[ℚ] ℚ, (∀ i, m (w i) = 2 * l (v i) ^ 2) ∧
      (∀ i, m (B (w i)) = 2 * l (A (v i)) ^ 2)) :
    1 + LinearMap.trace ℚ V A + LinearMap.trace ℚ W B ≠ 0 := by
  obtain ⟨p, -, D, hs, ha, hb⟩ := basis_and_columns e hd A B v w hv hi he
  exact traces_nonzero e p A B v hv D hs ha hb

end TopologyByExample.CWFrame
