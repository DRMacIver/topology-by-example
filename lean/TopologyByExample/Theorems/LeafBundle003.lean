/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosedRealRayProperties
public import TopologyByExample.Spaces.ClosureComplementClosure
import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.HyperbolicRegionProperties
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.SparseTwin018
public import TopologyByExample.Spaces.UniversalDendrite
public import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.CompactOrbitCounts
public import TopologyByExample.Theorems.DimensionPairs
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.FiniteArcCovers
public import TopologyByExample.Theorems.FiniteZeroCover
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Theorems.PolishSpacesBrouwerDim
import all TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SparseTwin019
import TopologyByExample.Theorems.SparseTwin042

/-!
# `TopologyByExample.Theorems.LeafBundle003`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWOrderedRegions
section _Consolidated_001

/-!
# CW structures on the closed ray sum and the hyperbolic region

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

open CWManifolds

/-- The closed rays and the interval carry their usual subdivisions. -/
theorem closedRealRaySums_cw : CWComplexSpace ClosedRealRaySums.Space :=
  sum_cwComplexSpace_iff.mpr
    ⟨sum_cwComplexSpace_iff.mpr ⟨ici_cwComplexSpace, unitInterval_cwComplexSpace⟩,
      ici_cwComplexSpace⟩

private noncomputable def puncturedLine : (ℝ ⊕ ℝ) ≃ₜ {x : ℝ | x ≠ 0} where
  toFun := Sum.elim (fun x ↦ ⟨Real.exp x, (Real.exp_pos x).ne'⟩)
    (fun x ↦ ⟨-Real.exp x, neg_ne_zero.mpr (Real.exp_pos x).ne'⟩)
  invFun x := if 0 < x.val then Sum.inl (Real.log x.val) else Sum.inr (Real.log (-x.val))
  left_inv := by
    rintro (x|x)
    · simp [Real.exp_pos]
    simp [not_lt.mpr (neg_nonpos.mpr (Real.exp_pos x).le)]
  right_inv := by
    intro x
    apply Subtype.ext
    dsimp only
    split
    · rename_i hx; exact Real.exp_log hx
    rename_i hx
    have h : 0 < -x.val := neg_pos.mpr (lt_of_le_of_ne (not_lt.mp hx) x.property)
    simp only [Sum.elim_inr, Real.exp_log h, neg_neg]
  continuous_toFun := (Real.continuous_exp.subtype_mk _).sumElim
    (Real.continuous_exp.neg.subtype_mk _)
  continuous_invFun := by
    rw [continuous_iff_continuousAt]
    intro x
    rcases lt_or_gt_of_ne x.property with hx | hx
    · have h := (Real.continuousAt_log (neg_ne_zero.mpr x.property)).comp
        (f := fun y : {x : ℝ | x ≠ 0} ↦ -y.val)
        (continuous_subtypeVal.neg.continuousAt (x := x))
      apply (continuous_inr.continuousAt.comp h).congr
      filter_upwards [continuous_subtypeVal.continuousAt.eventually
        (gt_mem_nhds hx)] with y hy
      exact (ite_eq_right (not_lt.mpr (le_of_lt hy))).symm
    have h := (Real.continuousAt_log x.property).comp
      (continuous_subtypeVal.continuousAt (x := x))
    apply (continuous_inl.continuousAt.comp h).congr
    filter_upwards [continuous_subtypeVal.continuousAt.eventually
      (lt_mem_nhds hx)] with y hy
    exact (ite_eq_left hy).symm

private noncomputable def shiftRay : Ici (0 : ℝ) ≃ₜ Ici (1 : ℝ) where
  toFun x := ⟨x.val + 1, le_add_of_nonneg_left x.property⟩
  invFun x := ⟨x.val - 1, sub_nonneg.mpr x.property⟩
  left_inv _ := Subtype.ext (add_sub_cancel_right _ _)
  right_inv _ := Subtype.ext (sub_add_cancel _ _)
  continuous_toFun := (continuous_subtypeVal.add continuous_const).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.sub continuous_const).subtype_mk _

/-- Straightening the hyperbolas gives two copies of a closed half-plane. -/
theorem hyperbolicRegion_cw : CWComplexSpace HyperbolicRegion := by
  have : CWComplexSpace (ℝ ⊕ ℝ) := sum_cwComplexSpace_iff.mpr
    ⟨realLine_cwComplexSpace, realLine_cwComplexSpace⟩
  have := ici_cwComplexSpace
  have : CWComplexSpace ((ℝ ⊕ ℝ) × Ici (0 : ℝ)) := prod_cwComplex_of_locallyCompact_left
  exact cwComplexSpace_of_homeomorph ((puncturedLine.prodCongr shiftRay).trans
    HyperbolicRegion.productHomeomorph.symm)

end TopologyByExample.CWComplexes

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.MetricOrbitCounts
section _Consolidated_002

/-!
# Finitely many orbits in compact metric examples

Inversion identifies the punctured earring with countably many real lines.
The closure of the fourteen-set example decomposes into a convergent sequence,
one point and three compact intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Function
open scoped OnePoint

namespace TopologyByExample.HomeoGroups

private theorem nat_homogeneous : HomogeneousSpace ℕ := by
  refine ⟨fun a b ↦ ⟨(Equiv.swap a b).toHomeomorphOfContinuousOpen
    continuous_of_discreteTopology (fun s _ ↦ isOpen_discrete _),?_⟩⟩
  exact Equiv.swap_apply_left a b

open Earring

private noncomputable def circles (p : ℕ × ℝ) : HawaiianEarring :=
  ⟨lineMap p.1 p.2,mem_iUnion.mpr ⟨p.1,lineMap_mem_circle _ _⟩⟩

private theorem inv_circles (p : ℕ × ℝ) :
    inversion (circles p).val = (((p.1 : ℝ) + 1) / 2,p.2) :=
  inversion_inversion (fun h ↦ by
    have he : ((p.1 : ℝ) + 1) / 2 = 0 := congrArg Prod.fst h
    exact (by positivity : 0 < ((p.1 : ℝ) + 1) / 2).ne' he)

private theorem circles_range : range circles = {HawaiianEarring.origin}ᶜ := by
  ext x
  constructor
  · rintro ⟨p,rfl⟩ he
    have h := inv_circles p
    rw [he] at h
    have h0 : 0 = ((p.1 : ℝ) + 1) / 2 := by
      simpa [HawaiianEarring.origin,inversion] using congrArg Prod.fst h
    exact (by positivity : 0 < ((p.1 : ℝ) + 1) / 2).ne h0
  · intro hx
    obtain ⟨n,hn⟩ := mem_iUnion.mp x.property
    exact ⟨(n,(inversion x.val).2),Subtype.ext (eq_lineMap hn
      (fun h ↦ hx (Subtype.ext h))).symm⟩

private theorem circles_embedding : IsEmbedding circles := by
  let P : Set HawaiianEarring := {HawaiianEarring.origin}ᶜ
  let f : ℕ × ℝ → P := fun p ↦ ⟨circles p,circles_range.subset (mem_range_self p)⟩
  have hf : Continuous f := by
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    apply continuous_iff_continuousAt.mpr
    intro p
    have h : (((p.1 : ℝ) + 1) / 2,p.2) ≠ (0,0) := fun he ↦
      (by positivity : 0 < ((p.1 : ℝ) + 1) / 2).ne' (congrArg Prod.fst he)
    exact (continuousAt_inversion h).comp (f := fun z : ℕ × ℝ ↦ (((z.1 : ℝ) + 1) / 2,z.2))
      (((continuous_of_discreteTopology (f := fun n : ℕ ↦ ((n : ℝ) + 1) / 2)).comp
        continuous_fst).prodMk continuous_snd).continuousAt
  let g (x : P) := (2 * (inversion x.val.val).1 - 1,(inversion x.val.val).2)
  have hg : Continuous g := by
    have hc : Continuous fun x : P ↦ inversion x.val.val := by
      rw [continuous_iff_continuousAt]
      exact fun x ↦ (continuousAt_inversion
        (show x.val.val ≠ (0,0) from fun he ↦ x.property (Subtype.ext he))).comp
          (f := fun y : P ↦ y.val.val)
          (continuous_subtypeVal.comp continuous_subtypeVal).continuousAt
    unfold g
    fun_prop
  have he : g ∘ f = Prod.map (fun n : ℕ ↦ (n : ℝ)) (id : ℝ → ℝ) := by
    funext p
    change (2 * (inversion (circles p).val).1 - 1,(inversion (circles p).val).2) =
      ((p.1 : ℝ),p.2)
    rw [inv_circles]
    exact Prod.ext (by dsimp; ring) rfl
  have hi : IsEmbedding (g ∘ f) := by
    rw [he]
    exact Nat.isClosedEmbedding_coe_real.isEmbedding.prodMap IsEmbedding.id
  exact IsEmbedding.subtypeVal.comp (IsEmbedding.of_comp hf hg hi)

/-- Inversion straightens the earring away from the origin. -/
noncomputable def earringHomeomorph : OnePoint (ℕ × ℝ) ≃ₜ HawaiianEarring :=
  OnePoint.equivOfIsEmbeddingOfRangeEq _ circles circles_embedding circles_range

/-- The Hawaiian earring has finitely many homeomorphism orbits. -/
theorem earring_finitelyManyOrbits : FinitelyManyOrbitsSpace HawaiianEarring := by
  have : HomogeneousSpace (ℕ × ℝ) := by
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨f,hf⟩ := nat_homogeneous.out x.1 y.1
    exact ⟨f.prodCongr (Homeomorph.addRight (y.2 - x.2)),Prod.ext hf (by
      change x.2 + (y.2 - x.2) = y.2
      ring)⟩
  have : FinitelyManyOrbitsSpace (ℕ × ℝ) := homogeneous_finitelyManyOrbits
  exact (Homeomorph.finitelyManyOrbitsSpace_iff earringHomeomorph).mp OnePointActions.finiteOrbits

open ClosureComplementSubsets

/-- The closure of the fourteen-set example has finitely many orbits. -/
theorem closureFourteen_finitelyManyOrbits : FinitelyManyOrbitsSpace ClosureSpace := by
  obtain ⟨e,_⟩ := FortSpaces.exists_homeomorph_harmonicSet (X := ℕ)
  have := nat_homogeneous
  have : FinitelyManyOrbitsSpace ℕ := homogeneous_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace FortSpaces.harmonicSet :=
    (Homeomorph.finitelyManyOrbitsSpace_iff e).mp OnePointActions.finiteOrbits
  have := unitInterval_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace (unitInterval ⊕ unitInterval) := sum_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace (Icc (2 : ℝ) 4 ∪ Icc 5 6 : Set ℝ) :=
    (Homeomorph.finitelyManyOrbitsSpace_iff (FiniteRealIntervalSums.twoClosed
      2 4 5 6 (by norm_num) (by norm_num) (by norm_num))).mpr inferInstance
  have : FinitelyManyOrbitsSpace (Icc (7 : ℝ) 8) :=
    (Homeomorph.finitelyManyOrbitsSpace_iff (iccHomeoI 7 8 (by norm_num))).mpr inferInstance
  have : FinitelyManyOrbitsSpace ({9 / 2} : Set ℝ) := subsingleton_finitelyManyOrbitsSpace
  have : FinitelyManyOrbitsSpace ({9 / 2} ∪ Icc 7 8 : Set ℝ) := by
    apply (Homeomorph.finitelyManyOrbitsSpace_iff (SeparatedRealSubsets.cutHomeomorph
      {9 / 2} (Icc 7 8) 6 ?_ ?_)).mpr
    · exact sum_finitelyManyOrbits
    · norm_num
    · intro x hx
      exact (by norm_num : (6 : ℝ) < 7).trans_le hx.1
  have : FinitelyManyOrbitsSpace remainder := by
    let A : Set ℝ := {9 / 2} ∪ Icc 7 8
    let B : Set ℝ := Icc 2 4 ∪ Icc 5 6
    have hd : Disjoint A B := by
      rw [disjoint_left]
      rintro x (rfl|⟨hx,_⟩) (⟨ha,hb⟩|⟨ha,hb⟩) <;> norm_num at * <;> linarith
    have hc : IsClosed A := isClosed_singleton.union isClosed_Icc
    have hc' : IsClosed B := isClosed_Icc.union isClosed_Icc
    have hopen (S T : Set ℝ) (h : IsClosed T) (d : Disjoint S T)
        (hs : S ∪ T = A ∪ B) : IsOpen (Subtype.val ⁻¹' S : Set ↥(A ∪ B)) := by
      have he : (Subtype.val ⁻¹' S : Set ↥(A ∪ B)) = Subtype.val ⁻¹' Tᶜ := by
        ext x
        exact ⟨fun hx ↦ disjoint_left.mp d hx, fun ht ↦
          (hs.symm.subset x.property).resolve_right ht⟩
      rw [he]
      exact h.isOpen_compl.preimage continuous_subtypeVal
    exact (Homeomorph.finitelyManyOrbitsSpace_iff (SeparatedRealSubsets.unionHomeomorph
      A B hd (hopen A B hc' hd rfl) (hopen B A hc hd.symm (union_comm ..)))).mpr
        sum_finitelyManyOrbits
  exact (Homeomorph.finitelyManyOrbitsSpace_iff closureSplit).mpr sum_finitelyManyOrbits

end TopologyByExample.HomeoGroups

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWPunctures
section _Consolidated_003

/-!
# Puncturing compact CW-complexes

Each open cell meets only finitely many components of a puncture.
In the cell containing the puncture, cut the coordinate ball along
the coordinate hyperplanes through the removed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Metric Function

namespace TopologyByExample.CWComplexes

open DendriteTheory

variable {X : Type*} [TopologicalSpace X]

private theorem trace_ball (c : X) {n : ℕ} (f : (Fin n → ℝ) → X)
    (hf : ContinuousOn f (ball 0 1)) (hi : InjOn f (ball 0 1)) :
    (componentTrace c (f '' ball 0 1)).Finite := by
  by_cases h : c ∈ f '' ball 0 1
  · obtain ⟨a, ha, rfl⟩ := h
    let A (j : Fin n) : Set (Fin n → ℝ) := ball 0 1 ∩ {x | x j < a j}
    let B (j : Fin n) : Set (Fin n → ℝ) := ball 0 1 ∩ {x | a j < x j}
    have aux {U : Set (Fin n → ℝ)} (hu : U ⊆ ball 0 1) (hc : Convex ℝ U) (hm : a ∉ U) :
        (componentTrace (f a) (f '' U)).Finite := by
      refine (subsingleton_componentTrace _ (hc.isPreconnected.image _ (hf.mono hu)) ?_).finite
      rintro ⟨y, hy, he⟩
      exact hm (hi (hu hy) ha he ▸ hy)
    have hl (j : Fin n) : IsLinearMap ℝ (fun x : Fin n → ℝ ↦ x j) := ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩
    have hh (j) : (componentTrace (f a) (f '' A j) ∪ componentTrace (f a) (f '' B j)).Finite :=
      (aux inter_subset_left ((convex_ball _ _).inter (convex_halfSpace_lt (hl j) (a j)))
        (fun h ↦ lt_irrefl (a j) h.2)).union
      (aux inter_subset_left ((convex_ball _ _).inter (convex_halfSpace_gt (hl j) (a j)))
        (fun h ↦ lt_irrefl (a j) h.2))
    apply (finite_iUnion hh).subset
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨y, hy, he⟩ := hx
    have hne : y ≠ a := fun h ↦ x.property (he.symm.trans (congrArg f h))
    obtain ⟨j, hj⟩ := Function.ne_iff.mp hne
    refine mem_iUnion.mpr ⟨j, ?_⟩
    rcases lt_or_gt_of_ne hj with hlt | hgt
    · exact Or.inl ⟨x, ⟨y, ⟨hy, hlt⟩, he⟩, rfl⟩
    exact Or.inr ⟨x, ⟨y, ⟨hy, hgt⟩, he⟩, rfl⟩
  exact (subsingleton_componentTrace _ ((convex_ball _ _).isPreconnected.image _ hf) h).finite

/-- Removing a single point from a compact CW-complex leaves finitely many components. -/
theorem finite_puncture [CompactSpace X] [h : CWComplexSpace X] (c : X) :
    Finite (ConnectedComponents ({c}ᶜ : Set X)) := by
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  have : Finite (Σ n, cw.cell n) := CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  have aux (i : Σ n, cw.cell n) :
      (componentTrace c (CWComplex.openCell (C := (univ : Set X)) i.1 i.2)).Finite := by
    apply trace_ball c (cw.map i.1 i.2)
    · exact (cw.continuousOn i.1 i.2).mono ball_subset_closedBall
    rw [← cw.source_eq i.1 i.2]
    exact (cw.map i.1 i.2).injOn
  refine finite_univ_iff.mp ((finite_iUnion aux).subset ?_)
  intro k _
  obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe k
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp
    ((CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).symm.subset (mem_univ x.val))
  exact mem_iUnion.mpr ⟨⟨n, i⟩, x, hi, rfl⟩

open UniversalDendriteConstruction in
/-- Every retained port has infinitely many complementary components. -/
theorem universalDendrite_not_cw : ¬ CWComplexSpace UniversalDendriteConstruction.Space := by
  intro h
  have := infinite_components_at_port 0 0
  exact this.not_finite (finite_puncture _)

open HomeoGroups in
/-- The circles of the earring give distinct components after removing the origin. -/
theorem hawaiianEarring_not_cw : ¬ CWComplexSpace HawaiianEarring := by
  intro h
  let P := ({HawaiianEarring.origin}ᶜ : Set HawaiianEarring)
  let e : (ℕ × ℝ) ≃ₜ P := circles_embedding.toHomeomorph.trans (Homeomorph.setCongr circles_range)
  have hf : Continuous (fun y : P ↦ (e.symm y).1) := e.symm.continuous.fst
  have hi : Injective (fun n : ℕ ↦ ConnectedComponents.mk (e (n, 0))) := by
    intro i j hij
    have he := hf.image_eq_of_connectedComponent_eq _ _ (ConnectedComponents.coe_eq_coe.mp hij)
    simpa using he
  have := finite_puncture HawaiianEarring.origin
  have : Finite ℕ := Finite.of_injective _ hi
  exact not_finite ℕ

end TopologyByExample.CWComplexes

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CWRadial
section _Consolidated_004

/-!
# A CW structure on the radial interval topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

open CWManifolds RadialInterval Metric

private theorem vertex (cw : CWComplex (univ : Set ℝ)) : Nonempty (cw.cell 0) := by
  obtain ⟨n,i,_⟩ := mem_iUnion₂.mp (cw.union'.symm.subset (mem_univ 0))
  suffices ∀ n, cw.cell n → Nonempty (cw.cell 0) from this n i
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro j
    by_cases hm : m = 0
    · subst m; exact ⟨j⟩
    obtain ⟨_,x,hx,rfl⟩ := CWComplex.nonempty_cellFrontier (C := (univ : Set ℝ)) hm j
    obtain ⟨J,hJ⟩ := cw.mapsTo' m j
    have he := hJ hx
    simp only [mem_iUnion,exists_prop] at he
    obtain ⟨k,hk,a,_⟩ := he
    exact ih k hk a

private noncomputable def line (b : ℝ) (d : Slope) : ℝ → Wedge :=
  fun x ↦ Collapse.mk zeroSet (x - b,d)

private theorem cont_line (b : ℝ) (d : Slope) : Continuous (line b d) :=
  Collapse.continuous_mk.comp ((continuous_id.sub continuous_const).prodMk continuous_const)

private noncomputable def coord (b : ℝ) : Wedge → ℝ :=
  Quotient.lift (fun p : ℝ × Slope ↦ p.1 + b) fun p q h ↦ by
    rcases h with rfl | ⟨hp,hq⟩
    · rfl
    · rw [mem_zeroSet] at hp hq
      rw [hp,hq]

private theorem cont_coord (b : ℝ) : Continuous (coord b) :=
  Collapse.isQuotientMap_mk.continuous_iff.2 (continuous_fst.add continuous_const)

private theorem coord_line (b : ℝ) (d : Slope) (x : ℝ) : coord b (line b d x) = x :=
  sub_add_cancel x b

private theorem closed_lines {S : Set Wedge} (b : ℝ)
    (h : ∀ d, IsClosed (line b d ⁻¹' S)) : IsClosed S := by
  rw [← Collapse.isQuotientMap_mk.isClosed_preimage, ← isOpen_compl_iff]
  have he : (Collapse.mk zeroSet ⁻¹' S)ᶜ =
      ⋃ d, ((fun t : ℝ ↦ t + b) ⁻¹' (line b d ⁻¹' S)ᶜ) ×ˢ {d} := by
    ext ⟨t,d⟩
    simp [line]
  rw [he]
  exact isOpen_iUnion fun d ↦ ((h d).isOpen_compl.preimage
    (continuous_id.add continuous_const)).prod (isOpen_discrete _)

private theorem wedge_cw : CWComplexSpace Wedge := by
  classical
  have := wedge_props.1
  have := wedge_props.2.1
  obtain ⟨cw⟩ := realLine_cwComplexSpace.cw
  obtain ⟨a⟩ := vertex cw
  let b := cw.map 0 a 0
  have hzero (n) (i : cw.cell n) (h : b ∈ cw.map n i '' ball 0 1) : n = 0 := by
    by_contra hn
    exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ ⟨n,i⟩) (mem_univ ⟨0,a⟩)
      (fun he ↦ hn (congrArg Sigma.fst he))) h ⟨0,mem_ball_self one_pos,rfl⟩
  let I (n) := {p : Slope × cw.cell n // b ∈ cw.map n p.2 '' ball 0 1 → p.1 = .vertical}
  let idx (n) (d : Slope) (i : cw.cell n) : I n :=
    ⟨(if b ∈ cw.map n i '' ball 0 1 then .vertical else d,i), fun h ↦ ite_eq_left h⟩
  let F (n) (p : I n) : PartialEquiv (Fin n → ℝ) Wedge := {
    toFun := line b p.val.1 ∘ cw.map n p.val.2
    invFun := (cw.map n p.val.2).symm ∘ coord b
    source := (cw.map n p.val.2).source
    target := line b p.val.1 '' (cw.map n p.val.2).target
    map_source' := fun x hx ↦ ⟨_,(cw.map n p.val.2).map_source hx,rfl⟩
    map_target' := by
      rintro _ ⟨x,hx,rfl⟩
      rw [Function.comp_apply, coord_line]
      exact (cw.map n p.val.2).map_target hx
    left_inv' := by
      intro x hx
      simp only [Function.comp_apply, coord_line,(cw.map n p.val.2).left_inv hx]
    right_inv' := by
      rintro _ ⟨x,hx,rfl⟩
      simp only [Function.comp_apply,coord_line,(cw.map n p.val.2).right_inv hx]
  }
  have hF (n) (d : Slope) (i : cw.cell n) (x) :
      F n (idx n d i) x = line b d (cw.map n i x) := by
    change line b (if b ∈ cw.map n i '' ball 0 1 then Slope.vertical else d)
      (cw.map n i x) = _
    split_ifs with h
    · obtain rfl := hzero n i h
      obtain ⟨y,_,hy⟩ := h
      rw [Subsingleton.elim x y,hy]
      exact Collapse.mk_eq_mk_of_mem (sub_self b) (sub_self b)
    · rfl
  refine ⟨inferInstance,⟨⟨I,F,fun n p ↦ cw.source_eq n p.val.2,
    fun n p ↦ (cont_line b p.val.1).comp_continuousOn (cw.continuousOn n p.val.2),
    ?_,?_,?_,?_,?_⟩⟩⟩
  · intro n p
    refine (cw.continuousOn_symm n p.val.2).comp (cont_coord b).continuousOn ?_
    rintro _ ⟨x,hx,rfl⟩
    rwa [coord_line]
  · rintro ⟨n,⟨⟨d,i⟩,hi⟩⟩ _ ⟨m,⟨⟨e,j⟩,hj⟩⟩ _ hn
    apply disjoint_left.mpr
    rintro _ ⟨x,hx,rfl⟩ ⟨y,hy,he⟩
    change line b e (cw.map m j y) = line b d (cw.map n i x) at he
    have eq := congrArg (coord b) he
    rw [coord_line,coord_line] at eq
    have hij : (⟨n,i⟩ : Σ k, cw.cell k) = ⟨m,j⟩ := by
      by_contra hh
      exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ ⟨n,i⟩) (mem_univ ⟨m,j⟩)
        hh) ⟨x,hx,rfl⟩ ⟨y,hy,eq⟩
    cases hij
    have hed : e = d := by
      rcases Collapse.mk_eq_mk_iff.mp he with h|⟨_,h⟩
      · exact congrArg Prod.snd h
      have hv : b ∈ cw.map n i '' ball 0 1 := ⟨x,hx,sub_eq_zero.mp h⟩
      exact (hj hv).trans (hi hv).symm
    subst e
    exact hn rfl
  · intro n p
    obtain ⟨J,hJ⟩ := cw.mapsTo' n p.val.2
    refine ⟨fun m ↦ (J m).image (idx m p.val.1), fun x hx ↦ ?_⟩
    have he := hJ hx
    simp only [mem_iUnion,exists_prop] at he ⊢
    obtain ⟨m,hm,j,hj,y,hy,he⟩ := he
    exact ⟨m,hm,idx m p.val.1 j,Finset.mem_image.mpr ⟨j,hj,rfl⟩,y,hy,
      (hF m p.val.1 j y).trans (congrArg (line b p.val.1) he)⟩
  · intro S _ hs
    refine closed_lines b fun d ↦ cw.closed' _ (subset_univ _) fun n i ↦ ?_
    have hh : F n (idx n d i) '' closedBall 0 1 =
        line b d '' (cw.map n i '' closedBall 0 1) := by
      rw [image_image,show (F n (idx n d i) : _ → _) =
        (fun x ↦ line b d (cw.map n i x)) from funext (hF n d i)]
    have ht := (hs n (idx n d i)).preimage (cont_line b d)
    rwa [preimage_inter,hh,preimage_image_eq _ (Function.LeftInverse.injective
      (show Function.LeftInverse (coord b) (line b d) from coord_line b d))] at ht
  · apply eq_univ_of_forall
    intro p
    obtain ⟨⟨x,d⟩,rfl⟩ := Collapse.surjective_mk p
    obtain ⟨n,i,y,hy,he⟩ := mem_iUnion₂.mp (cw.union'.symm.subset (mem_univ (x + b)))
    refine mem_iUnion₂.mpr ⟨n,idx n d i,y,hy,?_⟩
    rw [hF,he,line,add_sub_cancel_right]

/-- The radial interval topology is a CW-complex with the common origin as a vertex. -/
theorem radialInterval_cw : CWComplexSpace RadialInterval :=
  (Homeomorph.cwComplexSpace_iff homeomorphWedge).mpr wedge_cw

end TopologyByExample.CWComplexes

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CellDimension
section _Consolidated_005

/-!
# Countable-dimensional decompositions

A fixed compact piece of the open unit ball gives a closed product of copies
of that piece in all open cells of the given dimension. In locally finite
spaces the decomposition instead uses sizes of least neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- On a level of constant finite least-neighbourhood size the specialisation
preorder is symmetric, making all open sets relatively clopen. -/
theorem LocallyFiniteSpace.countableDimensional [h : LocallyFiniteSpace X] :
    CountableDimensionalSpace X := by
  have : AlexandrovDiscrete X := alexandrov
  let S (x : X) := {y | y ⤳ x}
  have hf (x : X) : (S x).Finite := by
    obtain ⟨U, hu, hfin⟩ := h.out x
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact hfin.subset fun y hy ↦ hv (Specializes.mem_open hy ho hx)
  let A (n : ℕ) := {x | (S x).ncard = n}
  refine ⟨A, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨(S x).ncard, rfl⟩, fun n ↦ ?_⟩
  have sym (x y : A n) (hxy : x ⤳ y) : y ⤳ x := by
    have hs : S x ⊆ S y := fun z hz ↦ Specializes.trans hz (hxy.map continuous_subtypeVal)
    have he := eq_of_subset_of_ncard_le hs
      (show (S y).ncard ≤ (S x).ncard from (y.property.trans x.property.symm).le) (hf y)
    apply IsInducing.subtypeVal.specializes_iff.mp
    exact (show y.val ∈ S x by rw [he]; exact specializes_rfl)
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ho ↦ ho.isOpen) fun x U hx ho ↦ ?_
  have hc : IsClosed U := isOpen_compl_iff.mp <| isOpen_iff_forall_specializes.mpr
    fun y z hyz hz hy ↦ hz ((sym y z hyz).mem_open ho hy)
  exact ⟨U, ⟨hc, ho⟩, hx, subset_rfl⟩

namespace CWComplexes

open PolishSpaces

private theorem compact_layer [T2Space X] [cw : Topology.CWComplex (univ : Set X)]
    (n : ℕ) (K : Set (Fin n → ℝ)) (hk : IsCompact K) (hs : K ⊆ Metric.ball 0 1) :
    IsClosed (⋃ i : cw.cell n, cw.map n i '' K) ∧
      ∃ _ : TopologicalSpace (cw.cell n), DiscreteTopology (cw.cell n) ∧
        Nonempty ((cw.cell n × K) ≃ₜ (⋃ i : cw.cell n, cw.map n i '' K)) := by
  let : TopologicalSpace (cw.cell n) := ⊥
  have : DiscreteTopology (cw.cell n) := ⟨rfl⟩
  let f : cw.cell n × K → X := fun p ↦ cw.map n p.1 p.2
  have hc : Continuous f := by
    rw [continuous_prod_of_discrete_left]
    exact fun i ↦ ((cw.continuousOn n i).mono
      (hs.trans Metric.ball_subset_closedBall)).domRestrict
  let cell (m : ℕ) (i : cw.cell m) :=
    Topology.RelCWComplex.openCell (C := (univ : Set X)) (D := ∅) m i
  have mem (i : cw.cell n) (x : K) : f (i, x) ∈ cell n i :=
    mem_image_of_mem _ (hs x.property)
  have same (i : cw.cell n) (x : K) {m : ℕ} (j : cw.cell m)
      (he : f (i, x) ∈ cell m j) : (⟨n, i⟩ : Σ k, cw.cell k) = ⟨m, j⟩ := by
    by_contra hn
    exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ _) (mem_univ _) hn) (mem i x) he
  have hi : Function.Injective f := by
    rintro ⟨i, x⟩ ⟨j, y⟩ he
    have he' : i = j := eq_of_heq (Sigma.mk.inj (same i x j (he.symm ▸ mem j y))).2
    subst j
    congr 1
    have ht (z : K) : z.val ∈ (cw.map n i).source := by rw [cw.source_eq]; exact hs z.property
    exact Subtype.ext ((cw.map n i).injOn (ht x) (ht y) he)
  have hclosed : IsClosedMap f := by
    intro S hS
    refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
      (subset_univ _) fun m _ j ↦ Or.inl ?_
    change IsClosed (f '' S ∩ cell m j)
    by_cases hmn : m = n
    · subst m
      let g : K → cw.cell n × K := Prod.mk j
      have hg : Continuous g := continuous_const.prodMk continuous_id
      have he : f '' S ∩ cell n j = (f ∘ g) '' (g ⁻¹' S) := by
        ext z
        constructor
        · rintro ⟨⟨⟨i, x⟩, hm, rfl⟩, hx⟩
          obtain rfl : i = j := eq_of_heq (Sigma.mk.inj (same i x j hx)).2
          exact ⟨x, hm, rfl⟩
        rintro ⟨x, hx, rfl⟩
        exact ⟨mem_image_of_mem f hx, mem j x⟩
      rw [he]
      have : CompactSpace K := isCompact_iff_compactSpace.mp hk
      exact (((hS.preimage hg).isCompact).image (hc.comp hg)).isClosed
    have he : f '' S ∩ cell m j = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      rintro _ ⟨⟨⟨i, x⟩, _, rfl⟩, hx⟩
      exact hmn (Sigma.mk.inj (same i x j hx)).1.symm
    rw [he]
    exact isClosed_empty
  have he := IsClosedEmbedding.of_continuous_injective_isClosedMap hc hi hclosed
  have hr : (⋃ i : cw.cell n, cw.map n i '' K) = range f := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, y, hy, rfl⟩ := mem_iUnion.mp hx
      exact ⟨(i, ⟨y, hy⟩), rfl⟩
    rintro ⟨⟨i, y⟩, rfl⟩
    exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ y.property⟩
  rw [hr]
  exact ⟨he.isClosed_range, inferInstance, inferInstance, ⟨he.isEmbedding.toHomeomorph⟩⟩

/-- A CW-complex is a countable union of closed subspaces, each a discrete
sum of copies of a compact Euclidean subspace. -/
theorem closed_layer_cover [T2Space X] [cw : Topology.CWComplex (univ : Set X)] :
    ∃ D : ℕ → Set X, univ ⊆ ⋃ k, D k ∧ ∀ k, IsClosed (D k) ∧
      ∃ (n : ℕ) (K : Set (Fin n → ℝ)), IsCompact K ∧
        ∃ _ : TopologicalSpace (cw.cell n), DiscreteTopology (cw.cell n) ∧
          Nonempty ((cw.cell n × K) ≃ₜ D k) := by
  have aux (n : ℕ) : IsSigmaCompact (Metric.ball (0 : Fin n → ℝ) 1) := by
    have : LocallyCompactSpace (Metric.ball (0 : Fin n → ℝ) 1) :=
      Metric.isOpen_ball.isOpenEmbedding_subtypeVal.locallyCompactSpace
    exact isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
  choose K hk he using aux
  let L (p : ℕ × ℕ) := ⋃ i : cw.cell p.1, cw.map p.1 i '' K p.1 p.2
  refine ⟨fun k ↦ L (Nat.unpair k), ?_, ?_⟩
  · intro x _
    have hcov := Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    obtain ⟨n, i, y, hy, rfl⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x)
    obtain ⟨k, hk⟩ := mem_iUnion.mp ((he n).symm.subset hy)
    refine mem_iUnion.mpr ⟨Nat.pair n k, ?_⟩
    rw [Nat.unpair_pair]
    exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ hk⟩
  intro k
  let p := Nat.unpair k
  obtain ⟨hc, he'⟩ := compact_layer (X := X) p.1 (K p.1 p.2) (hk _ _)
    ((subset_iUnion _ _).trans (he _).subset)
  exact ⟨hc, p.1, K p.1 p.2, hk _ _, he'⟩

/-- Compact exhaustions in all dimensions give countably many countable-dimensional
subspaces covering a CW-complex. -/
theorem countableDimensional [h : CWComplexSpace X] : CountableDimensionalSpace X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  obtain ⟨D, hd, he⟩ := closed_layer_cover (X := X)
  apply CountableDimensionalSpace.of_cover D hd
  intro k
  obtain ⟨_, n, K, _, t, ht, ⟨e⟩⟩ := he k
  have : EuclideanEmbeddable K := ⟨Fin n, inferInstance, _, IsEmbedding.subtypeVal⟩
  have : CountableDimensionalSpace K := EuclideanEmbeddable.countableDimensional
  have : CountableDimensionalSpace (cw.cell n) := zeroDimensional_countableDimensional
  exact (Homeomorph.countableDimensionalSpace_iff e).mp prod_countableDimensional

end CWComplexes

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.CWWeakDimension
section _Consolidated_006

/-!
# Weak infinite dimension of CW-complexes

Disjoint sums admit partitions component by component. For a countable
closed cover, give each closed piece its own infinite subsequence of pairs
and extend the chosen separations using complete normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace WeaklyInfiniteDimensionalSpace

private theorem split [WeaklyInfiniteDimensionalSpace X] (A B : ℕ → Set X)
    (h : ∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) :
    ∃ U V : ℕ → Set X, (∀ n, IsOpen (U n) ∧ IsOpen (V n) ∧ Disjoint (U n) (V n) ∧
      A n ⊆ U n ∧ B n ⊆ V n) ∧ ∀ x, ∃ n, x ∈ U n ∪ V n := by
  obtain ⟨L, hl, he⟩ := out A B h
  choose U V hu hv hd ha hb hc using fun n ↦ (hl n).2
  refine ⟨U, V, fun n ↦ ⟨hu n, hv n, hd n, ha n, hb n⟩, fun x ↦ ?_⟩
  by_contra! hh
  have hx : x ∈ ⋂ n, L n := mem_iInter.mpr fun n ↦ by
    by_contra hn
    exact hh n ((hc n).symm ▸ (show x ∈ (L n)ᶜ from hn))
  exact (he ▸ hx : x ∈ (∅ : Set X))

private theorem gather (A B : ℕ → Set X) (U V : ℕ → Set X)
    (ho : ∀ n, IsOpen (U n) ∧ IsOpen (V n) ∧ Disjoint (U n) (V n) ∧ A n ⊆ U n ∧ B n ⊆ V n)
    (hc : ∀ x, ∃ n, x ∈ U n ∪ V n) :
    ∃ L : ℕ → Set X, (∀ n, IsPartitionBetween (L n) (A n) (B n)) ∧ ⋂ n, L n = ∅ := by
  refine ⟨fun n ↦ (U n ∪ V n)ᶜ, fun n ↦ ?_, eq_empty_iff_forall_notMem.mpr ?_⟩
  · obtain ⟨hu, hv, hd, ha, hb⟩ := ho n
    exact ⟨(hu.union hv).isClosed_compl, _, _, hu, hv, hd, ha, hb, (compl_compl _).symm⟩
  · intro x hx
    obtain ⟨n, hn⟩ := hc x
    exact mem_iInter.mp hx n hn

private theorem strip [DiscreteTopology X] (U : X → Set Y) (h : ∀ x, IsOpen (U x)) :
    IsOpen {p : X × Y | p.2 ∈ U p.1} := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro ⟨x, y⟩ hy
  refine ⟨{x} ×ˢ U x, ?_, (isOpen_discrete _).prod (h x), rfl, hy⟩
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  obtain rfl : a = x := ha
  exact hb

/-- The product with a discrete space preserves weak infinite dimension. -/
theorem discrete_prod [DiscreteTopology X] [WeaklyInfiniteDimensionalSpace Y] :
    WeaklyInfiniteDimensionalSpace (X × Y) := by
  constructor
  intro A B h
  have hc (x : X) : Continuous (Prod.mk x : Y → X × Y) := continuous_const.prodMk continuous_id
  choose U V ho hcov using fun x ↦ split (fun n ↦ Prod.mk x ⁻¹' A n) (fun n ↦ Prod.mk x ⁻¹' B n)
    fun n ↦ ⟨(h n).1.preimage (hc x), (h n).2.1.preimage (hc x), (h n).2.2.preimage _⟩
  exact gather A B (fun n ↦ {p | p.2 ∈ U p.1 n}) (fun n ↦ {p | p.2 ∈ V p.1 n})
    (fun n ↦ ⟨strip _ fun x ↦ (ho x n).1, strip _ fun x ↦ (ho x n).2.1,
      disjoint_left.mpr fun {p} hx hy ↦ disjoint_left.mp (ho p.1 n).2.2.1 hx hy,
      fun p hx ↦ (ho p.1 n).2.2.2.1 hx, fun p hx ↦ (ho p.1 n).2.2.2.2 hx⟩)
    fun p ↦ hcov p.1 p.2

private theorem extend [CompletelyNormalSpace X] {S A B : Set X} (hs : IsClosed S)
    (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) {P Q : Set S}
    (hp : IsOpen P) (hq : IsOpen Q) (hpq : Disjoint P Q)
    (hap : Subtype.val ⁻¹' A ⊆ P) (hbq : Subtype.val ⁻¹' B ⊆ Q) :
    ∃ U V : Set X, (IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ A ⊆ U ∧ B ⊆ V) ∧
      ∀ x ∈ P ∪ Q, x.val ∈ U ∪ V := by
  have aux (C D : Set X) (hc : IsClosed C) (hcd : Disjoint C D) (R T : Set S)
      (ht : IsOpen T) (hrt : Disjoint R T) (hcr : Subtype.val ⁻¹' C ⊆ R)
      (hdt : Subtype.val ⁻¹' D ⊆ T) :
      Disjoint (closure (C ∪ Subtype.val '' R)) (D ∪ Subtype.val '' T) := by
    rw [closure_union, hc.closure_eq, hs.isClosedEmbedding_subtypeVal.closure_image_eq]
    refine Disjoint.union_left (Disjoint.union_right hcd ?_) (Disjoint.union_right ?_ ?_)
    · apply disjoint_left.mpr
      rintro _ hx ⟨y, hy, rfl⟩
      exact disjoint_left.mp hrt (hcr (a := y) hx) hy
    · apply disjoint_left.mpr
      rintro _ ⟨y, hy, rfl⟩ hx
      exact disjoint_left.mp (hrt.closure_left ht) hy (hdt hx)
    exact Set.disjoint_image_of_injective Subtype.val_injective (hrt.closure_left ht)
  have sep : SeparatedNhds (A ∪ Subtype.val '' P) (B ∪ Subtype.val '' Q) :=
    separatedNhds_iff_disjoint.mpr (completely_normal (aux A B ha hd P Q hq hpq hap hbq)
      (aux B A hb hd.symm Q P hp hpq.symm hbq hap).symm)
  obtain ⟨U, V, hu, hv, au, bv, duv⟩ := sep
  refine ⟨U, V, ⟨hu, hv, duv, subset_union_left.trans au, subset_union_left.trans bv⟩, ?_⟩
  rintro x (hx | hx)
  · exact .inl (au (.inr (mem_image_of_mem _ hx)))
  · exact .inr (bv (.inr (mem_image_of_mem _ hx)))

/-- In a completely normal space, weak infinite dimension passes from a
countable closed cover to the whole space. -/
theorem of_closed_cover [CompletelyNormalSpace X] (D : ℕ → Set X) (hc : univ ⊆ ⋃ k, D k)
    (hd : ∀ k, IsClosed (D k)) (hw : ∀ k, WeaklyInfiniteDimensionalSpace (D k)) :
    WeaklyInfiniteDimensionalSpace X := by
  constructor
  intro A B h
  have step (k : ℕ) : ∃ U V : ℕ → Set X, (∀ n, IsOpen (U n) ∧ IsOpen (V n) ∧
      Disjoint (U n) (V n) ∧ A (Nat.pair k n) ⊆ U n ∧ B (Nat.pair k n) ⊆ V n) ∧
      ∀ x ∈ D k, ∃ n, x ∈ U n ∪ V n := by
    let f : D k → X := Subtype.val
    have hf : Continuous f := continuous_subtypeVal
    have := hw k
    obtain ⟨P, Q, ho, he⟩ := split (fun n ↦ f ⁻¹' A (Nat.pair k n))
      (fun n ↦ f ⁻¹' B (Nat.pair k n)) fun n ↦ ⟨(h _).1.preimage hf,
        (h _).2.1.preimage hf, (h _).2.2.preimage _⟩
    choose U V hu hcov using fun n ↦ extend (hd k) (h (Nat.pair k n)).1 (h _).2.1 (h _).2.2
      (ho n).1 (ho n).2.1 (ho n).2.2.1 (ho n).2.2.2.1 (ho n).2.2.2.2
    refine ⟨U, V, hu, fun x hx ↦ ?_⟩
    obtain ⟨n, hn⟩ := he ⟨x, hx⟩
    exact ⟨n, hcov n _ hn⟩
  choose U V ho he using step
  refine gather A B (fun m ↦ U m.unpair.1 m.unpair.2) (fun m ↦ V m.unpair.1 m.unpair.2) ?_ ?_
  · intro m
    simpa only [Nat.pair_unpair] using ho m.unpair.1 m.unpair.2
  intro x
  obtain ⟨k, hx⟩ := mem_iUnion.mp (hc (mem_univ x))
  obtain ⟨n, hn⟩ := he k x hx
  exact ⟨Nat.pair k n, by simpa only [Nat.unpair_pair] using hn⟩

end WeaklyInfiniteDimensionalSpace

/-- Every CW-complex is weakly infinite-dimensional. -/
theorem CWComplexes.weaklyInfiniteDimensional [h : CWComplexSpace X] :
    WeaklyInfiniteDimensionalSpace X := by
  have : T2Space X := h.t2
  have : PerfectlyNormalSpace X := CWComplexes.cw_perfectlyNormal
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  obtain ⟨D, hd, he⟩ := CWComplexes.closed_layer_cover (X := X)
  apply WeaklyInfiniteDimensionalSpace.of_closed_cover D hd (fun k ↦ (he k).1)
  intro k
  obtain ⟨_, n, K, _, t, ht, ⟨e⟩⟩ := he k
  have : EuclideanEmbeddable K := ⟨Fin n, inferInstance, _, IsEmbedding.subtypeVal⟩
  have : CountableDimensionalSpace K := EuclideanEmbeddable.countableDimensional
  have : WeaklyInfiniteDimensionalSpace K :=
    PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff e).mp
    WeaklyInfiniteDimensionalSpace.discrete_prod

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.ManifoldArcs
section _Consolidated_007

/-!
# Local arcs on the sphere and the real projective plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample

/-- A space locally modelled on a locally arc-connected space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_chartedSpace (H X : Type*) [TopologicalSpace H]
    [TopologicalSpace X] [ChartedSpace H X] [LocallyInjectivelyPathConnectedSpace H] :
    LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  let e := chartAt H x
  let : LocallyInjectivelyPathConnectedSpace e.symm.source
      := locallyInjectivelyPathConnectedSpace_open e.symm.open_source
  let u : e.target := ⟨e x, e.map_source (mem_chart_source H x)⟩
  have he : e.symm.source.domRestrict e.symm u = x := e.left_inv (mem_chart_source H x)
  exact he ▸ LocallyInjectivelyPathConnectedSpace.exists_open_image
    e.symm.isOpenEmbedding_restrict u hU (he ▸ hx)

local notation "E" => EuclideanSpace ℝ (Fin 3)
local notation "S²" => sphere (0 : E) 1

/-- The stereographic charts give arc-connected open neighbourhoods on the sphere. -/
theorem Sphere.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace S² := by
  let := locallyInjectivelyPathConnectedSpace_of_normedSpace (F := EuclideanSpace ℝ (Fin 2))
  exact locallyInjectivelyPathConnectedSpace_of_chartedSpace (EuclideanSpace ℝ (Fin 2)) _

namespace RealProjectivePlane

/-- The antipodal quotient map carries open sets of the sphere to open sets. -/
theorem isOpenMap_ofSphere : IsOpenMap ofSphere := by
  have := t2Space
  have hq := (continuous_ofSphere.isClosedMap).isQuotientMap continuous_ofSphere surjective_ofSphere
  intro U hU
  apply hq.isOpen_preimage.mp
  have he : ofSphere ⁻¹' (ofSphere '' U) = U ∪ (fun x : S² ↦ -x) ⁻¹' U := by
    ext x
    constructor
    · rintro ⟨y, hy, he⟩
      rcases (ofSphere_eq_iff _ _).mp he with h | h
      · exact Or.inl (h ▸ hy)
      · exact Or.inr (show -x ∈ U from (Subtype.ext h : y = -x) ▸ hy)
    · rintro (hx | hx)
      · exact ⟨x, hx, rfl⟩
      · exact ⟨-x, hx, (ofSphere_eq_iff _ _).mpr (Or.inr rfl)⟩
  rw [he]
  exact hU.union (hU.preimage continuous_neg)

/-- The quotient by antipodal identification is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    RealProjectivePlane := by
  let := Sphere.locallyInjectivelyPathConnectedSpace
  refine ⟨fun z U hU hz ↦ ?_⟩
  obtain ⟨x, rfl⟩ := surjective_ofSphere z
  have hx : x ≠ -x := by
    intro h
    have h' : (x : E) = -(x : E) := congrArg Subtype.val h
    have hz : (2 : ℝ) • (x : E) = 0 := by
      rw [two_smul]
      exact eq_neg_iff_add_eq_zero.mp h'
    exact sphere_ne_zero x ((smul_eq_zero.mp hz).resolve_left two_ne_zero)
  obtain ⟨A, B, hA, hB, hAx, hBx, hd⟩ := t2_separation hx
  let W := (A ∩ (fun y : S² ↦ -y) ⁻¹' B) ∩ ofSphere ⁻¹' U
  have hW : IsOpen W :=
    (hA.inter (hB.preimage continuous_neg)).inter (hU.preimage continuous_ofSphere)
  obtain ⟨V, hV, hxV, hVW, hAV⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x W hW ⟨⟨hAx,
      hBx⟩, hz⟩
  refine ⟨ofSphere '' V, isOpenMap_ofSphere _ hV, mem_image_of_mem _ hxV,
    image_subset_iff.mpr (fun _ h ↦ (hVW h).2), ?_⟩
  apply injectivelyPathConnectedSpace_image_of_continuousOn continuous_ofSphere.continuousOn _ hAV
  intro y hy u hu he
  rcases (ofSphere_eq_iff _ _).mp he with h | h
  · exact h
  · have hneg : y = -u := Subtype.ext h
    exact (Set.disjoint_left.mp hd (hVW hy).1.1 (hneg ▸ (hVW hu).1.2)).elim

end RealProjectivePlane

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.ManifoldDimension
section _Consolidated_008

/-!
# Euclidean embeddings and finite covering dimension

Separate the rationality patterns of the coordinates in a Euclidean
embedding. In a second-countable manifold these patterns can be
combined across countably many charts by the closed sum theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

open PolishSpaces

namespace EuclideanEmbeddable

variable {X : Type*} [TopologicalSpace X]

private def coordinate : Bool → Set ℝ
  | true => range ((↑) : ℚ → ℝ)
  | false => (range ((↑) : ℚ → ℝ))ᶜ

private theorem coord_zero (b) : ZeroDimensionalSpace (coordinate b) := by
  apply zeroDimensional_of_embedding_real_dense_compl IsEmbedding.subtypeVal
  rw [Subtype.range_coe]
  cases b with
  | false => rw [coordinate, compl_compl]; exact Rat.denseRange_cast
  | true => exact dense_irrational

/-- The rationality patterns in a product of real lines give a cover
by zero-dimensional subspaces. -/
theorem patterns {ι : Type} {f : X → ι → ℝ} (hf : IsEmbedding f) :
    ∃ A : (ι → Bool) → Set X, (⋃ i, A i) = univ ∧ ∀ i, ZeroDimensionalSpace (A i) := by
  classical
  let A (p : ι → Bool) := {x | ∀ i, f x i ∈ coordinate (p i)}
  refine ⟨A, eq_univ_of_forall fun x ↦ ?_, fun p ↦ ?_⟩
  · choose p hp using fun i ↦ (show ∃ b, f x i ∈ coordinate b by
      by_cases h : f x i ∈ coordinate true
      · exact ⟨true, h⟩
      exact ⟨false, h⟩)
    exact mem_iUnion.mpr ⟨p, hp⟩
  have : ∀ i, ZeroDimensionalSpace (coordinate (p i)) := fun i ↦ coord_zero _
  have : ZeroDimensionalSpace (∀ i, coordinate (p i)) :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  let g : A p → ∀ i, coordinate (p i) := fun x i ↦ ⟨f x.val i, x.property i⟩
  have hg : IsInducing g := (IsInducing.piMap (fun i ↦
    IsInducing.subtypeVal (t := coordinate (p i)))).of_comp_iff.mp
      (hf.toIsInducing.comp IsInducing.subtypeVal)
  exact zeroDimensionalSpace_of_isInducing hg

/-- Subspaces of Euclidean spaces have finite covering dimension. -/
theorem finite_dimensional [h : EuclideanEmbeddable X] : FiniteDimensionalSpace X := by
  obtain ⟨ι, hi, f, hf⟩ := h.out
  apply (Homeomorph.finiteDimensionalSpace_iff hf.toHomeomorph).mpr
  have : Fintype ι := Fintype.ofFinite _
  obtain ⟨A, ha, hz⟩ := patterns (f := (Subtype.val : range f → ι → ℝ))
    IsEmbedding.subtypeVal
  exact finiteDimensional_of_finite_zero_cover A ha hz

/-- For a countable open cover with the same layers on each member,
assign every point to its first covering set and combine corresponding layers. -/
theorem combine {Y : Type*} [MetricSpace Y] [SecondCountableTopology Y]
    {J : Type} (U : ℕ → Set Y) (ho : ∀ i, IsOpen (U i)) (hc : ∀ y, ∃ i, y ∈ U i)
    (A : ∀ i, J → Set (U i)) (ha : ∀ i, (⋃ j, A i j) = univ)
    (hz : ∀ i j, ZeroDimensionalSpace (A i j)) :
    ∃ D : J → Set Y, (⋃ i, D i) = univ ∧ ∀ i, ZeroDimensionalSpace (D i) := by
  classical
  let w (y : Y) := Nat.find (hc y)
  have hw (y) : y ∈ U (w y) := Nat.find_spec (hc y)
  let D (j : J) := {y | (⟨y, hw y⟩ : U (w y)) ∈ A (w y) j}
  refine ⟨D, eq_univ_of_forall fun y ↦ ?_, fun j ↦ ?_⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.mp
      (show (⟨y, hw y⟩ : U (w y)) ∈ ⋃ j, A (w y) j by rw [ha]; trivial)
    exact mem_iUnion.mpr ⟨j, hj⟩
  choose F hF hf hcov _ using fun i ↦ (ho i).exists_iUnion_isClosed
  let B (i k : ℕ) := F i k \ ⋃ n < i, U n
  let C (n : ℕ) := (Subtype.val : D j → Y) ⁻¹' B n.unpair.1 n.unpair.2
  have first (y : Y) (i k) (hy : y ∈ B i k) : w y = i :=
    (Nat.find_eq_iff (hc y)).mpr ⟨hf i k hy.1, fun n hn h ↦ hy.2 (mem_iUnion₂.mpr ⟨n, hn, h⟩)⟩
  refine zeroDimensionalSpace_of_countable_isClosed_union C (fun n ↦ ?_) ?_ fun n ↦ ?_
  · exact ((hF _ _).sdiff (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i)).preimage
      continuous_subtypeVal
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨k, hk⟩ := mem_iUnion.mp (show y.val ∈ ⋃ k, F (w y.val) k by rw [hcov]; exact hw _)
    refine mem_iUnion.mpr ⟨Nat.pair (w y.val) k, ?_⟩
    simp only [C, Nat.unpair_pair, mem_preimage]
    refine ⟨hk, fun h ↦ ?_⟩
    obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp h
    exact Nat.find_min (hc y.val) hi hy
  let i := n.unpair.1
  have hmem (y : C n) : ∃ h : y.val.val ∈ U i, (⟨y.val.val, h⟩ : U i) ∈ A i j := by
    have he : w y.val.val = i := first _ _ n.unpair.2 y.property
    rw [← he]
    exact ⟨hw _, y.val.property⟩
  let f : C n → A i j := fun y ↦ ⟨⟨y.val.val, (hmem y).choose⟩, (hmem y).choose_spec⟩
  have hg : IsInducing ((Subtype.val : U i → Y) ∘ (Subtype.val : A i j → U i)) :=
    IsInducing.subtypeVal.comp IsInducing.subtypeVal
  have : ZeroDimensionalSpace (A i j) := hz i j
  have he : IsInducing ((Subtype.val : D j → Y) ∘ (Subtype.val : C n → D j)) :=
    IsInducing.subtypeVal.comp IsInducing.subtypeVal
  exact zeroDimensionalSpace_of_isInducing ((hg.of_comp_iff (f := f)).mp he)

private theorem thicken [CompletelyNormalSpace X] {S : Set X} {P : Set S}
    (hp : IsClopen P) : ∃ O : Set X, IsOpen O ∧ (∀ y ∈ P, y.val ∈ O) ∧
      ∀ y : S, y.val ∈ closure O → y ∈ P := by
  have hd : SeparatedNhds (Subtype.val '' P) (Subtype.val '' Pᶜ) := by
    rw [separatedNhds_iff_disjoint]
    apply completely_normal
    · refine disjoint_left.mpr ?_
      rintro _ hx ⟨y, hy, rfl⟩
      exact hy (hp.1.closure_eq ▸ closure_subtype.mpr hx)
    refine disjoint_left.mpr ?_
    rintro _ ⟨x, hx, rfl⟩ hy
    exact (show x ∈ Pᶜ from hp.compl.1.closure_eq ▸ closure_subtype.mpr hy) hx
  obtain ⟨O, V, ho, hv, hs, ht, hd⟩ := hd
  refine ⟨O, ho, fun y hy ↦ hs (mem_image_of_mem _ hy), fun y hy ↦ ?_⟩
  by_contra hn
  obtain ⟨x, hv, ho⟩ := mem_closure_iff.mp hy V hv (ht (mem_image_of_mem _ hn))
  exact disjoint_left.mp hd ho hv

/-- Near a zero-dimensional subspace of a regular second-countable space, any
countable open cover admits a disjoint open refinement covering the subspace. -/
theorem disjoint_cover [RegularSpace X] [SecondCountableTopology X] (S : Set X)
    [ZeroDimensionalSpace S] (U : ℕ → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ G : ℕ → Set X, (∀ i, IsOpen (G i)) ∧ (∀ i, ∃ j, G i ⊆ U j) ∧
      (∀ i j, i ≠ j → Disjoint (G i) (G j)) ∧ S ⊆ ⋃ i, G i := by
  classical
  rcases isEmpty_or_nonempty S with hs | hs
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ ↦ ⟨0, empty_subset _⟩, by simp,
      fun x hx ↦ isEmptyElim (⟨x, hx⟩ : S)⟩
  choose j hj using fun x : S ↦ hc x.val
  choose P hp hx ht using fun x : S ↦
    exists_isClopen_mem_of_isOpen ((ho (j x)).preimage continuous_subtypeVal) (x := x) (hj x)
  obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover P (fun x ↦ (hp x).2)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  choose O hO hs hv using fun i ↦ thicken (hp (f i))
  let G (i : ℕ) := (O i ∩ U (j (f i))) \ ⋃ k < i, closure (O k)
  have hd (i k : ℕ) (hik : i < k) : Disjoint (G i) (G k) :=
    disjoint_left.mpr fun _ hi hk ↦ hk.2 (mem_iUnion₂.mpr ⟨i, hik, subset_closure hi.1.1⟩)
  refine ⟨G, fun i ↦ ?_, fun i ↦ ⟨j (f i), sdiff_subset.trans inter_subset_right⟩, ?_, ?_⟩
  · exact ((hO i).inter (ho _)).sdiff ((finite_Iio i).isClosed_biUnion
      (fun _ _ ↦ isClosed_closure))
  · intro i k h
    exact (lt_or_gt_of_ne h).elim (hd i k) (fun e ↦ (hd k i e).symm)
  intro x h
  let y : S := ⟨x, h⟩
  have he : ∃ i, y ∈ P (f i) := mem_iUnion.mp (hf (mem_univ y))
  let i := Nat.find he
  have hi : y ∈ P (f i) := Nat.find_spec he
  refine mem_iUnion.mpr ⟨i, ⟨hs i _ hi, ht _ hi⟩, fun h ↦ ?_⟩
  obtain ⟨k, hk, hy⟩ := mem_iUnion₂.mp h
  exact Nat.find_min he hk (hv k y hy)

/-- A disjoint open union of countably many subspaces of the same Euclidean
space embeds with one additional real coordinate. -/
theorem disjoint_union {ι : Type} [Finite ι] (G : ℕ → Set X) (ho : ∀ i, IsOpen (G i))
    (hd : ∀ i j, i ≠ j → Disjoint (G i) (G j)) (f : ∀ i, G i → ι → ℝ)
    (hf : ∀ i, IsEmbedding (f i)) : EuclideanEmbeddable (⋃ i, G i) := by
  let e : (⋃ i, G i) ≃ₜ Σ i, G i :=
    _root_.Homeomorph.Set.iUnion fun i ↦ ⟨G i, (ho i).mem_nhdsSet.mpr Subset.rfl,
      fun j h ↦ hd i j h.symm⟩
  have he : IsEmbedding (Sigma.map id f : (Σ i, G i) → Σ _ : ℕ, ι → ℝ) :=
    (isEmbedding_sigmaMap Function.injective_id).mpr hf
  let h : (Σ _ : ℕ, ι → ℝ) ≃ₜ ℕ × (ι → ℝ) :=
    { Equiv.sigmaEquivProd ℕ (ι → ℝ) with
      continuous_toFun := continuous_sigma fun _ ↦ continuous_const.prodMk continuous_id
      continuous_invFun := by
        rw [continuous_prod_of_discrete_left]
        exact fun i ↦ continuous_sigmaMk (σ := fun _ : ℕ ↦ ι → ℝ) (i := i) }
  have : EmbeddableInRealLine ℕ := zeroDimensional_secondCountable_t1_embeddableInRealLine
  exact of_embedding (h.isEmbedding.comp (he.comp e.isEmbedding))
    (.prod of_real_line ⟨ι, inferInstance, id, IsEmbedding.id⟩)

/-- A finite open cover by Euclidean subspaces of a normal Hausdorff space
gives a single Euclidean embedding. -/
theorem finite_open_cover [NormalSpace X] [T1Space X] {I : Type} [Finite I]
    (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ)
    (he : ∀ i, EuclideanEmbeddable (U i)) : EuclideanEmbeddable X := by
  classical
  obtain ⟨V, hv, hv', hs⟩ := exists_iUnion_eq_closure_subset ho (fun _ ↦ toFinite _) hc
  obtain ⟨K, hk, hk', ht⟩ := exists_iUnion_eq_closed_subset hv' (fun _ ↦ toFinite _) hv
  choose a ha hb _ using fun i ↦ exists_continuous_zero_one_of_isClosed
    (hv' i).isClosed_compl (hk' i) (disjoint_compl_left.mono_right (ht i))
  choose J hJ f hf using fun i ↦ (of_embedding (IsEmbedding.inclusion (hs i)) (he i)).out
  choose g hg using fun i ↦ ContinuousMap.exists_extension'
    (isClosed_closure (s := V i)).isClosedEmbedding_subtypeVal ⟨f i, (hf i).continuous⟩
  let L := I ⊕ Σ i, J i
  let F (x : X) : L → ℝ
    | .inl i => a i x
    | .inr ⟨i, k⟩ => g i x k
  have cont : Continuous F := by
    apply continuous_pi
    rintro (i | ⟨i, k⟩)
    · exact (a i).continuous
    exact (continuous_apply k).comp (g i).continuous
  have hind : IsInducing F := by
    rw [isInducing_iff]
    refine le_antisymm cont.le_induced ?_
    intro O hO
    apply (@isOpen_iff_forall_mem_open X (induced F inferInstance) O).mpr
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, K i by rw [hk]; trivial)
    obtain ⟨W, hw, heq⟩ := (hf i).isInducing.isOpen_iff.mp
      (hO.preimage (continuous_subtypeVal (p := fun y ↦ y ∈ closure (V i))))
    let B (z : L → ℝ) (k : J i) := z (.inr ⟨i, k⟩)
    let Q := {z : L → ℝ | z (.inl i) ≠ 0} ∩ B ⁻¹' W
    have hQ : IsOpen Q := (isOpen_ne_fun (continuous_apply _) continuous_const).inter
      (hw.preimage (continuous_pi fun k ↦ continuous_apply _))
    have iff (y : X) (hy : y ∈ closure (V i)) : B (F y) ∈ W ↔ y ∈ O := by
      have he : B (F y) = f i ⟨y, hy⟩ := congrFun (hg i) ⟨y, hy⟩
      rw [he]
      exact Set.ext_iff.mp heq ⟨y, hy⟩
    refine ⟨F ⁻¹' Q, fun y hy ↦ ?_, isOpen_induced_iff.mpr ⟨_, hQ, rfl⟩,
      fun h ↦ one_ne_zero ((show a i x = 1 from hb i hi).symm.trans h),
      (iff x (subset_closure (ht i hi))).mpr hx⟩
    have hy' : y ∈ V i := by_contra fun h ↦ hy.1 (ha i h)
    exact (iff y (subset_closure hy')).mp hy.2
  exact ⟨L, inferInstance, F, hind, hind.injective⟩

/-- A second-countable metric space covered by countably many open sets
embedding in the same Euclidean space itself embeds in a Euclidean space. -/
theorem countable_cover {Y : Type*} [MetricSpace Y] [SecondCountableTopology Y]
    {ι : Type} [Finite ι] (U : ℕ → Set Y) (ho : ∀ i, IsOpen (U i)) (hc : ∀ y, ∃ i, y ∈ U i)
    (f : ∀ i, U i → ι → ℝ) (hf : ∀ i, IsEmbedding (f i)) :
    EuclideanEmbeddable Y := by
  classical
  choose A ha hz using fun i ↦ patterns (hf i)
  obtain ⟨D, hd, hz⟩ := combine U ho hc A ha hz
  choose G hg hs hdis hcov using fun j ↦ disjoint_cover (D j) U ho hc
  refine finite_open_cover (fun j ↦ ⋃ i, G j i) (fun j ↦ isOpen_iUnion (hg j))
    (eq_univ_of_forall fun x ↦ ?_) fun j ↦ ?_
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ j, D j by rw [hd]; trivial)
    exact mem_iUnion.mpr ⟨j, hcov j hj⟩
  choose k hk using hs j
  exact disjoint_union (G j) (hg j) (hdis j)
    (fun i ↦ f (k i) ∘ inclusion (hk i))
    (fun i ↦ (hf (k i)).comp (IsEmbedding.inclusion (hk i)))

private theorem charts [T3Space X] [SecondCountableTopology X] {M : Type}
    [TopologicalSpace M] (h : ∀ x : X, LocalModels.At x M) (he : EuclideanEmbeddable M) :
    EuclideanEmbeddable X := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact ⟨Unit, inferInstance, fun _ _ ↦ 0, .of_subsingleton _⟩
  | inr hn =>
    have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
    let := metrizableSpaceMetric X
    obtain ⟨ι, hi, f, hf⟩ := he.out
    choose e he using (show ∀ x : X, ∃ e : OpenPartialHomeomorph X M, x ∈ e.source from h)
    obtain ⟨g, hg⟩ := isLindelof_univ.indexed_countable_subcover (fun x ↦ (e x).source)
      (fun x ↦ (e x).open_source) (fun x _ ↦ mem_iUnion.mpr ⟨x, he x⟩)
    let u (i : ℕ) := e (g i)
    exact countable_cover (fun i ↦ (u i).source) (fun i ↦ (u i).open_source)
      (fun x ↦ mem_iUnion.mp (hg (mem_univ x)))
      (fun i ↦ f ∘ Subtype.val ∘ (u i).toHomeomorphSourceTarget)
      (fun i ↦ hf.comp (IsEmbedding.subtypeVal.comp (u i).toHomeomorphSourceTarget.isEmbedding))

/-- A topological manifold with boundary embeds in a finite-dimensional
Euclidean space. -/
theorem manifold (h : LocalModels.Manifold true X) : EuclideanEmbeddable X := by
  unfold LocalModels.Manifold at h
  obtain ⟨hf, ht, hc⟩ := h
  have : LocallyCompactSpace X := LocalModels.compact_of_half hf.variable
  obtain ⟨n, hn⟩ := hf.out
  have hp (k) : EuclideanEmbeddable (Fin k → ℝ) := ⟨Fin k, inferInstance, id, IsEmbedding.id⟩
  cases n with
  | zero => exact charts hn (hp 0)
  | succ k =>
    exact charts (M := (Fin k → ℝ) × Ici (0 : ℝ)) hn
      (.prod (hp k) (.of_embedding IsEmbedding.subtypeVal .real))

end EuclideanEmbeddable

end TopologyByExample

end
end _Consolidated_008
