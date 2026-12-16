/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletedOrdinalFunctions
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.StoneCechUniversal

/-!
# `TopologyByExample.Spaces.DeletedOrdinalProperties`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.DeletedOrdinalCompactification
section _Consolidated_001

/-!
# The Stone–Čech compactification of the deleted ordinal square

All continuous maps to compact Hausdorff spaces extend over the missing corner.
Consequently the full ordinal square, with its given inclusion of the deleted
square, is the Stone–Čech compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology unitInterval
namespace TopologyByExample.DeletedOrdinalSquare

/-- The inclusion of the deleted square has dense image. -/
theorem denseRange_val : DenseRange (Subtype.val : DeletedOrdinalSquare → Compactification) := by
  intro p
  by_cases hp : p = (⊤, ⊤)
  · exact hp ▸ corner_mem_closure
  · exact subset_closure ⟨⟨p, hp⟩, rfl⟩

/-- The inclusion of the deleted square is a dense inducing map. -/
theorem isDenseInducing_val :
    IsDenseInducing (Subtype.val : DeletedOrdinalSquare → Compactification) :=
  ⟨IsInducing.subtypeVal, denseRange_val⟩

/-- Both coordinates exceed any prescribed countable bound near the missing corner. -/
theorem tail_mem_comap (a : OmegaOne) :
    {p : DeletedOrdinalSquare | (a : WithTop OmegaOne) ≤ p.val.1 ∧
      (a : WithTop OmegaOne) ≤ p.val.2} ∈
        comap Subtype.val (𝓝 ((⊤, ⊤) : Compactification)) := by
  apply mem_of_superset (preimage_mem_comap
    ((isOpen_lt continuous_const continuous_fst).inter
      (isOpen_lt continuous_const continuous_snd) |>.mem_nhds
        (show (a : WithTop OmegaOne) < ⊤ ∧ (a : WithTop OmegaOne) < ⊤ from
          ⟨WithTop.coe_lt_top a, WithTop.coe_lt_top a⟩)))
  intro p hp
  exact ⟨hp.1.le, hp.2.le⟩

/-- A continuous map to a compact Hausdorff space has a limit at the missing corner. -/
theorem exists_tendsto_corner {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {f : DeletedOrdinalSquare → Y} (hf : Continuous f) :
    ∃ y, Tendsto f (comap Subtype.val (𝓝 ((⊤, ⊤) : Compactification))) (𝓝 y) := by
  obtain ⟨y, hy⟩ := OmegaOnePlusOne.exists_tendsto_atTop (hf.comp continuous_diagonal)
  refine ⟨y, fun U hU ↦ ?_⟩
  obtain ⟨V, hVU, hVo, hyV⟩ := mem_nhds_iff.mp hU
  obtain ⟨g, hg, hgy, hgV⟩ :=
    CompletelyRegularSpace.completely_regular y Vᶜ hVo.isClosed_compl (by simpa using hyV)
  obtain ⟨a, ha⟩ := exists_forall_tail_eq (hg.comp hf)
  have hg0 : g (f (diagonal a)) = 0 := by
    have he : ∀ᶠ b : OmegaOne in atTop, g (f (diagonal b)) = g (f (diagonal a)) :=
      (eventually_ge_atTop a).mono fun b hb ↦
        ha (diagonal b) (WithTop.coe_le_coe.mpr hb) (WithTop.coe_le_coe.mpr hb)
    have ht := (hg.tendsto y).comp hy
    rw [hgy] at ht
    exact tendsto_nhds_unique (tendsto_const_nhds.congr' (he.mono fun _ h ↦ h.symm)) ht
  apply mem_of_superset (tail_mem_comap a)
  intro p hp
  apply hVU
  by_contra hnot
  have hp0 : g (f p) = 0 := (ha p hp.1 hp.2).trans hg0
  have hp1 : g (f p) = 1 := hgV hnot
  exact zero_ne_one (hp0.symm.trans hp1)

/-- Every continuous map from the deleted square to a compact Hausdorff space extends
continuously to the whole ordinal square. -/
theorem exists_continuous_extension {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    [T2Space Y] {f : DeletedOrdinalSquare → Y} (hf : Continuous f) :
    ∃ g : Compactification → Y, Continuous g ∧
      g ∘ (Subtype.val : DeletedOrdinalSquare → Compactification) = f := by
  refine ⟨isDenseInducing_val.extend f, isDenseInducing_val.continuous_extend ?_, ?_⟩
  · intro p
    by_cases hp : p = (⊤, ⊤)
    · subst p
      exact exists_tendsto_corner hf
    · refine ⟨f ⟨p, hp⟩, ?_⟩
      have he := isDenseInducing_val.nhds_eq_comap (⟨p, hp⟩ : DeletedOrdinalSquare)
      rw [← he]
      exact hf.tendsto _
  · funext p
    exact isDenseInducing_val.extend_eq hf p

/-- The whole ordinal square is the Stone–Čech compactification, uniquely by a
homeomorphism preserving every point of the deleted square. -/
theorem existsUnique_homeomorph_stoneCech :
    ∃! h : StoneCech DeletedOrdinalSquare ≃ₜ Compactification,
      h ∘ stoneCechUnit = (Subtype.val : DeletedOrdinalSquare → Compactification) := by
  exact StoneCechConstruction.existsUnique_homeomorph continuous_subtypeVal denseRange_val
    (exists_continuous_extension continuous_stoneCechUnit)

end TopologyByExample.DeletedOrdinalSquare

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.DeletedOrdinalProperties
section _Consolidated_002

/-!
# Properties of the deleted ordinal square

The square is sequentially compact, scattered and zero-dimensional, but not
first countable, metacompact or extremally disconnected. Its cardinality is
the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology Cardinal
namespace TopologyByExample.DeletedOrdinalSquare

/-- The deleted square is totally separated. -/
instance : TotallySeparatedSpace DeletedOrdinalSquare := by
  let : TotallySeparatedSpace (WithTop OmegaOne) := totallySeparatedSpace_of_wellFoundedLT
  exact totallySeparatedSpace_of_injective continuous_subtypeVal Subtype.val_injective

/-- The deleted square is zero-dimensional. -/
instance : ZeroDimensionalSpace DeletedOrdinalSquare := inferInstance

/-- The deleted square is scattered. -/
theorem scatteredSpace : ScatteredSpace DeletedOrdinalSquare := by
  let : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  let : ScatteredSpace (WithTop OmegaOne) :=
    .of_injective OmegaOnePlusOne.homeomorphWithTop.symm.injective
      OmegaOnePlusOne.homeomorphWithTop.symm.continuous
  exact .of_injective Subtype.val_injective continuous_subtypeVal

/-- A converging subsequence in the compact square stays in a bounded strip and
therefore avoids the missing corner. -/
instance : SeqCompactSpace DeletedOrdinalSquare := by
  let : SeqCompactSpace (WithTop OmegaOne) :=
    seqCompactSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨a, ha⟩ := exists_strip_of_countable (countable_range x)
  obtain ⟨p, -, φ, hφ, hp⟩ := isSeqCompact_univ
    (x := fun n ↦ (x n).val) (fun _ ↦ mem_univ _)
  have hpK : p ∈ strip a := (isClosed_strip a).mem_of_tendsto hp
    (Eventually.of_forall fun n ↦ ha (mem_range_self (φ n)))
  obtain ⟨q, rfl⟩ := strip_subset_range a hpK
  exact ⟨q, mem_univ _, φ, hφ, tendsto_subtype_rng.mpr hp⟩

/-- A full closed ordinal interval embeds as the row with second coordinate zero. -/
theorem isClosedEmbedding_right_bot :
    IsClosedEmbedding (fun a : WithTop OmegaOne ↦ right a ⊥) := by
  apply (continuous_right.comp (continuous_id.prodMk continuous_const)).isClosedEmbedding
  intro a b h
  exact congrArg (fun p : DeletedOrdinalSquare ↦ p.val.1) h

/-- The deleted square is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology DeletedOrdinalSquare := by
  intro h
  let : FirstCountableTopology (WithTop OmegaOne) :=
    isClosedEmbedding_right_bot.isEmbedding.firstCountableTopology
  let : FirstCountableTopology (OnePoint OmegaOne) :=
    OmegaOnePlusOne.homeomorphWithTop.isEmbedding.firstCountableTopology
  exact OmegaOnePlusOne.not_firstCountableTopology inferInstance

/-- The deleted square does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set DeletedOrdinalSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have hW := not_countableChainCondition_of_isOpenEmbedding
    (WithTop.isOpenEmbedding_coe (ι := OmegaOne)) OmegaOne.not_countableChainCondition
  exact not_countableChainCondition_of_surjective
    (continuous_fst.comp continuous_subtypeVal) (fun a ↦ ⟨right a ⊥, rfl⟩) hW

/-- A metacompact countably compact space would be compact, so the deleted square
is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace DeletedOrdinalSquare := by
  intro h
  exact not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

/-- Sequential compactness and noncompactness rule out sequential discreteness. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace DeletedOrdinalSquare := by
  intro h
  let : Finite DeletedOrdinalSquare := SequentiallyDiscreteSpace.finite
  exact not_compactSpace inferInstance

/-- The deleted square is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected DeletedOrdinalSquare := by
  intro h
  exact not_sequentiallyDiscreteSpace SequentiallyDiscreteSpace.of_extremallyDisconnected

/-- The deleted square has cardinality the first uncountable cardinal. -/
theorem cardinality : #DeletedOrdinalSquare = aleph 1 := by
  have hW : #(WithTop OmegaOne) = aleph 1 := by
    change #(Option OmegaOne) = _
    rw [mk_option, OrdinalCardinalities.omegaOne]
    exact add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))
  apply le_antisymm
  · apply (mk_set_le _).trans_eq
    simp only [mk_prod, hW, lift_id]
    exact mul_eq_self (aleph0_le_aleph _)
  · rw [← OrdinalCardinalities.omegaOne]
    apply mk_le_of_injective (f := diagonal)
    intro a b h
    exact WithTop.coe_injective (congrArg (fun p : DeletedOrdinalSquare ↦ p.val.1) h)

/-- Under CH the deleted square has continuum cardinality. -/
theorem cardinalityContinuum_of_ch (h : continuum.{0} = aleph 1) :
    CardinalityContinuum DeletedOrdinalSquare := OrdinalCardinalities.continuum_of_ch cardinality h

/-- Without CH the deleted square is smaller than the continuum. -/
theorem cardinalityLessThanContinuum_of_not_ch (h : continuum.{0} ≠ aleph 1) :
    CardinalityLessThanContinuum DeletedOrdinalSquare :=
  OrdinalCardinalities.less_of_not_ch cardinality h

/-- Under CH the deleted square is not smaller than the continuum. -/
theorem not_cardinalityLessThanContinuum_of_ch (h : continuum.{0} = aleph 1) :
    ¬CardinalityLessThanContinuum DeletedOrdinalSquare :=
  OrdinalCardinalities.not_less_of_ch cardinality h

/-- Without CH the deleted square does not have continuum cardinality. -/
theorem not_cardinalityContinuum_of_not_ch (h : continuum.{0} ≠ aleph 1) :
    ¬CardinalityContinuum DeletedOrdinalSquare :=
  OrdinalCardinalities.not_continuum_of_not_ch cardinality h

/-- The deleted square satisfies the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum : CardinalityAtMostTwoToContinuum DeletedOrdinalSquare :=
  OrdinalCardinalities.atMost cardinality

end TopologyByExample.DeletedOrdinalSquare

end
end _Consolidated_002
