/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Obstruction

/-!
# The Lefschetz fixed-point theorem

A fixed-point-free map of a compact metric space has a positive minimum
displacement. Use this as a bound on the approximation error to force
vanishing of the Lefschetz number. Compact CW complexes satisfy the
required dimension and local contractibility hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

variable {X : Type*} [MetricSpace X] [CompactSpace X] [hdim : FiniteDimensionalSpace X]

/-- Lefschetz fixed-point theorem for finite-dimensional locally contractible
compact metric spaces. -/
theorem lefschetz_of_locallyContractible (lc : LocallyContractibleSpace X)
    (f : C(X, X)) (hn : number f ≠ 0) : ∃ x, f x = x := by
  obtain ⟨d, hD⟩ := hdim.out
  have h := finite_homology lc hD
  cases isEmpty_or_nonempty X with
  | inl he =>
    have hz : (singularHomologyMap ℚ f 0).hom = 0 := by
      have := empty_homology (X := X) 0
      exact LinearMap.ext fun _ ↦ Subsingleton.elim _ _
    apply (hn _).elim
    rw [number_eq_sum f 0 (fun n _ ↦ empty_homology n)]
    simp [hz]
  | inr hne =>
    obtain ⟨x, _, hmin⟩ := isCompact_univ.exists_isMinOn univ_nonempty
      (f.continuous.dist continuous_id).continuousOn
    by_contra! hfree
    have hε : 0 < dist (f x) x := dist_pos.mpr (hfree x)
    obtain ⟨m, P, r, δ, hd, he, hc, _, hf⟩ :=
      choose_scheme lc f hD (Nat.le_succ d) hε
    exact hn (obstruction hd hc hf (fun y ↦ he.trans (hmin (mem_univ y)))
      (fun n ↦ (h n).1) (fun n ↦ (h n).2))

/-- A rationally acyclic compact metric space of finite covering dimension
has the fixed-point property if it is locally contractible. -/
theorem fixedPoint_of_locallyContractible [RationallyAcyclicSpace X]
    (lc : LocallyContractibleSpace X) : FixedPointProperty X := by
  refine ⟨fun f hf ↦ lefschetz_of_locallyContractible lc ⟨f, hf⟩ ?_⟩
  rw [number_acyclic]
  exact one_ne_zero

variable {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y]

/-- Compact CW complexes have finite-dimensional rational homology, zero
above some common bound. -/
theorem cw_finite_homology (Y : Type*) [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y] :
    ∃ d : ℕ, ∀ n, Module.Finite ℚ (SingularHomology ℚ Y n) ∧
      (d < n → Subsingleton (SingularHomology ℚ Y n)) := by
  have := CWComplexes.cw_compact_metrizable (X := Y)
  let := TopologicalSpace.metrizableSpaceMetric Y
  obtain ⟨d, hd⟩ := (CWComplexes.cw_compact_finiteDimensional (X := Y)).out
  exact ⟨d, finite_homology (cw_locallyContractibleSpace Y) hd⟩

/-- Lefschetz fixed-point theorem for compact CW complexes. -/
theorem lefschetz (f : C(Y, Y)) (hn : number f ≠ 0) : ∃ x, f x = x := by
  have := CWComplexes.cw_compact_metrizable (X := Y)
  let := TopologicalSpace.metrizableSpaceMetric Y
  have := CWComplexes.cw_compact_finiteDimensional (X := Y)
  exact lefschetz_of_locallyContractible (cw_locallyContractibleSpace Y) f hn

/-- Rationally acyclic compact CW complexes have the fixed-point property. -/
theorem fixedPoint (Y : Type*) [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y]
    [RationallyAcyclicSpace Y] : FixedPointProperty Y := by
  refine ⟨fun f hf ↦ lefschetz ⟨f, hf⟩ ?_⟩
  rw [number_acyclic]
  exact one_ne_zero

end TopologyByExample.Lefschetz
