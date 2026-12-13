/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.CountableMetricHedgehog
public import TopologyByExample.Spaces.OscillatoryGraph
public import TopologyByExample.Theorems.PolishSpacesAtlasV3

/-!
# Covering dimension at most one by splitting into two zero-dimensional pieces

A separable metric space that is the union of two zero-dimensional subspaces has covering
dimension at most `1` (the library's `PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional`). We
give a slab criterion for zero-dimensionality of a subspace and apply it to:

* the oscillatory graph, split into the countable set of points over the rationals and the points
  over the irrationals, at which the oscillating function is continuous;
* the countable metric hedgehog, split into the countable set of points with rational coordinates
  and the points with an irrational coordinate.

Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CZeroDim

open TopologyByExample Set Topology TopologicalSpace Metric

/-- A subspace `S` is zero-dimensional if every neighbourhood of each of its points contains a
slab `{z ∈ S | p ≤ g z ≤ q}` of a continuous real function `g` with `p < g x < q`, where `g`
takes neither value `p` nor `q` on `S` (so the slab is clopen in `S`). -/
theorem zeroDimensionalSpace_of_separating {X : Type*} [TopologicalSpace X] {S : Set X}
    (h : ∀ x ∈ S, ∀ U ∈ 𝓝 x, ∃ g : X → ℝ, Continuous g ∧ ∃ p q : ℝ, p < g x ∧ g x < q ∧
      (∀ z ∈ S, g z ≠ p ∧ g z ≠ q) ∧ ∀ z ∈ S, p ≤ g z → g z ≤ q → z ∈ U) :
    ZeroDimensionalSpace S := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun x V hxV hV ↦ ?_
  obtain ⟨U, hU, hUV⟩ := isOpen_induced_iff.1 hV
  have hxU : (x : X) ∈ U := by rw [← hUV] at hxV; exact hxV
  obtain ⟨g, hg, p, q, hp, hq, hne, hsub⟩ := h x x.property U (hU.mem_nhds hxU)
  have hgc : Continuous fun z : S ↦ g z := hg.comp continuous_subtypeVal
  refine ⟨{z : S | g z ∈ Ioo p q}, ⟨?_, isOpen_Ioo.preimage hgc⟩, ⟨hp, hq⟩, ?_⟩
  · have : {z : S | g z ∈ Ioo p q} = {z : S | g z ∈ Icc p q} := by
      ext z
      have := hne z z.property
      simp only [mem_ofPred_eq, mem_Ioo, mem_Icc]
      constructor
      · rintro ⟨h1, h2⟩; exact ⟨h1.le, h2.le⟩
      · rintro ⟨h1, h2⟩; exact ⟨lt_of_le_of_ne h1 (Ne.symm this.1), lt_of_le_of_ne h2 this.2⟩
    rw [this]
    exact isClosed_Icc.preimage hgc
  · rintro z ⟨h1, h2⟩
    rw [← hUV]
    exact hsub z z.property h1.le h2.le

/-- A countable subspace of a completely regular space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_countable {X : Type*} [TopologicalSpace X]
    [CompletelyRegularSpace X] {S : Set X} (hS : S.Countable) : ZeroDimensionalSpace S := by
  have := hS.to_subtype
  refine CompletelyRegularSpace.zeroDimensionalSpace_of_cardinalMk_lt_continuum ?_
  exact (Cardinal.mk_le_aleph0).trans_lt Cardinal.aleph0_lt_continuum

open OscillatoryGraph in
/-- The oscillatory graph has covering dimension at most `1`: it is the union of the countable
set of points over the rationals and the points over the irrationals, where the oscillating
function is continuous, so that the latter set is zero-dimensional. -/
theorem oscillatoryGraph_dimAtMostOne : DimAtMostOneSpace OscillatoryGraph.Space := by
  let T : Set ℝ := range rational ∪ range ((↑) : ℚ → ℝ)
  have hT : T.Countable := (countable_range _).union (countable_range _)
  let S₁ : Set Space := projection ⁻¹' T
  have hS₁ : S₁.Countable := hT.preimage projection_injective
  have : ZeroDimensionalSpace S₁ := zeroDimensionalSpace_of_countable hS₁
  have : ZeroDimensionalSpace (S₁ᶜ : Set Space) := by
    refine zeroDimensionalSpace_of_separating fun x hx U hU ↦ ?_
    have hxT : projection x ∉ T := hx
    have hxr : ∀ n, projection x ≠ rational n := fun n h ↦ hxT (Or.inl ⟨n, h.symm⟩)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hU
    obtain ⟨δ, hδ, hδε⟩ := Metric.continuousAt_iff.1 (continuousAt_oscillation hxr) ε hε
    set η := min δ ε
    have hη : 0 < η := lt_min hδ hε
    obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show projection x - η / 2 < projection x by linarith)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show projection x < projection x + η / 2 by linarith)
    refine ⟨projection, continuous_projection, p, q, hp2, hq1, fun z hz ↦ ?_, fun z hz h1 h2 ↦ ?_⟩
    · have hzT : projection z ∉ T := hz
      exact ⟨fun h ↦ hzT (Or.inr ⟨p, h.symm⟩), fun h ↦ hzT (Or.inr ⟨q, h.symm⟩)⟩
    · apply hball
      have hd : |projection z - projection x| < η := by
        rw [abs_lt]; constructor <;> linarith
      have hzx : (z : ℝ × ℝ) = (projection z, oscillation (projection z)) :=
        congrArg Subtype.val (point_projection z).symm
      have hxx : (x : ℝ × ℝ) = (projection x, oscillation (projection x)) :=
        congrArg Subtype.val (point_projection x).symm
      rw [mem_ball, Subtype.dist_eq, hzx, hxx, Prod.dist_eq, max_lt_iff, Real.dist_eq,
        Real.dist_eq]
      refine ⟨hd.trans_le (min_le_right _ _), ?_⟩
      have := hδε (show dist (projection z) (projection x) < δ by
        rw [Real.dist_eq]; exact hd.trans_le (min_le_left _ _))
      rwa [Real.dist_eq] at this
  exact PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional S₁ S₁ᶜ (union_compl_self _)

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- Every point of the hedgehog is a multiple of a single basis vector. -/
theorem hedgehog_eq_single (x : Hedgehog) : ∃ i, (x : E) = lp.single 1 i ((x : E) i) := by
  by_cases h : ∀ i, (x : E) i = 0
  · refine ⟨0, ?_⟩
    ext j
    rw [h 0, lp.single_zero]
    exact h j
  · push Not at h
    obtain ⟨i, hi⟩ := h
    refine ⟨i, ?_⟩
    ext j
    by_cases hji : j = i
    · subst hji; exact (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 j _).symm
    · exact ((x.property.2 j i hji).resolve_right hi).trans
        (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i _ hji).symm

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- A point of the hedgehog with nonzero `i`-th coordinate lies on the `i`-th spine. -/
theorem hedgehog_eq_single_of_ne {x : Hedgehog} {i : ℕ} (hi : (x : E) i ≠ 0) :
    (x : E) = lp.single 1 i ((x : E) i) := by
  ext j
  by_cases hji : j = i
  · subst hji; exact (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 j _).symm
  · exact ((x.property.2 j i hji).resolve_right hi).trans
      (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i _ hji).symm

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- The countable metric hedgehog has covering dimension at most `1`: it is the union of the
countable set of points with rational coordinates and the set of points with an irrational
coordinate, which is zero-dimensional (slabs of the nonzero coordinate with rational ends are
clopen in it). -/
theorem hedgehog_dimAtMostOne : DimAtMostOneSpace Hedgehog := by
  have : SecondCountableTopology Hedgehog := by
    have := separable; exact UniformSpace.secondCountable_of_separable Hedgehog
  let Q : Set ℝ := range ((↑) : ℚ → ℝ)
  let S₁ : Set Hedgehog := {x | ∀ i, (x : E) i ∈ Q}
  have hS₁ : S₁.Countable := by
    refine ((countable_range fun p : ℕ × ℚ ↦ (lp.single 1 p.1 (p.2 : ℝ) : E)).preimage
      Subtype.val_injective).mono ?_
    intro x hx
    obtain ⟨i, hi⟩ := hedgehog_eq_single x
    obtain ⟨q, hq⟩ := hx i
    exact ⟨(i, q), by rw [hi, ← hq]⟩
  have : ZeroDimensionalSpace S₁ := zeroDimensionalSpace_of_countable hS₁
  have : ZeroDimensionalSpace (S₁ᶜ : Set Hedgehog) := by
    refine zeroDimensionalSpace_of_separating fun x hx U hU ↦ ?_
    simp only [S₁, mem_compl_iff, mem_ofPred_eq, not_forall] at hx
    obtain ⟨i, hi⟩ := hx
    have hxi0 : (x : E) i ≠ 0 := fun h ↦ hi ⟨0, by simp [h]⟩
    have hxpos : 0 < (x : E) i := lt_of_le_of_ne (x.property.1 i).1 (Ne.symm hxi0)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hU
    set η := min ε ((x : E) i)
    have hη : 0 < η := lt_min hε hxpos
    obtain ⟨p, hp1, hp2⟩ :=
      exists_rat_btwn (show (x : E) i - η / 2 < (x : E) i by linarith)
    obtain ⟨q, hq1, hq2⟩ :=
      exists_rat_btwn (show (x : E) i < (x : E) i + η / 2 by linarith)
    have hp0 : (0 : ℝ) < p := by
      have : η ≤ (x : E) i := min_le_right _ _
      linarith
    have hgc : Continuous fun z : Hedgehog ↦ (z : E) i :=
      (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 1 i).continuous.comp continuous_subtypeVal
    refine ⟨fun z ↦ (z : E) i, hgc, p, q, hp2, hq1, fun z hz ↦ ?_, fun z hz h1 h2 ↦ ?_⟩
    · simp only [S₁, mem_compl_iff, mem_ofPred_eq, not_forall] at hz
      obtain ⟨j, hj⟩ := hz
      by_cases hji : j = i
      · subst hji
        exact ⟨fun h ↦ hj ⟨p, h.symm⟩, fun h ↦ hj ⟨q, h.symm⟩⟩
      · have hzj : (z : E) j ≠ 0 := fun h ↦ hj ⟨0, by simp [h]⟩
        have hzi : (z : E) i = 0 := (z.property.2 i j (Ne.symm hji)).resolve_right hzj
        refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
        · have : (z : E) i = p := h
          linarith
        · have : (z : E) i = q := h
          linarith
    · apply hball
      have h1' : (p : ℝ) ≤ (z : E) i := h1
      have h2' : (z : E) i ≤ q := h2
      have hzi : (z : E) i ≠ 0 := by intro h; linarith
      rw [mem_ball, Subtype.dist_eq, dist_eq_norm, hedgehog_eq_single_of_ne hzi,
        hedgehog_eq_single_of_ne hxi0, ← lp.single_sub,
        lp.norm_single (by norm_num : (0 : ENNReal) < 1), Real.norm_eq_abs, abs_lt]
      have : η ≤ ε := min_le_left _ _
      constructor <;> linarith
  exact PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional S₁ S₁ᶜ (union_compl_self _)

end TopologyByExample.OpenProblems.Solutions.Sweep29CZeroDim
