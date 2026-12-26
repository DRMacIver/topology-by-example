/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfCylinder
public import TopologyByExample.Spaces.HalfCylinderBounds
public import TopologyByExample.Spaces.HalfCylinderDimension
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Theorems.NormalDimension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# A countable sum of half-cylinder remainders

Each summand has finite covering dimension, but the dimensions are unbounded.
Partitions witnessing weak infinite dimension can be chosen independently on
each summand. The sum also retains the F-space property and countable dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- Partitions on disjoint open summands combine into partitions of the sum. -/
theorem WeaklyInfiniteDimensionalSpace.sigma {ι : Type*} {X : ι → Type*}
    [∀ i, TopologicalSpace (X i)] (h : ∀ i, WeaklyInfiniteDimensionalSpace (X i)) :
    WeaklyInfiniteDimensionalSpace (Σ i, X i) := by
  refine ⟨fun A B hab ↦ ?_⟩
  choose L hL he using fun i ↦ (h i).out (fun n ↦ Sigma.mk i ⁻¹' A n)
    (fun n ↦ Sigma.mk i ⁻¹' B n) fun n ↦
      ⟨(hab n).1.preimage continuous_sigmaMk, (hab n).2.1.preimage continuous_sigmaMk,
        (hab n).2.2.preimage _⟩
  refine ⟨fun n ↦ {x | x.2 ∈ L x.1 n}, fun n ↦ ?_, ?_⟩
  · choose U V hU hV hd ha hb hu using fun i ↦ (hL i n).2
    refine ⟨isClosed_sigma_iff.mpr fun i ↦ (hL i n).1,
      {x | x.2 ∈ U x.1}, {x | x.2 ∈ V x.1},
      isOpen_sigma_iff.mpr hU, isOpen_sigma_iff.mpr hV, ?_, ?_, ?_, ?_⟩
    · exact disjoint_left.mpr fun x hx hy ↦ disjoint_left.mp (hd x.1) hx hy
    · exact fun x hx ↦ ha x.1 hx
    · exact fun x hx ↦ hb x.1 hx
    · exact Set.ext fun x ↦ Set.ext_iff.mp (hu x.1) x.2
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hmem : x.2 ∈ ⋂ n, L x.1 n := mem_iInter.mpr fun n ↦ mem_iInter.mp hx n
    rw [he] at hmem
    exact hmem

namespace HalfCylinderSum

/-- The remainder over the `n`-cube. -/
abbrev Piece (n : ℕ) := HalfCylinder.Space (Fin n → unitInterval)

/-- One summand for each finite cube dimension. -/
abbrev Space := Σ n, Piece n

/-- The summands are closed and have unbounded covering dimension. -/
theorem not_finiteDimensional : ¬FiniteDimensionalSpace Space := by
  rintro ⟨n, hn⟩
  have he : IsClosedEmbedding (Sigma.mk (n + 1) : Piece (n + 1) → Space) := .sigmaMk
  exact HalfCylinder.not_coveringDimLe n (PolishSpaces.coveringDimLe_of_isClosedEmbedding he hn)

instance : Nontrivial Space :=
  not_subsingleton_iff_nontrivial.mp fun _ ↦
    not_finiteDimensional PolishSpaces.finiteDimensional_of_subsingleton

/-- A compact open summand is a compact neighbourhood of each of its points. -/
theorem locallyCompact : LocallyCompactSpace Space := by
  have : WeaklyLocallyCompactSpace Space :=
    ⟨fun ⟨n, x⟩ ↦ ⟨range (Sigma.mk n), isCompact_range continuous_sigmaMk,
      isOpen_range_sigmaMk.mem_nhds (mem_range_self x)⟩⟩
  infer_instance

/-- The preconnected open summand through a point is a connected neighbourhood. -/
theorem openComponents : LocalHomotopy.OpenComponents Space := by
  rintro ⟨n, x⟩
  have : PreconnectedSpace (Piece n) := HalfCylinder.preconnectedSpace _
  refine ⟨range (Sigma.mk n), isOpen_range_sigmaMk.mem_nhds (mem_range_self x),
    ⟨⟨_, mem_range_self x⟩, ?_⟩⟩
  rw [← image_univ]
  exact isPreconnected_univ.image _ continuous_sigmaMk.continuousOn

/-- The union of the summand bases still has cardinality at most the continuum. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space := by
  choose B hB hc using fun n ↦ (HalfCylinder.weightAtMostContinuum (Fin n → unitInterval)).out
  let C (n : ℕ) : Set (Set Space) := (fun U ↦ Sigma.mk n '' U) '' B n
  refine ⟨⋃ n, C n, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · intro U hU
    obtain ⟨n, V, hv, rfl⟩ := mem_iUnion.mp hU
    exact isOpenMap_sigmaMk _ ((hB n).isOpen hv)
  · rintro ⟨n, x⟩ U hx hU
    obtain ⟨V, hv, hxv, hvu⟩ := (hB n).exists_subset_of_mem_open
      (show x ∈ Sigma.mk n ⁻¹' U from hx) (hU.preimage continuous_sigmaMk)
    exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hv⟩, mem_image_of_mem _ hxv,
      image_subset_iff.mpr hvu⟩
  · have hC (n) : #(C n) ≤ 𝔠 := mk_image_le.trans (hc n)
    exact (mk_iUnion_le C).trans ((mul_le_mul' (mk_nat.trans_le aleph0_le_continuum)
      (ciSup_le' hC)).trans_eq continuum_mul_self)

/-- Closures of cozero sets restrict to the corresponding closures on open summands. -/
theorem fSpace : FSpace Space := by
  refine ⟨fun f g hd ↦ disjoint_left.mpr ?_⟩
  rintro ⟨n, x⟩ hx hy
  let j : C(Piece n, Space) := ⟨Sigma.mk n, continuous_sigmaMk⟩
  have h := (HalfCylinder.fSpace (Fin n → unitInterval)).out (f.comp j) (g.comp j)
    (hd.preimage j)
  have ho : IsOpenMap j := isOpenMap_sigmaMk
  exact disjoint_left.mp h (ho.preimage_closure_subset_closure_preimage hx)
    (ho.preimage_closure_subset_closure_preimage hy)

/-- Combine the countably many countable decompositions. -/
theorem countableDimensional : CountableDimensionalSpace Space := by
  let C (n : ℕ) := range (Sigma.mk n : Piece n → Space)
  refine CountableDimensionalSpace.of_cover C (fun x _ ↦
    mem_iUnion.mpr ⟨x.1, x.2, rfl⟩) fun n ↦ ?_
  have he : IsEmbedding (Sigma.mk n : Piece n → Space) := IsOpenEmbedding.sigmaMk.isEmbedding
  exact (Homeomorph.countableDimensionalSpace_iff he.toHomeomorph).mp
    (HalfCylinder.countableDimensional_cube n)

/-- Each normal finite-dimensional summand admits the required partitions. -/
theorem weaklyInfiniteDimensional : WeaklyInfiniteDimensionalSpace Space := by
  refine WeaklyInfiniteDimensionalSpace.sigma fun n ↦ ?_
  have : FiniteDimensionalSpace (Piece n) := HalfCylinder.finiteDimensional_cube n
  exact PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional

end HalfCylinderSum

end TopologyByExample
