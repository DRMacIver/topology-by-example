/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
import all TopologyByExample.Theorems.PolishSpacesDimDecomp
import all TopologyByExample.Theorems.PolishSpacesAtlasBase
import Mathlib.Tactic.TypeStar

/-!
# Dimension of products with zero-dimensional separable metrizable spaces

We prove that every second-countable metrizable space of covering dimension at most one decomposes
as a union of two zero-dimensional subspaces (`exists_two_zeroDimensional_of_dimAtMostOne`), using
the Baire-category separation sequence from `PolishSpacesDimDecomp` at `n = 1`. Taking products
with a zero-dimensional second-countable metrizable space preserves each piece's
zero-dimensionality, yielding `DimAtMostOneSpace (X × Y)` via
`dimAtMostOne_of_union_two_zeroDimensional`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ProductZeroDimDimension

open PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every second-countable metrizable space of covering dimension at most `1` is a union of two
zero-dimensional subspaces. -/
theorem exists_two_zeroDimensional_of_dimAtMostOne
    [DimAtMostOneSpace X] [SecondCountableTopology X] [MetrizableSpace X] :
    ∃ S₀ S₁ : Set X, S₀ ∪ S₁ = univ ∧ ZeroDimensionalSpace S₀ ∧ ZeroDimensionalSpace S₁ := by
  classical
  by_cases hne : Nonempty X
  · let _ : MetricSpace X := metrizableSpaceMetric X
    have hdim : CoveringDimLe X 1 := DimAtMostOneSpace.out
    obtain ⟨A, C, hAC, hbas⟩ := exists_countable_basis_closed_pairs (X := X)
    have hM_closed : IsClosed (SepSeq A C) := isClosed_sepSeq A C
    have _ : IsCompletelyMetrizableSpace (SepSeq A C) := hM_closed.isCompletelyMetrizableSpace
    have _ : BaireSpace (SepSeq A C) := inferInstance
    have _ : Nonempty (SepSeq A C) := (nonempty_sepSeq A C hAC).to_subtype
    let IdxSet := {I : Finset ℕ // I.card = 2}
    have hdense : Dense (⋂ I : IdxSet, AvoidCenter A C I.val) :=
      dense_iInter_of_isOpen (fun I ↦ isOpen_avoidCenter A C I.val)
        (fun I ↦ dense_avoidCenter hdim A C I.val I.property)
    obtain ⟨g, hg⟩ := hdense.nonempty
    let L : ℕ → Set X := fun m ↦ {x : X | g.val m x = 1 / 2}
    have hL_disj : ∀ m₁ m₂ : ℕ, m₁ ≠ m₂ → Disjoint (L m₁) (L m₂) := by
      intro m₁ m₂ hne'
      rw [Set.disjoint_left]
      intro x hx₁ hx₂
      let I : Finset ℕ := {m₁, m₂}
      have hIcard : I.card = 2 := Finset.card_pair hne'
      obtain ⟨δ, hδpos, hgx⟩ := mem_iInter.1 hg ⟨I, hIcard⟩
      obtain ⟨m, hmI, hmd⟩ := hgx x
      rcases Finset.mem_insert.1 hmI with rfl | hm₂
      · have : g.val m x = 1 / 2 := hx₁
        rw [this, sub_self, abs_zero] at hmd
        linarith
      · have hm_eq : m = m₂ := Finset.mem_singleton.1 hm₂
        have : g.val m x = 1 / 2 := hm_eq ▸ hx₂
        rw [this, sub_self, abs_zero] at hmd
        linarith
    have hL_closed : ∀ m : ℕ, IsClosed (L m) := fun m ↦
      isClosed_singleton.preimage (g.val m).continuous
    let S₁ : Set X := ⋃ m : ℕ, L m
    let S₀ : Set X := S₁ᶜ
    have hS₀_zd : ZeroDimensionalSpace S₀ := by
      rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
      refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x W hxW hWo ↦ ?_
      rw [isOpen_induced_iff] at hWo
      obtain ⟨U, hUo, rfl⟩ := hWo
      obtain ⟨m, hxmA, hmCU⟩ := hbas x.val U hUo hxW
      have hgx0 : g.val m x.val = 0 := (g.property m).2.1 x.val hxmA
      have hne_half : ∀ y : S₀, g.val m y.val ≠ 1 / 2 := fun y hy ↦
        y.property (mem_iUnion.2 ⟨m, hy⟩)
      let V : Set S₀ := {y : S₀ | g.val m y.val < 1 / 2}
      have hcont : Continuous (fun y : S₀ ↦ g.val m y.val) :=
        (g.val m).continuous.comp continuous_subtypeVal
      have hVo : IsOpen V := isOpen_Iio.preimage hcont
      have hVc : IsClosed V := by
        have heq : V = {y : S₀ | g.val m y.val ≤ 1 / 2} := by
          ext y
          simp only [V, mem_ofPred_eq]
          exact ⟨le_of_lt, fun hle ↦ lt_of_le_of_ne hle (hne_half y)⟩
        rw [heq]
        exact isClosed_Iic.preimage hcont
      refine ⟨V, ⟨hVc, hVo⟩, ?_, fun y hyV ↦ ?_⟩
      · change g.val m x.val < 1 / 2
        linarith
      · refine hmCU fun hyC ↦ ?_
        have hy1 : g.val m y.val = 1 := (g.property m).2.2 y.val hyC
        have hylt : g.val m y.val < 1 / 2 := hyV
        linarith
    have hL_zd : ∀ k : ℕ, ZeroDimensionalSpace (L k) := fun k ↦ by
      rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
      refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x W hxW hWo ↦ ?_
      rw [isOpen_induced_iff] at hWo
      obtain ⟨U, hUo, rfl⟩ := hWo
      obtain ⟨m, hxmA, hmCU⟩ := hbas x.val U hUo hxW
      have hgx0 : g.val m x.val = 0 := (g.property m).2.1 x.val hxmA
      have hmk : m ≠ k := fun h ↦ by
        have hxk : g.val k x.val = 1 / 2 := x.property
        rw [h] at hgx0
        linarith
      have hne_half : ∀ y : L k, g.val m y.val ≠ 1 / 2 := fun y hy ↦
        Set.disjoint_left.1 (hL_disj m k hmk) hy y.property
      let V : Set (L k) := {y : L k | g.val m y.val < 1 / 2}
      have hcont : Continuous (fun y : L k ↦ g.val m y.val) :=
        (g.val m).continuous.comp continuous_subtypeVal
      have hVo : IsOpen V := isOpen_Iio.preimage hcont
      have hVc : IsClosed V := by
        have heq : V = {y : L k | g.val m y.val ≤ 1 / 2} := by
          ext y
          simp only [V, mem_ofPred_eq]
          exact ⟨le_of_lt, fun hle ↦ lt_of_le_of_ne hle (hne_half y)⟩
        rw [heq]
        exact isClosed_Iic.preimage hcont
      refine ⟨V, ⟨hVc, hVo⟩, ?_, fun y hyV ↦ ?_⟩
      · change g.val m x.val < 1 / 2
        linarith
      · refine hmCU fun hyC ↦ ?_
        have hy1 : g.val m y.val = 1 := (g.property m).2.2 y.val hyC
        have hylt : g.val m y.val < 1 / 2 := hyV
        linarith
    have hS₁_zd : ZeroDimensionalSpace S₁ := by
      let D : ℕ → Set S₁ := fun m ↦ Subtype.val ⁻¹' L m
      refine zeroDimensionalSpace_of_countable_isClosed_union D
        (fun m ↦ (hL_closed m).preimage continuous_subtypeVal) ?_ fun m ↦ ?_
      · refine eq_univ_of_forall fun y ↦ ?_
        obtain ⟨m, hm⟩ := mem_iUnion.1 y.property
        exact mem_iUnion.2 ⟨m, hm⟩
      · have _ : ZeroDimensionalSpace (L m) := hL_zd m
        let ι : D m → L m := fun y ↦ ⟨y.val.val, y.property⟩
        have hι : IsInducing ι := by
          have hcomp : (Subtype.val : L m → X) ∘ ι =
              (Subtype.val : S₁ → X) ∘ (Subtype.val : D m → S₁) := rfl
          exact (IsInducing.subtypeVal (t := L m)).of_comp_iff.1
            (by rw [hcomp]; exact IsInducing.subtypeVal.comp IsInducing.subtypeVal)
        exact zeroDimensionalSpace_of_isInducing hι
    exact ⟨S₀, S₁, compl_union_self S₁, hS₀_zd, hS₁_zd⟩
  · have _ : IsEmpty X := not_nonempty_iff.1 hne
    exact ⟨∅, ∅, by simp [eq_empty_of_isEmpty], inferInstance, inferInstance⟩

/-- The product of a zero-dimensional second-countable metrizable space with a second-countable
metrizable space of covering dimension at most `1` has covering dimension at most `1`. -/
theorem dimAtMostOne_prod_zeroDimensional
    [ZeroDimensionalSpace X] [SecondCountableTopology X] [MetrizableSpace X]
    [DimAtMostOneSpace Y] [SecondCountableTopology Y] [MetrizableSpace Y] :
    DimAtMostOneSpace (X × Y) := by
  let _ : MetricSpace (X × Y) := metrizableSpaceMetric (X × Y)
  obtain ⟨S₀, S₁, hcov, h0, h1⟩ := exists_two_zeroDimensional_of_dimAtMostOne (X := Y)
  have piece : ∀ (S : Set Y), ZeroDimensionalSpace S →
      ZeroDimensionalSpace ((univ : Set X) ×ˢ S) := by
    intro S hS
    have _ : ZeroDimensionalSpace S := hS
    let f : ((univ : Set X) ×ˢ S : Set (X × Y)) → X × S :=
      fun p ↦ (p.val.1, ⟨p.val.2, p.property.2⟩)
    apply zeroDimensionalSpace_of_isInducing (f := f)
    apply (IsInducing.id.prodMap IsInducing.subtypeVal).of_comp_iff.mp
    exact IsInducing.subtypeVal
  have _ : ZeroDimensionalSpace ((univ : Set X) ×ˢ S₀) := piece S₀ h0
  have _ : ZeroDimensionalSpace ((univ : Set X) ×ˢ S₁) := piece S₁ h1
  refine dimAtMostOne_of_union_two_zeroDimensional ((univ : Set X) ×ˢ S₀) ((univ : Set X) ×ˢ S₁) ?_
  ext ⟨x, y⟩
  simp only [mem_union, mem_prod, mem_univ, true_and, iff_true]
  exact show y ∈ S₀ ∪ S₁ from hcov.symm ▸ mem_univ y

/-- The same dimension bound with the factors reversed. -/
theorem dimAtMostOne_zeroDimensional_prod
    [DimAtMostOneSpace X] [SecondCountableTopology X] [MetrizableSpace X]
    [ZeroDimensionalSpace Y] [SecondCountableTopology Y] [MetrizableSpace Y] :
    DimAtMostOneSpace (X × Y) :=
  (Homeomorph.dimAtMostOneSpace_iff (Homeomorph.prodComm X Y)).mpr
    dimAtMostOne_prod_zeroDimensional

end TopologyByExample.ProductZeroDimDimension
