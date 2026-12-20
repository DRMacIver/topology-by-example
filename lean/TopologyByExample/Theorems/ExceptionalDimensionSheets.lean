/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteDimensionTorsion
public import TopologyByExample.Theorems.ExceptionalClosedPoints
import all TopologyByExample.Theorems.DimensionSheets
import all TopologyByExample.Theorems.PeanoRecognitionLocal
import all TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Spaces.LeafBundle011
import Mathlib.Topology.LocallyConstant.Basic

/-!
# Sheet labels with finitely many exceptional points

Finitely many points without closed specialisations can be treated
separately in the dimension obstruction. Remove a chart at each of
them before applying the compact closure test to the remaining parts
of the simplices. Adding back the charts increases the order bound by
a constant independent of the number of simplices and their dimensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Convexity

namespace TopologyByExample.CWComplexes.CyclicChains

open OrbitIntervals

universe u

variable {E X Γ : Type u} [TopologicalSpace E] [TopologicalSpace X] [Group Γ]
  [MulAction Γ E] {p : E → X} {n : ℕ}

private theorem compact_part (sep : SeparatesClosedPoints X)
    {F : Set X} (hf : IsClosed F) (pts : ∀ x ∈ F, ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y)
    (j : ℕ) (s : SheetCover.Simplex X j) : IsCompact (closure (range s ∩ F)) := by
  have := (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (j + 1))).firstCountableTopology
  let T := s ⁻¹' F
  have : CompactSpace T := isCompact_iff_compactSpace.mp (hf.preimage s.continuous).isCompact
  let f := fun t : T ↦ s t.val
  have he : range f = range s ∩ F := by
    ext x
    constructor
    · rintro ⟨t, rfl⟩
      exact ⟨mem_range_self _, t.property⟩
    rintro ⟨⟨t, rfl⟩, ht⟩
    exact ⟨⟨t, ht⟩, rfl⟩
  rw [← he]
  have hs : closure (range f) ⊆ F := closure_minimal (he.le.trans inter_subset_right) hf
  exact compact_closure_of_sequential sep (s.continuous.comp continuous_subtypeVal)
    (fun x hx ↦ pts x (hs hx))

private theorem add_chart (hp : CoverSheetColour.LocalLabels p Γ) (H : Subgroup Γ)
    (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      ∀ (d : ℕ) (C : SheetCover E H d), ∃ D : SheetCover E H (d + 1),
        ∀ e : E, p e ∈ V ∨ (∃ i, e ∈ C.U i) → ∃ i, e ∈ D.U i := by
  obtain ⟨q, hq⟩ := CoverSheetColour.coefficient H
  obtain ⟨V, c, ho, hx, hl, he⟩ := hp.coords x
  refine ⟨V, ho, hx, fun d C ↦ ?_⟩
  let U : Fin (C.m + 1) → Set E := Fin.cons (p ⁻¹' V) C.U
  let a : Fin (C.m + 1) → E → H := Fin.cons (q ∘ c) C.a
  refine ⟨⟨C.m + 1, U, a, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · exact Fin.cases (ho.preimage hp.continuous) C.isOpen
  · intro e
    have hs : {i | e ∈ U i} ⊆ insert 0 (Fin.succ '' {i | e ∈ C.U i}) := by
      intro i
      cases i using Fin.cases with
      | zero => exact fun _ ↦ mem_insert _ _
      | succ i => exact fun he ↦ mem_insert_of_mem _ (mem_image_of_mem _ he)
    exact (ncard_le_ncard hs).trans ((ncard_insert_le _ _).trans
      (Nat.succ_le_succ ((ncard_image_le (toFinite _)).trans (C.order e))))
  · intro i h e
    cases i using Fin.cases with
    | zero =>
      change p (h.val • e) ∈ V ↔ p e ∈ V
      rw [hp.map_smul]
    | succ i => exact C.stable i h e
  · intro i h e hh
    cases i using Fin.cases with
    | zero =>
      change q (c (h.val • e)) = h * q (c e)
      rw [he _ hh, hq]
    | succ i => exact C.equivariant i h e hh
  · intro i S hS hi z hz w hw
    cases i using Fin.cases with
    | zero =>
      have : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
      have hconst : IsLocallyConstant (fun t : S ↦ c t.val) := by
        apply (IsLocallyConstant.iff_eventually_eq _).mpr
        exact fun t ↦ continuous_subtypeVal.continuousAt.eventually (hl _ (hi t.property))
      exact congrArg q (hconst.apply_eq_of_preconnectedSpace ⟨z, hz⟩ ⟨w, hw⟩)
    | succ i => exact C.constant i S hS hi z hz w hw
  · rintro e (hv | ⟨i, hi⟩)
    · exact ⟨0, hv⟩
    exact ⟨i.succ, hi⟩

/-- Cover supports up to any prescribed degree, spending one additional
chart for each exceptional point. -/
theorem support_cover_exceptions (hd : CoveringDimLe X n)
    (hp : CoverSheetColour.LocalLabels p Γ) (H : Subgroup Γ) (sep : SeparatesClosedPoints X)
    {B : Set X} (hb : B.Finite) {F : Set X} (hf : IsClosed F)
    (pts : ∀ x ∈ F, ∃ y : X, x ⤳ y ∧ (IsClosed ({y} : Set X) ∨ y ∈ B))
    (z : ∀ j, ConcreteChain ℤ E j) (N : ℕ) :
    ∃ C : SheetCover E H (n + B.ncard), ∀ j ≤ N, ∀ s ∈ (z j).support,
      ∀ y, p (s y) ∈ F → ∃ i, s y ∈ C.U i := by
  induction B, hb using Set.Finite.induction_on generalizing F with
  | empty =>
    rw [ncard_empty, Nat.add_zero]
    have hpt (x : X) (hx : x ∈ F) : ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y := by
      obtain ⟨y, hy, he⟩ := pts x hx
      exact ⟨y, he.resolve_right (notMem_empty _), hy⟩
    let f : C(E, X) := ⟨p, hp.continuous⟩
    let K := ⋃ j ∈ Finset.range (N + 1), ⋃ s ∈ (z j).support, closure (range (f.comp s) ∩ F)
    have hk : IsCompact K := Finset.isCompact_biUnion _ fun j _ ↦
      Finset.isCompact_biUnion _ fun s _ ↦ compact_part sep hf hpt j (f.comp s)
    have hclosed : IsClosed K := isClosed_biUnion_finset fun _ _ ↦
      isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
    obtain ⟨m, U, a, ho, cover, hord, hst, he, hconst⟩ :=
      CoverSheetColour.sheets hd hp H hk hclosed
    refine ⟨⟨m, U, a, ho, hord, hst, he, hconst⟩, fun j hj s hs y hy ↦ cover (s y) ?_⟩
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_range.mpr (Nat.lt_succ_of_le hj),
      mem_iUnion₂.mpr ⟨s, hs, subset_closure ⟨mem_range_self y, hy⟩⟩⟩
  | @insert x B hx hb ih =>
    obtain ⟨V, ho, hv, hV⟩ := add_chart hp H x
    have hpt (a : X) (ha : a ∈ F \ V) : ∃ y : X, a ⤳ y ∧ (IsClosed ({y} : Set X) ∨ y ∈ B) := by
      obtain ⟨y, hy, h⟩ := pts a ha.1
      refine ⟨y, hy, h.imp_right fun he ↦ ?_⟩
      exact (mem_insert_iff.mp he).resolve_left fun e ↦ ha.2 (hy.mem_open ho (e.symm ▸ hv))
    obtain ⟨C, hc⟩ := ih (hf.sdiff ho) hpt
    rw [ncard_insert_of_notMem hx hb, ← Nat.add_assoc]
    obtain ⟨D, hd⟩ := hV _ C
    exact ⟨D, fun j hj s hs y hy ↦ hd _ (or_iff_not_imp_left.mpr fun hn ↦
      hc j hj s hs y ⟨hy, hn⟩)⟩

private theorem no_finite_action_exceptions [AcyclicSpace E] [ContinuousConstSMul Γ E]
    (hd : CoveringDimLe X n) (hp : CoverSheetColour.LocalLabels p Γ)
    (sep : SeparatesClosedPoints X) {B : Set X} (hb : B.Finite)
    (pts : ∀ x : X, ∃ y : X, x ⤳ y ∧ (IsClosed ({y} : Set X) ∨ y ∈ B))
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
  let d := n + B.ncard
  obtain ⟨C, hC⟩ := support_cover_exceptions hd hp H sep hb isClosed_univ
    (fun x _ ↦ pts x) z (d + 1)
  obtain ⟨w, hw, hbound, hsmall⟩ := small_witness g x z hz hdif (d + 1) C.U C.isOpen
    (fun j hj s hs y ↦ hC j hj s hs y (mem_univ _))
  refine no_termination hg (C.colour (constSimplex 0 x)) (fun j ↦ C.comparison g j (w j))
    d ?_ (C.comparison_zero hg _ (hsmall _ le_rfl)) ?_
  · rw [hw, C.comparison_vertex]
  · intro j hj
    rw [C.comparison_boundary hg j _ (hsmall _ (Nat.succ_le_succ hj)), hbound,
      C.comparison_alt hg j _ (hsmall _ (Nat.le_succ_of_le hj))]

open LocalOrderCover

variable [FiniteDimensionalSpace X] [AsphericalSpace X]

/-- Finitely many exceptions to the closed specialisation hypothesis
increase the order bound by a fixed amount, still ruling out torsion. -/
theorem torsionFree_of_exceptions (hs : SemilocallySimple X) (sep : SeparatesClosedPoints X)
    {B : Set X} (hb : B.Finite)
    (pts : ∀ x : X, ∃ y : X, x ⤳ y ∧ (IsClosed ({y} : Set X) ∨ y ∈ B)) :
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
  refine ⟨fun y g n hn hg ↦ ?_⟩
  have hp := PathCover.quotientCover (x := y) ht
  have := PathCover.simplyConnected hp.isCoveringMap
  have ha : AsphericalSpace (PathCover y) :=
    ⟨fun e k hk ↦ by
      have := AsphericalSpace.out e.proj k hk
      exact (coveringHomotopyGroupEquiv hp.isCoveringMap e hk).subsingleton⟩
  have := acyclic_of_simplyConnected_aspherical ha
  have hf : IsOfFinOrder (MulOpposite.op g) := by
    refine isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, ?_⟩
    rw [← MulOpposite.op_pow, hg, MulOpposite.op_one]
  exact congrArg MulOpposite.unop (no_finite_action_exceptions hd (PathCover.labels hs y) sep
    hb pts ⟨y, .refl y⟩ (MulOpposite.op g) hf)

variable [CollectionwiseHausdorffSpace X] [CountableHomeomorphismGroup X]

/-- A countable homeomorphism group leaves only finitely many points
with nontrivial indistinguishability classes. -/
theorem torsionFree_cwh_countable (hs : SemilocallySimple X)
    (hc : ∀ x : X, IsCompact (closure ({x} : Set X))) :
    TorsionFreeFundamentalGroupSpace X := by
  apply torsionFree_of_exceptions hs separates_of_collectionwiseHausdorff
    HomeoGroups.finite_inseparable_points
  intro x
  obtain ⟨y, hy, he⟩ := ExceptionalClosedPoints.test
    (E := {z : X | ∃ w ≠ z, Inseparable z w})
    (fun _ b ha _ h ↦ Classical.byContradiction fun hn ↦ ha ⟨b, Ne.symm hn, h⟩) x (hc x)
  exact ⟨y, specializes_iff_mem_closure.mpr hy, he⟩

/-- Submetacompactness provides compact singleton closures. -/
theorem torsionFree_cwh_countable_submeta [SubmetacompactSpace X] (hs : SemilocallySimple X) :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree_cwh_countable hs isCompact_closure_singleton_of_submetacompact

/-- Countable metacompactness and meta-Lindelöfness provide compact singleton closures. -/
theorem torsionFree_cwh_countable_meta [CountablyMetacompactSpace X] [MetaLindelofSpace X]
    (hs : SemilocallySimple X) : TorsionFreeFundamentalGroupSpace X :=
  torsionFree_cwh_countable hs isCompact_closure_singleton_of_meta_countablyMetacompact

variable [LocallyPathConnectedSpace X]

/-- For locally path connected submetacompact spaces, the based loop condition suffices. -/
theorem torsionFree_cwh_countable_submeta_local [SubmetacompactSpace X]
    (hs : LocalHomotopy.SemiSimple X) : TorsionFreeFundamentalGroupSpace X :=
  torsionFree_cwh_countable_submeta (PolishSpaces.trivial_paths hs)

/-- For locally path connected countably metacompact meta-Lindelöf spaces,
the based loop condition suffices. -/
theorem torsionFree_cwh_countable_meta_local [CountablyMetacompactSpace X] [MetaLindelofSpace X]
    (hs : LocalHomotopy.SemiSimple X) : TorsionFreeFundamentalGroupSpace X :=
  torsionFree_cwh_countable_meta (PolishSpaces.trivial_paths hs)

end TopologyByExample.CWComplexes.CyclicChains
