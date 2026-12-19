/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadDimension
public import TopologyByExample.Theorems.SpreadDensity
public import TopologyByExample.Theorems.SeparableWeight
import TopologyByExample.Theorems.SequentialOrbitCodes
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import all TopologyByExample.Theorems.SequentialProduct
import all TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Hausdorff subspaces of sequential spaces

Inside the closure of a Hausdorff subspace, disjoint relative open sets
have disjoint open extensions. Apply the sequential covering argument in
that closure to count the points of the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.SpreadDimension

universe u
variable {X : Type u} [TopologicalSpace X] [SequentialSpace X]

/-- A Hausdorff subspace of a sequential space has at most continuum many
points if its density is at most the continuum. -/
theorem sequential_subspace (A : Set X) [T2Space A] (ha : Cardinals.density A ≤ 𝔠) :
    #A ≤ 𝔠 := by
  let e : A → closure A := Set.inclusion subset_closure
  have he : DenseRange e := (denseRange_inclusion_iff subset_closure).mpr subset_rfl
  have hd : Cardinals.density (closure A) ≤ 𝔠 := by
    obtain ⟨D, hD, hc⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp ha
    exact (Cardinals.density_le_iff aleph0_le_continuum).mpr
      ⟨_, he.dense_image (continuous_inclusion subset_closure) hD, mk_image_le.trans hc⟩
  have : SequentialSpace (closure A) := sequential_closed_subspace isClosed_closure
  obtain ⟨C, hc, hcov, hmeet⟩ := OrbitRestrictions.cover_of_sequential hd
  have pick (x : A) : ∃ M : C, e x ∈ M.val := by
    obtain ⟨M, hm, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ (e x) : e x ∈ ⋃₀ C)
    exact ⟨⟨M, hm⟩, hx⟩
  choose c h using pick
  refine le_trans (mk_le_of_injective (f := c) ?_) hc
  intro x y hxy
  by_contra hn
  obtain ⟨U, V, hu, hv, hx, hy, hdis⟩ := t2_separation hn
  obtain ⟨P, hp, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨Q, hq, rfl⟩ := isOpen_induced_iff.mp hv
  let f : closure A → X := Subtype.val
  have ho := hp.preimage (show Continuous f from continuous_subtypeVal)
  have hw := hq.preimage (show Continuous f from continuous_subtypeVal)
  have hne := hmeet _ (c y).property _ _ ho hw ⟨e x, hx, hxy ▸ h x⟩ ⟨e y, hy, h y⟩
  obtain ⟨_, ⟨hz, hwz⟩, z, rfl⟩ := he.inter_open_nonempty _ (ho.inter hw) hne
  exact disjoint_left.mp hdis (show z ∈ Subtype.val ⁻¹' P from hz) hwz

variable [CountableDimensionalSpace X]

section Spread

variable [CountableSpread X]

/-- Countable spread bounds the density of each Hausdorff piece, so the
sequential subspace estimate applies to every piece. -/
theorem sequential_t0 [T0Space X] : #X ≤ 𝔠 := by
  obtain ⟨A, hA, hz⟩ := CountableDimensionalSpace.out (X := X)
  have hcard (n : ℕ) : #(A n) ≤ 𝔠 := by
    have := hz n
    have : CountableSpread (A n) := countableSpread_of_embedding IsEmbedding.subtypeVal
    exact sequential_subspace _ SpreadDensity.r1
  have h := mk_iUnion_le_lift A
  simp only [hA, mk_univ, lift_uzero, mk_nat, lift_aleph0] at h
  exact h.trans (mul_le_of_le aleph0_le_continuum aleph0_le_continuum (ciSup_le' hcard))

/-- There are at most continuum many distinguishable points in a sequential
countable-dimensional space of countable spread. -/
theorem sequential_quotient : #(SeparationQuotient X) ≤ 𝔠 := by
  have : SequentialSpace (SeparationQuotient X) :=
    SeparationQuotient.isQuotientMap_mk.sequentialSpace
  have hem := KolmogorovQuotient.isEmbedding_mkSection (X := X)
  have : CountableSpread (SeparationQuotient X) := countableSpread_of_embedding hem
  have := PolishSpaces.countableDimensionalSpace_of_isEmbedding hem
  exact sequential_t0

/-- Lift the bound through countable classes of indistinguishable points. -/
theorem of_sequential (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : #X ≤ 𝔠 :=
  QuotientCardinality.lift_bound aleph0_le_continuum sequential_quotient hf

/-- The sequential bound with commuting homeomorphisms. -/
theorem sequential_abelian [AbelianHomeomorphismGroup X] : #X ≤ 𝔠 :=
  of_sequential NetworkMultiplicity.abelian

/-- The sequential bound with countably many homeomorphisms. -/
theorem sequential_countable [CountableHomeomorphismGroup X] : #X ≤ 𝔠 :=
  of_sequential NetworkMultiplicity.countable

/-- The sequential bound with finite-order homeomorphisms. -/
theorem sequential_torsion [TorsionHomeomorphismGroup X] : #X ≤ 𝔠 :=
  of_sequential NetworkMultiplicity.torsion

/-- The sequential bound with a countable dispersion set. -/
theorem sequential_dispersion [HasCountableDispersionSet X] : #X ≤ 𝔠 :=
  of_sequential NetworkMultiplicity.dispersion

end Spread

/-- In a hereditarily separable space the bound on representatives suffices
to count all open sets. -/
theorem sequential_weight [HereditarilySeparableSpace X] : WeightAtMostContinuum X := by
  have : CountableSpread X := countableSpread_of_hereditarilySeparable
  let f := KolmogorovQuotient.mkSection (X := X)
  have hr : #(range f) ≤ 𝔠 := mk_range_le.trans sequential_quotient
  refine ⟨{U : Set X | IsOpen U}, isTopologicalBasis_of_isOpen_of_nhds
    (fun _ hu ↦ hu) (fun _ U hx hu ↦ ⟨U, hu, hx, Subset.rfl⟩), ?_⟩
  exact HereditarilySeparableSpace.opens_of_representatives hr
    (fun x ↦ ⟨f (SeparationQuotient.mk x), mem_range_self _,
      SeparationQuotient.mk_eq_mk.mp (KolmogorovQuotient.mk_mkSection _).symm⟩)

end TopologyByExample.SpreadDimension
