/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SharpGraphs.SharpSpace

/-!
# The homeomorphisms of a transversal graph

We collect the explicit description of the homeomorphisms in one statement: every point gives a
homeomorphism with a given formula, and under the anchoring condition there are no others.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.SharpGraphs

variable {F : Type} [NormedField F] [TrivialNorm F] [Countable F] [CompleteSpace F]
  {M' : Type} [AddCommGroup M'] [Module F M'] [TopologicalSpace M'] {M : Submodule F M'}
  {K U : Type} {k₀ : K} [AddCommGroup U] [Module F U] [TopologicalSpace U]
  {q : Quadratic F M U} {A : K → Type} {a : ∀ k, A k → M} {w : A k₀ → U}
  {S : Skeleton M K k₀ U q.Q a w} {refl : K → Prop}
  [IsTopologicalAddGroup M'] [ContinuousConstSMul F M'] [IsCompletelyMetrizableSpace M']
  [IsTopologicalAddGroup U] [ContinuousConstSMul F U] [PathConnectedSpace M]
  [PathConnectedSpace U] [Countable K]

/-- Zero belongs to the graph, every point `x` gives a homeomorphism `T x` that takes zero to `x`
and acts by the stated formula, and if the graph is anchored, then these are all homeomorphisms. -/
theorem exists_moves (hc : Compatible q refl k₀) :
    (origin : Sharp S refl).val = 0 ∧
    ∃ T : Sharp S refl → (Sharp S refl ≃ₜ Sharp S refl),
      (∀ x, T x origin = x) ∧
      (∀ x y k, vis k (T x y).val = sign x k • vis k y.val + vis k x.val) ∧
      (∀ x y, (T x y).val.2 =
        sign x k₀ • y.val.2 + q.polar (x.val.1 k₀).2 (y.val.1 k₀).2 + x.val.2) ∧
      (Anchored S refl → ∀ f : Sharp S refl ≃ₜ Sharp S refl, f = T (f origin)) :=
  ⟨origin_val, move hc, act_origin, fun _ _ _ ↦ rfl, act_snd hc, eq_move hc⟩

end TopologyByExample.SharpGraphs
