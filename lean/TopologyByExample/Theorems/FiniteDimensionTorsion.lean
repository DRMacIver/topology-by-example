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
import TopologyByExample.Spaces.LeafBundle011
import all TopologyByExample.Theorems.PeanoRecognitionLocal
import all TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.PathRefinement

/-!
# Finite dimensional quotients of acyclic coverings

A nontrivial finite cyclic subgroup supplies a sequence of chains with
alternating boundary equations starting at a vertex. Compare their common
subdivision with the cyclic resolution using a cover of bounded order.
The comparison starts at a basis vector and terminates, which is impossible.

For an aspherical space, take the path cover after refining each path
component. Only the labels need to be defined over the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CWComplexes.CyclicChains

universe u

variable {E X Γ : Type u} [TopologicalSpace E] [TopologicalSpace X] [Group Γ]
  [MulAction Γ E] [AcyclicSpace E] {p : E → X} {n : ℕ}

/-- A uniform order bound on labelled covers of finite chain supports
obstructs torsion acting on an acyclic space. -/
theorem no_finite_action_of_supports [ContinuousConstSMul Γ E]
    (cover : ∀ (H : Subgroup Γ) (z : ∀ j, ConcreteChain ℤ E j),
      ∃ C : SheetCover E H n, ∀ j ≤ n + 1, ∀ s ∈ (z j).support, ∀ y, ∃ i, s y ∈ C.U i)
    (x : E) (a : Γ) (ha : IsOfFinOrder a) : a = 1 := by
  classical
  by_contra hne
  let H := Subgroup.zpowers a
  have : Finite H := ha.finite_zpowers
  have : Nontrivial H := H.nontrivial_iff_ne_bot.mpr (Subgroup.zpowers_ne_bot.mpr hne)
  let : CommGroup H := IsCyclic.commGroup
  let : Fintype H := Fintype.ofFinite H
  have : ContinuousConstSMul H E := ⟨fun h ↦ continuous_const_smul (h : Γ)⟩
  obtain ⟨g, hg⟩ := IsCyclic.exists_monoid_generator (α := H)
  obtain ⟨z, hz, hdif⟩ := periodic_witness g x
  obtain ⟨C, hC⟩ := cover H z
  obtain ⟨w, hw, hb, hs⟩ := small_witness g x z hz hdif (n + 1) C.U C.isOpen hC
  refine no_termination hg (C.colour (constSimplex 0 x)) (fun j ↦ C.comparison g j (w j))
    n ?_ (C.comparison_zero hg _ (hs _ le_rfl)) ?_
  · rw [hw, C.comparison_vertex]
  · intro j hj
    rw [C.comparison_boundary hg j _ (hs _ (Nat.succ_le_succ hj)), hb,
      C.comparison_alt hg j _ (hs _ (Nat.le_succ_of_le hj))]

/-- Locally constant equivariant labels over a finite-dimensional space
with compact simplex closures obstruct torsion acting on an acyclic space. -/
theorem no_finite_action [ContinuousConstSMul Γ E]
    (hd : CoveringDimLe X n) (hp : CoverSheetColour.LocalLabels p Γ)
    (hc : ∀ j : ℕ, ∀ s : SheetCover.Simplex X j, IsCompact (closure (range s)))
    (x : E) (a : Γ) (ha : IsOfFinOrder a) : a = 1 :=
  no_finite_action_of_supports (n := n) (fun H ↦ support_cover hd hp H hc) x a ha

/-- A quotient covering of an acyclic space has torsion-free acting group
if the base has finite covering dimension and compact simplex closures. -/
theorem no_finite_deck (hd : CoveringDimLe X n) (hp : IsQuotientCoveringMap p Γ)
    (hc : ∀ j : ℕ, ∀ s : SheetCover.Simplex X j, IsCompact (closure (range s)))
    (x : E) (a : Γ) (ha : IsOfFinOrder a) : a = 1 := by
  have := hp.toContinuousConstSMul
  exact no_finite_action hd (.of_cover hp) hc x a ha

open LocalOrderCover

variable {X : Type u} [TopologicalSpace X]

/-- Every singular simplex in the space has image with compact closure. -/
abbrev CompactSimplexClosures (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ j : ℕ, ∀ s : SheetCover.Simplex X j, IsCompact (closure (range s))

/-- For an aspherical space, test torsion on the acyclic path cover. -/
theorem torsionFree_of_acyclic_cover [PathConnectedSpace X] [LocallyPathConnectedSpace X]
    [AsphericalSpace X] (ht : SemilocallySimple X)
    (test : ∀ y : X, AcyclicSpace (PathCover y) → ∀ a : (FundamentalGroup X y)ᵐᵒᵖ,
      IsOfFinOrder a → a = 1) :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun y g n hn hg ↦ ?_⟩
  have hp := PathCover.quotientCover (x := y) ht
  have := PathCover.simplyConnected hp.isCoveringMap
  have ha : AsphericalSpace (PathCover y) :=
    ⟨fun e k hk ↦ by
      have := AsphericalSpace.out e.proj k hk
      exact (coveringHomotopyGroupEquiv hp.isCoveringMap e hk).subsingleton⟩
  have hf : IsOfFinOrder (MulOpposite.op g) := by
    refine isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, ?_⟩
    rw [← MulOpposite.op_pow, hg, MulOpposite.op_one]
  exact congrArg MulOpposite.unop
    (test y (acyclic_of_simplyConnected_aspherical ha) (MulOpposite.op g) hf)

/-- Take the path cover of a refined path component, but use local labels
and finite covering dimension in the original space. -/
theorem torsionFree_of_paths [FiniteDimensionalSpace X] [AsphericalSpace X]
    (hs : SemilocallySimple X) (hc : CompactSimplexClosures X) :
    TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  apply torsionFree_of_layers
  intro x
  have ht : SemilocallySimple (Layer x) := by
    intro y
    obtain ⟨U, ho, hy, hu⟩ := hs (down x y)
    refine ⟨_, ho.preimage (down x).continuous, hy, ?_⟩
    intro a b p q hp hq
    exact layer_homotopic (hu _ _ hp hq)
  apply torsionFree_of_acyclic_cover ht
  intro y hy
  exact no_finite_action hd (PathCover.labels hs y) hc ⟨y, .refl y⟩

section Local

variable [LocallyPathConnectedSpace X] [FiniteDimensionalSpace X] [AsphericalSpace X]

/-- Local path connectedness upgrades the based loop hypothesis to one
controlling all paths in the same sufficiently small neighbourhood. -/
theorem torsionFree (hs : LocalHomotopy.SemiSimple X) (hc : CompactSimplexClosures X) :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_of_paths (PolishSpaces.trivial_paths hs) hc

end Local

/-! ## Compactness criteria for simplex closures -/

open OrbitIntervals CollectionwiseHausdorffSpace

namespace CompactSimplexClosures

/-- Compact sets in an R₁ space have compact closure. -/
theorem r1 [R1Space X] : CompactSimplexClosures X :=
  fun _ s ↦ (isCompact_range s.continuous).closure

/-- The standard simplex is compact Hausdorff, so its image is closed. -/
theorem weakHausdorff [WeakHausdorffSpace X] :
    CompactSimplexClosures X := by
  intro j s
  have := (Convexity.StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (j + 1))).t2Space
  have h : IsClosed (range s) := WeakHausdorffSpace.isClosed_range (f := ⇑s) s.continuous
  rw [h.closure_eq]
  exact isCompact_range s.continuous

/-- Each simplex has a neighbourhood with compact closure. -/
theorem localCompact [LocallyRelativelyCompactSpace X] :
    CompactSimplexClosures X := by
  intro j s
  obtain ⟨U, _, hu, hk⟩ := SatJ.exists_open_compact_closure (isCompact_range s.continuous)
  exact hk.of_isClosed_subset isClosed_closure (closure_mono hu)

private theorem of_criteria (sep : SeparatesClosedPoints X) (h : ClosureCriteria X) :
    CompactSimplexClosures X := by
  apply (compact_simplex_closure sep ?_)
  intro x
  obtain ⟨p, hp, hc⟩ := h.pts x
  exact ⟨p, hc, specializes_iff_mem_closure.mpr hp⟩

private theorem of_fixed [FixedPointProperty X] (sep : SeparatesClosedPoints X) :
    CompactSimplexClosures X := by
  apply (compact_simplex_closure sep ?_)
  intro x
  obtain ⟨p, hp, hc⟩ := FixedPointProperty.closed_specialization x
  exact ⟨p, hc, hp⟩

private theorem of_orbits [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]
    (sep : SeparatesClosedPoints X) : CompactSimplexClosures X :=
  (compact_simplex_closure sep OrbitCovers.points)

private theorem of_layers [T0Space X] [CountablyMetacompactSpace X] [CountableDimensionalSpace X]
    (sep : SeparatesClosedPoints X) : CompactSimplexClosures X := by
  apply (compact_simplex_closure sep ?_)
  intro x
  obtain ⟨p, hc, hp⟩ := closedPoint_of_countablyMetacompact_countableDimensional x
  exact ⟨p, hc, specializes_iff_mem_closure.mpr hp⟩

section Pseudonormal

variable [PseudonormalSpace X]

/-- Submetacompactness gives compact point closures. -/
theorem pseudo_submeta [T0Space X] [SubmetacompactSpace X] :
    CompactSimplexClosures X :=
  of_criteria separates_of_pseudonormal ClosureCriteria.submeta

/-- Countably metacompact meta-Lindelöf spaces have compact point closures. -/
theorem pseudo_meta [T0Space X] [CountablyMetacompactSpace X] [MetaLindelofSpace X] :
    CompactSimplexClosures X :=
  of_criteria separates_of_pseudonormal ClosureCriteria.metaLindelof

/-- A closed discrete kernel supplies closed specialisations. -/
theorem pseudo_dSpace (hd : VanDouwenDSpace X) : CompactSimplexClosures X :=
  of_criteria separates_of_pseudonormal (ClosureCriteria.dSpace hd)

/-- The fixed point property supplies closed specialisations. -/
theorem pseudo_fixed [FixedPointProperty X] : CompactSimplexClosures X :=
  of_fixed separates_of_pseudonormal

/-- Finite orbit height supplies closed specialisations. -/
theorem pseudo_orbits [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] :
    CompactSimplexClosures X :=
  of_orbits separates_of_pseudonormal

/-- The zero-dimensional layers make every specialisation chain countable. -/
theorem pseudo_layers [T0Space X] [CountablyMetacompactSpace X] [CountableDimensionalSpace X] :
    CompactSimplexClosures X :=
  of_layers separates_of_pseudonormal

end Pseudonormal

section Collectionwise

variable [CollectionwiseHausdorffSpace X]

/-- Submetacompactness gives compact point closures. -/
theorem cwh_submeta [T0Space X] [SubmetacompactSpace X] :
    CompactSimplexClosures X :=
  of_criteria separates_of_collectionwiseHausdorff ClosureCriteria.submeta

/-- Countably metacompact meta-Lindelöf spaces have compact point closures. -/
theorem cwh_meta [T0Space X] [CountablyMetacompactSpace X] [MetaLindelofSpace X] :
    CompactSimplexClosures X :=
  of_criteria separates_of_collectionwiseHausdorff ClosureCriteria.metaLindelof

/-- A closed discrete kernel supplies closed specialisations. -/
theorem cwh_dSpace (hd : VanDouwenDSpace X) : CompactSimplexClosures X :=
  of_criteria separates_of_collectionwiseHausdorff (ClosureCriteria.dSpace hd)

/-- The fixed point property supplies closed specialisations. -/
theorem cwh_fixed [FixedPointProperty X] : CompactSimplexClosures X :=
  of_fixed separates_of_collectionwiseHausdorff

/-- Finite orbit height supplies closed specialisations. -/
theorem cwh_orbits [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] :
    CompactSimplexClosures X :=
  of_orbits separates_of_collectionwiseHausdorff

/-- The zero-dimensional layers make every specialisation chain countable. -/
theorem cwh_layers [T0Space X] [CountablyMetacompactSpace X] [CountableDimensionalSpace X] :
    CompactSimplexClosures X :=
  of_layers separates_of_collectionwiseHausdorff

end Collectionwise

end CompactSimplexClosures

section LocalApplications

variable [LocallyPathConnectedSpace X] [FiniteDimensionalSpace X] [AsphericalSpace X]
  (hs : LocalHomotopy.SemiSimple X)

include hs

/-- Compact sets in an R₁ space have compact closure. -/
theorem torsionFree_r1 [R1Space X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs .r1

/-- The standard simplex is compact Hausdorff, so its image is closed. -/
theorem torsionFree_weakHausdorff [WeakHausdorffSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs .weakHausdorff

/-- Each simplex has a neighbourhood with compact closure. -/
theorem torsionFree_local [LocallyRelativelyCompactSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs .localCompact

/-- Submetacompactness gives compact point closures. -/
theorem pseudo_submeta [PseudonormalSpace X]
    [T0Space X] [SubmetacompactSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs .pseudo_submeta

/-- Countably metacompact meta-Lindelöf spaces have compact point closures. -/
theorem pseudo_meta [PseudonormalSpace X]
    [T0Space X] [CountablyMetacompactSpace X] [MetaLindelofSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs .pseudo_meta

/-- A closed discrete kernel supplies closed specialisations. -/
theorem pseudo_dSpace [PseudonormalSpace X]
    (hd : VanDouwenDSpace X) : TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs (.pseudo_dSpace hd)

/-- The fixed point property supplies closed specialisations. -/
theorem pseudo_fixed [PseudonormalSpace X]
    [FixedPointProperty X] : TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs .pseudo_fixed

/-- Finite orbit height supplies closed specialisations. -/
theorem pseudo_orbits [PseudonormalSpace X]
    [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs .pseudo_orbits

/-- The zero-dimensional layers make every specialisation chain countable. -/
theorem pseudo_layers [PseudonormalSpace X]
    [T0Space X] [CountablyMetacompactSpace X] [CountableDimensionalSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs .pseudo_layers

/-- Submetacompactness gives compact point closures. -/
theorem cwh_submeta [CollectionwiseHausdorffSpace X]
    [T0Space X] [SubmetacompactSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs .cwh_submeta

/-- Countably metacompact meta-Lindelöf spaces have compact point closures. -/
theorem cwh_meta [CollectionwiseHausdorffSpace X]
    [T0Space X] [CountablyMetacompactSpace X] [MetaLindelofSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs .cwh_meta

/-- A closed discrete kernel supplies closed specialisations. -/
theorem cwh_dSpace [CollectionwiseHausdorffSpace X]
    (hd : VanDouwenDSpace X) : TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs (.cwh_dSpace hd)

/-- The fixed point property supplies closed specialisations. -/
theorem cwh_fixed [CollectionwiseHausdorffSpace X]
    [FixedPointProperty X] : TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs .cwh_fixed

/-- Finite orbit height supplies closed specialisations. -/
theorem cwh_orbits [CollectionwiseHausdorffSpace X]
    [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs .cwh_orbits

/-- The zero-dimensional layers make every specialisation chain countable. -/
theorem cwh_layers [CollectionwiseHausdorffSpace X]
    [T0Space X] [CountablyMetacompactSpace X] [CountableDimensionalSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree hs .cwh_layers

end LocalApplications

end TopologyByExample.CWComplexes.CyclicChains
