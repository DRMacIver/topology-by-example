/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Theorems.General.Bundle12
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Polish.Bundle06
import all TopologyByExample.Theorems.Polish.Bundle06

/-!
# `TopologyByExample.Theorems.Separation.Bundle03`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.NormalDimension
section _Consolidated_001

/-!
# Normality and weak infinite dimensionality

Finite covering dimension allows us to avoid the centre for the first few
Urysohn functions, without the simultaneous Baire argument used for the
countable-dimensional decomposition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.PolishSpaces

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A constant sequence of closed pairs detects normality. -/
theorem normalSpace_of_weaklyInfiniteDimensional [h : WeaklyInfiniteDimensionalSpace X] :
    NormalSpace X where
  normal s t hs ht hd := by
    obtain ⟨_, hL, _⟩ := h.out (fun _ ↦ s) (fun _ ↦ t) (fun _ ↦ ⟨hs, ht, hd⟩)
    obtain ⟨_, U, V, hu, hv, hd', hs', ht', _⟩ := hL 0
    exact ⟨U, V, hu, hv, hs', ht', hd'⟩

/-- A normal space of finite covering dimension is weakly infinite-dimensional. -/
theorem weaklyInfiniteDimensional_of_normal_finiteDimensional [NormalSpace X]
    [FiniteDimensionalSpace X] : WeaklyInfiniteDimensionalSpace X where
  out A B h := by
    obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
    have : Nonempty (SepSeq A B) := (nonempty_sepSeq A B h).to_subtype
    obtain ⟨g, δ, hδ, hg⟩ := (dense_avoidCenter hn A B (Finset.range (n + 1))
      (Finset.card_range _)).nonempty
    let L : ℕ → Set X := fun i ↦ {x | g.val i x = 1 / 2}
    refine ⟨L, fun i ↦ ?_, eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
    · have hc := (g.val i).continuous
      refine ⟨isClosed_singleton.preimage hc, g.val i ⁻¹' Iio (1 / 2), g.val i ⁻¹' Ioi (1 / 2),
        isOpen_Iio.preimage hc, isOpen_Ioi.preimage hc,
        disjoint_left.mpr (fun _ h₁ h₂ ↦ (lt_asymm h₁ h₂)), ?_, ?_, ?_⟩
      · intro x hx
        change g.val i x < 1 / 2
        rw [(g.property i).2.1 x hx]
        norm_num
      · intro x hx
        change 1 / 2 < g.val i x
        rw [(g.property i).2.2 x hx]
        norm_num
      · ext x
        exact ⟨fun h ↦ h.elim ne_of_lt ne_of_gt, lt_or_gt_of_ne⟩
    · obtain ⟨i, _, hi⟩ := hg x
      have he : g.val i x = 1 / 2 := mem_iInter.mp hx i
      rw [he, sub_self, abs_zero] at hi
      exact hδ.not_ge hi

private theorem clopen_of_separator (h : #X < 𝔠) (f : X → ℝ) (hf : Continuous f) :
    ∃ V : Set X, IsClopen V ∧ (∀ x, f x = 0 → x ∈ V) ∧ (∀ x, f x = 1 → x ∉ V) := by
  obtain ⟨r, hr, hm⟩ : ∃ r ∈ Ioo (0 : ℝ) 1, r ∉ range f := by
    by_contra! hall
    have hc := (lift_le.mpr (mk_le_mk_of_subset hall)).trans (mk_range_le_lift (f := f))
    rw [mk_Ioo_real zero_lt_one, lift_continuum, lift_uzero] at hc
    exact h.not_ge hc
  have he : f ⁻¹' Iio r = f ⁻¹' Iic r := by
    ext x
    exact ⟨le_of_lt, fun hx ↦ lt_of_le_of_ne hx (fun h ↦ hm ⟨x, h⟩)⟩
  refine ⟨f ⁻¹' Iio r, ⟨?_, isOpen_Iio.preimage hf⟩, ?_, ?_⟩
  · rw [he]
    exact isClosed_Iic.preimage hf
  · intro x hx
    exact show f x < r by rw [hx]; exact hr.1
  · intro x hx
    exact show ¬f x < r by rw [hx]; exact hr.2.not_gt

private theorem coveringDimLe_zero_of_clopen_separators [NormalSpace X]
    (sep : ∀ f : C(X, ℝ), ∃ V : Set X, IsClopen V ∧
      (∀ x, f x = 0 → x ∈ V) ∧ (∀ x, f x = 1 → x ∉ V)) :
    CoveringDimLe X 0 := by
  classical
  intro m U ho hcov
  obtain ⟨W, _, hsub, hw⟩ := normal_finite_shrinking U ho hcov
  have hc (i : Fin m) : ∃ C, IsClopen C ∧ W i ⊆ C ∧ C ⊆ U i := by
    obtain ⟨f, hf, hg, _⟩ := exists_continuous_zero_one_of_isClosed isClosed_closure
      (ho i).isClosed_compl (disjoint_compl_right.mono_left (hsub i))
    obtain ⟨C, hC, h₀, h₁⟩ := sep f
    exact ⟨_, hC, fun x hx ↦ h₀ x (hf (subset_closure hx)),
      fun x hx ↦ by_contra (fun hn ↦ h₁ x (hg hn) hx)⟩
  choose C hC hW hU using hc
  let V := fun i ↦ C i \ ⋃ j ∈ Iio i, C j
  have hex (x : X) : ∃ i, x ∈ V i := by
    have hne : {i | x ∈ C i}.Nonempty := by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hw.symm ▸ mem_univ x : x ∈ ⋃ i, W i)
      exact ⟨i, hW i hi⟩
    obtain ⟨i, hi, hm⟩ := Set.exists_min_image _ id (toFinite _) hne
    exact ⟨i, hi, fun hx ↦ by
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx
      exact (not_lt_of_ge (hm j hxj)) hj⟩
  refine ⟨V, fun i ↦ (hC i).isOpen.sdiff
    ((finite_Iio i).isClosed_biUnion fun j _ ↦ (hC j).isClosed),
    fun i ↦ sdiff_subset.trans (hU i), eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hex x), ?_⟩
  intro x
  obtain ⟨i, hi⟩ := hex x
  have sub : {j | x ∈ V j} ⊆ {i} := by
    intro j hj
    exact le_antisymm (le_of_not_gt fun h ↦ hj.2 (mem_iUnion₂.mpr ⟨i, h, hi.1⟩))
      (le_of_not_gt fun h ↦ hi.2 (mem_iUnion₂.mpr ⟨j, h, hj.1⟩))
  exact (ncard_le_ncard sub (finite_singleton _)).trans (by simp)

/-- Below the continuum, normality gives pairwise disjoint finite open shrinkings. -/
theorem coveringDimLe_zero_of_normal_small [NormalSpace X] (h : #X < 𝔠) :
    CoveringDimLe X 0 :=
  coveringDimLe_zero_of_clopen_separators fun f ↦ clopen_of_separator h f f.continuous

/-- An ultraconnected space has dimension at most one, in fact at most zero. -/
theorem dimAtMostOne_of_ultraconnected [UltraconnectedSpace X] : DimAtMostOneSpace X := by
  refine ⟨CoveringDimLe.mono (coveringDimLe_zero_of_clopen_separators ?_) (Nat.zero_le 1)⟩
  intro f
  by_cases h : ∃ x, f x = 0
  · obtain ⟨x, hx⟩ := h
    refine ⟨univ, isClopen_univ, fun _ _ ↦ trivial, fun y hy ↦ ?_⟩
    have he := StronglyConnectedSpace.apply_eq_apply f x y
    rw [hx, hy] at he
    exact (zero_ne_one he).elim
  · exact ⟨∅, isClopen_empty, fun x hx ↦ (h ⟨x, hx⟩).elim, fun _ _ ↦ notMem_empty _⟩

/-- A normal P-space has dimension at most one, in fact at most zero. -/
theorem dimAtMostOne_of_normal_pSpace [NormalSpace X] [PSpace X] : DimAtMostOneSpace X := by
  refine ⟨CoveringDimLe.mono (coveringDimLe_zero_of_clopen_separators ?_) (Nat.zero_le 1)⟩
  intro f
  exact ⟨f ⁻¹' {0}, ⟨isClosed_singleton.preimage f.continuous, PSpace.isOpen_fiber f.continuous 0⟩,
    fun _ hx ↦ hx, fun _ hx he ↦ zero_ne_one (Eq.trans (Eq.symm he) hx)⟩

/-- A normal space of size less than continuum has dimension at most one. -/
theorem dimAtMostOne_of_normal_small [NormalSpace X] (h : #X < 𝔠) : DimAtMostOneSpace X :=
  ⟨(coveringDimLe_zero_of_normal_small h).mono (Nat.zero_le 1)⟩

/-- A completely regular space smaller than the continuum has a clopen basis. -/
theorem zeroDimensional_of_completelyRegular_small [CompletelyRegularSpace X] (h : #X < 𝔠) :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hx ho ↦ ?_
  obtain ⟨f, hf, hx₀, h₁⟩ := completelyRegularSpace_iff_isOpen.mp
    (inferInstance : CompletelyRegularSpace X) x U ho hx
  obtain ⟨C, hc, h₀, hC⟩ := clopen_of_separator h (fun y ↦ (f y).val) hf.subtypeVal
  refine ⟨C, hc, h₀ x (by rw [hx₀]; rfl), fun y hy ↦ by_contra fun hn ↦ hC y ?_ hy⟩
  rw [h₁ hn]
  rfl

/-- In particular every countable normal space is weakly infinite-dimensional. -/
theorem weaklyInfiniteDimensional_of_normal_countable [NormalSpace X] [Countable X] :
    WeaklyInfiniteDimensionalSpace X := by
  have : FiniteDimensionalSpace X :=
    ⟨0, coveringDimLe_zero_of_normal_small (mk_le_aleph0.trans_lt aleph0_lt_continuum)⟩
  exact weaklyInfiniteDimensional_of_normal_finiteDimensional

/-- A countable closed cover by Lindelöf zero-dimensional spaces suffices in a normal space. -/
theorem weaklyInfiniteDimensional_of_closed_cover [NormalSpace X] (Z : ℕ → Set X)
    (hc : ∀ i, IsClosed (Z i)) (hl : ∀ i, LindelofSpace (Z i))
    (hz : ∀ i, ZeroDimensionalSpace (Z i)) (hcov : (⋃ i, Z i) = Set.univ) :
    WeaklyInfiniteDimensionalSpace X where
  out A B h := by
    have hex (i : ℕ) : ∃ L, IsPartitionBetween L (A i) (B i) ∧ Disjoint L (Z i) := by
      have : LindelofSpace (Z i) := hl i
      have : ZeroDimensionalSpace (Z i) := hz i
      obtain ⟨P, Q, hp, hq, hd, ha, hb, hcup⟩ :=
        exists_clopen_sep_of_zeroDimensional_lindelof (X := Z i)
          ((h i).1.preimage continuous_subtypeVal) ((h i).2.1.preimage continuous_subtypeVal)
          ((h i).2.2.preimage _)
      have hcomp : IsCompl P Q := ⟨hd, codisjoint_iff.mpr hcup⟩
      have hpc : IsClosed P := isOpen_compl_iff.mp (by rwa [hcomp.compl_eq])
      have hqc : IsClosed Q := isOpen_compl_iff.mp (by rwa [hcomp.symm.compl_eq])
      have hclosed := (hc i).isClosedEmbedding_subtypeVal.isClosedMap
      have hab : Disjoint (A i ∪ Subtype.val '' P) (B i ∪ Subtype.val '' Q) := by
        apply disjoint_left.mpr
        rintro _ (hx | ⟨x, hx, rfl⟩) (hy | ⟨y, hy, he⟩)
        · exact disjoint_left.mp (h i).2.2 hx hy
        · subst_vars
          exact disjoint_left.mp hd (ha hx) hy
        · exact disjoint_left.mp hd hx (hb hy)
        · obtain rfl := Subtype.ext he
          exact disjoint_left.mp hd hx hy
      obtain ⟨U, V, hu, hv, hU, hV, hdis⟩ := normal_separation
        ((h i).1.union (hclosed P hpc)) ((h i).2.1.union (hclosed Q hqc)) hab
      refine ⟨(U ∪ V)ᶜ, ⟨(hu.union hv).isClosed_compl, U, V, hu, hv, hdis,
        subset_union_left.trans hU, subset_union_left.trans hV, (compl_compl _).symm⟩,
        disjoint_left.mpr fun x hx hxz ↦ hx ?_⟩
      have hmem : (⟨x, hxz⟩ : Z i) ∈ P ∪ Q := hcup.symm ▸ trivial
      exact hmem.elim (fun hp ↦ Or.inl (hU (.inr ⟨_, hp, rfl⟩)))
        (fun hq ↦ Or.inr (hV (.inr ⟨_, hq, rfl⟩)))
    choose L hL hd using hex
    refine ⟨L, hL, eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃ i, Z i)
    exact disjoint_left.mp (hd i) (mem_iInter.mp hx i) hi

end TopologyByExample.PolishSpaces

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PerfectlyNormalCompact
section _Consolidated_002

/-!
# Perfect normality of compact products and their closed images

A compact perfectly normal space has sigma-compact open subsets. A countable
base in one factor then makes all open subsets of its product with a compact
perfectly normal space sigma compact. Closed continuous images retain this
property and hence perfect normality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.SuslinCantorCone

variable {X : Type*} {Y : Type*} {Z : Type*}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Opens of a compact perfectly normal space are countable unions of compact sets. -/
theorem isSigmaCompact_open [CompactSpace X] [PerfectlyNormalSpace X]
    {U : Set X} (hU : IsOpen U) : IsSigmaCompact U := by
  obtain ⟨V, hV, he⟩ := hU.isClosed_compl.isGδ.eq_iInter_nat
  have he' : U = ⋃ n, (V n)ᶜ := by
    rw [← compl_compl U, he, compl_iInter]
  rw [he']
  exact isSigmaCompact_iUnion_of_isCompact _ fun n ↦ (hV n).isClosed_compl.isCompact

/-- A product of sigma-compact subsets is sigma compact. -/
theorem isSigmaCompact_prod {s : Set X} {t : Set Y}
    (hs : IsSigmaCompact s) (ht : IsSigmaCompact t) : IsSigmaCompact (s ×ˢ t) := by
  obtain ⟨K, hK, rfl⟩ := hs
  obtain ⟨L, hL, rfl⟩ := ht
  rw [← iUnion_prod]
  exact isSigmaCompact_iUnion_of_isCompact _ fun p ↦ (hK p.1).prod (hL p.2)

/-- A countable base in one factor controls all open subsets of a compact product. -/
theorem isSigmaCompact_open_prod [CompactSpace X] [PerfectlyNormalSpace X]
    [SecondCountableTopology X] [CompactSpace Y] [PerfectlyNormalSpace Y]
    {U : Set (X × Y)} (hU : IsOpen U) : IsSigmaCompact U := by
  let B := countableBasis X
  let V (b : Set X) : Set Y := ⋃₀ {v : Set Y | IsOpen v ∧ b ×ˢ v ⊆ U}
  have hV (b : Set X) : IsOpen (V b) := isOpen_sUnion fun _ hv ↦ hv.1
  have hsub (b : Set X) : b ×ˢ V b ⊆ U := by
    rintro ⟨x, y⟩ ⟨hx, v, ⟨_, hv⟩, hy⟩
    exact hv ⟨hx, hy⟩
  have he : U = ⋃ b ∈ B, b ×ˢ V b := by
    apply Subset.antisymm
    · rintro ⟨x, y⟩ hxy
      obtain ⟨s, t, hs, ht, hx, hy, hst⟩ := isOpen_prod_iff.mp hU x y hxy
      obtain ⟨b, hb, hxb, hbs⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hx hs
      exact mem_iUnion₂.mpr ⟨b, hb, hxb, t, ⟨ht, (prod_mono hbs Subset.rfl).trans hst⟩, hy⟩
    · exact iUnion₂_subset fun b _ ↦ hsub b
  rw [he]
  apply isSigmaCompact_biUnion (countable_countableBasis X)
  intro b hb
  exact isSigmaCompact_prod (isSigmaCompact_open
    ((isBasis_countableBasis X).isOpen hb)) (isSigmaCompact_open (hV b))

/-- In a normal Hausdorff space, sigma-compact opens give perfect normality. -/
theorem perfectlyNormalSpace_of_sigmaCompact_opens [NormalSpace X] [T2Space X]
    (h : ∀ U : Set X, IsOpen U → IsSigmaCompact U) : PerfectlyNormalSpace X where
  closed_gdelta F hF := by
    obtain ⟨K, hK, he⟩ := h Fᶜ hF.isOpen_compl
    have he' : F = ⋂ n, (K n)ᶜ := by
      rw [← compl_compl F, ← he, compl_iUnion]
    rw [he']
    exact .iInter fun n ↦ (hK n).isClosed.isOpen_compl.isGδ

/-- Compact products are perfectly normal when one factor has a countable base. -/
theorem perfectlyNormalSpace_prod [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]
    [SecondCountableTopology X] [CompactSpace Y] [T2Space Y] [PerfectlyNormalSpace Y] :
    PerfectlyNormalSpace (X × Y) :=
  perfectlyNormalSpace_of_sigmaCompact_opens fun _ hU ↦ isSigmaCompact_open_prod hU

/-- A continuous surjection from a compact perfectly normal space onto a Hausdorff
space has a perfectly normal target. -/
theorem perfectlyNormalSpace_image [CompactSpace X] [PerfectlyNormalSpace X] [T2Space Y]
    {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f) : PerfectlyNormalSpace Y := by
  let : CompactSpace Y := hs.compactSpace hf
  apply perfectlyNormalSpace_of_sigmaCompact_opens
  intro U hU
  simpa only [image_preimage_eq U hs] using
    (isSigmaCompact_open (hU.preimage hf)).image hf

end TopologyByExample.SuslinCantorCone

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PointwiseSeparation
section _Consolidated_003

/-!
# Separation by evaluation and constant functions

Evaluation separates distinct maps at a coordinate where they differ. Conversely, constant
maps embed the codomain whenever the domain is nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem eval_continuous (x : X) :
    Continuous (fun f : PointwiseFunctionSpace X Y ↦ f.toFun x) :=
  (continuous_apply x).comp isEmbedding_toFun.continuous

private theorem differ {f g : PointwiseFunctionSpace X Y} (h : f ≠ g) :
    ∃ x, f.toFun x ≠ g.toFun x :=
  not_forall.mp fun he ↦ h (isEmbedding_toFun.injective (funext he))

/-- Closed neighbourhoods separating two values pull back along evaluation. -/
theorem t25Space (_ : T25Space Y) : T25Space (PointwiseFunctionSpace X Y) where
  t2_5 f g h := by
    obtain ⟨x, hx⟩ := differ h
    exact (tendsto_lift'_closure_nhds (eval_continuous x) f).disjoint (T25Space.t2_5 hx)
      (tendsto_lift'_closure_nhds (eval_continuous x) g)

/-- Real-valued separators pull back along evaluation. -/
theorem functionallyHausdorffSpace (_ : FunctionallyHausdorffSpace Y) :
    FunctionallyHausdorffSpace (PointwiseFunctionSpace X Y) := by
  refine ⟨fun f g h ↦ ?_⟩
  obtain ⟨x, hx⟩ := differ h
  obtain ⟨u, hf, hg⟩ := FunctionallyHausdorffSpace.exists_continuousMap _ _ hx
  exact ⟨u.comp ⟨_, eval_continuous x⟩, hf, hg⟩

/-- The copy of the target consisting of all constant maps. -/
def constants (X : Type*) [TopologicalSpace X] (y : Y) : PointwiseFunctionSpace X Y :=
  ⟨ContinuousMap.const X y⟩

variable [Nonempty X]

/-- Evaluation at a fixed point gives a continuous left inverse to the constant map inclusion. -/
theorem isEmbedding_constants : IsEmbedding (constants X (Y := Y)) := by
  let x := Classical.arbitrary X
  have hc : Continuous (constants X (Y := Y)) :=
    continuous_induced_rng.mpr (continuous_pi fun _ ↦ continuous_id)
  exact IsEmbedding.of_leftInverse (fun _ ↦ rfl) (eval_continuous x) hc

/-- Constant functions reflect T₀ to the codomain. -/
theorem reflectT0Space (_ : T0Space (PointwiseFunctionSpace X Y)) :
    T0Space Y :=
  (isEmbedding_constants (X := X)).t0Space

/-- Constant functions reflect T₁ to the codomain. -/
theorem reflectT1Space (_ : T1Space (PointwiseFunctionSpace X Y)) :
    T1Space Y :=
  (isEmbedding_constants (X := X)).t1Space

/-- Constant functions reflect Hausdorffness to the codomain. -/
theorem reflectT2Space (_ : T2Space (PointwiseFunctionSpace X Y)) :
    T2Space Y :=
  (isEmbedding_constants (X := X)).t2Space

/-- Constant functions reflect the Urysohn property to the codomain. -/
theorem reflectT25Space (_ : T25Space (PointwiseFunctionSpace X Y)) :
    T25Space Y :=
  (isEmbedding_constants (X := X)).t25Space

/-- Constant functions reflect regularity to the codomain. -/
theorem reflectRegularSpace (_ : RegularSpace (PointwiseFunctionSpace X Y)) :
    RegularSpace Y :=
  (isEmbedding_constants (X := X)).isInducing.regularSpace

/-- Constant functions reflect complete regularity to the codomain. -/
theorem reflectCompletelyRegularSpace (_ : CompletelyRegularSpace (PointwiseFunctionSpace X Y)) :
    CompletelyRegularSpace Y :=
  (isEmbedding_constants (X := X)).isInducing.completelyRegularSpace

/-- Constant functions reflect functional Hausdorffness to the codomain. -/
theorem reflectFunctionallyHausdorffSpace
    (_ : FunctionallyHausdorffSpace (PointwiseFunctionSpace X Y)) :
    FunctionallyHausdorffSpace Y :=
  FunctionallyHausdorffSpace.of_injective_continuous
    (isEmbedding_constants (X := X)).injective
    (isEmbedding_constants (X := X)).continuous

end TopologyByExample.PointwiseFunctionSpace

end

end _Consolidated_003
