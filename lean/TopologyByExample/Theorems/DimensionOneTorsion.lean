/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactLayerCharts
import TopologyByExample.Theorems.SingularHomologyHurewicz
import all TopologyByExample.Theorems.CompactLayerCharts
import all TopologyByExample.Theorems.PeriodicComparison
import all TopologyByExample.Theorems.PeanoRecognitionLocal
import all TopologyByExample.Theorems.SparseTwin032

/-!
# Torsion in covering dimension at most one

For covers of order at most two, the periodic chain comparison ends in
degree two. Only first homology has to vanish on the path cover, as it
does by simple connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CWComplexes.CyclicChains

universe u

variable {X E G Γ : Type u} [TopologicalSpace X] [TopologicalSpace E]
  [CommGroup G] [Fintype G] [MulAction G E] [ContinuousConstSMul G E]
  [Group Γ] [MulAction Γ E]

private theorem short_witness [PathConnectedSpace E] [TrivialFirstHomologySpace E]
    (g : G) (x : E) :
    ∃ z : ∀ n, ConcreteChain ℤ E n, z 0 = Finsupp.single (constSimplex 0 x) 1 ∧
      ∀ n ≤ 1, concreteBoundary ℤ E n (z (n + 1)) = alt g n (z n) := by
  let a := Finsupp.single (constSimplex 0 x) (1 : ℤ)
  let b := pathChain (PathConnectedSpace.somePath x (g • x))
  have hb : concreteBoundary ℤ E 0 b = alt g 0 a := by
    unfold b
    rw [concreteBoundary_zero_pathChain]
    simp only [a, alt, Even.zero, ite_true, diff, LinearMap.sub_apply, LinearMap.id_apply,
      translate, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]
    rfl
  have := TrivialFirstHomologySpace.out (X := E)
  have hcycle : concreteBoundary ℤ E 0 (alt g (0 + 1) b) = 0 := by
    rw [boundary_alt, hb, map_alt (alt g (0 + 1)) (alt_translate g (0 + 1)), alt_alt]
  obtain ⟨c, hc⟩ := concrete_boundary_exists _ hcycle
  let z : ∀ n, ConcreteChain ℤ E n
    | 0 => a
    | 1 => b
    | 2 => c
    | _ + 3 => 0
  refine ⟨z, rfl, fun n hn ↦ ?_⟩
  rcases show n = 0 ∨ n = 1 by omega with rfl | rfl
  · exact hb
  · exact hc

private theorem short_comparison [Nontrivial G] {g : G}
    (hg : ∀ h : G, h ∈ Submonoid.powers g) (x : E) (z : ∀ n, ConcreteChain ℤ E n)
    (hz : z 0 = Finsupp.single (constSimplex 0 x) 1)
    (hd : ∀ n ≤ 1, concreteBoundary ℤ E n (z (n + 1)) = alt g n (z n))
    (C : SheetCover E G 1) (hc : ∀ j ≤ 2, ∀ s ∈ (z j).support, ∀ y, ∃ i, s y ∈ C.U i) :
    False := by
  have hsmall : ∀ᶠ k : ℕ in atTop, ∀ j ∈ Finset.range 3,
      ∀ s ∈ (((sdSingular ℤ E j) ^ k) (z j)).support, ∃ i, range s ⊆ C.U i := by
    refine (eventually_all_finset _).mpr fun j hj ↦ ?_
    exact eventually_small_subdivision C.U C.isOpen (z j) (hc j (Nat.le_of_lt_succ
      (Finset.mem_range.mp hj)))
  obtain ⟨k, hk⟩ := hsmall.exists
  let w (j : ℕ) := ((sdSingular ℤ E j) ^ k) (z j)
  have hs (j : ℕ) (hj : j ≤ 2) : ∀ s ∈ (w j).support, C.Small s :=
    hk j (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))
  refine no_termination hg (C.colour (constSimplex 0 x)) (fun j ↦ C.comparison g j (w j))
    1 ?_ (C.comparison_zero hg _ (hs _ le_rfl)) ?_
  · simp only [w, sdSingular_zero, ← Module.End.one_eq_id, one_pow, one_apply_eq_self, hz,
      C.comparison_vertex]
  intro j hj
  have hb : concreteBoundary ℤ E j (w (j + 1)) = alt g j (w j) := by
    have he := LinearMap.congr_fun (concreteBoundary_comp_sdSingular_pow ℤ E j k) (z (j + 1))
    rw [LinearMap.comp_apply, LinearMap.comp_apply, hd j hj, subdivision_alt] at he
    exact he
  rw [C.comparison_boundary hg j _ (hs _ (Nat.succ_le_succ hj)), hb,
    C.comparison_alt hg j _ (hs _ (Nat.le_succ_of_le hj))]

/-- In a path connected space with vanishing first homology, order two
on labelled covers of finite chain supports obstructs torsion. -/
theorem no_finite_action_dimOne [ContinuousConstSMul Γ E]
    [PathConnectedSpace E] [TrivialFirstHomologySpace E]
    (cover : ∀ (H : Subgroup Γ) (z : ∀ j, ConcreteChain ℤ E j),
      ∃ C : SheetCover E H 1, ∀ j ≤ 2, ∀ s ∈ (z j).support, ∀ y, ∃ i, s y ∈ C.U i)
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
  obtain ⟨z, hz, hd⟩ := short_witness g x
  obtain ⟨C, hC⟩ := cover H z
  exact short_comparison hg x z hz hd C hC

open LocalOrderCover CoverSheetColour OrbitIntervals

private theorem of_simple_cover [PathConnectedSpace X] [LocallyPathConnectedSpace X]
    (ht : SemilocallySimple X)
    (test : ∀ y : X, SimplyConnectedSpace (PathCover y) → ∀ a : (FundamentalGroup X y)ᵐᵒᵖ,
      IsOfFinOrder a → a = 1) :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun y g n hn hg ↦ ?_⟩
  have hp := PathCover.quotientCover (x := y) ht
  have hf : IsOfFinOrder (MulOpposite.op g) := by
    refine isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, ?_⟩
    rw [← MulOpposite.op_pow, hg, MulOpposite.op_one]
  exact congrArg MulOpposite.unop
    (test y (PathCover.simplyConnected hp.isCoveringMap) (MulOpposite.op g) hf)

private theorem of_labels (hs : SemilocallySimple X)
    (cover : ∀ {Y Δ : Type u} [TopologicalSpace Y] [Group Δ] [MulAction Δ Y] {p : Y → X},
      LocalLabels p Δ → ∀ (H : Subgroup Δ) (z : ∀ j, ConcreteChain ℤ Y j),
      ∃ C : SheetCover Y H 1, ∀ j ≤ 2, ∀ s ∈ (z j).support, ∀ y, ∃ i, s y ∈ C.U i) :
    TorsionFreeFundamentalGroupSpace X := by
  apply torsionFree_of_layers
  intro x
  have ht : SemilocallySimple (Layer x) := by
    intro y
    obtain ⟨U, ho, hy, hu⟩ := hs (down x y)
    refine ⟨_, ho.preimage (down x).continuous, hy, ?_⟩
    intro a b p q hp hq
    exact layer_homotopic (hu _ _ hp hq)
  apply of_simple_cover ht
  intro y hy
  have := simplyConnected_trivialFirstHomology (X := PathCover y)
  exact no_finite_action_dimOne (cover (PathCover.labels hs y)) ⟨y, .refl y⟩

/-- Order-two open refinements over compact sets suffice for the torsion
obstruction in the refined path cover. -/
theorem torsionFree_dimOne_of_refinements (hs : SemilocallySimple X)
    (hb : ∀ K : Set X, IsCompact K → BoundedRefinements K 1) :
    TorsionFreeFundamentalGroupSpace X := by
  apply of_labels hs
  intro Y Δ _ _ _ p hp H z
  let f : C(Y, X) := ⟨p, hp.continuous⟩
  let K := ⋃ j ∈ Finset.range 3, ⋃ s ∈ (z j).support, range (f.comp s)
  have hk : IsCompact K := Finset.isCompact_biUnion _ fun j _ ↦
    Finset.isCompact_biUnion _ fun s _ ↦ isCompact_range (f.comp s).continuous
  obtain ⟨m, U, a, ho, hcover, hord, hst, he, hconst⟩ :=
    sheets_of_refinements hp H (hb K hk)
  refine ⟨⟨m, U, a, ho, hord, hst, he, hconst⟩, fun j hj s hs y ↦ hcover (s y) ?_⟩
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_range.mpr (Nat.lt_succ_of_le hj),
    mem_iUnion₂.mpr ⟨s, hs, mem_range_self y⟩⟩

/-- Compact closures of simplex images and dimension at most one give
torsion-free fundamental groups under local control of paths. -/
theorem torsionFree_dimOne_of_paths [DimAtMostOneSpace X]
    (hs : SemilocallySimple X) (hc : CompactSimplexClosures X) :
    TorsionFreeFundamentalGroupSpace X :=
  of_labels hs fun hp H ↦ support_cover DimAtMostOneSpace.out hp H hc

/-- In locally path connected spaces it suffices to contract loops based at
the centre of each neighbourhood. -/
theorem torsionFree_dimOne [LocallyPathConnectedSpace X] [DimAtMostOneSpace X]
    (hs : LocalHomotopy.SemiSimple X) (hc : CompactSimplexClosures X) :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_dimOne_of_paths (PolishSpaces.trivial_paths hs) hc

/-- Separated closed specialisations give labelled order-two refinements
in the refined path component using only the based loop condition. -/
theorem torsionFree_dimOne_of_closed_specialisations [DimAtMostOneSpace X]
    (h : LocalHomotopy.SemiSimple X) (sep : SeparatesClosedPoints X)
    (pts : ∀ z : X, ∃ b : X, IsClosed ({b} : Set X) ∧ z ⤳ b) :
    TorsionFreeFundamentalGroupSpace X := by
  apply torsionFree_of_layers
  intro x
  have ht := semi_layer h x
  apply of_simple_cover ht
  intro y hy
  have hp := PathCover.quotientCover (x := y) ht
  have := simplyConnected_trivialFirstHomology (X := PathCover y)
  exact no_finite_action_dimOne
    (support_cover_layer DimAtMostOneSpace.out (LocalLabels.of_cover hp) sep pts) ⟨y, .refl y⟩

namespace BasedLoopsOne

open BasedLoops CollectionwiseHausdorffSpace

variable [DimAtMostOneSpace X] (h : LocalHomotopy.SemiSimple X)

include h

/-- The fixed point property supplies the closed specialisations. -/
theorem pseudo_fixed [PseudonormalSpace X] [FixedPointProperty X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_dimOne_of_closed_specialisations h separates_of_pseudonormal pointsOfFixed

variable [CollectionwiseHausdorffSpace X]

/-- Submetacompactness makes the point closures compact. -/
theorem cwh_submeta [T0Space X] [SubmetacompactSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_dimOne_of_closed_specialisations h separates_of_collectionwiseHausdorff
    (pointsOfCriteria ClosureCriteria.submeta)

/-- Meta-Lindelöfness upgrades countably compact point closures to compact ones. -/
theorem cwh_meta [T0Space X] [CountablyMetacompactSpace X] [MetaLindelofSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_dimOne_of_closed_specialisations h separates_of_collectionwiseHausdorff
    (pointsOfCriteria ClosureCriteria.metaLindelof)

/-- A closed discrete kernel meeting a point closure supplies a closed specialisation. -/
theorem cwh_dSpace (hd : VanDouwenDSpace X) : TorsionFreeFundamentalGroupSpace X :=
  torsionFree_dimOne_of_closed_specialisations h separates_of_collectionwiseHausdorff
    (pointsOfCriteria (ClosureCriteria.dSpace hd))

/-- The fixed point property supplies the closed specialisations. -/
theorem cwh_fixed [FixedPointProperty X] : TorsionFreeFundamentalGroupSpace X :=
  torsionFree_dimOne_of_closed_specialisations h separates_of_collectionwiseHausdorff
    pointsOfFixed

/-- The orbit bound gives a finite bound on strict specialisation chains. -/
theorem cwh_orbits [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_dimOne_of_closed_specialisations h separates_of_collectionwiseHausdorff
    OrbitCovers.points

/-- Countable dimension bounds the length of specialisation chains by countability. -/
theorem cwh_layers [T0Space X] [CountablyMetacompactSpace X] [CountableDimensionalSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_dimOne_of_closed_specialisations h separates_of_collectionwiseHausdorff
    pointsOfLayers

end BasedLoopsOne

end TopologyByExample.CWComplexes.CyclicChains
