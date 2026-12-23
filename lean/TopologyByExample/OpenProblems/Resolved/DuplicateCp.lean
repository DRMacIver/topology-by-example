/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer027
public import TopologyByExample.Operators.DuplicateTransfers

/-!
# Pointwise function spaces on Alexandroff duplicates

Restrict a continuous function on the duplicate to the inner layer, then subtract
the pullback of that restriction. On a countably compact base the remaining outer
values tend to zero along the cofinite filter. Conversely, any such family extends
by zero on the inner layer. An extra isolated point supplies the scalar needed to
recover the value at infinity in the one-point compactification.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

noncomputable section

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Solutions.DuplicateCp

open AlexandroffDuplicate

variable {X : Type} [TopologicalSpace X] [T1Space X]

private theorem vanish [CountablyCompactSpace X] (h : AlexandroffDuplicate X → ℝ)
    (hc : Continuous h) (hz : ∀ x, h (inner x) = 0) :
    Tendsto (h ∘ outer) cofinite (𝓝 0) := by
  intro U hu
  change (h ∘ outer) ⁻¹' U ∈ cofinite
  rw [mem_cofinite]
  by_contra bad
  have cc : IsCountablyCompact (univ : Set X) := isCountablyCompact_univ_iff.mpr inferInstance
  obtain ⟨x, _, hx⟩ := cc.exists_accPt_of_infinite (subset_univ _) bad
  have hu' : h ⁻¹' U ∈ 𝓝 (inner x) :=
    (hc.tendsto (inner x)) (show U ∈ 𝓝 (h (inner x)) by rw [hz]; exact hu)
  obtain ⟨V, hV, sub⟩ := mem_nhds_inner_iff.mp hu'
  obtain ⟨y, ⟨hy, hb⟩, ne⟩ := accPt_iff_nhds.mp hx V hV
  exact hb (sub (outer y) hy (fun he ↦ ne (outer_inj.mp he)))

private theorem lift_zero (h : X → ℝ) (ht : Tendsto h cofinite (𝓝 0)) :
    ∃ g : AlexandroffDuplicate X → ℝ, Continuous g ∧ (∀ x, g (inner x) = 0) ∧
      ∀ x, g (outer x) = h x := by
  let : T1Space (AlexandroffDuplicate X) := t1Space_iff.mpr inferInstance
  let g : AlexandroffDuplicate X → ℝ := fun z ↦
    if Prod.snd (α := X) (β := Bool) z then h (fst z) else 0
  refine ⟨g, continuous_iff_continuousAt.mpr ?_, fun _ ↦ rfl, fun _ ↦ rfl⟩
  intro p
  induction p using AlexandroffDuplicate.induction with
  | outer x =>
    rw [ContinuousAt, nhds_outer]
    exact tendsto_pure_nhds _ _
  | inner x =>
    intro U hu
    change U ∈ 𝓝 (0 : ℝ) at hu
    change g ⁻¹' U ∈ 𝓝 (inner x)
    have fin : (h ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (ht hu)
    have avoid : inner x ∈ (outer '' (h ⁻¹' U)ᶜ)ᶜ := by
      rintro ⟨y, _, he⟩
      exact outer_ne_inner _ _ he
    refine mem_of_superset ((fin.image outer).isClosed.isOpen_compl.mem_nhds avoid) ?_
    intro q hq
    induction q using AlexandroffDuplicate.induction with
    | inner y => exact (show (0 : ℝ) ∈ U from mem_of_mem_nhds hu)
    | outer y =>
      by_contra hy
      exact hq ⟨y, hy, rfl⟩

private def data (X : Type) [TopologicalSpace X] [T1Space X] [CountablyCompactSpace X] :
    AverageTransfer.Data X (AlexandroffDuplicate X) (WithDiscreteTopology X) where
  old := inner
  extra := outer ∘ WithTopology.equiv X ⊥
  extFn f := f ∘ fst
  old_cont := continuous_inner
  extra_cont := continuous_of_discreteTopology
  cover := by
    intro p
    induction p using AlexandroffDuplicate.induction with
    | inner x => exact .inl ⟨x, rfl⟩
    | outer x =>
      obtain ⟨u, rfl⟩ := (WithTopology.equiv X ⊥).surjective x
      exact .inr ⟨u, rfl⟩
  extend _ hf := hf.comp continuous_fst
  agree _ _ := rfl
  add _ _ _ := rfl
  mul _ _ _ := rfl
  eval z := continuous_apply (fst z)
  bound _ _ hf z := hf (fst z)
  vanish h hc hz := by
    rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
    exact (vanish h hc hz).comp (WithTopology.equiv X ⊥).injective.tendsto_cofinite
  lift h _ ht := by
    rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] at ht
    let e := WithTopology.equiv X ⊥
    obtain ⟨g, hg, hi, ho⟩ := lift_zero (h ∘ e.symm) (ht.comp e.symm.injective.tendsto_cofinite)
    refine ⟨g, hg, hi, fun u ↦ ?_⟩
    change g (outer (e u)) = h u
    rw [ho, Function.comp_apply, e.symm_apply_apply]

/-- The duplicate with one isolated point added is linearly equivalent to the sum of
the base and the one-point compactification of its discrete copy. -/
public theorem duplicate_equivalent (X : Type) [TopologicalSpace X] [T1Space X]
    [CountablyCompactSpace X] :
    AreLEquivalent (X ⊕ OnePoint (WithDiscreteTopology X)) (AlexandroffDuplicate X ⊕ Unit) :=
  (data X).equivalent

end TopologyByExample.OpenProblems.Solutions.DuplicateCp

end
