/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitLefschetz.Comparison

/-!
# Descending twisted chain homotopies

Two augmentation-preserving lifts with the same twist induce
chain homotopic maps on the quotient, over the rational numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OrbitLefschetz

open TriangleGroups.Dual

variable {A : ℕ → Type} (d : ∀ n, V (A (n + 1)) →ₗ[ℚ] V (A n))
  (u v : ∀ n, Module.End ℚ (V (A n)))

/-- A chain homotopy between endomorphisms, starting in degree zero. -/
def Related : Prop :=
  ∃ h : ∀ n, V (A n) →ₗ[ℚ] V (A (n + 1)),
    (∀ z, d 0 (h 0 z) = u 0 z - v 0 z) ∧
    ∀ n z, d (n + 1) (h (n + 1) z) + h n (d n z) = u (n + 1) z - v (n + 1) z

variable {G : Type} [Group G] {R : Resolution G} {φ : G →* G}

theorem Lift.related (f g : Lift R R φ) : Related R.δ f.down g.down := by
  obtain ⟨h, he, h₀, hs⟩ := f.homotopy g
  let k (n) := (R.π n).down (R.π (n + 1)) (h n)
  have hk (n) z : k n ((R.π n).put z) = (R.π _).put (h n z) := by
    apply Projection.down_put (φ := φ)
    intro a w
    simpa only [translate_eq_push] using he n a w
  refine ⟨k, ?_, ?_⟩
  · suffices (R.δ 0).comp (k 0) = f.down 0 - g.down 0 from DFunLike.congr_fun this
    apply (R.π _).ext
    intro w
    rw [LinearMap.comp_apply, hk, Resolution.δ_put, h₀, LinearMap.sub_apply,
      down_put, down_put, map_sub]
  · intro n
    suffices (R.δ (n + 1)).comp (k (n + 1)) + (k n).comp (R.δ n) =
        f.down (n + 1) - g.down (n + 1) from DFunLike.congr_fun this
    apply (R.π _).ext
    intro w
    rw [LinearMap.add_apply, LinearMap.comp_apply, hk, Resolution.δ_put, LinearMap.comp_apply,
      Resolution.δ_put, hk, ← map_add, hs, LinearMap.sub_apply, down_put, down_put, map_sub]

end TopologyByExample.OrbitLefschetz
