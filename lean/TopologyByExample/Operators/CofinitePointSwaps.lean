/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePointHomeoTransfers
public import TopologyByExample.Theorems.ProjectionGroupMatches
public import TopologyByExample.Theorems.ProjectionGroupOrbits
import all TopologyByExample.Theorems.ProjectionGroupMatches
import all TopologyByExample.Theorems.ProjectionGroups
import TopologyByExample.Theorems.SparseTwin042
public import Mathlib.Data.Set.SymmDiff
import Mathlib.Tactic.TypeStar

/-!
# Finite clopen swaps between a space and its cofinite-point extension

Suppose an infinite rigid space has a cover by finite clopen subsets.
Its cofinite-point extension is rigid, and the group of their sum is
the group of finite clopens under symmetric difference. The compact-open
topology on the group is discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology
open scoped symmDiff

namespace TopologyByExample.CofinitePoint

open IndependentProjection OpenProblems.Solutions.ClopenTranslationSwap

variable {Y : Type*} [TopologicalSpace Y]

/-- Every point of the space belongs to a finite clopen subspace. -/
@[expose] def FiniteClopenCover (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∀ y : Y, ∃ S : Set Y, y ∈ S ∧ IsClopen S ∧ S.Finite

/-- A finite clopen piece remains clopen after adjoining the cofinite point. -/
theorem isClopen_base_image_of_finite {S : Set Y} (hs : IsClopen S) (hf : S.Finite) :
    IsClopen (base '' S) := by
  refine ⟨isOpen_compl_iff.mp ?_, openEmbedding.isOpenMap _ hs.isOpen⟩
  rw [isOpen_iff', preimage_compl, preimage_image_eq _ base_injective, compl_compl]
  exact ⟨hs.compl.isOpen, fun _ ↦ hf.image _⟩

/-- For a finite clopen piece of the original space, there is a homeomorphism
of the sum sending each point of its left copy to the corresponding point on the right. -/
theorem match_finite_clopen {S : Set Y} (hs : IsClopen S) (hf : S.Finite) :
    ∃ h : (CofinitePoint Y ⊕ Y) ≃ₜ (CofinitePoint Y ⊕ Y),
      ∀ y ∈ S, h (Sum.inl (base y)) = Sum.inr y := by
  let e := openEmbedding.isEmbedding.homeomorphImage S
  obtain ⟨h, he⟩ := swap_matching_clopens (isClopen_base_image_of_finite hs hf) hs e.symm
  refine ⟨h, fun y hy ↦ ?_⟩
  have h' := he (e ⟨y, hy⟩)
  rw [e.symm_apply_apply] at h'
  exact h'

/-- Points in the second summand whose partners in the first are moved across. -/
@[expose] def swapSupport (h : (CofinitePoint Y ⊕ Y) ≃ₜ (CofinitePoint Y ⊕ Y)) : Set Y :=
  {y | h (Sum.inl (base y)) ∈ range Sum.inr}

/-- Every finite clopen set can occur as the support of a swap. -/
theorem exists_swapSupport {S : Set Y} (hs : IsClopen S) (hf : S.Finite) :
    ∃ h : (CofinitePoint Y ⊕ Y) ≃ₜ (CofinitePoint Y ⊕ Y), swapSupport h = S := by
  obtain ⟨h, he⟩ := match_finite_clopen hs hf
  let A := (Sum.inl : CofinitePoint Y → CofinitePoint Y ⊕ Y) '' (base '' S)
  have hb := isClopen_base_image_of_finite hs hf
  have ha : IsClopen A := ⟨isClosedMap_inl _ hb.isClosed, isOpenMap_inl _ hb.isOpen⟩
  have hin (z) (hz : z ∈ A) : h z ∈ range Sum.inr := by
    obtain ⟨_, ⟨y, hy, rfl⟩, rfl⟩ := hz
    exact ⟨y, (he y hy).symm⟩
  have hd (z) (hz : z ∈ A) : h z ∉ A := by
    rintro ⟨x, _, hx⟩
    obtain ⟨y, hy⟩ := hin z hz
    exact Sum.inl_ne_inr (hx.trans hy.symm)
  refine ⟨clopenSwap h A ha hd, ?_⟩
  ext y
  change clopenSwap h A ha hd (Sum.inl (base y)) ∈ range Sum.inr ↔ y ∈ S
  by_cases hy : y ∈ S
  · have hm : Sum.inl (base y) ∈ A := mem_image_of_mem _ (mem_image_of_mem _ hy)
    rw [clopenSwap_apply_of_mem _ _ _ _ hm]
    exact iff_of_true (hin _ hm) hy
  have hn : Sum.inl (base y) ∉ A := by
    rintro ⟨_, ⟨z, hz, rfl⟩, he'⟩
    exact hy (base_injective (Sum.inl_injective he') ▸ hz)
  have hn' : h.symm (Sum.inl (base y)) ∉ A := by
    intro hm
    have hr := hin _ hm
    simp at hr
  rw [clopenSwap_apply_of_not_mem _ _ _ _ hn hn']
  simp [hy]

variable [Infinite Y] (hy : FiniteClopenCover Y)

private theorem point_not_finite_open {U : Set (CofinitePoint Y)}
    (hu : IsOpen U) (hf : U.Finite) (hp : point ∈ U) : False := by
  have := Infinite.of_injective _ (base_injective (X := Y))
  exact infinite_univ (by simpa using hf.union ((isOpen_iff'.mp hu).2 hp))

include hy

/-- The adjoined point is fixed, since every other point has a finite open neighbourhood. -/
theorem apply_point_of_finiteClopenCover (h : CofinitePoint Y ≃ₜ CofinitePoint Y) :
    h point = point := by
  cases he : h point with
  | point => rfl
  | base y =>
    obtain ⟨S, hs, hc, hf⟩ := hy y
    have ho := openEmbedding.isOpenMap S hc.isOpen
    exact (point_not_finite_open (ho.preimage h.continuous)
      ((hf.image base).preimage h.injective.injOn) (show h point ∈ base '' S by
        rw [he]; exact mem_image_of_mem _ hs)).elim

variable [RigidSpace Y]

/-- Adjoining the cofinite point preserves rigidity when every point of an infinite
space has a finite clopen neighbourhood. -/
theorem rigid_of_finiteClopenCover : RigidSpace (CofinitePoint Y) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨f, rfl⟩ := exists_eq_extendHomeo h (apply_point_of_finiteClopenCover hy h)
  rw [RigidSpace.out f, extendHomeo_refl]

local notation "Z" => CofinitePoint Y ⊕ Y

/-- On the two copies of each original point a homeomorphism fixes both or swaps them. -/
theorem swap_cases (h : Z ≃ₜ Z) (y : Y) :
    (h (Sum.inl (base y)) = Sum.inl (base y) ∧ h (Sum.inr y) = Sum.inr y) ∨
    (h (Sum.inl (base y)) = Sum.inr y ∧ h (Sum.inr y) = Sum.inl (base y)) := by
  have := rigid_of_finiteClopenCover hy
  have : AbelianHomeomorphismGroup Z := abelianHomeomorphismGroup_sum_of_rigid
  obtain ⟨S, hs, hc, hf⟩ := hy y
  obtain ⟨g, hg⟩ := match_finite_clopen hc hf
  have pair := orbit_pair_of_abelian (isClopen_range_inl (X := CofinitePoint Y) (Y := Y))
    g (mem_range_self (base y)) (by rw [hg y hs]; simp)
  have hp := pair h
  have hq := pair (g.trans h)
  rw [hg y hs] at hp
  rw [Homeomorph.trans_apply, hg y hs] at hq
  rcases hp with hp | hp <;> rcases hq with hq | hq
  · exact (Sum.inl_ne_inr (h.injective (hp.trans hq.symm))).elim
  · exact Or.inl ⟨hp, hq⟩
  · exact Or.inr ⟨hp, hq⟩
  exact (Sum.inl_ne_inr (h.injective (hp.trans hq.symm))).elim

/-- The adjoined point is fixed on the sum as well. -/
theorem swap_fixes_point (h : Z ≃ₜ Z) : h (Sum.inl point) = Sum.inl point := by
  cases he : h (Sum.inl point) with
  | inl x =>
    cases x with
    | point => rfl
    | base y =>
      rcases swap_cases hy h y with ⟨e, _⟩ | ⟨_, e⟩
      · cases h.injective (he.trans e.symm)
      cases h.injective (he.trans e.symm)
  | inr y =>
    rcases swap_cases hy h y with ⟨_, e⟩ | ⟨e, _⟩
    · cases h.injective (he.trans e.symm)
    cases h.injective (he.trans e.symm)

/-- The two actions are specified by the support. -/
theorem swap_apply (h : Z ≃ₜ Z) (y : Y) :
    (y ∈ swapSupport h → h (Sum.inl (base y)) = Sum.inr y ∧ h (Sum.inr y) = Sum.inl (base y)) ∧
    (y ∉ swapSupport h → h (Sum.inl (base y)) = Sum.inl (base y) ∧ h (Sum.inr y) = Sum.inr y) := by
  rcases swap_cases hy h y with ⟨e, f⟩ | ⟨e, f⟩ <;> simp [swapSupport, e, f]

/-- Continuity at the adjoined point forces the support to be finite. -/
theorem swapSupport_finite (h : Z ≃ₜ Z) : (swapSupport h).Finite := by
  let U := (h ∘ Sum.inl) ⁻¹' range Sum.inl
  have hu : IsOpen U := isClopen_range_inl.isOpen.preimage (h.continuous.comp continuous_inl)
  have hp : point ∈ U := ⟨point, (swap_fixes_point hy h).symm⟩
  have hf := (isOpen_iff'.mp hu).2 hp
  refine (hf.preimage base_injective.injOn).subset ?_
  intro y hym
  change h (Sum.inl (base y)) ∈ (range Sum.inl)ᶜ
  rw [compl_range_inl]
  exact hym

omit hy [Infinite Y] [RigidSpace Y] in
/-- A swap support is clopen. -/
theorem swapSupport_clopen (h : Z ≃ₜ Z) : IsClopen (swapSupport h) :=
  isClopen_range_inr.preimage (h.continuous.comp (continuous_inl.comp openEmbedding.continuous))

/-- The range of the support map is exactly the family of finite clopen sets. -/
theorem range_swapSupport :
    range (swapSupport (Y := Y)) = {S | IsClopen S ∧ S.Finite} := by
  ext S
  constructor
  · rintro ⟨h, rfl⟩
    exact ⟨swapSupport_clopen h, swapSupport_finite hy h⟩
  exact fun ⟨hs, hf⟩ ↦ exists_swapSupport hs hf

/-- Homeomorphisms of the sum are determined by their supports. -/
theorem swapSupport_injective : Injective (swapSupport (Y := Y)) := by
  intro f g he
  have e (y : Y) :
      f (Sum.inl (base y)) = g (Sum.inl (base y)) ∧ f (Sum.inr y) = g (Sum.inr y) := by
    by_cases h : y ∈ swapSupport f
    · obtain ⟨h₁, h₂⟩ := (swap_apply hy f y).1 h
      obtain ⟨h₃, h₄⟩ := (swap_apply hy g y).1 (he ▸ h)
      exact ⟨h₁.trans h₃.symm, h₂.trans h₄.symm⟩
    obtain ⟨h₁, h₂⟩ := (swap_apply hy f y).2 h
    obtain ⟨h₃, h₄⟩ := (swap_apply hy g y).2 (he ▸ h)
    exact ⟨h₁.trans h₃.symm, h₂.trans h₄.symm⟩
  ext z
  cases z with
  | inl x =>
    cases x with
    | point => exact (swap_fixes_point hy f).trans (swap_fixes_point hy g).symm
    | base y => exact (e y).1
  | inr y => exact (e y).2

/-- Composition corresponds to symmetric difference of supports. -/
theorem swapSupport_mul (f g : Z ≃ₜ Z) :
    swapSupport (f * g) = swapSupport f ∆ swapSupport g := by
  ext y
  rw [mem_symmDiff]
  change (f * g) (Sum.inl (base y)) ∈ range Sum.inr ↔ _
  by_cases hf : y ∈ swapSupport f
  · obtain ⟨f₁, f₂⟩ := (swap_apply hy f y).1 hf
    by_cases hg : y ∈ swapSupport g
    · simp [hf, hg, ((swap_apply hy g y).1 hg).1, f₂]
    simp [hf, hg, ((swap_apply hy g y).2 hg).1, f₁]
  obtain ⟨f₁, f₂⟩ := (swap_apply hy f y).2 hf
  by_cases hg : y ∈ swapSupport g
  · simp [hf, hg, ((swap_apply hy g y).1 hg).1, f₂]
  simp [hf, hg, ((swap_apply hy g y).2 hg).1, f₁]

/-- The group is identified by its supports with the finite clopen subsets
of the original space, composed by symmetric difference. -/
theorem swapSupport_classification :
    Injective (swapSupport (Y := Y)) ∧
      range (swapSupport (Y := Y)) = {S | IsClopen S ∧ S.Finite} ∧
      ∀ h k : Z ≃ₜ Z, swapSupport (h * k) = swapSupport h ∆ swapSupport k :=
  ⟨swapSupport_injective hy, range_swapSupport hy, swapSupport_mul hy⟩

/-- Over a countable base there are only countably many homeomorphisms. -/
theorem countableHomeomorphismGroup_sum [Countable Y] : CountableHomeomorphismGroup Z := by
  have hc : {S : Set Y | S.Finite}.Countable := Set.Countable.ofPred_finite
  have := hc.to_subtype
  let p : (Z ≃ₜ Z) → {S : Set Y | S.Finite} := fun h ↦ ⟨swapSupport h, swapSupport_finite hy h⟩
  have hi : Injective p := fun _ _ e ↦ swapSupport_injective hy (congrArg Subtype.val e)
  exact ⟨hi.countable⟩

/-- The group is infinite since its finite supports cover the whole base. -/
theorem not_finiteHomeomorphismGroup_sum : ¬FiniteHomeomorphismGroup Z := by
  intro _
  have := FiniteHomeomorphismGroup.out (X := Z)
  have h : (⋃ f : Z ≃ₜ Z, swapSupport f).Finite := finite_iUnion (swapSupport_finite hy)
  apply infinite_univ (α := Y)
  apply h.subset
  intro y _
  obtain ⟨S, hs, hc, hf⟩ := hy y
  obtain ⟨f, rfl⟩ := exists_swapSupport hc hf
  exact mem_iUnion.mpr ⟨f, hs⟩

end TopologyByExample.CofinitePoint

namespace TopologyByExample.IndependentProjection

attribute [local instance] compactOpenHomeoTopology

/-- When one of two rigid summands is compact, the compact-open topology
on the homeomorphism group of their sum is discrete. -/
theorem discreteTopology_sum_of_rigid (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [RigidSpace X] [RigidSpace Y] [CompactSpace X] :
    DiscreteTopology ((X ⊕ Y) ≃ₜ (X ⊕ Y)) := by
  let S := range (Sum.inl : X → X ⊕ Y)
  let H := (X ⊕ Y) ≃ₜ (X ⊕ Y)
  have hs : IsCompact S := isCompact_range continuous_inl
  have he : {h : H | MapsTo h S S} = {Homeomorph.refl (X ⊕ Y)} := by
    ext h
    constructor
    · intro hp
      have hr (z) : h z ∈ S ↔ z ∈ S := by
        refine ⟨fun hz ↦ ?_, fun hz ↦ hp hz⟩
        have hhz : h (h z) ∈ S := hp hz
        change (h * h) z ∈ S at hhz
        rw [← pow_two, square_eq_one_of_rigid] at hhz
        exact hhz
      obtain ⟨f, g, rfl⟩ := exists_sumCongr_of_preserves h hr
      rw [mem_singleton_iff, RigidSpace.out f, RigidSpace.out g]
      ext z
      cases z <;> rfl
    rintro rfl
    exact mapsTo_id _
  have ho : IsOpen ({Homeomorph.refl (X ⊕ Y)} : Set H) := by
    rw [← he]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hs isClopen_range_inl.isOpen).preimage
      continuous_induced_dom
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro h
  have eq : {h} = (fun g : H ↦ h.symm.trans g) ⁻¹' {Homeomorph.refl (X ⊕ Y)} := by
    ext g
    rw [mem_preimage, mem_singleton_iff, mem_singleton_iff]
    constructor
    · rintro rfl
      exact Homeomorph.symm_trans_self _
    intro hg
    ext z
    have e := DFunLike.congr_fun hg (h z)
    simpa using e
  rw [eq]
  exact ho.preimage (continuous_translate_left h.symm)

end TopologyByExample.IndependentProjection
