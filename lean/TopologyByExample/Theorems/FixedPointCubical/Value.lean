/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Orthogonal
public import Mathlib.Algebra.BigOperators.Finprod

/-!
# Global Euler count

The local weight is supported on a finite set of corners. Sum the
weights on any containing set, transporting along injections which
preserve the figures.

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

open Function

/-- The points at which all three coordinates are active. -/
def corners (π : X → Pt) (S : Set X) : Set X := ⋂ i, locus π S i

/-- Eight times the cubical Euler characteristic. -/
def value (π : X → Pt) (S : Set X) : ℤ := ∑ᶠ x, mass (figure π S x)

theorem Orthogonal.corners_finite (h : Orthogonal π S) (hp : Sheet π) :
    (corners π S).Finite := by
  have hc : IsCompact (corners π S) := by
    refine (h.locus_compact hp 0).of_isClosed_subset
      (isClosed_iInter fun i ↦ (h.locus_compact hp i).isClosed) (iInter_subset _ 0)
  rw [← image_id (corners π S)]
  refine finite_local hc fun x _ ↦ ?_
  obtain ⟨r, hr⟩ := hp x
  filter_upwards [ball_mem_nhds x hr.pos, (h.model x).active hp] with y hy he hcy
  exact hr.inj hy (mem_ball_self hr.pos) (funext fun i ↦ (he i (mem_iInter.mp hcy i)).2.symm)

theorem mass_support :
    support (fun x ↦ mass (figure π S x)) ⊆ corners π S :=
  fun _ hx ↦ mem_iInter.mpr (active_mass hx)

theorem Orthogonal.finite_support (h : Orthogonal π S) (hp : Sheet π) :
    HasFiniteSupport (fun x ↦ mass (figure π S x)) :=
  (h.corners_finite hp).subset mass_support

theorem mass_outside (hs : IsClosed S) (hp : Sheet π) (hx : x ∉ S) :
    mass (figure π S x) = 0 := by
  rw [(Model.absent π hs hx).test hp, mass_empty]

omit [MetricSpace X] in
theorem sum_on {f : X → ℤ} {U : Set X} (hf : support f ⊆ U) :
    (∑ᶠ x, f x) = ∑ᶠ x ∈ U, f x := by
  rw [finsum_mem_def]
  congr 1
  funext x
  by_cases hx : x ∈ U
  · exact (indicator_of_mem hx _).symm
  rw [indicator_of_notMem hx]
  exact by_contra fun hn ↦ hx (hf hn)

theorem value_on (hs : IsClosed S) (hp : Sheet π) :
    value π S = ∑ᶠ x ∈ S, mass (figure π S x) :=
  sum_on fun _ hx ↦ by_contra fun hn ↦ hx (mass_outside hs hp hn)

theorem value_image {Y : Type*} [MetricSpace Y] {ρ : Y → Pt} {f : X → Y}
    (hp : Sheet π) (hq : Sheet ρ) (hs : IsClosed S) (ht : IsClosed (f '' S))
    (hi : InjOn f S) (hc : ∀ x ∈ S, figure ρ (f '' S) (f x) = figure π S x) :
    value ρ (f '' S) = value π S := by
  rw [value_on ht hq, value_on hs hp, finsum_mem_image hi]
  exact finsum_mem_congr rfl fun x hx ↦ congrArg mass (hc x hx)

end TopologyByExample.FixedPointIndex.Cubical
