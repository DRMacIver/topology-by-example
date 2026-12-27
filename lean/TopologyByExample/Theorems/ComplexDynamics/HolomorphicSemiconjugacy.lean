/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticReturnBranches
public import TopologyByExample.Theorems.PlaneTopology.HolomorphicSections
import TopologyByExample.Theorems.FiniteOrbits

/-!
# Automatic holomorphy of semiconjugacies into expanding Julia sets

From a fixed topological dynamical system with dense finite orbits,
take a jointly continuous family of semiconjugacies to quadratic
dynamics on expanding Julia sets. They are automatically holomorphic
in the complex parameter. Injectivity and surjectivity play no role.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Filter Set Topology

namespace TopologyByExample

variable {X : Type*} {f : X → X} {U : Set ℂ} {m : ℂ → X → ℂ}

/-- A point with finite orbit moves holomorphically in any continuous
family of semiconjugacies into expanding quadratic Julia sets. -/
theorem differentiableOn_of_semiconj_finite_orbit (hu : IsOpen U)
    (he : ∀ b ∈ U, IsExpandingQuadratic b)
    (hm : ∀ b ∈ U, Semiconj (m b) f (quadraticMap b))
    {x : X} (hx : (range fun n : ℕ ↦ f^[n] x).Finite)
    (hc : ∀ b ∈ U, ContinuousAt (fun a ↦ m a x) b) (hj : ∀ b ∈ U, m b x ∈ juliaSet b) :
    DifferentiableOn ℂ (fun a ↦ m a x) U := by
  obtain ⟨n, p, hp, hn⟩ := not_injective_iterate_iff.mp (finite_range_iterate_iff.mp hx)
  intro b hb
  refine ((he b hb).hasDerivAt_of_return (hc b hb) (hj b hb) hp (n := n) ?_).differentiableAt
    |>.differentiableWithinAt
  filter_upwards [hu.mem_nhds hb] with a ha
  rw [← ((hm a ha).iterate_right (p + n)).eq, ← ((hm a ha).iterate_right n).eq,
    iterate_add_apply, hn.eq]

/-- A jointly continuous family of semiconjugacies into expanding
Julia sets is holomorphic in the parameter when finite orbits in
the source are dense. -/
theorem differentiableOn_of_semiconj_dense_finite_orbits [TopologicalSpace X]
    (hd : Dense {x | (range fun n : ℕ ↦ f^[n] x).Finite}) (hu : IsOpen U)
    (he : ∀ b ∈ U, IsExpandingQuadratic b)
    (hm : ∀ b ∈ U, Semiconj (m b) f (quadraticMap b))
    (hc : ∀ b ∈ U, ∀ x, ContinuousAt (uncurry m) (b, x))
    (hj : ∀ b ∈ U, ∀ x, m b x ∈ juliaSet b) (x : X) :
    DifferentiableOn ℂ (fun b ↦ m b x) U := by
  refine differentiableOn_of_dense_sections hu hc hd (fun y hy ↦ ?_) x
  refine differentiableOn_of_semiconj_finite_orbit hu he hm hy ?_ (fun b hb ↦ hj b hb y)
  exact fun b hb ↦ (hc b hb y).comp (f := fun a ↦ (a, y))
    (continuous_id.prodMk continuous_const).continuousAt

end TopologyByExample
