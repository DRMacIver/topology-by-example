/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Value

/-!
# Cutting and adding orthogonal sets

The local descriptions pass to unions, intersections and clopen
parts. Inclusion and exclusion holds for the sum of the weights.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {u v : Dir → Prop} {d e : Dir} {i j : Axis}

namespace Orthogonal

theorem union (h : Orthogonal π S) (k : Orthogonal π T) (hp : Sheet π) :
    Orthogonal π (S ∪ T) := by
  refine mk_of_mem hp (h.compact.union k.compact) fun x _ ↦
    ⟨_, (h.model x).union (k.model x), fun _ hx ↦ ?_⟩
  exact (active_or hx).elim (fun ha ↦ h.level ha) (fun ha ↦ k.level ha)

theorem inter (h : Orthogonal π S) (k : Orthogonal π T) (hp : Sheet π) :
    Orthogonal π (S ∩ T) := by
  refine mk_of_mem hp (h.compact.inter k.compact) fun x _ ↦
    ⟨_, (h.model x).inter (k.model x), fun _ hx ↦ ?_⟩
  exact (active_and hx).elim (fun ha ↦ h.level ha) (fun ha ↦ k.level ha)

theorem part (h : Orthogonal π S) (hp : Sheet π) (ht : IsCompact T)
    (he : ∀ x ∈ T, ∀ᶠ y in 𝓝 x, y ∈ S ↔ y ∈ T) : Orthogonal π T :=
  mk_of_mem hp ht fun x hx ↦
    ⟨_, (h.model x).congr (he x hx), fun _ hi ↦ h.level hi⟩

theorem additive (h : Orthogonal π S) (k : Orthogonal π T) (hp : Sheet π) :
    value π (S ∪ T) + value π (S ∩ T) = value π S + value π T := by
  unfold value
  rw [← finsum_add_distrib ((h.union k hp).finite_support hp) ((h.inter k hp).finite_support hp),
    ← finsum_add_distrib (h.finite_support hp) (k.finite_support hp)]
  apply finsum_congr
  intro x
  rw [((h.model x).union (k.model x)).test hp, ((h.model x).inter (k.model x)).test hp]
  exact mass_add ..

theorem vanishes (h : Orthogonal π S) (hp : Sheet π)
    (hz : ∀ x ∈ S, mass (figure π S x) = 0) : value π S = 0 := by
  have he (x) : mass (figure π S x) = 0 := by
    by_cases hx : x ∈ S
    · exact hz x hx
    exact mass_outside h.compact.isClosed hp hx
  simp [value, he]

end Orthogonal

end TopologyByExample.FixedPointIndex.Cubical
