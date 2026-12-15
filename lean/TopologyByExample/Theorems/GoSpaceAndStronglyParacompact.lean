/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactTests
public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.OrderExtra

/-!
# Values on the doubled ultrafilter space

The space `βℕ` with a free ultrafilter doubled has a basis of compact open sets, is not
`k₂`-Hausdorff and is not weak Hausdorff.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.SatV1

section DoubleUltrafilter

open DoubleUltrafilter

/-- `βℕ` has a basis of compact open sets: the clopen sets of a compact totally disconnected
Hausdorff space. -/
theorem prespectral_ultrafilter : PrespectralSpace (Ultrafilter ℕ) := by
  have : TotallyDisconnectedSpace (Ultrafilter ℕ) := inferInstance
  refine PrespectralSpace.of_isTopologicalBasis (isTopologicalBasis_isClopen) fun U hU => ?_
  exact hU.isClosed.isCompact

/-- Doubling a point of a `T₁` space with a basis of compact open sets keeps that property: a
compact open set of a sheet is compact, and open because sheets are open maps. -/
theorem prespectral_withOrigins {X I : Type*} [TopologicalSpace X] [T1Space X]
    [PrespectralSpace X] {p : X} : PrespectralSpace (WithOrigins X p I) := by
  refine PrespectralSpace.of_isTopologicalBasis
    (B := {s | ∃ (i : I) (U : Set X), IsOpen U ∧ IsCompact U ∧ s = WithOrigins.chart i '' U})
    (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_) ?_
  · rintro _ ⟨i, U, hU, -, rfl⟩
    exact WithOrigins.isOpenMap_chart i U hU
  · intro a u ha hu
    obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk a
    obtain ⟨U, ⟨hUo, hUc⟩, hxU, hUsub⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
        (a := x) (show x ∈ WithOrigins.chart i ⁻¹' u from ha)
        (hu.preimage (WithOrigins.continuous_chart i))
    refine ⟨WithOrigins.chart i '' U, ⟨i, U, hUo, hUc, rfl⟩, ⟨x, hxU, rfl⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hUsub hy
  · rintro _ ⟨i, U, -, hU, rfl⟩
    exact hU.image (WithOrigins.continuous_chart i)

/-- The doubled ultrafilter space has a basis of compact open sets. -/
theorem doubleUltrafilter_prespectralSpace : PrespectralSpace Space := by
  have := prespectral_ultrafilter
  exact prespectral_withOrigins

/-- The doubled point is a limit of the other points. -/
theorem nhdsNE_neBot : (𝓝[≠] point).NeBot := by
  apply mem_closure_iff_nhdsWithin_neBot.mp
  refine closure_mono ?_ (denseRange_pure point)
  exact fun _ hx he ↦ point_notMem_range_pure (he ▸ hx)

/-- The two sheets of the doubled ultrafilter space are two continuous maps from the compact
Hausdorff space `βℕ` whose coincidence set is the complement of the doubled point, which is not
closed. -/
theorem doubleUltrafilter_not_kTwoHausdorff : ¬CompactTests.KTwoHausdorff Space := by
  intro h
  have := nhdsNE_neBot
  have hc := h.out (Ultrafilter ℕ) (WithOrigins.chart false : Ultrafilter ℕ → Space)
    (WithOrigins.chart true) (WithOrigins.continuous_chart false)
    (WithOrigins.continuous_chart true)
  have heq : {x | (WithOrigins.chart false : Ultrafilter ℕ → Space) x =
      WithOrigins.chart true x} = {point}ᶜ := by
    ext x
    simp only [mem_ofPred_eq, WithOrigins.chart_apply, WithOrigins.mk_eq_mk_iff, true_and,
      mem_compl_iff, mem_singleton_iff]
    constructor
    · intro hx hxp
      exact Bool.false_ne_true (hx hxp)
    · intro hx hxp
      exact absurd hxp hx
  rw [heq, isClosed_compl_iff] at hc
  exact this.ne ((isOpen_singleton_iff_punctured_nhds _).1 hc)

/-- The image of one sheet is not closed: it is missed by the other copy of the doubled point,
which lies in its closure. -/
theorem doubleUltrafilter_not_weakHausdorffSpace : ¬WeakHausdorffSpace Space := by
  intro h
  have := nhdsNE_neBot
  have hc := h.out (Ultrafilter ℕ) (WithOrigins.chart false : Ultrafilter ℕ → Space)
    (WithOrigins.continuous_chart false)
  have hm : (WithOrigins.origin true : Space) ∈ closure (range (WithOrigins.chart false)) :=
    WithOrigins.origin_mem_closure
      ((WithOrigins.isOpen_range_chart false).mem_nhds ⟨_, rfl⟩) true
  rw [hc.closure_eq] at hm
  have := WithOrigins.origin_mem_range_chart_iff.1 hm
  exact Bool.false_ne_true this.symm

end DoubleUltrafilter

section GeneralizedOrdered

variable {X : Type*} [TopologicalSpace X]

/-- In a generalized ordered space the open rays are open: a convex neighbourhood of `x`
avoiding `b` cannot reach past `b`. -/
theorem isOpen_Iio_of_convex_nhds [LinearOrder X] [T1Space X]
    (ho : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U) (b : X) :
    IsOpen (Iio b) := by
  refine isOpen_iff_mem_nhds.2 fun x hx => ?_
  obtain ⟨V, hV, hVc, hVU⟩ := ho x {b}ᶜ (isOpen_compl_singleton.mem_nhds (ne_of_lt hx))
  refine Filter.mem_of_superset hV fun y hy => ?_
  by_contra hyb
  have hby : b ≤ y := not_lt.1 hyb
  have hbV : b ∈ V := hVc.out (mem_of_mem_nhds hV) hy ⟨hx.le, hby⟩
  exact hVU hbV rfl

/-- The dual statement for the upper rays. -/
theorem isOpen_Ioi_of_convex_nhds [LinearOrder X] [T1Space X]
    (ho : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U) (b : X) :
    IsOpen (Ioi b) := by
  refine isOpen_iff_mem_nhds.2 fun x hx => ?_
  obtain ⟨V, hV, hVc, hVU⟩ := ho x {b}ᶜ (isOpen_compl_singleton.mem_nhds (ne_of_gt hx))
  refine Filter.mem_of_superset hV fun y hy => ?_
  by_contra hyb
  have hby : y ≤ b := not_lt.1 hyb
  have hbV : b ∈ V := hVc.out hy (mem_of_mem_nhds hV) ⟨hby, hx.le⟩
  exact hVU hbV rfl

/-- A connected generalized ordered space with two points has a cut point. -/
theorem hasCutPoint_of_generalizedOrdered [GeneralizedOrderedSpace X] [PreconnectedSpace X]
    (hne : ¬Subsingleton X) : HasCutPoint X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hne
  obtain ⟨o, ho⟩ := GeneralizedOrderedSpace.out (X := X)
  let _ := o
  have hIio := isOpen_Iio_of_convex_nhds ho
  have hIoi := isOpen_Ioi_of_convex_nhds ho
  -- no two points are consecutive, otherwise the two rays separate the space
  have hdense : ∀ a b : X, a < b → ∃ p, a < p ∧ p < b := by
    intro a b hab
    by_contra hno
    have hno' : ∀ x, ¬(a < x ∧ x < b) := fun x hx => hno ⟨x, hx⟩
    have h := PreconnectedSpace.isPreconnected_univ (α := X)
    have hcov : (univ : Set X) ⊆ Iio b ∪ Ioi a := fun x _ => by
      by_cases hx : x < b
      · exact Or.inl hx
      · refine Or.inr ?_
        by_contra hxa
        exact hx (lt_of_le_of_lt (not_lt.1 hxa) hab)
    obtain ⟨x, -, hx1, hx2⟩ := h (Iio b) (Ioi a) (hIio b) (hIoi a) hcov ⟨a, trivial, hab⟩
      ⟨b, trivial, hab⟩
    exact hno' x ⟨hx2, hx1⟩
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  have hbetween : ∃ p : X, (∃ x, x < p) ∧ (∃ y, p < y) := by
    rcases lt_or_gt_of_ne hab with h | h
    · obtain ⟨p, hap, hpb⟩ := hdense a b h
      exact ⟨p, ⟨a, hap⟩, ⟨b, hpb⟩⟩
    · obtain ⟨p, hap, hpb⟩ := hdense b a h
      exact ⟨p, ⟨b, hap⟩, ⟨a, hpb⟩⟩
  obtain ⟨p, ⟨x, hx⟩, ⟨y, hy⟩⟩ := hbetween
  refine ⟨p, fun hpc => ?_⟩
  have hcov : ({p}ᶜ : Set X) ⊆ Iio p ∪ Ioi p := fun z hz => by
    rcases lt_trichotomy z p with h | h | h
    · exact Or.inl h
    · exact absurd h hz
    · exact Or.inr h
  obtain ⟨z, -, hz1, hz2⟩ := hpc (Iio p) (Ioi p) (hIio p) (hIoi p) hcov
    ⟨x, ne_of_lt hx, hx⟩ ⟨y, ne_of_gt hy, hy⟩
  exact lt_asymm hz1 hz2

end GeneralizedOrdered

end TopologyByExample.SatV1
