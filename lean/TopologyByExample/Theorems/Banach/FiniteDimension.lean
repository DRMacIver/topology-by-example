/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.LinearAlgebra.Dimension.Finite
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.SpecialFunctions.Sigmoid
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.CWComplexExclusions

/-!
# Invariance of finite dimension

An injection of the (n+1)-cube into the n-cube would give injections of
every finite cube into that same n-cube by adding one coordinate at a time.
The existence of some finite upper bound for the covering dimension of
the n-cube rules this out, using the Brouwer lower bounds.

This proves that a continuous injection into a finite-dimensional Hausdorff
real topological vector space bounds the linear dimension of its domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Module

namespace TopologyByExample.Banach

/-- There is no continuous injection of a cube into one of dimension one less. -/
theorem not_injective_cube_succ {n : ℕ}
    {f : (Fin (n + 1) → unitInterval) → (Fin n → unitInterval)}
    (hf : Continuous f) : ¬ Injective f := by
  intro hi
  have h (m : ℕ) : ∃ g : (Fin m → unitInterval) → (Fin n → unitInterval),
      Continuous g ∧ Injective g := by
    induction m with
    | zero => exact ⟨fun _ ↦ 0, continuous_const, fun _ _ _ ↦ Subsingleton.elim _ _⟩
    | succ m ih =>
      obtain ⟨g, hg, hj⟩ := ih
      let e := (Fin.appendHomeomorph (X := unitInterval) m 1).symm
      let d := Fin.appendHomeomorph (X := unitInterval) n 1
      exact ⟨f ∘ d ∘ Prod.map g id ∘ e, hf.comp (d.continuous.comp
        ((hg.prodMap continuous_id).comp e.continuous)), hi.comp (d.injective.comp
          ((hj.prodMap injective_id).comp e.injective))⟩
  obtain ⟨d, hd⟩ := (CWComplexes.finiteDimensional_fin_unitInterval n).out
  obtain ⟨g, hg, hj⟩ := h (d + 1)
  exact PolishSpaces.not_coveringDimLe_fin_unitInterval d
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding (hg.isClosedEmbedding hj) hd)

variable {E F : Type*} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [TopologicalSpace F] [AddCommGroup F]
  [Module ℝ F] [IsTopologicalAddGroup F] [ContinuousSMul ℝ F] [T2Space F]
  [FiniteDimensional ℝ F]

/-- A continuous injection into a finite-dimensional real vector space bounds
the dimension of its domain. -/
theorem finiteDimensional_of_continuous_injective {f : E → F} (hf : Continuous f)
    (hi : Injective f) : FiniteDimensional ℝ E ∧ finrank ℝ E ≤ finrank ℝ F := by
  let n := finrank ℝ F
  have h : Module.rank ℝ E < ↑(n + 1 : ℕ) := by
    by_contra! hle
    obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_rank hle
    let g (s : Fin (n + 1) → unitInterval) := ∑ i, (s i : ℝ) • v i
    have hg : Continuous g := by
      unfold g
      exact continuous_finsetSum _ fun i _ ↦
        (continuous_subtypeVal.comp (continuous_apply i)).smul continuous_const
    have hj : Injective g := fun s t he ↦ funext fun i ↦ Subtype.ext
      ((Fintype.linearIndependent_iffₛ.mp hv)
        (fun j ↦ (s j : ℝ)) (fun j ↦ (t j : ℝ)) he i)
    let e := (Module.finBasis ℝ F).equivFun.toContinuousLinearEquiv
    let p (x : Fin n → ℝ) (i : Fin n) := unitInterval.sigmoid (x i)
    have hp : Continuous p := continuous_pi fun i ↦
      unitInterval.continuous_sigmoid.comp (continuous_apply i)
    have hpi : Injective p := fun _ _ he ↦
      funext fun i ↦ unitInterval.sigmoid_injective (congrFun he i)
    exact not_injective_cube_succ (hp.comp (e.continuous.comp (hf.comp hg)))
      (hpi.comp (e.injective.comp (hi.comp hj)))
  have : FiniteDimensional ℝ E := Module.rank_lt_aleph0_iff.mp
    (h.trans Cardinal.natCast_lt_aleph0)
  exact ⟨this, Nat.le_of_lt_succ (FiniteDimensional.finrank_lt_iff_rank_lt.mpr h)⟩

/-- Classification up to homeomorphism when one side is finite-dimensional. -/
theorem nonempty_homeomorph_iff_of_finiteDimensional [T2Space E] :
    Nonempty (E ≃ₜ F) ↔ FiniteDimensional ℝ E ∧ finrank ℝ E = finrank ℝ F := by
  constructor
  · rintro ⟨e⟩
    obtain ⟨h, hh⟩ := finiteDimensional_of_continuous_injective e.continuous e.injective
    exact ⟨h, le_antisymm hh
      (finiteDimensional_of_continuous_injective e.symm.continuous e.symm.injective).2⟩
  rintro ⟨h, he⟩
  exact ⟨(LinearEquiv.ofFinrankEq _ _ he).toContinuousLinearEquiv.toHomeomorph⟩

end TopologyByExample.Banach
