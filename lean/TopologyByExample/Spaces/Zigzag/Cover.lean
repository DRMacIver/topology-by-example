/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Base
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# Covers of the two-sided zigzag

Choose a covering set at each outer vertex pole and restrict it to the
vertex and its two incident edges. At most four choices affect a point.
For countable dimension, separate the vertex and edge copies and then
split off the poles in each copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Zigzag

open TwoPoleExtension

private def block (i : ℤ) : Set Space := {z | match z with
  | v j _ => j = i
  | e j _ => j = i ∨ j + 1 = i}

private theorem block_open (i : ℤ) : IsOpen (block i) := by
  refine ⟨fun j ↦ ?_, fun j ↦ ?_, fun _ _ h ↦ Or.inl h, fun _ _ h ↦ Or.inr h⟩
  · by_cases h : j = i <;> simp [block, preimage, h]
  · by_cases h : j = i ∨ j + 1 = i <;> simp [block, preimage, h]

private def centre (p : ℤ × Bool) : Space := v p.1 (pole p.2)

private def side : Fibre → Bool
  | base _ => false
  | pole b => b

private def index : Space → ℤ × Bool
  | v i x | e i x => (i, side x)

private theorem covered (z : Space) {U : Set Space} (ho : IsOpen U)
    (h : centre (index z) ∈ U) : z ∈ block (index z).1 ∩ U := by
  have hv (i : ℤ) (x : Fibre) (hx : v i (pole (side x)) ∈ U) : v i x ∈ U := by
    cases x with
    | base y => exact (ho.1 i).2 false hx y
    | pole _ => exact hx
  cases z with
  | v i x => exact ⟨rfl, hv i x h⟩
  | e i x => exact ⟨Or.inl rfl, ho.2.2.1 i x (hv i x h)⟩

private def possible (z : Space) : Set (ℤ × Bool) :=
  {(index z).1, (index z).1 + 1} ×ˢ univ

private theorem possible_finite (z : Space) : (possible z).Finite := by
  exact Finite.prod (by simp) finite_univ

private theorem possible_bound (z : Space) : (possible z).ncard ≤ 3 + 1 := by
  rw [possible, ncard_prod, ncard_pair (by omega), ncard_univ, Nat.card_eq_fintype_card]
  decide

private theorem hits {z : Space} {p : ℤ × Bool} (h : z ∈ block p.1) : p ∈ possible z := by
  refine ⟨?_, mem_univ _⟩
  cases z with
  | v i _ => exact Or.inl (Eq.symm h)
  | e i _ => exact Or.imp Eq.symm Eq.symm h

/-- The polar choices restricted to their incident blocks form a point-finite refinement. -/
theorem metacompact : MetacompactSpace Space := by
  constructor
  intro U ho hc
  choose f hf hm using fun p ↦ mem_sUnion.mp (show centre p ∈ ⋃₀ U by rw [hc]; trivial)
  let V (p : ℤ × Bool) := block p.1 ∩ f p
  refine ⟨range V, forall_mem_range.mpr (fun p ↦ (block_open _).inter (ho _ (hf p))), ?_,
    ?_, ?_⟩
  · exact eq_univ_of_forall fun z ↦ mem_sUnion.mpr
      ⟨V (index z), mem_range_self _, covered z (ho _ (hf _)) (hm _)⟩
  · intro z
    apply (((possible_finite z).image V).preimage Subtype.val_injective.injOn).subset
    rintro ⟨_, p, rfl⟩ hz
    exact ⟨p, hits hz.1, rfl⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨f p, hf p, inter_subset_right⟩

/-- Grouping the restricted sets by covering index gives dimension at most three. -/
theorem finiteDimensional : FiniteDimensionalSpace Space := by
  refine ⟨3, ?_⟩
  intro m U ho hc
  choose f hf using fun p ↦ mem_iUnion.mp (show centre p ∈ ⋃ j, U j by rw [hc]; trivial)
  refine ⟨fun j ↦ ⋃ p, ⋃ (_ : f p = j), block p.1 ∩ U j, ?_, ?_, ?_, ?_⟩
  · exact fun j ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ (block_open _).inter (ho j)
  · exact fun _ ↦ iUnion₂_subset fun _ _ ↦ inter_subset_right
  · exact eq_univ_of_forall fun z ↦ mem_iUnion.mpr
      ⟨f (index z), mem_iUnion₂.mpr ⟨index z, rfl, covered z (ho _) (hf _)⟩⟩
  · intro z
    refine (ncard_le_ncard (t := f '' possible z) ?_).trans
      ((ncard_image_le (possible_finite z)).trans (possible_bound z))
    intro j hj
    obtain ⟨p, hp, hz⟩ := mem_iUnion₂.mp hj
    exact ⟨p, hits hz.1, hp⟩

variable {X : Type} [TopologicalSpace X] (f : C(X, X))

/-- Each vertex copy embeds as a closed subspace. -/
theorem closedEmbedding_v (i : ℤ) : IsClosedEmbedding (v i : X → Zigzag f) := by
  refine .of_continuous_injective_isClosedMap (continuous_v f i) (fun _ _ h ↦ (v.inj h).2)
    fun U hu ↦ isOpen_compl_iff.mp ⟨fun j ↦ ?_, fun j ↦ ?_, ?_, ?_⟩
  · rcases eq_or_ne i j with rfl | h
    · rw [preimage_compl, preimage_image_eq _ (fun _ _ h ↦ (v.inj h).2)]
      exact hu.isOpen_compl
    · simp [preimage, h]
  · simp [preimage]
  · simp
  · simp

/-- Each edge copy embeds as an open subspace. -/
theorem openEmbedding_e (i : ℤ) : IsOpenEmbedding (e i : X → Zigzag f) := by
  refine .of_continuous_injective_isOpenMap (continuous_e f i) (fun _ _ h ↦ (e.inj h).2)
    fun U hu ↦ ⟨fun j ↦ ?_, fun j ↦ ?_, ?_, ?_⟩
  · simp [preimage]
  · by_cases h : i = j <;> simp [preimage, h, hu]
  · simp
  · simp

private theorem add_poles (h : CountableDimensionalSpace X) :
    CountableDimensionalSpace (TwoPoleExtension X) := by
  let U : Option Bool → Set (TwoPoleExtension X)
    | none => range base
    | some b => {pole b}
  refine PolishSpaces.countableDimensional_of_countable_cover U ?_ ?_
  · apply eq_univ_of_forall
    rintro (x | b)
    · exact mem_iUnion.mpr ⟨none, mem_range_self x⟩
    · exact mem_iUnion.mpr ⟨some b, rfl⟩
  · rintro (_ | b)
    · exact (Homeomorph.countableDimensionalSpace_iff openEmbedding.isEmbedding.toHomeomorph).mp h
    · change CountableDimensionalSpace ({pole b} : Set (TwoPoleExtension X))
      exact PolishSpaces.countableDimensional_of_subsingleton

/-- The countably many embedded fibres consist of circles and singleton poles. -/
theorem countableDimensional : CountableDimensionalSpace Space := by
  have : DimAtMostOneSpace Circle := PolishSpaces.circle_dimAtMostOne
  have hf : CountableDimensionalSpace Fibre := add_poles (add_poles
    PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional)
  let U : ℤ ⊕ ℤ → Set Space
    | .inl i => range (v i)
    | .inr i => range (e i)
  refine PolishSpaces.countableDimensional_of_countable_cover U ?_ ?_
  · apply eq_univ_of_forall
    rintro (⟨i, x⟩ | ⟨i, x⟩)
    · exact mem_iUnion.mpr ⟨.inl i, mem_range_self x⟩
    · exact mem_iUnion.mpr ⟨.inr i, mem_range_self x⟩
  · rintro (i | i)
    · exact (Homeomorph.countableDimensionalSpace_iff
        (closedEmbedding_v dyadic i).isEmbedding.toHomeomorph).mp hf
    · exact (Homeomorph.countableDimensionalSpace_iff
        (openEmbedding_e dyadic i).isEmbedding.toHomeomorph).mp hf

end TopologyByExample.Zigzag
