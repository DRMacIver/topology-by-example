/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalLayers
public import TopologyByExample.Spaces.UpperChain.Order
public import TopologyByExample.Spaces.UpperChain.Preservation
import TopologyByExample.Theorems.ZeroDimensionalUnions
import TopologyByExample.Theorems.LeafBundle013
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# Restricting the ordinal layers to the size of the original compactum

Retain at depth zero only the intervals for neighbourhood families, and at
each further depth only those for labels reached at the preceding depth.
The resulting open subspace still contains every original point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace UpperChain

variable {K : Type} [TopologicalSpace K]

/-- Adding the Scott chain preserves countable dimension. -/
theorem countableDimensional_of_lower (h : CountableDimensionalSpace K) :
    CountableDimensionalSpace (Point K) := by
  obtain ⟨A, hA, hZ⟩ := h.out
  let B : ℕ ⊕ NatTopScottSpace → Set (Point K)
    | .inl n => Point.lower '' A n
    | .inr x => {Point.upper x}
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ ⊕ NatTopScottSpace)
  refine ⟨B ∘ f, eq_univ_of_forall fun z ↦ ?_, fun n ↦ ?_⟩
  · cases z with
    | lower x =>
      obtain ⟨m, hm⟩ := mem_iUnion.mp (show x ∈ ⋃ n, A n by rw [hA]; trivial)
      obtain ⟨n, hn⟩ := hf (.inl m)
      exact mem_iUnion.mpr ⟨n, by rw [Function.comp_apply, hn]; exact ⟨x, hm, rfl⟩⟩
    | upper x =>
      obtain ⟨n, hn⟩ := hf (.inr x)
      exact mem_iUnion.mpr ⟨n, by simp [hn, B]⟩
  · change ZeroDimensionalSpace (B (f n))
    cases f n with
    | inl m =>
      exact PolishSpaces.zeroDimensionalSpace_image lowerEmbedding.isInducing (hZ m)
    | inr x =>
      change ZeroDimensionalSpace ({Point.upper x} : Set (Point K))
      infer_instance

end UpperChain

namespace OrdinalLayerChain


open OrdinalLayers Point

local notation "Y" => Ultrafilter ℕ

/-- Families needed at a given depth. -/
def families : ℕ → Set (Set (Set Y))
  | 0 => range RadialLayers.tests
  | d + 1 => ⋃ F : families d, range (fun j : WithTop (Test F.val) ↦ label ⟨F.val, j⟩)

/-- The original ultrafilters and the intervals reached from them. -/
def part : Set OrdinalLayers.Space := {z | match z with
  | base _ => True
  | node _ d p => p.1 ∈ families d}

private theorem next {d : ℕ} {p : Layer Y} (hp : p.1 ∈ families d) :
    label p ∈ families (d + 1) := by
  rw [families]
  exact mem_iUnion.mpr ⟨⟨p.1, hp⟩, p.2, rfl⟩

/-- The restriction is open. The inverse image along a child interval
can omit just its final point, but never just the proper initial segments. -/
theorem isOpen_part : IsOpen part := by
  change Good part
  refine ⟨fun x ↦ ?_, fun i d ↦ ?_, fun i d p _ ↦ ?_, fun _ _ _ _ _ _ _ ↦ trivial⟩
  · suffices roots x ⁻¹' part = Set.univ by rw [this]; exact isOpen_univ
    apply eq_univ_of_forall
    intro j
    induction j using WithTop.recTopCoe with
    | top => trivial
    | coe n => exact mem_range_self x
  · apply isOpen_sigma_iff.mpr
    intro F
    change IsOpen {j : WithTop (Test F) | F ∈ families d}
    by_cases h : F ∈ families d <;> simp [h]
  · by_cases hp : p.1 ∈ families d
    · suffices children i d p ⁻¹' part = Set.univ by rw [this]; exact isOpen_univ
      apply eq_univ_of_forall
      intro j
      induction j using WithTop.recTopCoe with
      | top => exact hp
      | coe j => exact next hp
    · by_cases h : label p ∈ families (d + 1)
      · suffices children i d p ⁻¹' part = Iio ⊤ by rw [this]; exact isOpen_Iio
        ext j
        induction j using WithTop.recTopCoe with
        | top => exact iff_of_false hp (fun hlt ↦ (lt_irrefl _ (mem_Iio.mp hlt)))
        | coe j => exact iff_of_true h (WithTop.coe_lt_top j)
      · suffices children i d p ⁻¹' part = ∅ by rw [this]; exact isOpen_empty
        ext j
        induction j using WithTop.recTopCoe with
        | top => exact iff_of_false hp (notMem_empty _)
        | coe j => exact iff_of_false h (notMem_empty _)

private theorem test_open {d : ℕ} {F : Set (Set Y)} (hf : F ∈ families d) :
    ∀ U ∈ F, IsOpen U := by
  induction d generalizing F with
  | zero =>
    rw [families] at hf
    obtain ⟨x, rfl⟩ := hf
    exact fun _ h ↦ h.1
  | succ d ih =>
    rw [families] at hf
    obtain ⟨G, j, rfl⟩ := mem_iUnion.mp hf
    rintro _ ⟨t, _, rfl⟩
    exact ih G.property _ t.test.property

private theorem size_test {d : ℕ} {F : Set (Set Y)} (hf : F ∈ families d) :
    #(WithTop (Test F)) ≤ 2 ^ continuum := by
  let code (t : Test F) : Set (Set ℕ) := {A | {x : Y | A ∈ x} ⊆ t.test.val}
  have coded (t : Test F) (x : Y) : x ∈ t.test.val ↔ ∃ A ∈ code t, A ∈ x := by
    constructor
    · intro hx
      obtain ⟨_, ⟨A, rfl⟩, hxA, hs⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open
        hx (test_open hf _ t.test.property)
      exact ⟨A, hs, hxA⟩
    · rintro ⟨A, hA, hx⟩
      exact hA hx
  have hin : Function.Injective code := by
    rintro ⟨s⟩ ⟨t⟩ he
    have hst : s = t := Subtype.ext (Set.ext fun x ↦
      (coded ⟨s⟩ x).trans (by rw [he]; exact (coded ⟨t⟩ x).symm))
    rw [hst]
  have hl := mk_le_of_injective hin
  rw [mk_set, mk_set, mk_nat, two_power_aleph0] at hl
  have ha := aleph0_le_continuum.trans (cantor _).le
  change #(Option (Test F)) ≤ _
  rw [mk_option]
  exact add_le_of_le ha hl (one_le_aleph0.trans ha)

private theorem bounded_union {I Z : Type} (s : I → Set Z) (hi : #I ≤ 2 ^ continuum)
    (hs : ∀ i, #(s i) ≤ 2 ^ continuum) : #(⋃ i, s i) ≤ 2 ^ continuum :=
  (mk_iUnion_le s).trans (mul_le_of_le (aleph0_le_continuum.trans (cantor _).le) hi
    (ciSup_le' hs))

private theorem size_families (d : ℕ) : #(families d) ≤ 2 ^ continuum := by
  induction d with
  | zero =>
    rw [families]
    refine mk_range_le.trans ?_
    rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  | succ d ih =>
    rw [families]
    exact bounded_union _ ih fun F ↦ mk_range_le.trans (size_test F.property)

/-- The accessible part has at most two to the continuum many points. -/
theorem cardinal : #part ≤ 2 ^ continuum := by
  let I (n : ℕ × ℕ) (F : families n.2) : Set OrdinalLayers.Space :=
    range (fun j : WithTop (Test F.val) ↦ node n.1 n.2 ⟨F.val, j⟩)
  have sub : part ⊆ range base ∪ ⋃ n, ⋃ F, I n F := by
    rintro (x | ⟨i, d, F, j⟩) h
    · exact Or.inl (mem_range_self x)
    · exact Or.inr (mem_iUnion.mpr ⟨(i, d), mem_iUnion.mpr ⟨⟨F, h⟩, j, rfl⟩⟩)
  have ha := aleph0_le_continuum.trans (cantor _).le
  refine (mk_le_mk_of_subset sub).trans ((mk_union_le _ _).trans
    (add_le_of_le ha (mk_range_le.trans ?_) ?_))
  · rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  · exact bounded_union _ (mk_le_aleph0.trans ha) fun n ↦
      bounded_union _ (size_families n.2) fun F ↦ mk_range_le.trans (size_test F.property)

/-- The restricted ordinal intervals below the Scott chain. -/
abbrev Space := UpperChain.Point part

/-- The original copy of the ultrafilters survives in the open subspace. -/
theorem contains : ContainsBetaNat Space := by
  let f : Y → part := fun x ↦ ⟨base x, trivial⟩
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.of_comp_iff.mp embedding
  exact ⟨_, UpperChain.lowerEmbedding.isEmbedding.comp hf⟩

/-- The countably many additional points do not affect the cardinal bound. -/
theorem size : #Space ≤ 2 ^ continuum := UpperChain.cardinal cardinal

/-- Subspaces inherit countable dimension and the added chain is countable. -/
theorem dimension : CountableDimensionalSpace Space := by
  have := OrdinalLayers.countableDimensional
  exact UpperChain.countableDimensional_of_lower
    (PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal)

/-- Pseudoradiality passes to an open subspace and then to the chain extension. -/
theorem pseudo : RadialMore.Pseudo Space :=
  UpperChain.pseudoradial
    (RadialMore.Pseudo.of_openEmbedding isOpen_part.isOpenEmbedding_subtypeVal
      OrdinalLayers.pseudoradial)

/-- Compact generation passes to the open subspace as well. -/
theorem generated : CompactlyGeneratedSpace Space := by
  have := OrdinalLayers.k2
  exact UpperChain.generated_of_lower
    (CompactTests.generated_open isOpen_part.isOpenEmbedding_subtypeVal)

/-- The points are distinguishable. -/
theorem t0 : T0Space Space := by
  have := OrdinalLayers.t0
  exact UpperChain.t0

/-- Every nonempty irreducible closed subset has a generic point. -/
theorem sober : QuasiSober Space := by
  have := OrdinalLayers.sober
  have := isOpen_part.isOpenEmbedding_subtypeVal.quasiSober
  exact UpperChain.quasiSober

end OrdinalLayerChain

end TopologyByExample
