/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.InverseLimitConjugacy

/-!
# Self-maps of inverse limits induced by commuting ladders

Let `f n : X (n + 1) → X n` be the bonding maps of an inverse sequence and let
`g n : X (n + 1) → X n` be maps with `f n ∘ g (n + 1) = g n ∘ f (n + 1)`. Then
`x ↦ (g n (x (n + 1)))ₙ` is a continuous self-map of the inverse limit (`inducedMap`).

Its iterates are computed by the composite maps `iter g k n : X (n + k) → X n`
(`projection_iterate_inducedMap`), and every point satisfies `x n = iter f k n (x (n + k))`.
Hence if, for some `k > 0` and some level `n`, the composites `iter f k n` and `iter g k n` have no
coincidence point, then the `k`-th iterate of the induced map has no fixed point
(`iterate_inducedMap_ne`). In particular the induced map has no periodic point as soon as this
holds for every `k > 0` (`not_periodic_inducedMap`); for `k = 1` it is the classical criterion that
`f 0` and `g 0` have no coincidence point.

Self-maps `h n` of the coordinate spaces commuting with the bonding maps also induce a self-map
(`levelMap`), a homeomorphism when every `h n` is one (`levelHomeomorph`). It has no periodic point
as soon as, for every `k > 0`, some `h n` has no point of period `k` (`not_periodic_levelMap`).

These are the general criteria by which inverse-limit constructions, such as Minc's tree-like
continua with self-maps and homeomorphisms without periodic points, verify the absence of periodic
points; no such construction is formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]

/-- The composite `X (n + k) → X n` of `k` consecutive maps `h (n + k - 1), …, h n`. -/
def iter (h : ∀ n, C(X (n + 1), X n)) : ∀ k n, C(X (n + k), X n)
  | 0, _ => ContinuousMap.id _
  | k + 1, n => (iter h k n).comp (h (n + k))

/-- The empty composite is the identity. -/
@[simp] theorem iter_zero (h : ∀ n, C(X (n + 1), X n)) (n : ℕ) (x : X (n + 0)) :
    iter h 0 n x = x := rfl

/-- A composite of `k + 1` maps first applies the bottom map `h (n + k)`. -/
theorem iter_succ (h : ∀ n, C(X (n + 1), X n)) (k n : ℕ) (x : X (n + (k + 1))) :
    iter h (k + 1) n x = iter h k n (h (n + k) x) := rfl

variable (f : ∀ n, C(X (n + 1), X n))

/-- Every point of the limit is recovered at level `n` from level `n + k` by the composite bonding
map. -/
theorem iter_projection (k n : ℕ) (x : Limit f) :
    iter f k n (projection f (n + k) x) = projection f n x := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [iter_succ]
    change iter f k n (f (n + k) (projection f (n + k + 1) x)) = _
    rw [bonding_projection, ih]

variable (g : ∀ n, C(X (n + 1), X n))

/-- The self-map of the inverse limit induced by a ladder of maps commuting with the bonding maps.
-/
def inducedMap (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y)) : C(Limit f, Limit f) :=
  lift f (fun n ↦ (g n).comp (projection f (n + 1))) fun n x ↦ by
    change f n (g (n + 1) (projection f (n + 2) x)) = g n (projection f (n + 1) x)
    rw [hc, bonding_projection]

variable {f g}

/-- The coordinates of the induced map. -/
@[simp] theorem projection_inducedMap (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y))
    (n : ℕ) (x : Limit f) :
    projection f n (inducedMap f g hc x) = g n (projection f (n + 1) x) := rfl

/-- The coordinates of the iterates of the induced map. -/
theorem projection_iterate_inducedMap (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y))
    (k n : ℕ) (x : Limit f) :
    projection f n ((inducedMap f g hc)^[k] x) = iter g k n (projection f (n + k) x) := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply, ih, iter_succ]
    rfl

/-- If the `k`-fold composites of the bonding maps and of the ladder have no coincidence point at
some level, then the `k`-th iterate of the induced map has no fixed point. -/
theorem iterate_inducedMap_ne (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y))
    {k n : ℕ} (hk : ∀ y : X (n + k), iter f k n y ≠ iter g k n y) (x : Limit f) :
    (inducedMap f g hc)^[k] x ≠ x := by
  intro hx
  apply hk (projection f (n + k) x)
  rw [iter_projection, ← projection_iterate_inducedMap hc, hx]

/-- The classical criterion: if the first bonding map and the first map of the ladder have no
coincidence point, the induced map has no fixed point. -/
theorem inducedMap_ne (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y))
    (h0 : ∀ y : X 1, f 0 y ≠ g 0 y) (x : Limit f) : inducedMap f g hc x ≠ x :=
  iterate_inducedMap_ne (k := 1) (n := 0) hc (fun y ↦ h0 y) x

/-- If for every `k > 0` the `k`-fold composites of the bonding maps and of the ladder have no
coincidence point at some level, the induced map has no periodic point. -/
theorem not_periodic_inducedMap (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y))
    (hk : ∀ k, 0 < k → ∃ n, ∀ y : X (n + k), iter f k n y ≠ iter g k n y) (x : Limit f) (k : ℕ)
    (hk0 : 0 < k) : (inducedMap f g hc)^[k] x ≠ x := by
  obtain ⟨n, hn⟩ := hk k hk0
  exact iterate_inducedMap_ne hc hn x

/-! ### Level-preserving ladders -/

variable (f) in
/-- The self-map of the inverse limit induced by self-maps `h n` of the coordinate spaces that
commute with the bonding maps. -/
def levelMap (h : ∀ n, C(X n, X n)) (hc : ∀ n y, f n (h (n + 1) y) = h n (f n y)) :
    C(Limit f, Limit f) :=
  lift f (fun n ↦ (h n).comp (projection f n)) fun n x ↦ by
    change f n (h (n + 1) (projection f (n + 1) x)) = h n (projection f n x)
    rw [hc, bonding_projection]

/-- The coordinates of the iterates of a level-preserving induced map. -/
theorem projection_iterate_levelMap (h : ∀ n, C(X n, X n))
    (hc : ∀ n y, f n (h (n + 1) y) = h n (f n y)) (k n : ℕ) (x : Limit f) :
    projection f n ((levelMap f h hc)^[k] x) = (h n)^[k] (projection f n x) := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply, ih, Function.iterate_succ_apply]
    rfl

/-- If for every `k > 0` some coordinate map `h n` has no point of period `k`, the induced
level-preserving map has no periodic point. -/
theorem not_periodic_levelMap (h : ∀ n, C(X n, X n))
    (hc : ∀ n y, f n (h (n + 1) y) = h n (f n y))
    (hk : ∀ k, 0 < k → ∃ n, ∀ y : X n, (h n)^[k] y ≠ y) (x : Limit f) (k : ℕ) (hk0 : 0 < k) :
    (levelMap f h hc)^[k] x ≠ x := by
  obtain ⟨n, hn⟩ := hk k hk0
  intro hx
  apply hn (projection f n x)
  rw [← projection_iterate_levelMap h hc, hx]

variable (f) in
/-- Self-homeomorphisms of the coordinate spaces commuting with the bonding maps induce a
self-homeomorphism of the inverse limit: the conjugacy homeomorphism
`homeomorphOfConjugacy` of the inverse sequence with itself. -/
def levelHomeomorph (h : ∀ n, X n ≃ₜ X n) (hc : ∀ n y, f n (h (n + 1) y) = h n (f n y)) :
    Limit f ≃ₜ Limit f :=
  homeomorphOfConjugacy f f h hc

variable (f) in
/-- The induced homeomorphism agrees with the induced level-preserving map. -/
theorem coe_levelHomeomorph (h : ∀ n, X n ≃ₜ X n) (hc : ∀ n y, f n (h (n + 1) y) = h n (f n y)) :
    (levelHomeomorph f h hc : Limit f → Limit f) =
      levelMap f (fun n ↦ (h n).toContinuousMap) hc := rfl

end TopologyByExample.TreeLike
