/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathlessCone
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.UrysohnsLemma

/-!
# Slices, local properties, chains and cardinality of the pathless cone

Each positive height slice of the cone is a closed copy of the original space.
A compact apex neighbourhood contains such a slice, so weak local compactness
of the cone forces compactness of the space. The height map is continuous and,
for a nonempty space, surjective onto the lexicographic Hilbert cube, which has
uncountably many disjoint open intervals. A continuous real function on the
space, multiplied by a height cut-off that vanishes near the apex, extends to
the cone. An isolated point gives an open copy of the positive heights, a
nonempty Baire space. Finally the cone over a space of at least continuum
cardinality has the cardinality of the space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.PathlessCone

section Slices

variable {X : Type*} [TopologicalSpace X]

/-- The copy of the space at a fixed positive height. -/
def slice (t : PathlessConeHeight) (x : X) : PathlessCone X := of (x, t)

/-- A height slice carries the original topology. -/
theorem isEmbedding_slice (t : PathlessConeHeight) : IsEmbedding (slice (X := X) t) :=
  isOpenEmbedding_of.isEmbedding.comp (isEmbedding_prodMkLeft _)

omit [TopologicalSpace X] in
/-- A height slice is exactly a height fibre. -/
theorem range_slice (t : PathlessConeHeight) :
    range (slice (X := X) t) = height ⁻¹' {t.val} := by
  ext z
  constructor
  · rintro ⟨x, rfl⟩
    rfl
  · intro hz
    cases z with
    | none => exact absurd (show (⊥ : LexicographicHilbertCube) = t.val from hz) t.property.ne
    | some p =>
      obtain ⟨x, s⟩ := p
      have hs : s = t := Subtype.ext hz
      subst hs
      exact ⟨x, rfl⟩

/-- Height slices are closed copies of the original space. -/
theorem isClosedEmbedding_slice (t : PathlessConeHeight) :
    IsClosedEmbedding (slice (X := X) t) :=
  ⟨isEmbedding_slice t, by rw [range_slice]; exact isClosed_singleton.preimage continuous_height⟩

/-- First countability passes from the cone to the top-height copy of the space. -/
theorem firstCountableTopology_of [FirstCountableTopology (PathlessCone X)] :
    FirstCountableTopology X :=
  isEmbedding_base.firstCountableTopology

/-- A compact apex neighbourhood contains a closed height slice, so the space is compact. -/
theorem compactSpace_of_weaklyLocallyCompactSpace [WeaklyLocallyCompactSpace (PathlessCone X)] :
    CompactSpace X := by
  obtain ⟨N, hN, hNa⟩ := exists_compact_mem_nhds (apex : PathlessCone X)
  obtain ⟨ε, hε, hεN⟩ := exists_strip_subset hNa
  obtain ⟨t, ht, htε⟩ := exists_between hε
  let t' : PathlessConeHeight := ⟨t, ht⟩
  have hsub : range (slice (X := X) t') ⊆ N := by
    rintro _ ⟨x, rfl⟩
    exact hεN (show height (slice (X := X) t' x) < ε from htε)
  have hc : IsCompact (range (slice (X := X) t')) :=
    hN.of_isClosed_subset (isClosedEmbedding_slice t').isClosed_range hsub
  rw [← isCompact_univ_iff, (isEmbedding_slice t').isInducing.isCompact_iff, image_univ]
  exact hc

omit [TopologicalSpace X] in
/-- Over a nonempty space every height is attained. -/
theorem height_surjective [Nonempty X] :
    Function.Surjective (height : PathlessCone X → LexicographicHilbertCube) := by
  intro t
  rcases eq_or_ne t ⊥ with rfl | ht
  · exact ⟨apex, rfl⟩
  · exact ⟨of (Classical.arbitrary X, ⟨t, bot_lt_iff_ne_bot.2 ht⟩), rfl⟩

/-- The cone over a nonempty space fails the countable chain condition: height preimages of
uncountably many disjoint open intervals are disjoint, open and nonempty. -/
theorem not_countableChainCondition [Nonempty X] :
    ¬∀ S : Set (Set (PathlessCone X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  apply LexicographicHilbertCube.not_countableChainCondition
  intro S hS hd
  have hinj : Function.Injective (preimage (height : PathlessCone X → _)) :=
    preimage_injective.2 height_surjective
  refine ((h (preimage height '' S) ?_ ?_).preimage hinj).mono (subset_preimage_image _ _)
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨(hS s hs).1.preimage continuous_height, (hS s hs).2.preimage height_surjective⟩
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨u, hu, rfl⟩ hne
    exact Disjoint.preimage height (hd hs hu fun he ↦ hne (he ▸ rfl))

/-- Pseudocompactness passes from the cone to the space: a continuous real function on the
space, times a height cut-off vanishing near the apex, is continuous on the cone and agrees
with the function on the top-height copy. -/
theorem pseudocompactSpace_of [h : PseudocompactSpace (PathlessCone X)] :
    PseudocompactSpace X := by
  obtain ⟨a, ha, hatop⟩ := exists_between (bot_lt_top : (⊥ : LexicographicHilbertCube) < ⊤)
  obtain ⟨φ, hφa, hφtop, -⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_Iic : IsClosed (Iic a))
    (isClosed_singleton : IsClosed {(⊤ : LexicographicHilbertCube)})
    (disjoint_singleton_right.2 (not_le.2 hatop))
  refine ⟨fun f ↦ ?_⟩
  let F : PathlessCone X → ℝ := fun z ↦ match z with
    | none => 0
    | some p => f p.1 * φ p.2.val
  have hF : Continuous F := by
    refine continuous_iff_continuousAt.2 fun z ↦ ?_
    cases z with
    | none =>
      change ContinuousAt F apex
      have h0 : (fun _ ↦ (0 : ℝ)) =ᶠ[𝓝 (apex : PathlessCone X)] F := by
        filter_upwards [strip_mem_nhds (X := X) ha] with z hz
        cases z with
        | none => rfl
        | some p =>
          change (0 : ℝ) = f p.1 * φ p.2.val
          rw [hφa (show p.2.val ∈ Iic a from le_of_lt hz), Pi.zero_apply, mul_zero]
      exact continuousAt_const.congr h0
    | some p =>
      have hc : Continuous (F ∘ of) := (f.continuous.comp continuous_fst).mul
        (φ.continuous.comp (continuous_subtypeVal.comp continuous_snd))
      exact isOpenEmbedding_of.continuousAt_iff.1 hc.continuousAt
  have hsub : range f ⊆ range (⟨F, hF⟩ : C(PathlessCone X, ℝ)) := by
    rintro _ ⟨x, rfl⟩
    refine ⟨base x, ?_⟩
    change f x * φ ⊤ = f x
    rw [hφtop (mem_singleton _), Pi.one_apply, mul_one]
  obtain ⟨h1, h2⟩ := h.bddAbove_and_bddBelow_range ⟨F, hF⟩
  exact ⟨h1.mono hsub, h2.mono hsub⟩

end Slices

section Category

variable {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]

/-- The preimage of a nowhere dense set under a continuous open map is nowhere dense. -/
theorem isNowhereDense_preimage {f : Y → Z} (hf : Continuous f) (ho : IsOpenMap f) {N : Set Z}
    (hN : IsNowhereDense N) : IsNowhereDense (f ⁻¹' N) := by
  change interior (closure (f ⁻¹' N)) = ∅
  refine eq_empty_of_subset_empty ?_
  calc interior (closure (f ⁻¹' N)) ⊆ interior (f ⁻¹' closure N) :=
        interior_mono (hf.closure_preimage_subset N)
    _ ⊆ f ⁻¹' interior (closure N) := ho.interior_preimage_subset_preimage_interior
    _ = ∅ := by rw [show interior (closure N) = ∅ from hN, preimage_empty]

variable {X : Type*} [TopologicalSpace X]

/-- Over an isolated point the radial segment is an open copy of the positive heights. -/
theorem isOpenEmbedding_radial {p : X} (hp : IsOpen ({p} : Set X)) :
    IsOpenEmbedding (fun t : PathlessConeHeight ↦ (of (p, t) : PathlessCone X)) := by
  have hm : IsOpenEmbedding (Prod.mk p : PathlessConeHeight → X × PathlessConeHeight) :=
    .of_continuous_injective_isOpenMap (continuous_const.prodMk continuous_id)
      (fun _ _ h ↦ congrArg Prod.snd h)
      (fun U hU ↦ by rw [← singleton_prod]; exact hp.prod hU)
  exact isOpenEmbedding_of.comp hm

/-- A cone over a space with an isolated point is of second category: the open radial segment
over the isolated point is a nonempty locally compact Hausdorff space, hence a Baire space. -/
theorem not_isMeagre_univ_of_hasIsolatedPoint [HasIsolatedPoint X] :
    ¬IsMeagre (univ : Set (PathlessCone X)) := by
  obtain ⟨p, hp⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  let j : PathlessConeHeight → PathlessCone X := fun t ↦ of (p, t)
  have hj : IsOpenEmbedding j := isOpenEmbedding_radial hp
  intro hM
  obtain ⟨S, hS, hSc, hcover⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hM
  have : LocallyCompactSpace PathlessConeHeight := isOpen_Ioi.locallyCompactSpace
  have : Nonempty PathlessConeHeight := ⟨⟨⊤, (bot_lt_top : (⊥ : LexicographicHilbertCube) < ⊤)⟩⟩
  refine not_isMeagre_univ_of_baireSpace (X := PathlessConeHeight)
    (isMeagre_iff_countable_union_isNowhereDense.2 ⟨preimage j '' S, ?_, hSc.image _, ?_⟩)
  · rintro _ ⟨t, ht, rfl⟩
    exact isNowhereDense_preimage hj.continuous hj.isOpenMap (hS t ht)
  · intro y _
    obtain ⟨t, ht, hyt⟩ := hcover (mem_univ (of (p, y) : PathlessCone X))
    exact ⟨_, ⟨t, ht, rfl⟩, hyt⟩

end Category

section Cardinality

/-- A cone over a space of at least continuum cardinality has the cardinality of the space. -/
theorem cardinal_eq_of_continuum_le {X : Type} (h : Cardinal.continuum ≤ Cardinal.mk X) :
    Cardinal.mk (PathlessCone X) = Cardinal.mk X := by
  have hX : Cardinal.aleph0 ≤ Cardinal.mk X := Cardinal.aleph0_le_continuum.trans h
  apply le_antisymm
  · have hH : Cardinal.mk PathlessConeHeight ≤ Cardinal.mk X :=
      (Cardinal.mk_subtype_le _).trans (LexicographicHilbertCube.cardinality_continuum.le.trans h)
    calc Cardinal.mk (PathlessCone X)
        = Cardinal.mk (X × PathlessConeHeight) + 1 := Cardinal.mk_option
      _ = Cardinal.mk X * Cardinal.mk PathlessConeHeight + 1 := by rw [Cardinal.mk_prod]; simp
      _ ≤ Cardinal.mk X * Cardinal.mk X + Cardinal.mk X := by
        gcongr
        exact Cardinal.one_le_aleph0.trans hX
      _ = Cardinal.mk X := by rw [Cardinal.mul_eq_self hX, Cardinal.add_eq_self hX]
  · let top : PathlessConeHeight := ⟨⊤, (bot_lt_top : (⊥ : LexicographicHilbertCube) < ⊤)⟩
    exact Cardinal.mk_le_of_injective (f := fun x : X ↦ (of (x, top) : PathlessCone X))
      fun x y hxy ↦ congrArg Prod.fst (of_injective hxy)

end Cardinality

end TopologyByExample.PathlessCone
