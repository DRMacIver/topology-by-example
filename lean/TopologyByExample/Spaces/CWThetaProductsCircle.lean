/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWTheta
public import TopologyByExample.Spaces.CWWedgeLandmarks
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.CWThetaProductsCircle`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CWThetaProducts
section _Consolidated_001

/-!
# Finite graph products containing an open half-strip

An open copy of a half-strip contains a closed square and exhibits both interior
and boundary points. Apply these two obstructions to the cylinder on the theta graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.CWComplexes

open TopologyByExample.OpenProblems.Solutions.TbeOp4583

/-- A Hausdorff space containing an open half-strip has dimension greater than one and
cannot be homogeneous. -/
theorem halfStrip_obstructions {X : Type*} [TopologicalSpace X] [T2Space X]
    {f : Ioo (0 : ℝ) 1 × Ico (0 : ℝ) 1 → X} (hf : IsOpenEmbedding f) :
    ¬DimAtMostOneSpace X ∧ ¬HomogeneousSpace X := by
  constructor
  · intro hdim
    let a : I → Ioo (0 : ℝ) 1 := fun t ↦
      ⟨(t.val + 1) / 3, by linarith [t.property.1], by linarith [t.property.2]⟩
    let b : I → Ico (0 : ℝ) 1 := fun t ↦ ⟨(a t).val, (a t).property.1.le, (a t).property.2⟩
    have ha : Continuous a :=
      ((continuous_subtypeVal.add continuous_const).div_const _).subtype_mk _
    have hb : Continuous b := (continuous_subtypeVal.comp ha).subtype_mk _
    have hai : Injective a := by
      intro t u h
      have he : (t.val + 1) / 3 = (u.val + 1) / 3 := congrArg Subtype.val h
      exact Subtype.ext (by linarith)
    have hbi : Injective b :=
      fun _ _ h ↦ hai (Subtype.ext (congrArg (Subtype.val : Ico (0 : ℝ) 1 → ℝ) h))
    have hsq : IsClosedEmbedding (f ∘ Prod.map a b) :=
      (hf.continuous.comp (ha.prodMap hb)).isClosedEmbedding
        (hf.injective.comp (hai.prodMap hbi))
    exact PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
      (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding hsq)
  · intro hhom
    let x : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
    let y : Ico (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
    let z : Ico (0 : ℝ) 1 := ⟨0, le_rfl, zero_lt_one⟩
    have hi : IsOpenEmbedding
        (Prod.map (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) (id : Ico (0 : ℝ) 1 → _)) :=
      isOpen_Ioo.isOpenEmbedding_subtypeVal.prodMap IsOpenEmbedding.id
    have hlocal (q : Ico (0 : ℝ) 1) :
        HasNullHomotopicPuncturedLoops X (f (x, q)) ↔
          HasNullHomotopicPuncturedLoops (ℝ × Ico (0 : ℝ) 1) (x.val, q) :=
      (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding hf (x, q)).symm.trans
        (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding hi (x, q))
    obtain ⟨e, he⟩ := hhom.out (f (x, z)) (f (x, y))
    have h := hasNullHomotopicPuncturedLoops_of_homeomorph e
      ((hlocal z).mpr (closedHalfPlane_boundary_loops x.val))
    rw [he] at h
    exact closedHalfPlane_interior_not_loops x.val y (by norm_num [y]) ((hlocal y).mp h)

namespace FinGraph

variable {G : FinGraph} {e : G.E}

/-- A closed edge with distinct endpoints is an embedded interval. -/
theorem isEmbedding_edge (hne : G.src e ≠ G.tgt e) : IsEmbedding (G.edge e) := by
  refine ((continuous_edge e).isClosedEmbedding ?_).isEmbedding
  intro t u h
  rcases unitInterval_cases t with rfl | rfl | ⟨ht, ht'⟩ <;>
    rcases unitInterval_cases u with rfl | rfl | ⟨hu, hu'⟩ <;>
    simp_all only [edge_zero, edge_one, Space.vtx.injEq, Ne.symm hne,
      edge_of_mem_Ioo, Space.edgePt.injEq, true_and, Subtype.mk.injEq]
  all_goals first | exact Subtype.ext h | cases h

/-- An open edge with distinct endpoints is an open copy of the open unit interval. -/
theorem isOpenEmbedding_edgePt (hne : G.src e ≠ G.tgt e) :
    IsOpenEmbedding (Space.edgePt (G := G) e) := by
  have he : Space.edgePt (G := G) e = G.edge e ∘ Set.inclusion Ioo_subset_Icc_self :=
    funext fun r ↦
      (edge_of_mem_Ioo e (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
        r.property.1 r.property.2).symm
  refine ⟨by rw [he]; exact (isEmbedding_edge hne).comp (.inclusion _), ?_⟩
  convert isOpen_openEdge e using 1
  ext x
  simp [openEdge, eq_comm]

end FinGraph

private theorem theta_interval_obstructions :
    ¬DimAtMostOneSpace (ThetaGraph × I) ∧ ¬HomogeneousSpace (ThetaGraph × I) := by
  have h : IsOpenEmbedding (Set.inclusion (Ico_subset_Icc_self : Ico (0 : ℝ) 1 ⊆ Icc 0 1)) := by
    apply IsOpenEmbedding.inclusion
    have he : (Subtype.val : I → ℝ) ⁻¹' Ico (0 : ℝ) 1 =
        (Subtype.val : I → ℝ) ⁻¹' Iio 1 := by
      ext t
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨t.property.1, h⟩⟩
    rw [he]
    exact isOpen_Iio.preimage continuous_subtypeVal
  exact halfStrip_obstructions
    ((FinGraph.isOpenEmbedding_edgePt (G := theta) (e := 0) (by decide)).prodMap h)

/-- The cylinder over the theta graph contains a closed square. -/
theorem theta_interval_not_dimAtMostOne : ¬DimAtMostOneSpace (ThetaGraph × I) :=
  theta_interval_obstructions.1

/-- Boundary and interior points of an open half-strip lie in distinct orbits. -/
theorem theta_interval_not_homogeneous : ¬HomogeneousSpace (ThetaGraph × I) :=
  theta_interval_obstructions.2

end TopologyByExample.CWComplexes

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CWThetaProductsCircle
section _Consolidated_002

/-!
# The product of a circle with a figure-eight with a tail

The tail supplies a half-open interval chart. Its product with an open arc of
the circle distinguishes boundary from interior points. The homotopy type is
that of the product of the circle with the figure-eight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

open CWComplexes FinGraph

/-- A stem directed from its free end to the common vertex of two loops. -/
abbrev tailedBouquet : FinGraph where
  V := Bool
  E := Fin 3
  src e := decide (e ≠ 0)
  tgt _ := true

/-- A figure-eight with a closed interval attached at the common vertex. -/
abbrev TailedFigureEight := tailedBouquet.Space

namespace TailedFigureEight

instance : Nonempty TailedFigureEight := ⟨.vtx true⟩

/-- Two vertices, two loops, and a stem give a finite CW decomposition. -/
theorem cwComplexSpace : CWComplexSpace TailedFigureEight := tailedBouquet.cwComplexSpace

/-- Each closed edge is compact. -/
theorem compactSpace : CompactSpace TailedFigureEight := inferInstance

/-- The tailed figure-eight has covering dimension at most one. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace TailedFigureEight :=
  tailedBouquet.dimAtMostOneSpace

/-- The three edges have a common endpoint. -/
theorem preconnectedSpace : PreconnectedSpace TailedFigureEight := by
  have h : (⋃ e, range (tailedBouquet.edge e)) = univ := by
    apply eq_univ_of_forall
    intro x
    cases x with
    | vtx v =>
      refine mem_iUnion.mpr ⟨(0 : Fin 3), ?_⟩
      cases v
      · exact ⟨0, edge_zero _⟩
      · exact ⟨1, edge_one _⟩
    | edgePt e r =>
      exact mem_iUnion.mpr ⟨e, ⟨r.val, r.property.1.le, r.property.2.le⟩,
        edge_of_mem_Ioo e r.property.1 r.property.2⟩
  constructor
  rw [← h]
  exact isPreconnected_iUnion ⟨.vtx true, mem_iInter.mpr fun e ↦ ⟨1, edge_one e⟩⟩
    (fun e ↦ isPreconnected_range (continuous_edge e))

private theorem homotopyType : Nonempty (ContinuousMap.HomotopyEquiv TailedFigureEight
    FigureEight) := by
  have : PreconnectedSpace TailedFigureEight := preconnectedSpace
  have : Nonempty tailedBouquet.V := ⟨false⟩
  obtain ⟨_, ⟨h⟩⟩ := FinGraph.homotopyEquiv_bouquet_card _ tailedBouquet rfl
  have hr : Fintype.card tailedBouquet.E + 1 - Fintype.card tailedBouquet.V = 2 := by decide
  rw [hr] at h
  exact ⟨h.trans (bouquetCongr finTwoEquiv).toHomotopyEquiv⟩

/-- Collapsing the stem leaves two free generators. -/
theorem not_abelianFundamentalGroupSpace : ¬AbelianFundamentalGroupSpace TailedFigureEight := by
  obtain ⟨h⟩ := homotopyType
  exact fun ha ↦ FigureEight.not_abelianFundamentalGroupSpace
    ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv h).mp ha)

/-- The common vertex of the two loops is the only branch point. -/
theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty TailedFigureEight := by
  refine ⟨fun f ↦ ⟨.vtx true, ?_⟩⟩
  have h := HasThreeWaySplit.of_homeomorph f
    (FinGraph.hasThreeWaySplit_vtx_of_three_le_deg (G := tailedBouquet) (v := true) (by decide))
  generalize f (.vtx true) = z at h ⊢
  cases z with
  | edgePt e r => exact (FinGraph.not_hasThreeWaySplit_edgePt e r h).elim
  | vtx v =>
    cases v
    · obtain ⟨U, hU, hv, hs⟩ := h
      obtain ⟨V, hV, hv', hVU, hc⟩ := FinGraph.hasLocalConnectedPuncturedNbhd_vtx_of_deg_eq_one
        (G := tailedBouquet) (v := false) (by decide) U hU hv
      obtain ⟨A, B, C, hA, hB, hC, hAB, hAC, hBC, hcov, ⟨x, hx, hxA⟩, ⟨y, hy, hyB⟩, _⟩ :=
        hs V hV hv' hVU
      exfalso
      rcases isConnected_subset_of_triple_open hc hA hB hC hAB hAC hBC hcov with ha | hb | hC'
      · exact disjoint_left.mp hAB (ha hy) hyB
      · exact disjoint_left.mp hAB hxA (hb hx)
      · exact disjoint_left.mp hAC hxA (hC' hx)
    · rfl

private lemma stem_open :
    IsOpenEmbedding (tailedBouquet.edge 0 ∘
      Set.inclusion (Ico_subset_Icc_self : Ico (0 : ℝ) 1 ⊆ Icc 0 1)) := by
  have he := isEmbedding_edge (G := tailedBouquet) (e := 0) (by decide)
  refine ⟨he.comp (.inclusion _), ?_⟩
  rw [FinGraph.isOpen_iff]
  intro e
  by_cases he0 : e = 0
  · subst e
    have hr : tailedBouquet.edge 0 ⁻¹' range (tailedBouquet.edge 0 ∘
        Set.inclusion (Ico_subset_Icc_self : Ico (0 : ℝ) 1 ⊆ Icc 0 1)) =
        (Subtype.val : I → ℝ) ⁻¹' Iio 1 := by
      ext t
      constructor
      · rintro ⟨r, hr⟩
        rw [← he.injective hr]
        exact r.property.2
      · intro ht
        exact ⟨⟨t.val, t.property.1, ht⟩, rfl⟩
    rw [hr]
    exact isOpen_Iio.preimage continuous_subtypeVal
  · convert isOpen_empty using 1
    apply eq_empty_of_forall_notMem
    rintro t ⟨r, hr⟩
    let u : I := ⟨r.val, r.property.1, r.property.2.le⟩
    change tailedBouquet.edge 0 u = tailedBouquet.edge e t at hr
    have hs : tailedBouquet.src e = true := by simp [tailedBouquet, he0]
    have ht : tailedBouquet.tgt e = true := rfl
    have hcases : tailedBouquet.edge 0 u = .vtx false ∨
        ∃ s, tailedBouquet.edge 0 u = .edgePt 0 s := by
      rcases unitInterval_cases u with h | h | ⟨h0, h1⟩
      · left
        rw [h, edge_zero]
        rfl
      · exact (r.property.2.ne (congrArg Subtype.val h)).elim
      · exact Or.inr ⟨_, edge_of_mem_Ioo _ h0 h1⟩
    rcases unitInterval_cases t with rfl | rfl | ⟨h0, h1⟩
    · rw [edge_zero, hs] at hr
      rcases hcases with h | ⟨_, h⟩ <;> rw [h] at hr <;> cases hr
    · rw [edge_one, ht] at hr
      rcases hcases with h | ⟨_, h⟩ <;> rw [h] at hr <;> cases hr
    · rw [edge_of_mem_Ioo e h0 h1] at hr
      rcases hcases with h | ⟨_, h⟩
      · rw [h] at hr
        cases hr
      · rw [h] at hr
        exact he0 (Space.edgePt.inj hr).1.symm

private theorem obstructions :
    ¬DimAtMostOneSpace (Circle × TailedFigureEight) ∧
      ¬HomogeneousSpace (Circle × TailedFigureEight) := by
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  have hi : IsOpenEmbedding (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) :=
    isOpen_Ioo.isOpenEmbedding_subtypeVal
  exact halfStrip_obstructions
    ((e.isOpenEmbedding.comp (OnePoint.isOpenEmbedding_coe.comp hi)).prodMap stem_open)

/-- The product contains a closed square. -/
theorem circle_not_dimAtMostOne : ¬DimAtMostOneSpace (Circle × TailedFigureEight) :=
  obstructions.1

/-- The product has both boundary and interior points of a half-strip. -/
theorem circle_not_homogeneous : ¬HomogeneousSpace (Circle × TailedFigureEight) :=
  obstructions.2

/-- The first homology contains the first homology of the figure-eight. -/
theorem circle_not_trivialFirstHomology :
    ¬TrivialFirstHomologySpace (Circle × TailedFigureEight) := by
  intro hh
  have : Subsingleton (SingularHomology ℤ (Circle × TailedFigureEight) 1) := hh.out
  have h := (singularHomologyCircleProdSuccEquiv ℤ TailedFigureEight 0).symm.toEquiv.subsingleton
  have h₁ : TrivialFirstHomologySpace TailedFigureEight :=
    ⟨⟨fun a b ↦ congrArg Prod.fst (@Subsingleton.elim _ h (a, 0) (b, 0))⟩⟩
  obtain ⟨e⟩ := homotopyType
  exact FigureEight.not_trivialFirstHomologySpace
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h₁)

/-- The circle product splitting preserves torsion-free homology. -/
theorem circle_torsionFreeHomology : TorsionFreeHomologySpace (Circle × TailedFigureEight) := by
  obtain ⟨h⟩ := homotopyType
  have : TorsionFreeHomologySpace FigureEight := FigureEight.torsionFreeHomologySpace
  exact (torsionFreeHomologySpace_iff_of_homotopyEquiv
    ((ContinuousMap.HomotopyEquiv.refl Circle).prodCongr h)).mpr
      (circleProd_torsionFreeHomology FigureEight)

/-- The Betti numbers of the circle product have alternating sum zero. -/
theorem circle_eulerCharacteristicZero :
    EulerCharacteristicZeroSpace (Circle × TailedFigureEight) := by
  obtain ⟨h⟩ := homotopyType
  apply (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    ((ContinuousMap.HomotopyEquiv.refl Circle).prodCongr h)).mpr
  apply circleProd_eulerCharacteristicZero FigureEight (N := 2)
  · exact fun _ hn ↦ Bouquet.singularHomology_ge_two_subsingleton ℚ hn
  · intro n
    match n with
    | 0 => exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℚ).symm
    | 1 =>
      apply Module.finite_of_finrank_pos
      rw [Bouquet.finrank_singularHomology_rat_one_figureEight]
      decide
    | k + 2 =>
      have : Subsingleton (SingularHomology ℚ FigureEight (k + 2)) :=
        Bouquet.singularHomology_ge_two_subsingleton ℚ (by omega)
      infer_instance

end TailedFigureEight

end TopologyByExample

end
end _Consolidated_002
