/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceNormalMoore
public import TopologyByExample.Spaces.ColumnSequencePrefix
public import TopologyByExample.Spaces.ColumnSequenceLocal
public import TopologyByExample.Spaces.ColumnSequenceScattered
public import TopologyByExample.Spaces.ColumnSequencePropertyD

/-!
# The example with one label per countable ordinal

The separation properties of a truncation of a dominating list have
opposite outcomes when the dominating number is small and when the
bounding number is large. The cardinality comparison with the continuum
depends only on the continuum hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences

open Set Topology TopologicalSpace Cardinal CardinalCharacteristics

/-- Under a larger bounding number the space is metrizable. -/
theorem metrizable (h : boundingNumber ≠ ℵ₁) : MetrizableSpace truncated.Space :=
  (prefix_bounded h).metrizable

/-- At dominating number ℵ₁ it is not metrizable. -/
theorem not_metrizable (h : dominatingNumber = ℵ₁) : ¬MetrizableSpace truncated.Space :=
  Data.not_metrizable (prefix_dominating h).2

/-- Under a larger bounding number the space is normal. -/
theorem normal (h : boundingNumber ≠ ℵ₁) : NormalSpace truncated.Space :=
  truncated.normal_iff.mpr (prefix_bounded h)

/-- At dominating number ℵ₁ it is not normal. -/
theorem not_normal (h : dominatingNumber = ℵ₁) : ¬NormalSpace truncated.Space :=
  Data.not_normal (prefix_dominating h).2

/-- Under a larger bounding number the space is pseudonormal. -/
theorem pseudonormal (h : boundingNumber ≠ ℵ₁) : PseudonormalSpace truncated.Space :=
  truncated.pseudonormal_iff.mpr (prefix_bounded h)

/-- At dominating number ℵ₁ it is not pseudonormal. -/
theorem not_pseudonormal (h : dominatingNumber = ℵ₁) : ¬PseudonormalSpace truncated.Space :=
  Data.not_pseudonormal (prefix_dominating h).2

/-- Under a larger bounding number the space is countably paracompact. -/
theorem countablyParacompact (h : boundingNumber ≠ ℵ₁) :
    CountablyParacompactSpace truncated.Space :=
  truncated.countablyParacompact_iff.mpr (prefix_bounded h)

/-- At dominating number ℵ₁ it is not countably paracompact. -/
theorem not_countablyParacompact (h : dominatingNumber = ℵ₁) :
    ¬CountablyParacompactSpace truncated.Space :=
  Data.not_countablyParacompact (prefix_dominating h).2

/-- The finite tests pass under either hypothesis. -/
theorem finiteTest (h : boundingNumber ≠ ℵ₁ ∨ dominatingNumber = ℵ₁) : truncated.FiniteTest :=
  h.elim (fun h ↦ (prefix_bounded h).finiteTest) (fun h ↦ (prefix_dominating h).1)

/-- Size of the truncated space. -/
theorem size : #truncated.Space = ℵ₁ :=
  (truncated.cardinality_of_uncountable (Data.uncountable_of_aleph_one mk_index)).trans mk_index

/-- Under CH the space has size continuum. -/
theorem size_eq (h : (𝔠 : Cardinal.{0}) = ℵ₁) : #truncated.Space = 𝔠 := size.trans h.symm

/-- Under CH the space is not smaller than the continuum. -/
theorem not_size_lt (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬#truncated.Space < 𝔠 :=
  (size_eq h).not_lt

/-- Otherwise it is smaller. -/
theorem size_lt (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : #truncated.Space < 𝔠 :=
  size.trans_lt (lt_of_le_of_ne aleph_one_le_continuum h.symm)

/-- Otherwise it does not have size continuum. -/
theorem not_size_eq (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : #truncated.Space ≠ 𝔠 :=
  (size_lt h).ne

/-- Under CH the tips give a closed discrete subset of size continuum. -/
theorem large_tips (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ E : Set truncated.Space, IsClosed E ∧ IsDiscrete E ∧ 𝔠 ≤ #E :=
  truncated.continuum_tips (h.trans mk_index.symm).le

/-- Otherwise even the whole space is too small. -/
theorem no_large_set (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) :
    ¬∃ E : Set truncated.Space, IsClosed E ∧ IsDiscrete E ∧ 𝔠 ≤ #E :=
  fun ⟨E, _, _, he⟩ ↦ (size_lt h).not_ge (he.trans (mk_set_le E))

/-- Each compact column is a closed countable metrizable subspace. -/
theorem Data.columns {I : Type} (A : Data I) (n : ℕ) :
    Countable (Cube n) ∧ CompactSpace (Cube n) ∧ MetrizableSpace (Cube n) ∧
      ZeroDimensionalSpace (Cube n) ∧ IsClosedEmbedding (Data.Space.base n : Cube n → A.Space) :=
  ⟨inferInstance, compact_cube n, metrizable_cube n, clopen_cube n, A.isClosedEmbedding_base n⟩

/-- The sequence and its limit form a compact open set. -/
theorem Data.sequences {I : Type} (A : Data I) (i : I) :
    Filter.Tendsto (Data.Space.term i : ℕ → A.Space) Filter.atTop (𝓝 (Data.Space.tip i)) ∧
      IsCompact (A.tail i 0) ∧ IsOpen (A.tail i 0) :=
  ⟨A.tendsto_term i, A.compact_tail i, A.isOpen_tail i 0⟩

/-- Finite selections give countable closed discrete sets. -/
theorem Data.finiteSelections {I : Type} (A : Data I) {D : ∀ n, Set (Cube n)}
    (h : ∀ n, (D n).Finite) :
    (A.portions D).Countable ∧ IsClosed (A.portions D) ∧ IsDiscrete (A.portions D) :=
  ⟨countable_iUnion fun n ↦ (h n).countable.image _,
    A.isClosed_portions (fun n ↦ (h n).isClosed), A.isDiscrete_portions h⟩

/-- The compact family admits disjoint open expansions exactly for bounded heights. -/
theorem Data.compactExpansions {I : Type} (A : Data I) :
    (∀ j, IsCompact (A.family j)) ∧ IsDiscreteFamily A.family ∧ (A.ExpandsFamily ↔ A.Bounded) :=
  ⟨A.compact_family, A.discrete_family, A.expandsFamily_iff⟩

/-- Countable bands suffice for metrizability, in particular when high levels are finite. -/
theorem Data.countableBands_profile {I : Type} (A : Data I) :
    (A.FiniteLevels → A.CountableBands) ∧ (A.CountableBands → A.Bounded) :=
  ⟨Data.FiniteLevels.countableBands, Data.CountableBands.bounded⟩

/-- The columns of the truncated list separate finite selections but not arbitrary
compact selections when the dominating number is ℵ₁. -/
theorem separation_example (h : dominatingNumber = ℵ₁) :
    Develop.Moore truncated.Space ∧
    (∃ D : ℕ → Set truncated.Space,
      (∀ k, IsClosed (D k) ∧ IsDiscrete (D k)) ∧ ⋃ k, D k = Set.univ) ∧
    CollectionwiseHausdorffSpace truncated.Space ∧ truncated.PropertyD ∧
    ¬PseudonormalSpace truncated.Space ∧ ¬NormalSpace truncated.Space ∧
    ¬MetrizableSpace truncated.Space ∧ ¬CountablyParacompactSpace truncated.Space ∧
    (∀ j, IsCompact (truncated.family j)) ∧ IsDiscreteFamily truncated.family ∧
    ¬truncated.ExpandsFamily :=
  ⟨truncated.moore, truncated.sigma_closed_discrete,
    (prefix_dominating h).1.collectionwiseHausdorff, truncated.propertyD_iff.mpr
      (prefix_dominating h).1, not_pseudonormal h, not_normal h, not_metrizable h,
    not_countablyParacompact h, truncated.compact_family, truncated.discrete_family,
    mt truncated.expandsFamily_iff.mp (prefix_dominating h).2⟩

end TopologyByExample.ColumnSequences
