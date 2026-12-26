/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Spread
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Limits
import TopologyByExample.OpenProblems.Resolved.CccIncidence.Quotient
public import TopologyByExample.Theorems.LeafBundle022
import all TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
import TopologyByExample.Theorems.CountableChainCondition

/-!
# A reduction to triangular arrays in the cube

Use one Urysohn coordinate per point of a right-separated sequence. This
preserves the obstruction to hereditary Lindelöfness and makes row escape
applicable. The remaining selection principle is a special case of Balogh's
Σ as used by Dow and Tall in *Normality versus paracompactness in locally
compact spaces*, §5. The sets where the i-th coordinate exceeds 1/2
cover the rows and their closures contain only countably many rows.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal Topology TopologicalSpace Function

namespace TopologyByExample.CompactHausdorff

open Cardinals Cardinals.Standard

/-- A bounded triangular array with countably tight row closure in the
product topology admits an uncountable discrete selection of rows. -/
@[expose] public def Selection : Prop :=
  ∀ r : OmegaOne → (OmegaOne → ℝ), (∀ i, r i i = 1) →
    (∀ i j, i < j → r j i = 0) → (∀ i j, r i j ∈ Icc (0 : ℝ) 1) →
    CountablyTightSpace (closure (range r)) →
    ∃ A : Set OmegaOne, ¬ A.Countable ∧ IsDiscrete (r '' A)

private theorem countable_image_indices {Y : Type} [TopologicalSpace Y] {K : Set Y}
    [CountableSpread K] {r : OmegaOne → Y} (hi : Injective r)
    (hs : range r ⊆ K) {A : Set OmegaOne} (hd : IsDiscrete (r '' A)) : A.Countable := by
  have hc := CountableSpread.out _ (hd.preimage
    (continuous_subtypeVal (p := fun y ↦ y ∈ K)).continuousOn Subtype.val_injective)
  refine (((hc.image (Subtype.val : K → Y)).preimage hi)).mono ?_
  intro a ha
  exact ⟨⟨r a, hs (mem_range_self a)⟩, mem_image_of_mem r ha, rfl⟩

private theorem no_triangular_rows (h : Selection) {K : Set (OmegaOne → ℝ)}
    (hk : IsCompact K) [CountableSpread K] (r : OmegaOne → OmegaOne → ℝ)
    (hs : range r ⊆ K) (h1 : ∀ i, r i i = 1) (h0 : ∀ i j, i < j → r j i = 0)
    (hb : ∀ i j, r i j ∈ Icc (0 : ℝ) 1) : False := by
  have hsub := closure_minimal hs hk.isClosed
  have : CompactSpace (closure (range r)) :=
    isCompact_iff_compactSpace.mp (hk.of_isClosed_subset isClosed_closure hsub)
  have : CountableSpread (closure (range r)) :=
    countableSpread_of_embedding (IsEmbedding.inclusion hsub)
  obtain ⟨A, hu, hd⟩ := h r h1 h0 hb CountableSpread.tight
  refine hu (countable_image_indices ?_ hs hd)
  have hne (i j) (hlt : i < j) : r i ≠ r j := by
    intro he
    exact one_ne_zero ((h1 i).symm.trans ((congrFun he i).trans (h0 i j hlt)))
  intro i j he
  exact le_antisymm (le_of_not_gt fun hgt ↦ hne j i hgt he.symm)
    (le_of_not_gt fun hgt ↦ hne i j hgt he)

private theorem spread_range {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CountableSpread X] {f : X → Y} (hf : Continuous f) : CountableSpread (range f) := by
  constructor
  intro D hd
  choose t ht using fun i : D ↦ rangeFactorization_surjective (f := f) i.val
  choose U hu he using fun i : D ↦
    isDiscrete_iff_forall_mem_exists_isOpen.mp hd i.val i.property
  refine countable_coe_iff.mp (CountableSpread.countable_index t
    (fun i ↦ rangeFactorization f ⁻¹' U i) (fun i ↦ (hu i).preimage hf.rangeFactorization) ?_)
  intro i j
  rw [mem_preimage, ht]
  have h : j.val ∈ U i ↔ j.val = i.val := by
    rw [← mem_singleton_iff, ← he]
    exact ⟨fun hj ↦ ⟨hj, j.property⟩, And.left⟩
  exact h.trans ⟨fun e ↦ (Subtype.ext e).symm, fun e ↦ congrArg Subtype.val e.symm⟩

private theorem project_rows {X : Type} [TopologicalSpace X] [T4Space X]
    {x : OmegaOne → X} {U : OmegaOne → Set X}
    (ho : ∀ i, IsOpen (U i) ∧ x i ∈ U i) (ht : ∀ i j, i < j → x j ∉ U i) :
    ∃ q : X → OmegaOne → ℝ, Continuous q ∧ (∀ i, q (x i) i = 1) ∧
      (∀ i j, i < j → q (x j) i = 0) ∧ ∀ i j, q (x i) j ∈ Icc (0 : ℝ) 1 := by
  choose φ h0 h1 hb using fun i ↦ exists_continuous_zero_one_of_isClosed
    (ho i).1.isClosed_compl (isClosed_singleton (x := x i))
    (disjoint_singleton_right.mpr (not_not.mpr (ho i).2))
  exact ⟨fun y i ↦ φ i y, continuous_pi fun i ↦ (φ i).continuous,
    fun i ↦ h1 i (mem_singleton (x i)), fun i j hij ↦ h0 i (ht i j hij),
    fun i j ↦ hb j (x i)⟩

/-- The triangular-array instance of Σ already gives the purely set-theoretic
principle for pairs of subsets of ω₁. -/
public theorem Selection.farPairs (hs : Selection) : FarPairs.Principle := by
  apply FarPairs.of_no_right_separation
  intro X _ _ _ _ x U ho ht
  obtain ⟨q, hq, h1, h0, hb⟩ := project_rows ho ht
  have := spread_range hq
  exact no_triangular_rows hs (isCompact_range hq) (q ∘ x) (range_comp_subset_range _ _)
    h1 h0 hb

/-- Row escape and separated filter bases imply hereditary Lindelöfness for
compact ccc completely normal Hausdorff spaces of any weight. -/
public theorem hereditarilyLindelof_of_rowEscape_selection {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CompletelyNormalSpace X] (hr : RowEscape)
    (hp : FarPairs.Principle)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : HereditarilyLindelofSpace X := by
  classical
  by_contra hn
  obtain ⟨x, U, ho, hright⟩ := exists_rightSeparated_of_not_hereditarilyLindelof hn
  obtain ⟨q, hq, h1, h0, -⟩ := project_rows ho hright
  have : CompactSpace (range q) := isCompact_iff_compactSpace.mp (isCompact_range hq)
  have : CompletelyNormalSpace (range q) :=
    completelyNormalSpace_of_isClosedMap_surjective hq.rangeFactorization
      hq.rangeFactorization.isClosedMap rangeFactorization_surjective
  have hw : weight (range q) ≤ ℵ₁ :=
    (weight_subtype_le _).trans (weight_power_le mk_omegaOne.le
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le))
  have : CountableSpread (range q) := countableSpread_of_rowEscape hr hw
    (ccc_of_continuous_surjective hq.rangeFactorization rangeFactorization_surjective hccc)
  let V (i : OmegaOne) := {y : range q | y.val i ≠ 0}
  refine FarPairs.no_right_separation hp (x := rangeFactorization q ∘ x) (V := V) ?_ ?_
  · intro i
    exact ⟨isOpen_ne_fun ((continuous_apply i).comp continuous_subtypeVal) continuous_const,
      ne_of_eq_of_ne (h1 i) one_ne_zero⟩
  · exact fun i j hij h ↦ h (h0 i j hij)

end TopologyByExample.CompactHausdorff
