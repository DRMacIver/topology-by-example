/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticParabolic
public import TopologyByExample.Theorems.FrontierParameters
import MLC.FiniteOrbit
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Continuous parameters and periodic points

The graph of periodic points with a given multiplier is compact over
any compact parameter space. All such points lie on the Julia set for
a Gδ set of parameters. In particular this set contains every parameter
at which the prescribed multiplier is a root of unity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Function Metric Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {c z μ : X → ℂ} {p : ℕ}

/-- Joint continuity of iterates in the starting point and the parameter. -/
theorem continuous_iterate_quadraticMap (hc : Continuous c) (hz : Continuous z) (p : ℕ) :
    Continuous (fun x ↦ (quadraticMap (c x))^[p] (z x)) := by
  induction p with
  | zero => exact hz
  | succ n ih =>
    simp only [iterate_succ_apply']
    exact (ih.pow 2).add hc

/-- Joint continuity of derivatives of iterates in the point and parameter. -/
theorem continuous_deriv_iterate_quadraticMap (hc : Continuous c) (hz : Continuous z) (p : ℕ) :
    Continuous (fun x ↦ deriv ((quadraticMap (c x))^[p]) (z x)) := by
  have he (x : X) := (MLC.FinOrb.iter_deriv (c x) (z x) p).deriv
  simp only [quadraticMap, he]
  exact continuous_finsetProd _ fun j _ ↦
    continuous_const.mul (continuous_iterate_quadraticMap hc hz j)

/-- For a continuously varying parameter and prescribed multiplier, mark
the points fixed by the return map with the prescribed derivative. -/
def quadraticPeriodicGraph (p : ℕ) (c μ : X → ℂ) : Set (X × ℂ) :=
  {a | IsPeriodicPt (quadraticMap (c a.1)) p a.2 ∧
    deriv ((quadraticMap (c a.1))^[p]) a.2 = μ a.1}

/-- The equations defining the marked points are closed. -/
theorem isClosed_quadraticPeriodicGraph (hc : Continuous c) (hm : Continuous μ) (p : ℕ) :
    IsClosed (quadraticPeriodicGraph p c μ) :=
  (isClosed_eq (continuous_iterate_quadraticMap (hc.comp continuous_fst) continuous_snd p)
    continuous_snd).inter
    (isClosed_eq (continuous_deriv_iterate_quadraticMap (hc.comp continuous_fst)
      continuous_snd p) (hm.comp continuous_fst))

variable [CompactSpace X]

/-- Periodic points with specified multiplier stay in a compact set
over any compact family of parameters. -/
theorem isCompact_quadraticPeriodicGraph (hp : 0 < p) (hc : Continuous c) (hm : Continuous μ) :
    IsCompact (quadraticPeriodicGraph p c μ) := by
  obtain ⟨R, hR⟩ := isBounded_iff_forall_norm_le.mp
    (isCompact_range hc).isBounded
  refine (isCompact_univ.prod (isCompact_closedBall (0 : ℂ) (max 2 R))).of_isClosed_subset
    (isClosed_quadraticPeriodicGraph hc hm p) ?_
  intro a ha
  exact ⟨mem_univ _, closedBall_subset_closedBall (max_le_max le_rfl
    (hR _ (mem_range_self a.1))) (filledJuliaSet_subset _
      (mem_filledJuliaSet_of_periodic hp ha.1))⟩

variable [T2Space X]

/-- Existence of a marked periodic point passes to limits of parameters. -/
theorem isClosed_setOf_exists_quadraticPeriodic (hp : 0 < p)
    (hc : Continuous c) (hm : Continuous μ) :
    IsClosed {x | ∃ z, IsPeriodicPt (quadraticMap (c x)) p z ∧
        deriv ((quadraticMap (c x))^[p]) z = μ x} := by
  have he : {x | ∃ z, IsPeriodicPt (quadraticMap (c x)) p z ∧
        deriv ((quadraticMap (c x))^[p]) z = μ x} = Prod.fst '' quadraticPeriodicGraph p c μ := by
    ext x
    exact ⟨fun ⟨z, hz⟩ ↦ ⟨(x, z), hz, rfl⟩, by rintro ⟨⟨x, z⟩, hz, rfl⟩; exact ⟨z, hz⟩⟩
  rw [he]
  exact ((isCompact_quadraticPeriodicGraph hp hc hm).image continuous_fst).isClosed

/-- The parameters where all marked periodic points lie on the Julia
set form a Gδ set. No choice of a continuous branch of the points is needed. -/
theorem isGδ_setOf_quadraticPeriodic_mem_juliaSet (hp : 0 < p)
    (hc : Continuous c) (hm : Continuous μ) :
    IsGδ {x | ∀ z, (x, z) ∈ quadraticPeriodicGraph p c μ → z ∈ juliaSet (c x)} := by
  refine isGδ_setOf_forall_mem_frontier (K := fun x ↦ filledJuliaSet (c x))
    (isCompact_quadraticPeriodicGraph hp hc hm) (fun y ↦ ?_)
    (fun _ _ h ↦ mem_filledJuliaSet_of_periodic hp h.1)
  have hcl : IsClosed {u : ℂ × ℂ | quadraticPotential u.1 u.2 = 0} :=
    isClosed_eq continuous_quadraticPotential continuous_const
  have he : {x | y ∈ filledJuliaSet (c x)} =
      (fun x ↦ (c x, y)) ⁻¹' {u : ℂ × ℂ | quadraticPotential u.1 u.2 = 0} :=
    Set.ext fun _ ↦ mem_filledJuliaSet_iff_potential_eq_zero
  rw [he]
  exact hcl.preimage (hc.prodMk continuous_const)


end TopologyByExample
