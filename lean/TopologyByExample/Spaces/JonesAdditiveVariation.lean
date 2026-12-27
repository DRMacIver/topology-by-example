/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveWeights
public import TopologyByExample.Spaces.JonesAdditivePolynomials

/-!
# Finite-dimensional variations preserving marked inputs

A weighted polynomial in a translate of a rational kernel permits
interpolation on any bounded tuple. Its coefficients give analytic
parameters with explicit bounds on the resulting correction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open BernsteinGroup
open scoped ContDiff

/-- Analytic functions available for a finite-dimensional perturbation. -/
structure Variation (n : ℕ) where
  /-- Perturbation directions. -/
  f : Fin n → ℝ → ℝ
  /-- Strip and Lipschitz bounds. -/
  c : Vec n
  bound : ∀ i, Bound (c i) (f i)

namespace Variation

variable {n : ℕ} (q : Variation n) {P : Set ℝ}

noncomputable section

/-- Linear combination with specified parameters. -/
def eval (t : Vec n) (x : ℝ) : ℝ := ∑ i, t i * q.f i x

/-- Uniform size bound for the perturbation. -/
def size (t : Vec n) : ℝ := ∑ i, |t i| * q.c i

theorem estimate (t : Vec n) : Bound (q.size t) (q.eval t) := by
  suffices ∀ S : Finset (Fin n),
      Bound (∑ i ∈ S, |t i| * q.c i) (fun x ↦ ∑ i ∈ S, t i * q.f i x) from this _
  intro S
  induction S using Finset.induction with
  | empty => simpa using Bound.zero
  | @insert i S hi ih =>
    simpa only [Finset.sum_insert hi] using ((q.bound i).scale (t i)).add ih

theorem small {ε : ℝ} (he : 0 < ε) : ∀ᶠ t in 𝓝 (0 : Vec n), q.size t < ε := by
  have hc : Continuous q.size := by unfold size; fun_prop
  exact hc.continuousAt.eventually (gt_mem_nhds (by simpa [size] using he))

/-- Freedom of the perturbation on tuples of length at most the
number of directions, subject to fixed marked inputs. -/
def Fits (P : Set ℝ) (N : ℝ) : Prop :=
  ∀ (z : Vec n), (∀ i, z i ≤ N) → ∀ r : ℝ → ℝ, (∀ x ∈ P, r x = 0) →
    ∃ t : Vec n, ∀ i, q.eval t (z i) = r (z i)

theorem exists_fitting (n : ℕ) (N : ℝ) (hp : P.Finite) :
    ∃ q : Variation n, (∀ i, Flat P (q.f i)) ∧ q.Fits P N := by
  obtain ⟨w, c, hw, hf, hz⟩ := weight hp
  let ρ : ℝ → ℝ := fun x ↦ kernel (x - (N + 1))
  have hρ : Bound 3 ρ := bound_factor _
  choose a ha using fun i : Fin n ↦ power_bound hρ i.val
  let q : Variation n :=
    ⟨_, _, fun i ↦ hw.mul (ha i)⟩
  refine ⟨q, fun i ↦ hf.mul hw (ha i), ?_⟩
  intro z ht r hr
  exact weighted_powers z ρ w r
    ((shifted_kernel N).mono (range_subset_iff.mpr ht)) (fun x hx ↦ hr x ((hz x).mp hx))

end

end Variation

end TopologyByExample.JonesAdditive
