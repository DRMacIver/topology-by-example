/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteDimensionTorsion
import all TopologyByExample.Theorems.DimensionSheets
import all TopologyByExample.Theorems.OrbitIntervals
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PeanoRecognitionLocal
import Mathlib.Tactic.TypeStar

/-!
# Covering compact supports in refined path components

Only the compact supports of finitely many chains need bounded refinements.
At a closed specialisation, a chart of the refined component contains
every generalisation in the component. Compactness and separation of closed
points let us pull this chart back to an ambient neighbourhood on the
support. This allows the based version of semilocal simple connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LocalOrderCover

open OrbitIntervals CoverSheetColour

variable {X : Type*} [TopologicalSpace X] {x : X}

private theorem chart_at (sep : SeparatesClosedPoints X)
    (pts : ∀ z : X, ∃ p : X, IsClosed ({p} : Set X) ∧ z ⤳ p)
    {K : Set (Layer x)} (hk : IsCompact K)
    (W : Layer x → Set (Layer x)) (ho : ∀ a, IsOpen (W a)) (hw : ∀ a, a ∈ W a)
    (z : X) : ∃ (V : Set X) (a : Layer x), IsOpen V ∧ z ∈ V ∧
      ∀ b ∈ K, down x b ∈ V → b ∈ W a := by
  obtain ⟨p, hpc, hzp⟩ := pts z
  obtain ⟨a, ha⟩ : ∃ a : Layer x, ∀ b : Layer x, down x b ⤳ p → b ∈ W a := by
    by_cases hj : Joined x p
    · let a : Layer x := ⟨p, hj⟩
      obtain ⟨U, hu, hp, hi⟩ := ho a a (hw a)
      exact ⟨a, fun b hb ↦ hi b (hb.joinedIn (hb.mem_open hu hp) hp).symm⟩
    exact ⟨root x, fun b hb ↦ (hj (b.joined.trans (joinedIn_univ.mp
      (hb.joinedIn (mem_univ _) (mem_univ _))))).elim⟩
  let B := down x '' (K ∩ (W a)ᶜ)
  have hB : IsCompact B :=
    (hk.inter_right (ho a).isClosed_compl).image (down x).continuous
  have hsep : SeparatedNhds {p} B := by
    rw [separatedNhds_iff_disjoint, nhdsSet_singleton, hB.disjoint_nhdsSet_right]
    rintro _ ⟨b, ⟨_, hb⟩, rfl⟩
    obtain ⟨q, hqc, hbq⟩ := pts (down x b)
    have hne : p ≠ q := fun h ↦ hb (ha b (h.symm ▸ hbq))
    obtain ⟨U, V, hu, hv, hp, hq, hd⟩ :=
      sep p {q} hpc hqc subsingleton_singleton.isDiscrete hne
    exact Filter.disjoint_iff.mpr
      ⟨U, hu.mem_nhds (hp rfl), V, hv.mem_nhds (hbq.mem_open hv (hq rfl)), hd⟩
  obtain ⟨V, T, hv, _, hp, ht, hdis⟩ := hsep
  refine ⟨V, a, hv, hzp.mem_open hv (hp rfl), fun b hb hvb ↦ ?_⟩
  by_contra hn
  exact disjoint_left.mp hdis hvb (ht (mem_image_of_mem _ ⟨hb, hn⟩))

/-- Separated closed specialisations give bounded refinements on a compact
part of the refined component whose projection has compact closure. -/
theorem boundedRefinements {n : ℕ} (hd : CoveringDimLe X n)
    (sep : SeparatesClosedPoints X)
    (pts : ∀ z : X, ∃ p : X, IsClosed ({p} : Set X) ∧ z ⤳ p)
    {K : Set (Layer x)} (hk : IsCompact K) (hc : IsCompact (closure (down x '' K))) :
    BoundedRefinements K n := by
  classical
  intro W ho hw
  choose V a hv hmem hsub using chart_at sep pts hk W ho hw
  obtain ⟨m, T, r, ht, htv, hcov, hord⟩ :=
    boundedRefinements_of_closed hd hc isClosed_closure V hv hmem
  refine ⟨m, fun i ↦ (down x) ⁻¹' T i ∩ W (a (r i)), fun i ↦ a (r i),
    fun i ↦ (ht i |>.preimage (down x).continuous).inter (ho _),
    fun _ ↦ inter_subset_right, ?_, ?_⟩
  · intro b hb
    obtain ⟨i, hi⟩ := hcov _ (subset_closure (mem_image_of_mem (down x) hb))
    exact ⟨i, hi, hsub _ b hb (htv i hi)⟩
  · intro b
    refine le_trans ?_ (hord (down x b))
    exact ncard_le_ncard fun _ hi ↦ hi.1

end TopologyByExample.LocalOrderCover

namespace TopologyByExample.CWComplexes.CyclicChains

open OrbitIntervals CoverSheetColour LocalOrderCover

universe u

variable {X E Γ : Type u} [TopologicalSpace X] [TopologicalSpace E] [Group Γ]
  [MulAction Γ E] {x : X} {p : E → Layer x} {n : ℕ}

/-- Refine covering charts just on the finite union of projected simplex
images required for the chain comparison. -/
theorem support_cover_layer (hd : CoveringDimLe X n) (hp : LocalLabels p Γ)
    (sep : SeparatesClosedPoints X)
    (pts : ∀ z : X, ∃ b : X, IsClosed ({b} : Set X) ∧ z ⤳ b)
    (H : Subgroup Γ) (z : ∀ j, ConcreteChain ℤ E j) :
    ∃ C : SheetCover E H n, ∀ j ≤ n + 1, ∀ s ∈ (z j).support, ∀ y, ∃ i, s y ∈ C.U i := by
  let f : C(E, Layer x) := ⟨p, hp.continuous⟩
  let K := ⋃ j ∈ Finset.range (n + 2), ⋃ s ∈ (z j).support, range (f.comp s)
  have hk : IsCompact K := Finset.isCompact_biUnion _ fun j _ ↦
    Finset.isCompact_biUnion _ fun s _ ↦ isCompact_range (f.comp s).continuous
  let L := ⋃ j ∈ Finset.range (n + 2), ⋃ s ∈ (z j).support,
    closure (range ((down x).comp (f.comp s)))
  have hl : IsCompact L := Finset.isCompact_biUnion _ fun j _ ↦
    Finset.isCompact_biUnion _ fun s _ ↦ compact_simplex_closure sep pts j _
  have hclosed : IsClosed L := isClosed_biUnion_finset fun _ _ ↦
    isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
  have hsub : down x '' K ⊆ L := by
    rintro _ ⟨a, ha, rfl⟩
    obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp ha
    obtain ⟨s, hs, y, rfl⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨j, hj, mem_iUnion₂.mpr
      ⟨s, hs, subset_closure (mem_range_self y)⟩⟩
  have hc := hl.of_isClosed_subset isClosed_closure (closure_minimal hsub hclosed)
  obtain ⟨m, U, a, ho, hcover, hord, hst, he, hconst⟩ :=
    sheets_of_refinements hp H (boundedRefinements hd sep pts hk hc)
  refine ⟨⟨m, U, a, ho, hord, hst, he, hconst⟩, fun j hj s hs y ↦ hcover (s y) ?_⟩
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_range.mpr (Nat.lt_succ_of_le hj),
    mem_iUnion₂.mpr ⟨s, hs, mem_range_self y⟩⟩

private theorem semi_layer (h : LocalHomotopy.SemiSimple X) (x : X) :
    SemilocallySimple (Layer x) := by
  apply PolishSpaces.trivial_paths
  intro y
  obtain ⟨U, hu, hs⟩ := h (down x y)
  refine ⟨_, (down x).continuous.continuousAt.preimage_mem_nhds hu, fun p hp ↦ ?_⟩
  exact layer_homotopic (hs (p.map (down x).continuous) hp)

variable [FiniteDimensionalSpace X] [AsphericalSpace X]

/-- Finite dimension obstructs torsion using only small loops based at
the centre of each neighbourhood, given separated closed specialisations. -/
theorem torsionFree_of_closed_specialisations (h : LocalHomotopy.SemiSimple X)
    (sep : SeparatesClosedPoints X)
    (pts : ∀ z : X, ∃ b : X, IsClosed ({b} : Set X) ∧ z ⤳ b) :
    TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  apply torsionFree_of_layers
  intro x
  have ht := semi_layer h x
  apply torsionFree_of_acyclic_cover ht
  intro y hy
  have hp := PathCover.quotientCover (x := y) ht
  exact no_finite_action_of_supports (n := d)
    (support_cover_layer hd (LocalLabels.of_cover hp) sep pts) ⟨y, .refl y⟩

end TopologyByExample.CWComplexes.CyclicChains

namespace TopologyByExample.CWComplexes.CyclicChains.BasedLoops

open OrbitIntervals CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X]

private theorem pointsOfCriteria (h : ClosureCriteria X) (x : X) :
    ∃ p : X, IsClosed ({p} : Set X) ∧ x ⤳ p := by
  obtain ⟨p, hp, hc⟩ := h.pts x
  exact ⟨p, hc, specializes_iff_mem_closure.mpr hp⟩

private theorem pointsOfFixed [FixedPointProperty X] (x : X) :
    ∃ p : X, IsClosed ({p} : Set X) ∧ x ⤳ p := by
  obtain ⟨p, hp, hc⟩ := FixedPointProperty.closed_specialization x
  exact ⟨p, hc, hp⟩

private theorem pointsOfLayers [T0Space X] [CountablyMetacompactSpace X]
    [CountableDimensionalSpace X] (x : X) :
    ∃ p : X, IsClosed ({p} : Set X) ∧ x ⤳ p := by
  obtain ⟨p, hc, hp⟩ := closedPoint_of_countablyMetacompact_countableDimensional x
  exact ⟨p, hc, specializes_iff_mem_closure.mpr hp⟩

variable [FiniteDimensionalSpace X] [AsphericalSpace X] (h : LocalHomotopy.SemiSimple X)

include h

/-- Submetacompactness supplies compact point closures. -/
theorem pseudo_submeta [PseudonormalSpace X]
    [T0Space X] [SubmetacompactSpace X] : TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_closed_specialisations h separates_of_pseudonormal
    (pointsOfCriteria ClosureCriteria.submeta)

/-- Meta-Lindelöfness upgrades countably compact point closures to compact ones. -/
theorem pseudo_meta [PseudonormalSpace X]
    [T0Space X] [CountablyMetacompactSpace X] [MetaLindelofSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_closed_specialisations h separates_of_pseudonormal
    (pointsOfCriteria ClosureCriteria.metaLindelof)

/-- Closed discrete kernels give closed specialisations. -/
theorem pseudo_dSpace [PseudonormalSpace X]
    (hd : VanDouwenDSpace X) : TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_closed_specialisations h separates_of_pseudonormal
    (pointsOfCriteria (ClosureCriteria.dSpace hd))

/-- Fixed points supply closed specialisations. -/
theorem pseudo_fixed [PseudonormalSpace X]
    [FixedPointProperty X] : TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_closed_specialisations h separates_of_pseudonormal
    pointsOfFixed

/-- Finite orbit height gives minimal points below all points. -/
theorem pseudo_orbits [PseudonormalSpace X]
    [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_closed_specialisations h separates_of_pseudonormal
    OrbitCovers.points

/-- Countable dimension suffices with countably compact point closures. -/
theorem pseudo_layers [PseudonormalSpace X]
    [T0Space X] [CountablyMetacompactSpace X] [CountableDimensionalSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_closed_specialisations h separates_of_pseudonormal
    pointsOfLayers

/-- Submetacompactness supplies compact point closures. -/
theorem cwh_submeta [CollectionwiseHausdorffSpace X]
    [T0Space X] [SubmetacompactSpace X] : TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_closed_specialisations h separates_of_collectionwiseHausdorff
    (pointsOfCriteria ClosureCriteria.submeta)

/-- Meta-Lindelöfness upgrades countably compact point closures to compact ones. -/
theorem cwh_meta [CollectionwiseHausdorffSpace X]
    [T0Space X] [CountablyMetacompactSpace X] [MetaLindelofSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_closed_specialisations h separates_of_collectionwiseHausdorff
    (pointsOfCriteria ClosureCriteria.metaLindelof)

/-- Closed discrete kernels give closed specialisations. -/
theorem cwh_dSpace [CollectionwiseHausdorffSpace X]
    (hd : VanDouwenDSpace X) : TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_closed_specialisations h separates_of_collectionwiseHausdorff
    (pointsOfCriteria (ClosureCriteria.dSpace hd))

/-- Fixed points supply closed specialisations. -/
theorem cwh_fixed [CollectionwiseHausdorffSpace X]
    [FixedPointProperty X] : TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_closed_specialisations h separates_of_collectionwiseHausdorff
    pointsOfFixed

/-- Finite orbit height gives minimal points below all points. -/
theorem cwh_orbits [CollectionwiseHausdorffSpace X]
    [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_closed_specialisations h separates_of_collectionwiseHausdorff
    OrbitCovers.points

/-- Countable dimension suffices with countably compact point closures. -/
theorem cwh_layers [CollectionwiseHausdorffSpace X]
    [T0Space X] [CountablyMetacompactSpace X] [CountableDimensionalSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_closed_specialisations h separates_of_collectionwiseHausdorff
    pointsOfLayers

end TopologyByExample.CWComplexes.CyclicChains.BasedLoops
