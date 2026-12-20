/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedSheetsExtension
public import TopologyByExample.Theorems.MarkedSheetsGroup
public import TopologyByExample.Theorems.MarkerSpaceFin

/-!
# Finite families of marked railway trees with a common dispersion point

Webster's marked railway tree over an infinite totally separated Polish space is rigid.
The action theorem identifies the full homeomorphism group of every finite replication
with a common point at infinity. The fixed-point theorem for dense Erdős branches
applies to the whole family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open scoped lp

namespace TopologyByExample.MarkedSheets

open MarkerSpace NormInfinityExtension

variable (Z : Type*) [TopologicalSpace Z] [IsCompletelyMetrizableSpace Z] [SeparableSpace Z]
  [Infinite Z] (n : ℕ)

/-- The product embedding of the marked tree with finitely many sheets. -/
abbrev treeMap := sheets (Subtype.val : W Z → ℓ¹(List ℕ, V)) n

/-- The space obtained by joining the sheets at a common point at infinity. -/
abbrev Space := Ext (treeMap Z n)

/-- The puncture is embedded by the tree coordinate and the sheet height. -/
theorem isEmbedding_treeMap : IsEmbedding (treeMap Z n) :=
  isEmbedding_sheets (isEmbedding_val Z) n

instance : IsCompletelyMetrizableSpace (Space Z n) := by
  have h : IsGδ (range (Subtype.val : W Z → ℓ¹(List ℕ, V))) := by
    rw [Subtype.range_coe]
    exact isGδ_W Z
  exact (isGδ_extension (isGδ_range_sheets h n)).isCompletelyMetrizableSpace

instance : SeparableSpace (Space Z n) :=
  (isSeparable_extension (isSeparable_range (isEmbedding_treeMap Z n).continuous)).separableSpace

instance [NeZero n] : Nontrivial (Space Z n) := NormInfinityExtension.nontrivial

/-- Every sheet contains a closed copy of the parameter space. -/
theorem isClosedEmbedding_base (i : Fin n) :
    IsClosedEmbedding (fun z ↦ incl (treeMap Z n) (rootEmb Z z, i)) := by
  apply isClosedEmbedding_incl_comp (isEmbedding_treeMap Z n)
    ((isClosedEmbedding_sheet i).comp (isClosedEmbedding_rootEmb Z)) (C := 1)
  intro z
  change ‖((rootEmb Z z).val, height i)‖ ≤ 1
  rw [Prod.norm_def]
  exact max_le (norm_rootEmb Z z).le (norm_height_le i)

variable [TotallySeparatedSpace Z]

/-- A nonempty clopen subset of the puncture is unbounded in some sheet. -/
theorem unbounded_clopen (U : Set (W Z × Fin n)) (hU : IsClopen U) (h : U.Nonempty) (R : ℝ) :
    ∃ y ∈ U, R < ‖treeMap Z n y‖ := by
  obtain ⟨⟨x, i⟩, hx⟩ := h
  have ho := hU.preimage (show Continuous (fun w : W Z ↦ (w, i)) from
    continuous_id.prodMk continuous_const)
  obtain ⟨y, hy, hR⟩ := exists_norm_gt Z ho ⟨x, hx⟩ R
  exact ⟨(y, i), hy, hR.trans_le (norm_fst_le (treeMap Z n (y, i)))⟩

instance : HasDispersionPoint (Space Z n) :=
  NormInfinityExtension.hasDispersionPoint (isEmbedding_treeMap Z n) (unbounded_clopen Z n)

/-- The common dispersion point is invariant under the full group. -/
theorem map_point (e : Space Z n ≃ₜ Space Z n) :
    e (point (treeMap Z n)) = point (treeMap Z n) :=
  fixes_dispersion_point (isTotallyDisconnected_compl_point (isEmbedding_treeMap Z n)) e

attribute [local instance] rigidSpace_W

/-- The full group, expressed as locally constant functions to the symmetric group. -/
def groupEquiv : (Space Z n ≃ₜ Space Z n) ≃* LocallyConstant (W Z) (Equiv.Perm (Fin n)) :=
  fullGroup (isEmbedding_val Z) (map_point Z n)

/-- The formula for the action on a sheet. -/
theorem groupEquiv_apply (e : Space Z n ≃ₜ Space Z n) (x : W Z) (i : Fin n) :
    e (incl (treeMap Z n) (x, i)) = incl (treeMap Z n) (x, groupEquiv Z n e x i) :=
  fullGroup_apply (isEmbedding_val Z) (map_point Z n) e x i

/-- The compact-open topology makes the full homeomorphism group a topological group. -/
theorem compactOpenHomeoGroup : CompactOpenHomeoGroup (Space Z n) :=
  compactOpen_of_sheets (isEmbedding_val Z) (map_point Z n)

/-- The degree determines whether the homeomorphism group is abelian. -/
theorem abelianHomeomorphismGroup_iff : AbelianHomeomorphismGroup (Space Z n) ↔ n ≤ 2 :=
  abelian_iff (groupEquiv Z n)

/-- Every homeomorphism has finite order. -/
theorem torsionHomeomorphismGroup : TorsionHomeomorphismGroup (Space Z n) :=
  torsion_of_action (groupEquiv Z n)

/-- Every homeomorphism fixes the common point. -/
theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty (Space Z n) :=
  NormInfinityExtension.homeomorphismFixedPointProperty (map_point Z n)

variable [NeZero n]

/-- The distinguished point prevents homogeneity. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace (Space Z n) :=
  NormInfinityExtension.not_homogeneousSpace (map_point Z n)

/-- The distinguished point prevents countable dense homogeneity. -/
theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace (Space Z n) :=
  NormInfinityExtension.not_countableDenseHomogeneousSpace (map_point Z n)

end TopologyByExample.MarkedSheets

/-!
## Independent permutations and fixed points on marked sheets

A discrete retract of the tree indexes a split, unrestricted direct product
of permutation groups. Every continuous self-map of the extension has a fixed point,
by applying the dense branch criterion to the branches in all sheets.
-/

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.MarkedSheets

open MarkerSpace NormInfinityExtension

variable (Z : Type*) [TopologicalSpace Z] [IsCompletelyMetrizableSpace Z] [SeparableSpace Z]
  [Infinite Z] (n : ℕ)

/-- The points in the distinguished locally finite family of clopens give a discrete
retract of the tree. -/
theorem discrete_retract : ∃ r : LocallyConstant (W Z) ℕ, LeftInverse r (sk Z) := by
  classical
  let f (x : W Z) := if h : ∃ k, x ∈ S Z k then h.choose else 0
  have hs {x : W Z} {k : ℕ} (h : x ∈ S Z k) : f x = k := by
    have he : ∃ k, x ∈ S Z k := ⟨k, h⟩
    dsimp only [f]
    rw [dite_eq_left he]
    exact eq_of_mem_S Z he.choose_spec h
  have hc : IsLocallyConstant f := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro x
    by_cases h : ∃ k, x ∈ S Z k
    · obtain ⟨k, hk⟩ := h
      filter_upwards [(isClopen_S Z k).isOpen.mem_nhds hk] with y hy
      exact (hs hy).trans (hs hk).symm
    have h₀ (z : W Z) (hz : z ∉ C Z univ) : f z = 0 := by
      have he : ¬∃ k, z ∈ S Z k := fun ⟨k, hk⟩ ↦ hz (mem_iUnion₂.mpr ⟨k, trivial, hk⟩)
      exact dite_eq_right he
    have hx : x ∉ C Z univ := by
      intro hx
      obtain ⟨k, -, hk⟩ := mem_iUnion₂.mp hx
      exact h ⟨k, hk⟩
    filter_upwards [(isClopen_C Z univ).isClosed.isOpen_compl.mem_nhds hx] with y hy
    exact (h₀ y hy).trans (h₀ x hx).symm
  exact ⟨⟨f, hc⟩, fun k ↦ hs (sk_mem Z k)⟩

variable [TotallySeparatedSpace Z]

/-- Arbitrary sequences of permutations form a split subgroup of the full group. -/
theorem split_symmetric_product :
    ∃ (π : (Space Z n ≃ₜ Space Z n) →* ℕ → Equiv.Perm (Fin n))
      (u : (ℕ → Equiv.Perm (Fin n)) →* (Space Z n ≃ₜ Space Z n)), LeftInverse π u := by
  obtain ⟨r, hr⟩ := discrete_retract Z
  exact split_product (groupEquiv Z n) r (sk Z) hr

/-- All the Erdős branches on the sheets together have dense union on the puncture. -/
theorem dense_branches :
    Dense (⋃ a : (ℕ × ℕ × List ℕ) × Fin n, range fun w ↦ (erdosBranch Z a.1 w, a.2)) := by
  apply ((dense_erdosBranch Z).prod dense_univ).mono
  rintro ⟨x, i⟩ ⟨hx, -⟩
  obtain ⟨ν, w, hx⟩ := mem_iUnion.mp hx
  exact mem_iUnion.mpr ⟨(ν, i), w, Prod.ext hx rfl⟩

/-- The branches approach the common point as required by
the dense branch fixed-point criterion. -/
theorem fixedPointProperty : FixedPointProperty (Space Z n) := by
  have hj := isEmbedding_treeMap Z n
  have hd := dense_insert_point_image hj.continuous (dense_branches Z n)
  rw [image_iUnion, ← iUnion_congr fun _ ↦ range_comp _ _] at hd
  refine CompleteErdosInfinity.fixedPointProperty_of_dense_maps
    (isTotallyDisconnected_compl_point hj)
    (fun a : (ℕ × ℕ × List ℕ) × Fin n ↦ incl (treeMap Z n) ∘
      (fun w ↦ (erdosBranch Z a.1 w, a.2))) ?_ ?_ hd
  · exact fun a ↦ (continuous_incl hj.continuous).comp
      ((continuous_erdosBranch Z a.1).prodMk continuous_const)
  · exact fun a w ↦ dist_incl_point_le _ (norm_nonneg _)
      ((norm_le_norm_erdosBranch Z a.1 w).trans
        (norm_fst_le (treeMap Z n (erdosBranch Z a.1 w, a.2))))

/-- Distinct points of the root give distinct orbits. -/
theorem not_finitelyManyOrbitsSpace [NeZero n] : ¬FinitelyManyOrbitsSpace (Space Z n) := by
  intro h
  have := h.out
  let f (z : Z) := Quotient.mk (homeoOrbitSetoid (Space Z n))
    (incl (treeMap Z n) (rootEmb Z z, 0))
  apply not_injective_infinite_finite f
  intro z w he
  have := rigidSpace_W Z
  exact (isClosedEmbedding_rootEmb Z).injective
    ((same_orbit_incl_iff (isEmbedding_val Z) (map_point Z n)
      (rootEmb Z z, 0) (rootEmb Z w, 0)).mp (Quotient.exact he))

variable [n.AtLeastTwo]

/-- Two or more sheets allow uncountably many independent choices. -/
theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup (Space Z n) := by
  obtain ⟨π, u, hu⟩ := split_symmetric_product Z n
  exact fun h ↦ uncountable_of_split π u hu h.out

/-- The full group is infinite in degree at least two. -/
theorem not_finiteHomeomorphismGroup : ¬FiniteHomeomorphismGroup (Space Z n) :=
  fun h ↦ not_countableHomeomorphismGroup Z n ⟨@Finite.to_countable _ h.out⟩

/-- The space ceases to be rigid as soon as there are two sheets. -/
theorem not_rigidSpace : ¬RigidSpace (Space Z n) := by
  intro h
  have : Subsingleton (Space Z n ≃ₜ Space Z n) := ⟨fun a b ↦ (h.out a).trans (h.out b).symm⟩
  exact not_finiteHomeomorphismGroup Z n ⟨Finite.of_subsingleton⟩

end TopologyByExample.MarkedSheets

/-!
## Dimension transfer for marked sheets

A closed copy of the root supplies lower bounds. Pulling a zero-dimensional
cover back to the sheets leaves its size unchanged before adding infinity.
For countable dimension this gives an equivalence.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkedSheets

open MarkerSpace PolishSpaces

/-- Pullback of a zero-dimensional subspace to a product with a countable discrete
space, using the countable closed sum theorem on the pullback. -/
theorem zeroDimensionalSpace_pullback {X I : Type*} [TopologicalSpace X]
    [SecondCountableTopology X] [RegularSpace X] [T1Space X] [TopologicalSpace I]
    [DiscreteTopology I] [Nonempty I] [Countable I] {S : Set X} (hS : ZeroDimensionalSpace S) :
    ZeroDimensionalSpace (Prod.fst ⁻¹' S : Set (X × I)) := by
  obtain ⟨t, ht⟩ := exists_surjective_nat I
  let T : Set (X × I) := Prod.fst ⁻¹' S
  let A (k : ℕ) : Set (X × I) := Prod.snd ⁻¹' {t k}
  apply zeroDimensionalSpace_of_countable_isClosed_union
    (fun k ↦ (Subtype.val : T → X × I) ⁻¹' A k)
  · exact fun k ↦ (isClosed_singleton.preimage continuous_snd).preimage continuous_subtypeVal
  · apply eq_univ_of_forall
    intro x
    obtain ⟨k, hk⟩ := ht x.val.2
    exact mem_iUnion.mpr ⟨k, hk.symm⟩
  · intro k
    have hz := zeroDimensionalSpace_image (isInducing_prodMkLeft (t k)) hS
    apply zeroDimensionalSpace_preimage hz
    exact fun x hx ↦ ⟨x.1, hx.1, Prod.ext rfl (show x.2 = _ from hx.2).symm⟩

variable (Z : Type*) [TopologicalSpace Z] [IsCompletelyMetrizableSpace Z] [SeparableSpace Z]
  [Infinite Z] (n : ℕ) [NeZero n]

/-- The first sheet reflects dimension at most one. -/
theorem dimAtMostOneSpace_of_space (h : DimAtMostOneSpace (Space Z n)) : DimAtMostOneSpace Z :=
  dimAtMostOneSpace_of_isClosedEmbedding (isClosedEmbedding_base Z n 0)

/-- Finite dimension is inherited by the closed copy of the root. -/
theorem finiteDimensionalSpace_of_space (h : FiniteDimensionalSpace (Space Z n)) :
    FiniteDimensionalSpace Z :=
  finiteDimensionalSpace_of_isClosedEmbedding (isClosedEmbedding_base Z n 0)

/-- Weak infinite-dimensionality is inherited by the closed copy of the root. -/
theorem weaklyInfiniteDimensionalSpace_of_space (h : WeaklyInfiniteDimensionalSpace (Space Z n)) :
    WeaklyInfiniteDimensionalSpace Z :=
  weaklyInfiniteDimensionalSpace_of_isClosedEmbedding (isClosedEmbedding_base Z n 0)

/-- Countable dimension is equivalent to countable dimension of the root. -/
theorem countableDimensionalSpace_iff : CountableDimensionalSpace (Space Z n) ↔
    CountableDimensionalSpace Z := by
  constructor
  · intro h
    exact countableDimensionalSpace_of_isEmbedding (isClosedEmbedding_base Z n 0).isEmbedding
  · intro h
    obtain ⟨A, hA, hZ⟩ := (countableDimensionalSpace_W Z).out
    have : CountableDimensionalSpace (W Z × Fin n) :=
      ⟨⟨fun k ↦ Prod.fst ⁻¹' A k, by rw [← preimage_iUnion, hA, preimage_univ],
        fun k ↦ zeroDimensionalSpace_pullback (hZ k)⟩⟩
    exact countableDimensionalSpace_ext (isEmbedding_treeMap Z n)

/-- A finite cover of the root by zero-dimensional subspaces suffices for finite dimension. -/
theorem finiteDimensionalSpace_of_cover (h : HasFiniteZeroCover Z) :
    FiniteDimensionalSpace (Space Z n) := by
  have : SecondCountableTopology (Space Z n) := UniformSpace.secondCountable_of_separable _
  obtain ⟨ι, hι, A, hA, hZ⟩ := hasFiniteZeroCover_W Z h
  have hp : HasFiniteZeroCover (W Z × Fin n) :=
    ⟨ι, hι, fun i ↦ Prod.fst ⁻¹' A i, by rw [← preimage_iUnion, hA, preimage_univ],
      fun i ↦ zeroDimensionalSpace_pullback (hZ i)⟩
  obtain ⟨κ, _, B, hB, hz⟩ := hasFiniteZeroCover_ext (isEmbedding_treeMap Z n) hp
  exact finiteDimensional_of_finite_zero_cover B hB hz

/-- Over a discrete root two zero-dimensional sets suffice before and after adjoining infinity. -/
theorem dimAtMostOneSpace_of_discrete [DiscreteTopology Z] : DimAtMostOneSpace (Space Z n) := by
  have : SecondCountableTopology (Space Z n) := UniformSpace.secondCountable_of_separable _
  obtain ⟨A, B, h, ha, hb⟩ := exists_cover_W Z
  exact dimAtMostOneSpace_ext (isEmbedding_treeMap Z n) (Prod.fst ⁻¹' A) (Prod.fst ⁻¹' B)
    (by rw [← preimage_union, h, preimage_univ])
    (zeroDimensionalSpace_pullback ha) (zeroDimensionalSpace_pullback hb)

end TopologyByExample.MarkedSheets
