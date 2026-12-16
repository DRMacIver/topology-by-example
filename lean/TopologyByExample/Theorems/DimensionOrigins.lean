/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Theorems.CountableDimensionExtensions
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleOriginPlane

/-!
# Dimension of spaces with multiple origins

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample

variable {X Y I : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Adding a finite set to an open subspace raises covering dimension by at most
the size of that set. -/
theorem CoveringDimLe.of_openEmbedding_finite_remainder {f : X → Y} (hf : IsOpenEmbedding f)
    {S : Set Y} (hs : S.Finite) (h : ∀ y, y ∈ S ∨ y ∈ range f) {n : ℕ}
    (hd : CoveringDimLe X n) : CoveringDimLe Y (n + S.ncard) := by
  classical
  intro m U hu hc
  have hu' (y : Y) : ∃ i, y ∈ U i := mem_iUnion.mp (hc.symm ▸ mem_univ y : y ∈ ⋃ i, U i)
  choose j hj using hu'
  obtain ⟨V, ho, hv, he, hn⟩ := hd m (fun i ↦ f ⁻¹' U i)
    (fun i ↦ (hu i).preimage hf.continuous)
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, hj (f x)⟩)
  let W i := if i ∈ j '' S then U i else f '' V i
  refine ⟨W, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun y ↦ ?_, fun y ↦ ?_⟩
  · unfold W
    split
    · exact hu i
    · exact hf.isOpenMap _ (ho i)
  · unfold W
    split
    · exact Subset.rfl
    · exact image_subset_iff.mpr (hv i)
  · rcases h y with hy | ⟨x, rfl⟩
    · refine mem_iUnion.mpr ⟨j y, ?_⟩
      rw [show W (j y) = U (j y) from ite_eq_left ⟨y, hy, rfl⟩]
      exact hj y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ i, V i)
    refine mem_iUnion.mpr ⟨i, ?_⟩
    unfold W
    split
    · exact hv i hi
    · exact ⟨x, hi, rfl⟩
  · have ha : {i | y ∈ W i} ⊆ j '' S ∪ {i | y ∈ f '' V i} := by
      intro i hi
      by_cases hi' : i ∈ j '' S
      · exact Or.inl hi'
      · change y ∈ W i at hi
        unfold W at hi
        rw [ite_eq_right hi'] at hi
        exact Or.inr hi
    have hb : {i | y ∈ f '' V i}.ncard ≤ n + 1 := by
      by_cases hy : y ∈ range f
      · obtain ⟨x, rfl⟩ := hy
        simpa only [hf.injective.mem_set_image] using hn x
      · have : {i | y ∈ f '' V i} = ∅ :=
          eq_empty_of_forall_notMem fun _ ⟨x, _, hx⟩ ↦ hy ⟨x, hx⟩
        rw [this, ncard_empty]
        exact Nat.zero_le _
    have ha' := (ncard_le_ncard ha).trans (ncard_union_le _ _)
    have hc' : (j '' S).ncard ≤ S.ncard := ncard_image_le hs
    omega

/-- A one-point compactification preserves finite dimensionality. -/
theorem onePoint_finiteDimensional_of_finiteDimensional [FiniteDimensionalSpace X] :
    FiniteDimensionalSpace (OnePoint X) := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  refine ⟨_, hn.of_openEmbedding_finite_remainder OnePoint.isOpenEmbedding_coe
    (finite_singleton OnePoint.infty) ?_⟩
  intro y
  induction y using OnePoint.rec with
  | infty => exact Or.inl rfl
  | coe x => exact Or.inr ⟨x, rfl⟩

namespace CofinitePoint

omit [TopologicalSpace X] in
private theorem cover (y : CofinitePoint X) : y = point ∨ y ∈ range base := by
  cases y with
  | point => exact Or.inl rfl
  | base x => exact Or.inr ⟨x, rfl⟩

/-- Countable dimension passes both ways for cofinite-point extensions. -/
theorem countableDimensional_iff :
    CountableDimensionalSpace (CofinitePoint X) ↔ CountableDimensionalSpace X :=
  countableDimensional_iff_of_extra_point openEmbedding.isEmbedding point cover

/-- A cofinite-point extension preserves finite dimensionality. -/
theorem finiteDimensional [FiniteDimensionalSpace X] :
    FiniteDimensionalSpace (CofinitePoint X) := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  exact ⟨_, hn.of_openEmbedding_finite_remainder openEmbedding (finite_singleton point) cover⟩

end CofinitePoint

namespace WithOrigins

variable [T1Space X] {p : X}

omit [TopologicalSpace X] [T1Space X] in
private theorem cover (i : I) (y : WithOrigins X p I) :
    y ∈ range origin ∨ y ∈ range (chart i) := by
  obtain ⟨x, j, rfl⟩ := exists_mk y
  by_cases hx : x = p
  · subst x
    exact Or.inl ⟨j, rfl⟩
  · exact Or.inr ⟨x, mk_eq_mk_of_ne hx i j⟩

/-- Arbitrarily many origins preserve countable dimension. -/
theorem countableDimensional [CountableDimensionalSpace X] :
    CountableDimensionalSpace (WithOrigins X p I) := by
  rcases isEmpty_or_nonempty I with h | hi
  · exact PolishSpaces.countableDimensional_of_isEmpty
  obtain ⟨i⟩ := hi
  have hd : IsDiscrete (range (origin : I → WithOrigins X p I)) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨j, rfl⟩
    refine ⟨_, isOpen_range_chart j, Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨origin_mem_range_chart_iff.mpr rfl, mem_range_self _⟩)⟩
    rintro _ ⟨hk, k, rfl⟩
    exact congrArg origin (origin_mem_range_chart_iff.mp hk)
  exact (countableDimensional_iff_of_discrete_remainder (isOpenEmbedding_chart i).isEmbedding
    hd (cover i)).mpr inferInstance

/-- Finitely many origins preserve finite covering dimension. -/
theorem finiteDimensional [Finite I] [Nonempty I] [FiniteDimensionalSpace X] :
    FiniteDimensionalSpace (WithOrigins X p I) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  exact ⟨_, hn.of_openEmbedding_finite_remainder (isOpenEmbedding_chart i)
    (finite_range _) (cover i)⟩

/-- Infinitely many copies of a nonisolated point force unbounded covering dimension. -/
theorem not_finiteDimensional [Infinite I] [(𝓝[≠] p).NeBot] :
    ¬FiniteDimensionalSpace (WithOrigins X p I) := by
  classical
  intro h
  obtain ⟨n, hd⟩ := h.out
  let a : Fin (n + 2) ↪ I := Fin.valEmbedding.trans (Infinite.natEmbedding I)
  let e : Fin (n + 2) ↪ WithOrigins X p I := a.trans ⟨origin, origin_injective⟩
  let U := fun i ↦ (e '' ({i}ᶜ : Set (Fin (n + 2))))ᶜ
  have hU (i) : IsOpen (U i) := ((toFinite _).image e).isClosed.isOpen_compl
  have hm (i) : e i ∈ U i := by simp [U]
  have hc : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range e
    · obtain ⟨i, rfl⟩ := hx
      exact mem_iUnion.mpr ⟨i, hm i⟩
    · exact mem_iUnion.mpr ⟨0, fun ⟨i, _, hi⟩ ↦ hx ⟨i, hi⟩⟩
  obtain ⟨V, ho, hs, hv, hord⟩ := hd _ U hU hc
  have hn (i) : e i ∈ V i := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ (e i) : e i ∈ ⋃ j, V j)
    have : i = j := by
      by_contra hne
      exact hs j hj ⟨i, hne, rfl⟩
    exact this.symm ▸ hj
  have hi : ∀ᶠ x in 𝓝[≠] p, ∀ j, chart (a j) x ∈ V j :=
    eventually_all.mpr fun j ↦ nhdsWithin_le_nhds ((isOpen_iff.mp (ho j) (a j)).mem_nhds (hn j))
  obtain ⟨x, hx, hne⟩ := (hi.and (show ∀ᶠ x in 𝓝[≠] p, x ≠ p from self_mem_nhdsWithin)).exists
  have hall : {i | mk x (a 0) ∈ V i} = univ := by
    refine eq_univ_of_forall fun i ↦ ?_
    change mk x (a 0) ∈ V i
    rw [mk_eq_mk_of_ne hne (a 0) (a i)]
    exact hx i
  have hbound := hord (mk x (a 0))
  rw [hall, ncard_univ, Nat.card_fin] at hbound
  omega

end WithOrigins

open PolishSpaces

private theorem real_embeds : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩

/-- Lines with any number of origins are countable-dimensional. -/
theorem LineWithOrigins.countableDimensional : CountableDimensionalSpace (LineWithOrigins I) := by
  have := real_embeds
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  exact WithOrigins.countableDimensional

/-- A line with a positive finite number of origins has finite covering dimension. -/
theorem LineWithOrigins.finiteDimensional [Finite I] [Nonempty I] :
    FiniteDimensionalSpace (LineWithOrigins I) := by
  have := real_embeds
  have : DimAtMostOneSpace ℝ := embeddableInRealLine_dimAtMostOne
  have : FiniteDimensionalSpace ℝ := dimAtMostOne_finiteDimensional
  exact WithOrigins.finiteDimensional

/-- A line with infinitely many origins has infinite covering dimension. -/
theorem LineWithOrigins.not_finiteDimensional [Infinite I] :
    ¬FiniteDimensionalSpace (LineWithOrigins I) :=
  WithOrigins.not_finiteDimensional

/-- The circle with two origins is countable-dimensional. -/
theorem CircleTwoOrigins.countableDimensional : CountableDimensionalSpace CircleTwoOrigins := by
  have := circle_dimAtMostOne
  have : CountableDimensionalSpace Circle :=
    dimAtMostOne_secondCountable_regular_countableDimensional
  exact WithOrigins.countableDimensional

/-- The circle with two origins has finite covering dimension. -/
theorem CircleTwoOrigins.finiteDimensional : FiniteDimensionalSpace CircleTwoOrigins := by
  have := circle_dimAtMostOne
  have : FiniteDimensionalSpace Circle := dimAtMostOne_finiteDimensional
  exact WithOrigins.finiteDimensional

namespace CantorTwoOriginsSpace

private theorem cover (y : CantorTwoOriginsSpace) : y = ⟨none⟩ ∨ y ∈ range ι₁ := by
  rcases y with ⟨_|x⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨x, rfl⟩

/-- Cantor space with two origins is countable-dimensional. -/
theorem countableDimensional : CountableDimensionalSpace CantorTwoOriginsSpace :=
  (countableDimensional_iff_of_extra_point isOpenEmbedding_ι₁.isEmbedding _ cover).mpr
    zeroDimensional_countableDimensional

/-- Cantor space with two origins has covering dimension at most one. -/
theorem dimAtMostOne : DimAtMostOneSpace CantorTwoOriginsSpace := by
  have h := CoveringDimLe.of_openEmbedding_finite_remainder isOpenEmbedding_ι₁
    (finite_singleton ⟨none⟩) cover zeroDimensional_lindelof_coveringDimLe_zero
  exact ⟨by simpa using h⟩

end CantorTwoOriginsSpace

/-- The double origin plane is countable-dimensional. -/
theorem DoubleOriginPlane.countableDimensional : CountableDimensionalSpace DoubleOriginPlane := by
  have := real_embeds
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  have : CountableDimensionalSpace punctured :=
    countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal
  have := t2Space
  refine (countableDimensional_iff_of_discrete_remainder isOpenEmbedding_away.isEmbedding
    (S := {origin', pt 0}) (toFinite _).isDiscrete ?_).mpr inferInstance
  intro y
  rcases eq_origin'_or_eq_pt y with rfl | ⟨z, rfl⟩
  · exact Or.inl (mem_insert _ _)
  by_cases hz : z = 0
  · subst z
    exact Or.inl (mem_insert_of_mem _ rfl)
  · exact Or.inr ⟨⟨z, hz⟩, rfl⟩

end TopologyByExample
