/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FreeBoundedCriteria
public import TopologyByExample.Theorems.FreeBoundedLength
public import TopologyByExample.Theorems.MarkovFree
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.ExtremallyDisconnectedInvolution
import Mathlib.SetTheory.Cardinal.Free
import Mathlib.GroupTheory.FreeGroup.CyclicallyReduced

/-!
# Squares and connectedness in free topological groups

The map `(x, y) ↦ x y ^ 2` embeds the square of a Tychonoff space as a closed subspace of its free
topological group and of its free abelian topological group. Totally separated generators give
totally separated groups. The results are applied to the Sorgenfrey line.

## Main results

* `TopologyByExample.FreeAbelianTopGroup.isClosedEmbedding_square`,
  `TopologyByExample.FreeTopGroup.isClosedEmbedding_square`
* `TopologyByExample.FreeTopGroup.totallySeparatedSpace`,
  `TopologyByExample.FreeAbelianTopGroup.totallySeparatedSpace`
* `TopologyByExample.FreeTopGroup.Sorgenfrey.not_normalSpace`,
  `TopologyByExample.FreeAbelianTopGroup.Sorgenfrey.not_normalSpace`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

universe u

variable {X : Type u}

namespace FreeAbelianTopGroup

/-- The word `x y²`. -/
@[expose] noncomputable def square (p : X × X) : FreeAbelianTopGroup X := ι p.1 * ι p.2 ^ 2

private theorem coefficients_square (p : X × X) :
    coefficients (square p) = Finsupp.single p.1 1 + Finsupp.single p.2 2 := by
  have h : ∀ x : X, (toFinsupp (ι x)).toAdd = Finsupp.single x 1 := fun x ↦ rfl
  simp only [coefficients, square, map_mul, map_pow, toAdd_mul, toAdd_pow, h, Finsupp.smul_single]
  simp

private theorem square_injective : Function.Injective (square : X × X → FreeAbelianTopGroup X) := by
  classical
  rintro ⟨a, b⟩ ⟨c, d⟩ h
  have h' := congrArg coefficients h
  simp only [coefficients_square] at h'
  have ha := DFunLike.congr_fun h' a
  have hb := DFunLike.congr_fun h' b
  simp only [Finsupp.add_apply, Finsupp.single_apply] at ha hb
  grind

private theorem coefficients_map {Y : Type u} (f : X → Y) (g : FreeAbelianTopGroup X) :
    coefficients (lift (ι ∘ f) g) = (coefficients g).mapDomain f := by
  revert g
  have h : (lift (ι ∘ f) : FreeAbelianTopGroup X →* FreeAbelianTopGroup Y) =
      toFinsupp.symm.toMonoidHom.comp ((AddMonoidHom.toMultiplicative
        (Finsupp.mapDomain.addMonoidHom f)).comp toFinsupp.toMonoidHom) := by
    refine hom_ext fun x ↦ ?_
    rw [lift_ι]
    apply toFinsupp.injective
    change _ = Multiplicative.ofAdd (Finsupp.mapDomain f (Finsupp.single x 1))
    rw [Finsupp.mapDomain_single]
    rfl
  intro g
  rw [h]
  rfl

variable [TopologicalSpace X]

theorem continuous_square : Continuous (square : X × X → FreeAbelianTopGroup X) :=
  (continuous_ι.comp continuous_fst).mul ((continuous_ι.comp continuous_snd).pow 2)

/-- The square of a Tychonoff space is a closed subspace of the free abelian topological group. -/
theorem isClosedEmbedding_square [T35Space X] :
    IsClosedEmbedding (square : X × X → FreeAbelianTopGroup X) := by
  let j : FreeAbelianTopGroup X →* FreeAbelianTopGroup (StoneCech X) := lift (ι ∘ stoneCechUnit)
  have hj : Continuous j := continuous_lift (continuous_ι.comp continuous_stoneCechUnit)
  have hK : IsClosedEmbedding (square : StoneCech X × StoneCech X → _) :=
    continuous_square.isClosedEmbedding square_injective
  have hu : IsEmbedding (stoneCechUnit : X → StoneCech X) := isEmbedding_stoneCechUnit
  have hc : j ∘ square = square ∘ Prod.map stoneCechUnit stoneCechUnit := by
    ext p
    simp [j, square]
  refine ⟨IsEmbedding.of_comp continuous_square hj (hc ▸ hK.isEmbedding.comp (hu.prodMap hu)), ?_⟩
  have hr : range (square : X × X → _) = j ⁻¹' range square := by
    ext g
    constructor
    · rintro ⟨p, rfl⟩
      exact ⟨_, (congrFun hc p).symm⟩
    · rintro ⟨⟨a, b⟩, hab⟩
      classical
      have hs : ∀ y ∈ (coefficients (j g)).support, y ∈ range (stoneCechUnit : X → _) := by
        intro y hy
        rw [coefficients_map] at hy
        obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hy)
        exact mem_range_self x
      have hv : ∀ y, (coefficients (j g)) y =
          (Finsupp.single a (1 : ℤ) + Finsupp.single b 2 : StoneCech X →₀ ℤ) y := fun y ↦ by
        rw [← hab, coefficients_square]
      obtain ⟨x, rfl⟩ := hs a (by
        rw [Finsupp.mem_support_iff, hv, Finsupp.add_apply, Finsupp.single_eq_same,
          Finsupp.single_apply]
        split_ifs <;> norm_num)
      obtain ⟨y, rfl⟩ := hs b (by
        rw [Finsupp.mem_support_iff, hv, Finsupp.add_apply, Finsupp.single_eq_same,
          Finsupp.single_apply]
        split_ifs <;> norm_num)
      refine ⟨(x, y), ?_⟩
      have he : j (square (x, y)) = j g := (congrFun hc (x, y)).trans hab
      apply toFinsupp.injective
      apply Multiplicative.toAdd.injective
      refine Finsupp.mapDomain_injective hu.injective ?_
      exact (coefficients_map stoneCechUnit _).symm.trans
        ((congrArg coefficients he).trans (coefficients_map stoneCechUnit _))
  rw [hr]
  exact hK.isClosed_range.preimage hj

/-- Totally separated generators give a totally separated group. -/
theorem totallySeparatedSpace [TotallySeparatedSpace X] :
    TotallySeparatedSpace (FreeAbelianTopGroup X) := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun g h hgh ↦ ?_
  obtain ⟨Q, φ, hφ, hne⟩ := exists_continuous_hom_ne hgh
  let _ : TopologicalSpace (Multiplicative (Q →₀ ℤ)) := ⊥
  have : DiscreteTopology (Multiplicative (Q →₀ ℤ)) := ⟨rfl⟩
  exact ⟨φ ⁻¹' {φ g}, (isClopen_discrete _).preimage hφ, rfl, fun h ↦ hne h.symm⟩

omit [TopologicalSpace X] in
/-- The free abelian group has no elements of order two. -/
theorem eq_one_of_inv_eq (g : FreeAbelianTopGroup X) (h : g⁻¹ = g) : g = 1 := by
  apply toFinsupp.injective
  apply Multiplicative.toAdd.injective
  have h' : -(toFinsupp g).toAdd = (toFinsupp g).toAdd := by
    rw [← toAdd_inv, ← map_inv, h]
  ext x
  have := DFunLike.congr_fun h' x
  simp only [Finsupp.neg_apply] at this
  rw [map_one, toAdd_one, Finsupp.zero_apply]
  lia

omit [TopologicalSpace X] in
/-- The cardinality of the free abelian group. -/
theorem mk_eq [Nonempty X] :
    Cardinal.mk (FreeAbelianTopGroup X) = max (Cardinal.mk X) Cardinal.aleph0 := by
  change Cardinal.mk (X →₀ ℤ) = _
  simp

end FreeAbelianTopGroup

namespace FreeTopGroup

/-- The word `x y y`. -/
@[expose] noncomputable def square (p : X × X) : FreeTopGroup X := ι p.1 * ι p.2 ^ 2

omit X in
/-- Free groups have no elements of order two. -/
theorem eq_one_of_inv_eq {X : Type u} (g : FreeTopGroup X) (h : g⁻¹ = g) : g = 1 := by
  apply toFreeGroup.injective
  have h2 : toFreeGroup g ^ 2 = 1 ^ 2 := by
    rw [one_pow, pow_two, ← map_mul]
    nth_rewrite 1 [← h]
    rw [inv_mul_cancel, map_one]
  rw [map_one]
  exact HasUniqueRoots.pow_left_injective two_ne_zero h2

/-- The cardinality of the free group. -/
theorem mk_eq [Nonempty X] : Cardinal.mk (FreeTopGroup X) = max (Cardinal.mk X) Cardinal.aleph0 :=
  Cardinal.mk_freeGroup X

variable [TopologicalSpace X]

/-- The square of a Tychonoff space is a closed subspace of the free topological group. -/
theorem isClosedEmbedding_square [T35Space X] :
    IsClosedEmbedding (square : X × X → FreeTopGroup X) := by
  have hc : Continuous (square : X × X → FreeTopGroup X) :=
    (continuous_ι.comp continuous_fst).mul ((continuous_ι.comp continuous_snd).pow 2)
  have he : abelianization ∘ square = (FreeAbelianTopGroup.square : X × X → _) := by
    ext p
    simp [square, FreeAbelianTopGroup.square, abelianization_ι]
  have hA := FreeAbelianTopGroup.isClosedEmbedding_square (X := X)
  rw [← he] at hA
  exact ⟨.of_comp hc continuous_abelianization hA.isEmbedding,
    (isProperMap_of_comp_of_t2 hc continuous_abelianization hA.isProperMap).isClosedMap
      |>.isClosed_range⟩

/-- Totally separated generators give a totally separated group. -/
theorem totallySeparatedSpace [TotallySeparatedSpace X] :
    TotallySeparatedSpace (FreeTopGroup X) := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun g h hgh ↦ ?_
  obtain ⟨Q, φ, hφ, hne⟩ := exists_continuous_hom_ne hgh
  let _ : TopologicalSpace (FreeGroup Q) := ⊥
  have : DiscreteTopology (FreeGroup Q) := ⟨rfl⟩
  exact ⟨φ ⁻¹' {φ g}, (isClopen_discrete _).preimage hφ, rfl, fun h ↦ hne h.symm⟩

end FreeTopGroup

/-- The square of a Tychonoff space embeds as a closed subspace in its free abelian topological
group and in its free topological group. -/
theorem isClosedEmbedding_square_freeTopGroups [TopologicalSpace X] [T35Space X] :
    IsClosedEmbedding (FreeAbelianTopGroup.square : X × X → FreeAbelianTopGroup X) ∧
      IsClosedEmbedding (FreeTopGroup.square : X × X → FreeTopGroup X) :=
  ⟨FreeAbelianTopGroup.isClosedEmbedding_square, FreeTopGroup.isClosedEmbedding_square⟩

/-- The free topological group and the free abelian topological group of a totally separated space
are totally separated. -/
theorem totallySeparatedSpace_freeTopGroups [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallySeparatedSpace (FreeTopGroup X) ∧ TotallySeparatedSpace (FreeAbelianTopGroup X) :=
  ⟨FreeTopGroup.totallySeparatedSpace, FreeAbelianTopGroup.totallySeparatedSpace⟩

namespace FreeAbelianTopGroup.Sorgenfrey

/-- The group on the Sorgenfrey line is totally separated. -/
instance : TotallySeparatedSpace (FreeAbelianTopGroup SorgenfreyLine) :=
  FreeAbelianTopGroup.totallySeparatedSpace

/-- The group on the Sorgenfrey line has continuum many elements. -/
theorem mk_eq : Cardinal.mk (FreeAbelianTopGroup SorgenfreyLine) = Cardinal.continuum := by
  have h : Cardinal.mk SorgenfreyLine = Cardinal.continuum := Cardinal.mk_real
  rw [FreeAbelianTopGroup.mk_eq, h, max_eq_left Cardinal.aleph0_le_continuum]

/-- The group on the Sorgenfrey line is not normal. -/
theorem not_normalSpace : ¬ NormalSpace (FreeAbelianTopGroup SorgenfreyLine) := fun _ ↦
  SorgenfreyLine.not_normalSpace_prod isClosedEmbedding_square.normalSpace

/-- The group on the Sorgenfrey line is not countably paracompact. -/
theorem not_countablyParacompactSpace :
    ¬ CountablyParacompactSpace (FreeAbelianTopGroup SorgenfreyLine) := fun _ ↦
  SorgenfreyLine.not_countablyParacompactSpace_prod
    isClosedEmbedding_square.countablyParacompactSpace

private theorem not_discreteTopology :
    ¬ DiscreteTopology (FreeAbelianTopGroup SorgenfreyLine) := fun _ ↦
  not_normalSpace inferInstance

/-- The group on the Sorgenfrey line is not extremally disconnected. -/
theorem not_extremallyDisconnected :
    ¬ ExtremallyDisconnected (FreeAbelianTopGroup SorgenfreyLine) :=
  not_extremallyDisconnected_of_group eq_one_of_inv_eq not_discreteTopology

/-- The group on the Sorgenfrey line has a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace (FreeAbelianTopGroup SorgenfreyLine) := fun h ↦ by
  have hs : SequentiallyDiscreteSpace SorgenfreyLine := ⟨fun u x hu ↦
    (h.eventually_eq_of_tendsto _ _ ((continuous_ι.tendsto x).comp hu)).mono
      fun _ hn ↦ ι_injective hn⟩
  have : DiscreteTopology SorgenfreyLine := SequentiallyDiscreteSpace.discreteTopology
  exact SorgenfreyLine.not_normalSpace_prod inferInstance

end FreeAbelianTopGroup.Sorgenfrey

namespace FreeTopGroup.Sorgenfrey

/-- The group on the Sorgenfrey line is totally separated. -/
instance : TotallySeparatedSpace (FreeTopGroup SorgenfreyLine) :=
  FreeTopGroup.totallySeparatedSpace

/-- The group on the Sorgenfrey line has continuum many elements. -/
theorem mk_eq : Cardinal.mk (FreeTopGroup SorgenfreyLine) = Cardinal.continuum := by
  have h : Cardinal.mk SorgenfreyLine = Cardinal.continuum := Cardinal.mk_real
  rw [FreeTopGroup.mk_eq, h, max_eq_left Cardinal.aleph0_le_continuum]

/-- The group on the Sorgenfrey line is not normal. -/
theorem not_normalSpace : ¬ NormalSpace (FreeTopGroup SorgenfreyLine) := fun _ ↦
  SorgenfreyLine.not_normalSpace_prod isClosedEmbedding_square.normalSpace

/-- The group on the Sorgenfrey line is not countably paracompact. -/
theorem not_countablyParacompactSpace :
    ¬ CountablyParacompactSpace (FreeTopGroup SorgenfreyLine) := fun _ ↦
  SorgenfreyLine.not_countablyParacompactSpace_prod
    isClosedEmbedding_square.countablyParacompactSpace

private theorem not_discreteTopology : ¬ DiscreteTopology (FreeTopGroup SorgenfreyLine) := fun _ ↦
  not_normalSpace inferInstance

/-- The group on the Sorgenfrey line is not extremally disconnected. -/
theorem not_extremallyDisconnected :
    ¬ ExtremallyDisconnected (FreeTopGroup SorgenfreyLine) :=
  not_extremallyDisconnected_of_group eq_one_of_inv_eq not_discreteTopology

/-- The group on the Sorgenfrey line has a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace (FreeTopGroup SorgenfreyLine) := fun h ↦ by
  have hs : SequentiallyDiscreteSpace SorgenfreyLine := ⟨fun u x hu ↦
    (h.eventually_eq_of_tendsto _ _ ((continuous_ι.tendsto x).comp hu)).mono
      fun _ hn ↦ ι_injective hn⟩
  have : DiscreteTopology SorgenfreyLine := SequentiallyDiscreteSpace.discreteTopology
  exact SorgenfreyLine.not_normalSpace_prod inferInstance

end FreeTopGroup.Sorgenfrey

end TopologyByExample
