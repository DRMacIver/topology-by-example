/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ContinuousLogarithms
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Topology.Piecewise

/-!
# Extending a logarithm from a component

If a nonvanishing function on a compact Hausdorff space avoids the
branch cut outside a fixed component, a logarithm on that component
suffices. The Tietze theorem and the small argument correction first
give a logarithm on a neighbourhood. Compactness then gives a clopen
neighbourhood on which this choice can be retained.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HasContinuousLog

variable {X : Type*} [TopologicalSpace X] {f : X → ℂ}

/-- A logarithm on a closed subspace gives a global continuous function
whose exponential agrees with the given function on that subspace. -/
theorem extend [NormalSpace X] {A : Set X} (ha : IsClosed A)
    (h : HasContinuousLog (fun x : A ↦ f x)) :
    ∃ g : X → ℂ, Continuous g ∧ ∀ x ∈ A, Complex.exp (g x) = f x := by
  obtain ⟨v, hv, he⟩ := h
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq ha (⟨v, hv⟩ : C(A, ℂ))
  refine ⟨g, g.continuous, fun x hx ↦ ?_⟩
  have hgv : g x = v ⟨x, hx⟩ := DFunLike.congr_fun hg ⟨x, hx⟩
  exact (congrArg Complex.exp hgv).trans (he _)

variable [CompactSpace X] [T2Space X]

private theorem clopen_between {x : X} {U : Set X} (hu : IsOpen U)
    (h : connectedComponent x ⊆ U) :
    ∃ A : Set X, IsClopen A ∧ connectedComponent x ⊆ A ∧ A ⊆ U := by
  let ι := {s : Set X // IsClopen s ∧ x ∈ s}
  have hs : Disjoint Uᶜ (⋂ s : ι, s.val) := by
    rw [← connectedComponent_eq_iInter_isClopen]
    exact disjoint_compl_left_iff_subset.mpr h
  obtain ⟨I, hi⟩ := hu.isClosed_compl.isCompact.elim_finite_subfamily_closed
    (fun s : ι ↦ s.val) (fun s ↦ s.property.1.1) hs
  exact ⟨⋂ s ∈ I, s.val, isClopen_biInter_finset fun s _ ↦ s.property.1,
    isPreconnected_connectedComponent.subset_isClopen
      (isClopen_biInter_finset fun s _ ↦ s.property.1)
      ⟨x, mem_connectedComponent, mem_iInter₂.mpr fun s _ ↦ s.property.2⟩,
    disjoint_compl_left_iff_subset.mp hi⟩

/-- If the only points mapped to the branch cut lie in one component,
a logarithm on that component gives a logarithm everywhere. -/
theorem of_component (hf : Continuous f) (x : X)
    (h : HasContinuousLog (fun z : connectedComponent x ↦ f z))
    (hslit : ∀ z, z ∉ connectedComponent x → f z ∈ Complex.slitPlane) :
    HasContinuousLog f := by
  classical
  obtain ⟨g, hg, he⟩ := extend (f := f) isClosed_connectedComponent h
  let r (z : X) := f z / Complex.exp (g z)
  have hr : Continuous r := hf.div hg.cexp (fun _ ↦ Complex.exp_ne_zero _)
  have hs : connectedComponent x ⊆ r ⁻¹' Complex.slitPlane := by
    intro z hz
    change f z / Complex.exp (g z) ∈ Complex.slitPlane
    rw [← he z hz, div_self (Complex.exp_ne_zero _)]
    exact Complex.one_mem_slitPlane
  obtain ⟨A, ha, hc, hu⟩ := clopen_between (Complex.isOpen_slitPlane.preimage hr) hs
  refine ⟨A.piecewise (fun z ↦ Complex.log (r z) + g z) (fun z ↦ Complex.log (f z)),
    continuous_piecewise ?_ ?_ ?_, fun z ↦ ?_⟩
  · simp [ha.frontier_eq]
  · rw [ha.1.closure_eq]
    exact (hr.continuousOn.clog (fun _ hz ↦ hu hz)).add hg.continuousOn
  · rw [ha.compl.1.closure_eq]
    exact hf.continuousOn.clog fun z hz ↦ hslit z (fun h ↦ hz (hc h))
  by_cases hz : z ∈ A
  · rw [piecewise_eq_of_mem _ _ _ hz, Complex.exp_add,
      Complex.exp_log (Complex.slitPlane_ne_zero (hu hz))]
    exact div_mul_cancel₀ _ (Complex.exp_ne_zero _)
  rw [piecewise_eq_of_notMem _ _ _ hz]
  exact Complex.exp_log (Complex.slitPlane_ne_zero (hslit z (fun h ↦ hz (hc h))))

/-- If a function has a logarithm on one level set, one may replace
its values on the lower side by nonzero values, leaving the upper side
unchanged. -/
theorem fill {ρ : X → ℝ} (hf : Continuous f) (hρ : Continuous ρ) {r : ℝ}
    (h : HasContinuousLog (fun z : {x | ρ x = r} ↦ f z))
    (hne : ∀ z, r < ρ z → f z ≠ 0) :
    ∃ g : X → ℂ, Continuous g ∧ (∀ z, g z ≠ 0) ∧ ∀ z, r < ρ z → g z = f z := by
  obtain ⟨u, hu, he⟩ := extend (f := f) (isClosed_eq hρ continuous_const) h
  refine ⟨fun z ↦ if ρ z ≤ r then Complex.exp (u z) else f z,
    hu.cexp.if_le hf hρ continuous_const (fun z hz ↦ he z hz), fun z ↦ ?_, fun z hz ↦ ?_⟩
  · dsimp only
    split
    · exact Complex.exp_ne_zero _
    exact hne z (lt_of_not_ge ‹_›)
  exact ite_eq_right hz.not_ge

end TopologyByExample.HasContinuousLog
