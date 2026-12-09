/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.InducedMap

/-!
# Fixed points of iterates of induced maps and coincidences at every level

Let `f` be an inverse sequence of nonempty compact Hausdorff spaces with surjective bonding maps
and `g` a ladder commuting with it, inducing the self-map `inducedMap f g hc` of the limit. This
file proves the converse of `iterate_inducedMap_ne`: the `k`-th iterate of the induced map has a
fixed point if and only if, at every level `n`, the `k`-fold composites `iter f k n` and
`iter g k n` have a coincidence point (`exists_iterate_inducedMap_eq_iff`).

For the nontrivial direction, the points of the limit whose image under the `k`-th iterate agrees
with them in coordinate `n` form a decreasing sequence of closed sets, each nonempty because the
coordinate projections are surjective, so they have a common point by compactness, and that point
is fixed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable {f g : ∀ n, C(X (n + 1), X n)}

/-- The points of the limit whose image under the `k`-th iterate of the induced map agrees with them
in coordinate `n`. -/
def agreeSet (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y)) (k n : ℕ) : Set (Limit f) :=
  {x | projection f n ((inducedMap f g hc)^[k] x) = projection f n x}

/-- Agreement in a coordinate implies agreement in every earlier coordinate. -/
theorem agreeSet_antitone (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y)) (k : ℕ) :
    Antitone (agreeSet hc k) := by
  refine antitone_nat_of_succ_le fun n x hx ↦ ?_
  change projection f n _ = projection f n x
  rw [← bonding_projection, ← bonding_projection f n x]
  exact congrArg (f n) hx

/-- The agreement sets are closed. -/
theorem isClosed_agreeSet [∀ n, T2Space (X n)]
    (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y)) (k n : ℕ) :
    IsClosed (agreeSet hc k n) :=
  isClosed_eq ((projection f n).continuous.comp ((inducedMap f g hc).continuous.iterate k))
    (projection f n).continuous

/-- For nonempty compact Hausdorff coordinate spaces with surjective bonding maps, the `k`-th
iterate of an induced map has a fixed point if and only if `iter f k n` and `iter g k n` have a
coincidence point at every level `n`. -/
theorem exists_iterate_inducedMap_eq_iff [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
    [∀ n, Nonempty (X n)] (hsurj : ∀ n, Function.Surjective (f n))
    (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y)) (k : ℕ) :
    (∃ x, (inducedMap f g hc)^[k] x = x) ↔
      ∀ n, ∃ y : X (n + k), iter f k n y = iter g k n y := by
  constructor
  · rintro ⟨x, hx⟩ n
    refine ⟨projection f (n + k) x, ?_⟩
    rw [iter_projection, ← projection_iterate_inducedMap hc, hx]
  · intro h
    have hne (n : ℕ) : (agreeSet hc k n).Nonempty := by
      obtain ⟨y, hy⟩ := h n
      obtain ⟨x, rfl⟩ := surjective_projection f hsurj (n + k) y
      refine ⟨x, ?_⟩
      change projection f n _ = projection f n x
      rw [projection_iterate_inducedMap hc, ← hy, iter_projection]
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (agreeSet hc k) (agreeSet_antitone hc k).directed_ge hne
      (fun n ↦ (isClosed_agreeSet hc k n).isCompact) (isClosed_agreeSet hc k)
    refine ⟨x, Subtype.ext (funext fun n ↦ ?_)⟩
    exact mem_iInter.mp hx n

end TopologyByExample.TreeLike
