/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.K2Products
public import TopologyByExample.Theorems.LocallyCompactCoherentProduct
public import TopologyByExample.Theorems.SparseTwin047
import all TopologyByExample.Theorems.LocallyCompactCoherentProduct

/-!
# Testing a product on one coordinate

Given a subset A of X × Y, test its pullbacks to X × K, with K
compact Hausdorff and K → Y continuous. When X is core-compact
and Y is compactly generated these tests suffice for closedness.
The way-below relation provides the required open rectangles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology
open scoped Set.Notation

namespace TopologyByExample.Alpha.CompactProducts

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A test by a compact Hausdorff space in just the second factor. -/
def Probes (A : Set (X × Y)) : Prop :=
  ∀ (K : Type u) [TopologicalSpace K] [CompactSpace K] [T2Space K] (g : K → Y),
    Continuous g → IsClosed ((fun p : X × K ↦ (p.1, g p.2)) ⁻¹' A)

variable {A : Set (X × Y)}

/-- If X is compactly generated, the ordinary compact Hausdorff tests
give the tests in just the second factor. -/
theorem probes_of_maps [CompactlyGeneratedSpace X]
    (h : ∀ (K : Type u) [TopologicalSpace K] [CompactSpace K] [T2Space K] (g : K → X × Y),
      Continuous g → IsClosed (g ⁻¹' A)) : Probes A := by
  intro K _ _ _ g hg
  have : CompactlyGeneratedSpace (X × K) := compactlyGenerated_prod_lch_right
  exact CompactlyGeneratedSpace.isClosed' fun W _ _ _ f hf ↦
    h W _ ((continuous_id.prodMap hg).comp hf)

/-- When X is compactly coherent, the compact subspace tests also suffice. -/
theorem probes_of_traces [CompactlyCoherentSpace X]
    (h : ∀ K, IsCompact K → IsClosed (K ↓∩ A)) : Probes A := by
  intro K _ _ _ g hg
  have : CompactlyCoherentSpace (X × K) := CompactTests.coherent_prod_right
  refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun L hl ↦ ?_
  have := isCompact_iff_compactSpace.mp hl
  exact CompactTests.isClosed_preimage_of_traces h
    ((continuous_id.prodMap hg).comp (continuous_subtypeVal (p := fun x ↦ x ∈ L)))

/-- In particular each section in X is closed. -/
theorem Probes.section_closed (h : Probes A) (y : Y) : IsClosed {x | (x, y) ∈ A} :=
  (h PUnit.{u + 1} (fun _ ↦ y) continuous_const).preimage
    (f := fun x ↦ (x, PUnit.unit)) (continuous_id.prodMk continuous_const)

/-- Projection over a compact subset of X gives a closed set in Y. -/
theorem Probes.projection [CompactlyGeneratedSpace Y] (h : Probes A) (L : Set X)
    (hl : IsCompact L) : IsClosed {y | ∃ x ∈ L, (x, y) ∈ A} := by
  have := isCompact_iff_compactSpace.mp hl
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ g hg ↦ ?_
  have hc := (h K g hg).preimage (f := fun p : L × K ↦ (p.1.val, p.2))
    ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  convert isClosedMap_snd_of_compactSpace _ hc
  ext k
  simp

/-- An open relation containing a fibre U at y contains a rectangle
with first side V whenever V is way below U. -/
theorem rectangle {W : Set (X × Y)} (ho : IsOpen W) {U V : Set X} {y : Y}
    (h : WayBelowOpen V U) (hs : ∀ x ∈ U, (x, y) ∈ W) :
    ∀ᶠ z in 𝓝 y, ∀ x ∈ V, (x, z) ∈ W := by
  let S := {T : Set X | IsOpen T ∧ ∀ᶠ z in 𝓝 y, ∀ x ∈ T, (x, z) ∈ W}
  have hn : S.Nonempty :=
    ⟨∅, isOpen_empty, Eventually.of_forall fun _ _ he ↦ he.elim⟩
  have hd : DirectedOn (· ⊆ ·) S := by
    intro C hc D hd
    refine ⟨C ∪ D, ⟨hc.1.union hd.1, ?_⟩, subset_union_left, subset_union_right⟩
    exact (hc.2.and hd.2).mono fun _ he x hx ↦ hx.elim (he.1 x) (he.2 x)
  have hcov : U ⊆ ⋃₀ S := by
    intro x hx
    obtain ⟨C, D, hc, hD, hxc, hyd, e⟩ := isOpen_prod_iff.mp ho x y (hs x hx)
    exact mem_sUnion.mpr ⟨C, ⟨hc, (eventually_mem_set.mpr (hD.mem_nhds hyd)).mono
      fun _ hz _ hv ↦ e ⟨hv, hz⟩⟩, hxc⟩
  obtain ⟨T, ht, hv⟩ := h.directed_cover hn hd (fun _ e ↦ e.1) hcov
  exact ht.2.mono fun _ he _ hx ↦ he _ (hv hx)

variable [CoreCompactSpace X] [CompactlyGeneratedSpace Y]

/-- The tests in the second factor detect closedness for a core-compact
first factor and a compactly generated second factor. -/
theorem Probes.closed_core (h : Probes A) : IsClosed A := by
  let U (z : Y) := {x : X | (x, z) ∉ A}
  have ho (z) : IsOpen (U z) := (h.section_closed z).isOpen_compl
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
  rintro ⟨x, y⟩ hxy
  obtain ⟨V, hv, hxv, hb⟩ := CoreCompactSpace.exists_wayBelowOpen _ (ho y) x hxy
  let B := {z | WayBelowOpen V (U z)}
  have hB : IsOpen B := by
    refine CompactlyGeneratedSpace.isOpen' fun K _ _ _ g hg ↦ isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
    obtain ⟨W, -, hvw, hwu⟩ := CoreCompactSpace.interpolate (ho (g z)) hz
    have he := rectangle (y := z) (h K g hg).isOpen_compl hwu fun _ hx ↦ hx
    exact mem_of_superset he fun _ hz' ↦ WayBelowOpen.mono Subset.rfl hvw (fun _ hx ↦ hz' _ hx)
  exact mem_of_superset (prod_mem_nhds (hv.mem_nhds hxv) (hB.mem_nhds hb))
    fun p hp ↦ (show WayBelowOpen V (U p.2) from hp.2).1 hp.1

/-- Core-compact compactly generated spaces preserve compact generation. -/
theorem generated_core [CompactlyGeneratedSpace X] : CompactlyGeneratedSpace (X × Y) :=
  compactlyGeneratedSpace_of_isClosed fun _ h ↦ (probes_of_maps h).closed_core

/-- Core-compact compactly coherent spaces give compactly coherent
products with any compactly generated space. -/
theorem coherent_core [CompactlyCoherentSpace X] : CompactlyCoherentSpace (X × Y) :=
  .of_isClosed fun _ h ↦ (probes_of_traces h).closed_core

end TopologyByExample.Alpha.CompactProducts
