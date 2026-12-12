/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2

/-!
# Compact-open homeomorphism groups of products

A homeomorphism of one factor extends to a product by fixing the other factor.
Restricting to a slice and projecting recovers its continuous map. When both factors are
R₁ and the other factor is nonempty, this transfers continuity of the group operations
from the product to the first factor. Splitting off a countable set of coordinates then
gives obstructions for arbitrary infinite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [R1Space X] [R1Space Y]

/-- The compact-open group property passes to the first factor if the second is nonempty. -/
theorem prod_compactOpenHomeoGroup_left [Nonempty Y] [CompactOpenHomeoGroup (X × Y)] :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace ((X × Y) ≃ₜ (X × Y)) := compactOpenHomeoTopology (X × Y)
  let emb : (X ≃ₜ X) → ((X × Y) ≃ₜ (X × Y)) := fun f ↦ f.prodCongr (Homeomorph.refl Y)
  let fst : C(X × Y, X) := ⟨Prod.fst, continuous_fst⟩
  let snd : C(X × Y, Y) := ⟨Prod.snd, continuous_snd⟩
  have he : Continuous emb := by
    rw [continuous_induced_rng]
    have h : Continuous (fun f : X ≃ₜ X ↦ f.toContinuousMap.comp fst) :=
      (ContinuousMap.continuous_precomp fst).comp continuous_induced_dom
    exact ContinuousMap.continuous_prodMk.comp (h.prodMk (continuous_const (y := snd)))
  let slice : C(X, X × Y) :=
    ⟨fun x ↦ (x, Classical.arbitrary Y), continuous_id.prodMk continuous_const⟩
  have hs : Continuous (fun g : (X × Y) ≃ₜ (X × Y) ↦ fst.comp (g.toContinuousMap.comp slice)) :=
    (ContinuousMap.continuous_postcomp fst).comp
      ((ContinuousMap.continuous_precomp slice).comp continuous_induced_dom)
  constructor
  · rw [continuous_induced_rng]
    exact hs.comp (CompactOpenHomeoGroup.continuous_comp.comp (he.prodMap he))
  · rw [continuous_induced_rng]
    exact hs.comp (CompactOpenHomeoGroup.continuous_symm.comp he)

/-- The compact-open group property passes to the second factor if the first is nonempty. -/
theorem prod_compactOpenHomeoGroup_right [Nonempty X] [CompactOpenHomeoGroup (X × Y)] :
    CompactOpenHomeoGroup Y := by
  have : CompactOpenHomeoGroup (Y × X) :=
    (Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.prodComm X Y)).mp inferInstance
  exact prod_compactOpenHomeoGroup_left (Y := X)

/-- A nonempty family of identical factors reflects the compact-open group property. -/
theorem power_compactOpenHomeoGroup {ι : Type*} [Nonempty ι] [CompactOpenHomeoGroup (ι → X)] :
    CompactOpenHomeoGroup X := by
  classical
  rcases isEmpty_or_nonempty X with h | h
  · exact subsingleton_compactOpenHomeoGroup
  let i := Classical.arbitrary ι
  have : CompactOpenHomeoGroup (X × ({j // j ≠ i} → X)) :=
    (Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.funSplitAt X i)).mp inferInstance
  exact prod_compactOpenHomeoGroup_left (Y := {j // j ≠ i} → X)

/-- An infinite power has the countable power as a factor. -/
theorem infinitePower_compactOpenHomeoGroup {ι : Type*} [Infinite ι]
    [CompactOpenHomeoGroup (ι → X)] : CompactOpenHomeoGroup (ℕ → X) := by
  classical
  rcases isEmpty_or_nonempty X with h | h
  · exact subsingleton_compactOpenHomeoGroup
  let e := Infinite.natEmbedding ι
  let A := Set.range e
  let E := Homeomorph.piEquivPiSubtypeProd (· ∈ A) (fun _ ↦ X)
  have : CompactOpenHomeoGroup ((A → X) × (↥(Aᶜ) → X)) :=
    (Homeomorph.compactOpenHomeoGroup_iff E).mp inferInstance
  let F : (ℕ → X) ≃ₜ (A → X) :=
    Homeomorph.piCongrLeft (Y := fun _ : A ↦ X) (Equiv.ofInjective e e.injective)
  exact (Homeomorph.compactOpenHomeoGroup_iff F).mpr
    (prod_compactOpenHomeoGroup_left (Y := ↥(Aᶜ) → X))

/-- No infinite power of the real line has a compact-open topological homeomorphism group. -/
theorem infinitePower_real_not_compactOpenHomeoGroup {ι : Type*} [Infinite ι] :
    ¬CompactOpenHomeoGroup (ι → ℝ) :=
  fun _ ↦ realPower_not_compactOpenHomeoGroup (infinitePower_compactOpenHomeoGroup (ι := ι))

/-- No infinite power of the discrete naturals has the compact-open group property. -/
theorem infinitePower_nat_not_compactOpenHomeoGroup {ι : Type*} [Infinite ι] :
    ¬CompactOpenHomeoGroup (ι → ℕ) :=
  fun _ ↦ baire_not_compactOpenHomeoGroup (infinitePower_compactOpenHomeoGroup (ι := ι))

/-- A product of the rationals with any nonempty R₁ space fails the group property. -/
theorem rat_prod_not_compactOpenHomeoGroup [Nonempty Y] :
    ¬CompactOpenHomeoGroup (ℚ × Y) :=
  fun _ ↦ rat_not_compactOpenHomeoGroup (prod_compactOpenHomeoGroup_left (Y := Y))

/-- No nonempty power of the rationals has the compact-open group property. -/
theorem power_rat_not_compactOpenHomeoGroup {ι : Type*} [Nonempty ι] :
    ¬CompactOpenHomeoGroup (ι → ℚ) :=
  fun _ ↦ rat_not_compactOpenHomeoGroup (power_compactOpenHomeoGroup (ι := ι))

private theorem infinite_interval : Infinite unitInterval :=
  Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)

/-- The continuum power of the reals fails the compact-open group property. -/
theorem realsContinuumPower_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup (unitInterval → ℝ) := by
  have := infinite_interval
  exact infinitePower_real_not_compactOpenHomeoGroup

/-- The continuum power of the naturals fails the compact-open group property. -/
theorem naturalsContinuumPower_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup (unitInterval → ℕ) := by
  have := infinite_interval
  exact infinitePower_nat_not_compactOpenHomeoGroup

/-- The power of the naturals indexed by all subsets of the unit interval fails the
compact-open group property. -/
theorem naturalsSupercontinuumPower_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup (Set unitInterval → ℕ) := by
  have := infinite_interval
  have : Infinite (Set unitInterval) := Infinite.of_injective _ Set.singleton_injective
  exact infinitePower_nat_not_compactOpenHomeoGroup

end TopologyByExample.HomeoGroups
