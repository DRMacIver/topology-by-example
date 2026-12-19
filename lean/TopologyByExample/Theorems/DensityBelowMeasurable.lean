/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SemiregularBelowMeasurable
public import TopologyByExample.Theorems.NetworkMultiplicity
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.OrbitIntersections
import all TopologyByExample.Theorems.OrbitIntersections
import all TopologyByExample.Theorems.NetworkMultiplicity
import TopologyByExample.Cardinals.Operators
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.VectorQuotient
import Mathlib.Tactic.TypeStar

/-!
# Small fibres and traces on a dense set

Finite simultaneous separation makes the neighbourhood filters traced on a dense set
finite-to-one. Passing to the Kolmogorov quotient permits countably many copies of
each point, both in the finite-dimensional argument and in the regular open one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.BelowMeasurable

/-- A countably complete ultrafilter containing a countable fibre is principal. -/
theorem of_countable_fibres {X Y : Type*} {f : X → Y} (hy : BelowMeasurable Y)
    (hf : ∀ x, {z | f z = f x}.Countable) : BelowMeasurable X := by
  constructor
  intro u hu
  obtain ⟨y, hy⟩ := fiber u hu hy f
  obtain ⟨x, rfl⟩ := Filter.nonempty_of_mem (show {x | f x = y} ∈ (u : Filter X) from hy)
  by_contra! hn
  have hc : (⋂ z ∈ {z | f z = f x}, ({z} : Set X)ᶜ) ∈ (u : Filter X) :=
    (countable_bInter_mem (hf x)).mpr fun z _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hn z)
  obtain ⟨z, hz, hzc⟩ := Filter.nonempty_of_mem (inter_mem (show {z | f z = f x} ∈
    (u : Filter X) from hy) hc)
  exact mem_iInter₂.mp hzc z hz rfl

variable {X : Type*} [TopologicalSpace X]

/-- If simultaneous neighbourhood intersections are bounded in size by a finite
tuple obstruction, a dense set below every measurable cardinal suffices. -/
theorem of_separates_tuples {m : ℕ} (ht : OrbitIntersections.SeparatesTuples X m)
    {D : Set X} (hd : Dense D) (hs : BelowMeasurable D) : BelowMeasurable X := by
  let f (x : X) : Set (Set D) := {S | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Subtype.val ⁻¹' U ⊆ S}
  refine of_countable_fibres (f := f) hs.powerset.powerset fun x ↦ Set.Finite.countable ?_
  by_contra hi
  let E := {z : X | f z = f x}
  have : Infinite E := infinite_coe_iff.mpr hi
  let p : Fin m ↪ E := Fin.valEmbedding.trans (Infinite.natEmbedding _)
  obtain ⟨V, ho, hv, he⟩ := ht _ (Subtype.val_injective.comp p.injective)
  have step (i : Fin m) : Subtype.val ⁻¹' V i ∈ f x := by
    rw [← show f (p i).val = f x from (p i).property]
    exact ⟨V i, ho i, hv i, Subset.rfl⟩
  choose W hw hx hsub using step
  obtain ⟨z, hz, hzd⟩ := hd.inter_open_nonempty _ (isOpen_iInter_of_finite hw)
    ⟨x, mem_iInter.mpr hx⟩
  exact he ⟨z, fun i ↦ hsub i (show (⟨z, hzd⟩ : D) ∈ Subtype.val ⁻¹' W i
    from mem_iInter.mp hz i)⟩

/-- Finite-dimensional T₁ spaces of density at most the continuum have size
below every measurable cardinal. -/
theorem of_t1_finiteDimensional_density [T1Space X] [FiniteDimensionalSpace X]
    (hd : Cardinals.density X ≤ 𝔠) : BelowMeasurable X := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  obtain ⟨D, hD, hs⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp hd
  exact of_separates_tuples (OrbitIntersections.dimension hn) hD
    (two_continuum (hs.trans (cantor 𝔠).le))

/-- Pull back the cardinal bound from the Kolmogorov quotient. -/
theorem of_small_classes (hq : BelowMeasurable (SeparationQuotient X))
    (hc : ∀ x : X, {y : X | Inseparable y x}.Countable) : BelowMeasurable X :=
  of_countable_fibres (f := SeparationQuotient.mk) hq fun x ↦
    (hc x).mono fun _ h ↦ SeparationQuotient.mk_eq_mk.mp h

private theorem local_classes [LocallyCountableSpace X] (x : X) :
    {y : X | Inseparable y x}.Countable := by
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
  exact hc.mono fun y hy ↦ mem_of_mem_nhds ((show Inseparable y x from hy).specializes hu)

open NetworkMultiplicity

section Semiregular

variable [SemiregularSpace X]

/-- The regular open bound extends to semiregular spaces with countable classes
of indistinguishable points. -/
theorem semiregular_of_small_classes (hd : Cardinals.density X ≤ 𝔠)
    (hc : ∀ x : X, {y : X | Inseparable y x}.Countable) : BelowMeasurable X := by
  have := semiregularSpace_separationQuotient_iff.mpr (inferInstance : SemiregularSpace X)
  exact of_small_classes (of_t0_semiregular_density
    ((Cardinals.density_le_of_continuous_surjective SeparationQuotient.continuous_mk
      SeparationQuotient.surjective_mk).trans hd)) hc

/-- The abelian group case of the semiregular bound. -/
theorem semiregular_abelian [AbelianHomeomorphismGroup X]
    (hd : Cardinals.density X ≤ 𝔠) : BelowMeasurable X :=
  semiregular_of_small_classes hd abelian

/-- The torsion group case of the semiregular bound. -/
theorem semiregular_torsion [TorsionHomeomorphismGroup X]
    (hd : Cardinals.density X ≤ 𝔠) : BelowMeasurable X :=
  semiregular_of_small_classes hd torsion

/-- The countable group case of the semiregular bound. -/
theorem semiregular_countable [CountableHomeomorphismGroup X]
    (hd : Cardinals.density X ≤ 𝔠) : BelowMeasurable X :=
  semiregular_of_small_classes hd NetworkMultiplicity.countable

/-- The countable dispersion set case of the semiregular bound. -/
theorem semiregular_dispersion [HasCountableDispersionSet X]
    (hd : Cardinals.density X ≤ 𝔠) : BelowMeasurable X :=
  semiregular_of_small_classes hd dispersion

/-- Local countability bounds indistinguishability classes in the semiregular case. -/
theorem semiregular_local [LocallyCountableSpace X]
    (hd : Cardinals.density X ≤ 𝔠) : BelowMeasurable X :=
  semiregular_of_small_classes hd local_classes

/-- The semiregular bound in the absence of nontrivial convergent sequences. -/
theorem semiregular_sequence (hd : Cardinals.density X ≤ 𝔠)
    (hn : ¬ HasNontrivialConvergentSequence X) : BelowMeasurable X :=
  semiregular_of_small_classes hd (sequence hn)

end Semiregular

section Dimension

variable [R0Space X] [FiniteDimensionalSpace X]

/-- The tuple bound extends to finite-dimensional R₀ spaces with countable
classes of indistinguishable points. -/
theorem dimension_of_small_classes (hd : Cardinals.density X ≤ 𝔠)
    (hc : ∀ x : X, {y : X | Inseparable y x}.Countable) : BelowMeasurable X := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := KolmogorovQuotient.finiteDimensional_iff.mpr
    (inferInstance : FiniteDimensionalSpace X)
  exact of_small_classes (of_t1_finiteDimensional_density
    ((Cardinals.density_le_of_continuous_surjective SeparationQuotient.continuous_mk
      SeparationQuotient.surjective_mk).trans hd)) hc

/-- The abelian group case of the finite-dimensional R₀ bound. -/
theorem dimension_abelian [AbelianHomeomorphismGroup X]
    (hd : Cardinals.density X ≤ 𝔠) : BelowMeasurable X :=
  dimension_of_small_classes hd abelian

/-- The torsion group case of the finite-dimensional R₀ bound. -/
theorem dimension_torsion [TorsionHomeomorphismGroup X]
    (hd : Cardinals.density X ≤ 𝔠) : BelowMeasurable X :=
  dimension_of_small_classes hd torsion

/-- The countable group case of the finite-dimensional R₀ bound. -/
theorem dimension_countable [CountableHomeomorphismGroup X]
    (hd : Cardinals.density X ≤ 𝔠) : BelowMeasurable X :=
  dimension_of_small_classes hd NetworkMultiplicity.countable

/-- The countable dispersion set case of the finite-dimensional R₀ bound. -/
theorem dimension_dispersion [HasCountableDispersionSet X]
    (hd : Cardinals.density X ≤ 𝔠) : BelowMeasurable X :=
  dimension_of_small_classes hd dispersion

/-- Local countability bounds indistinguishability classes in the dimension argument. -/
theorem dimension_local [LocallyCountableSpace X]
    (hd : Cardinals.density X ≤ 𝔠) : BelowMeasurable X :=
  dimension_of_small_classes hd local_classes

/-- The finite-dimensional R₀ bound in the absence of nontrivial convergent sequences. -/
theorem dimension_sequence (hd : Cardinals.density X ≤ 𝔠)
    (hn : ¬ HasNontrivialConvergentSequence X) : BelowMeasurable X :=
  dimension_of_small_classes hd (sequence hn)

end Dimension

end TopologyByExample.BelowMeasurable
