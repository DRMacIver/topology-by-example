/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeriodicComparison
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.DimensionSpecializations
public import TopologyByExample.Theorems.FixedPointCovers
public import TopologyByExample.Theorems.RelativeClosedPoints
import TopologyByExample.Theorems.TinyBundle057
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Slices.FiniteT0.BundlePart05
import TopologyByExample.Spaces.LeafBundle011
import all TopologyByExample.Theorems.PeanoRecognitionLocal
import all TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Theorems.SparseTwin029

/-!
# Finite dimensional quotients of acyclic coverings

A nontrivial finite cyclic subgroup supplies a sequence of chains with
alternating boundary equations starting at a vertex. Compare their common
subdivision with the cyclic resolution using a cover of bounded order.
The comparison starts at a basis vector and terminates, which is impossible.

The universal path cover applies this argument to the fundamental group
of each clopen path component of an aspherical space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CWComplexes.CyclicChains

universe u

variable {E X Γ : Type u} [TopologicalSpace E] [TopologicalSpace X] [Group Γ]
  [MulAction Γ E] [AcyclicSpace E] {p : E → X} {n : ℕ}

/-- A quotient covering of an acyclic space has torsion-free acting group
if the base has finite covering dimension and compact simplex closures. -/
theorem no_finite_deck (hd : CoveringDimLe X n) (hp : IsQuotientCoveringMap p Γ)
    (hc : ∀ j : ℕ, ∀ s : SheetCover.Simplex X j, IsCompact (closure (range s)))
    (x : E) (a : Γ) (ha : IsOfFinOrder a) : a = 1 := by
  classical
  by_contra hne
  let H := Subgroup.zpowers a
  have : Finite H := ha.finite_zpowers
  have : Nontrivial H := H.nontrivial_iff_ne_bot.mpr (Subgroup.zpowers_ne_bot.mpr hne)
  let : CommGroup H := IsCyclic.commGroup
  let : Fintype H := Fintype.ofFinite H
  have := hp.toContinuousConstSMul
  have : ContinuousConstSMul H E := ⟨fun h ↦ continuous_const_smul (h : Γ)⟩
  obtain ⟨g, hg⟩ := IsCyclic.exists_monoid_generator (α := H)
  obtain ⟨z, hz, hdif⟩ := periodic_witness g x
  obtain ⟨C, hC⟩ := support_cover hd hp H hc z
  obtain ⟨w, hw, hb, hs⟩ := small_witness g x z hz hdif (n + 1) C.U C.isOpen hC
  refine no_termination hg (C.colour (constSimplex 0 x)) (fun j ↦ C.comparison g j (w j))
    n ?_ (C.comparison_zero hg _ (hs _ le_rfl)) ?_
  · rw [hw, C.comparison_vertex]
  · intro j hj
    rw [C.comparison_boundary hg j _ (hs _ (Nat.succ_le_succ hj)), hb,
      C.comparison_alt hg j _ (hs _ (Nat.le_succ_of_le hj))]

section PathCoverApplication

variable {X : Type u} [TopologicalSpace X]

private theorem compact_simplex_closures_subspace
    (hc : ∀ j : ℕ, ∀ s : SheetCover.Simplex X j, IsCompact (closure (range s)))
    {S : Set X} (hs : IsClosed S) (j : ℕ) (s : SheetCover.Simplex S j) :
    IsCompact (closure (range s)) := by
  rw [Subtype.isCompact_iff,
    ← hs.isClosedMap_subtypeVal.closure_image_eq_of_continuous continuous_subtypeVal,
    ← range_comp]
  exact hc j ((ContinuousMap.subtypeVal S).comp s)

variable [LocallyPathConnectedSpace X] [FiniteDimensionalSpace X] [AsphericalSpace X]

/-- The opposite fundamental group acts on the universal path cover.
An obstruction to finite-order deck transformations of acyclic covers
therefore rules out torsion in the fundamental group. -/
theorem torsionFree_connected [PathConnectedSpace X]
    (hs : LocalHomotopy.SemiSimple X)
    (hc : ∀ j : ℕ, ∀ s : SheetCover.Simplex X j, IsCompact (closure (range s))) :
    TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  refine ⟨fun x g n hn hg ↦ ?_⟩
  have hp := PathCover.quotientCover (x := x) (PolishSpaces.trivial_paths hs)
  have := PathCover.simplyConnected hp.isCoveringMap
  have ha : AsphericalSpace (PathCover x) :=
    ⟨fun e k hk ↦ by
      have := AsphericalSpace.out e.proj k hk
      exact (coveringHomotopyGroupEquiv hp.isCoveringMap e hk).subsingleton⟩
  have := acyclic_of_simplyConnected_aspherical ha
  have hf : IsOfFinOrder (MulOpposite.op g) := by
    refine isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, ?_⟩
    rw [← MulOpposite.op_pow, hg, MulOpposite.op_one]
  exact congrArg MulOpposite.unop (no_finite_deck hd hp hc ⟨x, .refl x⟩ (MulOpposite.op g) hf)

/-- Each path component is clopen and a retract, so the argument on the
path cover works at every basepoint, without a connectedness hypothesis. -/
theorem torsionFree
    (hs : LocalHomotopy.SemiSimple X)
    (hc : ∀ j : ℕ, ∀ s : SheetCover.Simplex X j, IsCompact (closure (range s))) :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  let S := pathComponent x
  let a : S := ⟨x, mem_pathComponent_self x⟩
  have hS : IsClopen S := IsClopen.pathComponent x
  let i := ContinuousMap.subtypeVal S
  let r := FiniteT0.clopenRetraction hS a
  have hr : Function.LeftInverse r i := FiniteT0.clopenRetraction_apply_subtype hS a
  have hi : IsClopen (range i) := by
    change IsClopen (range ((↑) : S → X))
    rwa [Subtype.range_val]
  have : LocallyPathConnectedSpace S := hS.isOpen.locallyPathConnectedSpace
  have : PathConnectedSpace S :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  have : AsphericalSpace S := asphericalSpace_of_isClopen hS inferInstance
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  have : FiniteDimensionalSpace S := ⟨d, hd.of_retract i r hr⟩
  have ht := torsionFree_connected
    (hs.of_retract i r hr)
    (compact_simplex_closures_subspace hc hS.isClosed)
  let e : FundamentalGroup X x ≃* FundamentalGroup S a := (fundamentalEquiv i r hi hr a).symm
  apply e.injective
  rw [map_one]
  exact ht.out a (e g) n hn (by rw [← map_pow, hg, map_one])

/-! ## Compactness criteria for simplex closures -/

open OrbitIntervals CollectionwiseHausdorffSpace

variable (hs : LocalHomotopy.SemiSimple X)

include hs

/-- Compact sets in an R₁ space have compact closure. -/
theorem torsionFree_r1 [R1Space X] : TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs fun _ s ↦ (isCompact_range s.continuous).closure

/-- The standard simplex is compact Hausdorff, so its image is closed. -/
theorem torsionFree_weakHausdorff [WeakHausdorffSpace X] :
    TorsionFreeFundamentalGroupSpace X := by
  apply torsionFree hs
  intro j s
  have := (Convexity.StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (j + 1))).t2Space
  have h : IsClosed (range s) := WeakHausdorffSpace.isClosed_range (f := ⇑s) s.continuous
  rw [h.closure_eq]
  exact isCompact_range s.continuous

/-- Each simplex has a neighbourhood with compact closure. -/
theorem torsionFree_local [LocallyRelativelyCompactSpace X] :
    TorsionFreeFundamentalGroupSpace X := by
  apply torsionFree hs
  intro j s
  obtain ⟨U, _, hu, hk⟩ := SatJ.exists_open_compact_closure (isCompact_range s.continuous)
  exact hk.of_isClosed_subset isClosed_closure (closure_mono hu)

private theorem of_criteria (sep : SeparatesClosedPoints X) (h : ClosureCriteria X) :
    TorsionFreeFundamentalGroupSpace X := by
  apply torsionFree hs (compact_simplex_closure sep ?_)
  intro x
  obtain ⟨p, hp, hc⟩ := h.pts x
  exact ⟨p, hc, specializes_iff_mem_closure.mpr hp⟩

private theorem of_fixed [FixedPointProperty X] (sep : SeparatesClosedPoints X) :
    TorsionFreeFundamentalGroupSpace X := by
  apply torsionFree hs (compact_simplex_closure sep ?_)
  intro x
  obtain ⟨p, hp, hc⟩ := FixedPointProperty.closed_specialization x
  exact ⟨p, hc, hp⟩

private theorem of_orbits [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]
    (sep : SeparatesClosedPoints X) : TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs (compact_simplex_closure sep OrbitCovers.points)

private theorem of_layers [T0Space X] [CountablyMetacompactSpace X] [CountableDimensionalSpace X]
    (sep : SeparatesClosedPoints X) : TorsionFreeFundamentalGroupSpace X := by
  apply torsionFree hs (compact_simplex_closure sep ?_)
  intro x
  obtain ⟨p, hc, hp⟩ := closedPoint_of_countablyMetacompact_countableDimensional x
  exact ⟨p, hc, specializes_iff_mem_closure.mpr hp⟩

section Pseudonormal

variable [PseudonormalSpace X]

/-- Submetacompactness gives compact point closures. -/
theorem pseudo_submeta [T0Space X] [SubmetacompactSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  of_criteria hs separates_of_pseudonormal ClosureCriteria.submeta

/-- Countably metacompact meta-Lindelöf spaces have compact point closures. -/
theorem pseudo_meta [T0Space X] [CountablyMetacompactSpace X] [MetaLindelofSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  of_criteria hs separates_of_pseudonormal ClosureCriteria.metaLindelof

/-- A closed discrete kernel supplies closed specialisations. -/
theorem pseudo_dSpace (hd : VanDouwenDSpace X) : TorsionFreeFundamentalGroupSpace X :=
  of_criteria hs separates_of_pseudonormal (ClosureCriteria.dSpace hd)

/-- The fixed point property supplies closed specialisations. -/
theorem pseudo_fixed [FixedPointProperty X] : TorsionFreeFundamentalGroupSpace X :=
  of_fixed hs separates_of_pseudonormal

/-- Finite orbit height supplies closed specialisations. -/
theorem pseudo_orbits [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  of_orbits hs separates_of_pseudonormal

/-- The zero-dimensional layers make every specialisation chain countable. -/
theorem pseudo_layers [T0Space X] [CountablyMetacompactSpace X] [CountableDimensionalSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  of_layers hs separates_of_pseudonormal

end Pseudonormal

section Collectionwise

variable [CollectionwiseHausdorffSpace X]

/-- Submetacompactness gives compact point closures. -/
theorem cwh_submeta [T0Space X] [SubmetacompactSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  of_criteria hs separates_of_collectionwiseHausdorff ClosureCriteria.submeta

/-- Countably metacompact meta-Lindelöf spaces have compact point closures. -/
theorem cwh_meta [T0Space X] [CountablyMetacompactSpace X] [MetaLindelofSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  of_criteria hs separates_of_collectionwiseHausdorff ClosureCriteria.metaLindelof

/-- A closed discrete kernel supplies closed specialisations. -/
theorem cwh_dSpace (hd : VanDouwenDSpace X) : TorsionFreeFundamentalGroupSpace X :=
  of_criteria hs separates_of_collectionwiseHausdorff (ClosureCriteria.dSpace hd)

/-- The fixed point property supplies closed specialisations. -/
theorem cwh_fixed [FixedPointProperty X] : TorsionFreeFundamentalGroupSpace X :=
  of_fixed hs separates_of_collectionwiseHausdorff

/-- Finite orbit height supplies closed specialisations. -/
theorem cwh_orbits [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  of_orbits hs separates_of_collectionwiseHausdorff

/-- The zero-dimensional layers make every specialisation chain countable. -/
theorem cwh_layers [T0Space X] [CountablyMetacompactSpace X] [CountableDimensionalSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  of_layers hs separates_of_collectionwiseHausdorff

end Collectionwise

end PathCoverApplication

end TopologyByExample.CWComplexes.CyclicChains
