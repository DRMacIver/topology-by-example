/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakBaseLimits
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.InseparableActions
import all TopologyByExample.Theorems.FiberBounds
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.QuotientPointProperties
import TopologyByExample.Theorems.DomainProducts
import TopologyByExample.Theorems.FilteredCoincidences
import TopologyByExample.Theorems.VectorQuotient
import Mathlib.Tactic.TypeStar

/-!
# Weak bases on finite-to-one quotients

A weak base descends along any finite-to-one quotient map. Apply this
to the Kolmogorov quotient of an R₀ space, where restrictions on the
homeomorphism group can ensure that the fibres are finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakLimits

open RadialMore KolmogorovQuotient

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A finite-to-one quotient map preserves weak first countability. -/
theorem of_finite_fibres [Weak X] {q : X → Y} (hq : IsQuotientMap q)
    (hf : ∀ y, (q ⁻¹' {y}).Finite) : Weak Y := by
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  let C (y : Y) (n : ℕ) := {z | ∃ x, q x = y ∧ z ∈ q '' B x n}
  refine ⟨C, ?_, ?_, fun U ↦ ⟨fun hu y hy ↦ ?_, fun hu ↦ ?_⟩⟩
  · intro y n
    obtain ⟨x, rfl⟩ := hq.surjective y
    exact ⟨x, rfl, mem_image_of_mem _ (hr x n)⟩
  · rintro y m n h z ⟨x, hx, hz⟩
    exact ⟨x, hx, image_mono (ha x h) hz⟩
  · have he : ∀ᶠ n in atTop, ∀ x ∈ q ⁻¹' {y}, B x n ⊆ q ⁻¹' U := by
      refine (eventually_all_finite (hf y)).mpr fun x hx ↦ ?_
      obtain ⟨k, hk⟩ := (ho _).mp (hu.preimage hq.continuous) x
        (preimage_mono (singleton_subset_iff.mpr hy) hx)
      exact (eventually_ge_atTop k).mono fun n hn ↦ (ha x hn).trans hk
    obtain ⟨n, hn⟩ := he.exists
    refine ⟨n, ?_⟩
    rintro _ ⟨x, hx, w, hw, rfl⟩
    exact hn x hx hw
  · refine hq.isOpen_preimage.mp ((ho _).mpr fun x hx ↦ ?_)
    obtain ⟨n, hn⟩ := hu (q x) hx
    exact ⟨n, fun w hw ↦ hn ⟨x, rfl, mem_image_of_mem _ hw⟩⟩

section
variable [Weak X]

private theorem quotient_weak (hf : ∀ x : X, {y | 𝓝 y = 𝓝 x}.Finite) :
    Weak (SeparationQuotient X) := by
  apply of_finite_fibres SeparationQuotient.isQuotientMap_mk
  intro y
  obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk y
  exact (hf x).subset fun _ h ↦ SeparationQuotient.mk_eq_mk.mp h

/-- The Kolmogorov quotient inherits weak first countability if the
homeomorphism group is abelian. -/
theorem quotient_abelian [AbelianHomeomorphismGroup X] : Weak (SeparationQuotient X) :=
  quotient_weak fun x ↦ finite_coe_iff.mp (HomeoGroups.finite_fiber_abelian (𝓝 x))

/-- The same conclusion holds if every homeomorphism has finite order. -/
theorem quotient_torsion [TorsionHomeomorphismGroup X] : Weak (SeparationQuotient X) :=
  quotient_weak fun x ↦ finite_coe_iff.mp (HomeoGroups.finite_fiber_torsion (𝓝 x))

/-- The same conclusion holds if there are only countably many homeomorphisms. -/
theorem quotient_countable [CountableHomeomorphismGroup X] : Weak (SeparationQuotient X) :=
  quotient_weak fun x ↦ finite_coe_iff.mp (HomeoGroups.finite_fiber (𝓝 x))

end

/-- Any of these restrictions on the homeomorphism group suffices for the
Kolmogorov quotient to inherit weak first countability. -/
theorem quotient_groups :
    (Weak X → AbelianHomeomorphismGroup X → Weak (SeparationQuotient X)) ∧
    (Weak X → TorsionHomeomorphismGroup X → Weak (SeparationQuotient X)) ∧
    (Weak X → CountableHomeomorphismGroup X → Weak (SeparationQuotient X)) :=
  ⟨fun _ _ ↦ quotient_abelian, fun _ _ ↦ quotient_torsion, fun _ _ ↦ quotient_countable⟩

private theorem absorbs_us [T1Space Y] [UniqueSequentialLimitsSpace Y]
    {B : Y → ℕ → Set Y} (hr : ∀ y n, y ∈ B y n) (ha : ∀ y, Antitone (B y))
    (ho : ∀ U, IsOpen U ↔ ∀ y ∈ U, ∃ n, B y n ⊆ U) : Absorbs B := by
  intro y S hs k
  by_contra hbad
  obtain ⟨T, p, -, ht, hp, -, hc⟩ := many_limits ha ho hr hs hbad 2
  let e : ℕ ↪ T := ht.natEmbedding _
  let u : ℕ → Y := fun n ↦ (e n).val
  have hu : Function.Injective u := Subtype.val_injective.comp e.injective
  have h (i : Fin 2) : Tendsto u atTop (𝓝 (p i)) := by
    refine tendsto_def.mpr fun U hU ↦ ?_
    have hv := ((hc i U hU).preimage hu.injOn).eventually_cofinite_notMem
    rw [Nat.cofinite_eq_atTop] at hv
    exact hv.mono fun n hn ↦ by_contra fun hh ↦ hn ⟨(e n).property, hh⟩
  exact zero_ne_one (hp (UniqueSequentialLimitsSpace.eq_of_tendsto (h 0) (h 1)))

variable [R0Space X]

private theorem of_dimension [FiniteDimensionalSpace X] (hw : Weak (SeparationQuotient X)) :
    Alpha.Space .one X ∧ (FrechetUrysohnSpace X → FirstCountableTopology X) := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := finiteDimensional_iff.mpr (inferInstance : FiniteDimensionalSpace X)
  refine ⟨alphaOne_iff.mp alpha_of_dimension, fun h ↦ ?_⟩
  have := frechetUrysohnSpace_iff.mpr h
  exact firstCountableTopology_iff.mp first_of_dimension

private theorem of_coherence [CoherentSpace X] [WellFilteredSpace X]
    (hw : Weak (SeparationQuotient X)) :
    Alpha.Space .one X ∧ (FrechetUrysohnSpace X → FirstCountableTopology X) := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := coherentSpace_iff.mpr (inferInstance : CoherentSpace X)
  have : WellFilteredSpace (SeparationQuotient X) :=
    wellFilteredSpace_of_retract mkSection SeparationQuotient.mk continuous_mkSection
      SeparationQuotient.continuous_mk mk_mkSection
  have : CompactTests.KTwoHausdorff (SeparationQuotient X) :=
    kTwoHausdorff_of_t1_coherent_wellFiltered
  have : UniqueSequentialLimitsSpace (SeparationQuotient X) := CompactTests.k2h_us
  obtain ⟨B, hr, ha, ho⟩ := hw.out
  have hb := absorbs_us hr ha ho
  refine ⟨alphaOne_iff.mp (alpha_of_absorbs ha ho hb), fun h ↦ ?_⟩
  have := frechetUrysohnSpace_iff.mpr h
  exact firstCountableTopology_iff.mp (first_of_absorbs ho hr hb)

variable [Weak X]

section Dimension

variable [FiniteDimensionalSpace X]

/-- Weak bases give α₁ under finite dimension and commutativity. -/
theorem alpha_dimension_abelian [AbelianHomeomorphismGroup X] : Alpha.Space .one X :=
  (of_dimension quotient_abelian).1

/-- Weak bases give α₁ under finite dimension and periodicity. -/
theorem alpha_dimension_torsion [TorsionHomeomorphismGroup X] : Alpha.Space .one X :=
  (of_dimension quotient_torsion).1

/-- Weak bases give α₁ under finite dimension and countability of the group. -/
theorem alpha_dimension_countable [CountableHomeomorphismGroup X] : Alpha.Space .one X :=
  (of_dimension quotient_countable).1

variable [FrechetUrysohnSpace X]

/-- In the Fréchet–Urysohn case one obtains first countability. -/
theorem first_dimension_abelian [AbelianHomeomorphismGroup X] : FirstCountableTopology X :=
  (of_dimension quotient_abelian).2 inferInstance

/-- First countability with periodic homeomorphisms. -/
theorem first_dimension_torsion [TorsionHomeomorphismGroup X] : FirstCountableTopology X :=
  (of_dimension quotient_torsion).2 inferInstance

/-- First countability with countably many homeomorphisms. -/
theorem first_dimension_countable [CountableHomeomorphismGroup X] : FirstCountableTopology X :=
  (of_dimension quotient_countable).2 inferInstance

end Dimension

variable [CoherentSpace X] [WellFilteredSpace X]

/-- Weak bases give α₁ under coherence, well-filteredness and commutativity. -/
theorem alpha_coherence_abelian [AbelianHomeomorphismGroup X] : Alpha.Space .one X :=
  (of_coherence quotient_abelian).1

/-- Weak bases give α₁ under coherence, well-filteredness and periodicity. -/
theorem alpha_coherence_torsion [TorsionHomeomorphismGroup X] : Alpha.Space .one X :=
  (of_coherence quotient_torsion).1

/-- Weak bases give α₁ under coherence, well-filteredness and countability of the group. -/
theorem alpha_coherence_countable [CountableHomeomorphismGroup X] : Alpha.Space .one X :=
  (of_coherence quotient_countable).1

variable [FrechetUrysohnSpace X]

/-- In the Fréchet–Urysohn case one obtains first countability. -/
theorem first_coherence_abelian [AbelianHomeomorphismGroup X] : FirstCountableTopology X :=
  (of_coherence quotient_abelian).2 inferInstance

/-- First countability with periodic homeomorphisms. -/
theorem first_coherence_torsion [TorsionHomeomorphismGroup X] : FirstCountableTopology X :=
  (of_coherence quotient_torsion).2 inferInstance

/-- First countability with countably many homeomorphisms. -/
theorem first_coherence_countable [CountableHomeomorphismGroup X] : FirstCountableTopology X :=
  (of_coherence quotient_countable).2 inferInstance

end TopologyByExample.WeakLimits
