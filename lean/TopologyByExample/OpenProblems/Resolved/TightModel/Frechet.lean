/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Small
import all TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.LeafBundle022

/-!
# From countable tightness to the Fréchet property

Project a right-separated sequence to a small compactum and use the discrete-subspace
principle there. The projection argument is adapted from CccIncidence.Projection by Deklan
Webster. Row escape gives countable spread by the argument of Dow and Tall. The
stationary P-ideal principle applied in the image rules out the projected sequence.
Finally apply hereditary Lindelöfness to the closure of a countable witness.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

open Cardinals Cardinals.Standard CardinalCharacteristics

local notation "J" => TopologyByExample.OmegaOne

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [CompletelyNormalSpace X]

/-- A completely normal compact Hausdorff space with the countable chain condition
is hereditarily Lindelöf under the small-space hypotheses. -/
theorem lindelof_of_small (hr : RowEscape) (hp : P22) (hd : SmallPPI)
    (hb : ℵ₁ < boundingNumber) (hs : ℵ₁ < splittingNumber)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : HereditarilyLindelofSpace X := by
  classical
  by_contra hn
  obtain ⟨x, U, ho, hright⟩ := exists_rightSeparated_of_not_hereditarilyLindelof hn
  choose φ h0 h1 _ using fun i ↦ exists_continuous_zero_one_of_isClosed
    (ho i).1.isClosed_compl (isClosed_singleton (x := x i))
    (disjoint_singleton_right.mpr (not_not.mpr (ho i).2))
  let q (y : X) (i : J) := φ i y
  have hq : Continuous q := continuous_pi fun i ↦ (φ i).continuous
  have hk := isCompact_range hq
  have : CompactSpace (range q) := isCompact_iff_compactSpace.mp hk
  have : CompletelyNormalSpace (range q) :=
    completelyNormalSpace_of_isClosedMap_surjective hq.rangeFactorization
      hq.rangeFactorization.isClosedMap rangeFactorization_surjective
  have hw : weight (range q) ≤ ℵ₁ :=
    (weight_subtype_le _).trans (weight_power_le mk_omegaOne.le
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le))
  have : CountableSpread (range q) := countableSpread_of_rowEscape hr hw
    (ccc_of_continuous_surjective hq.rangeFactorization rangeFactorization_surjective hccc)
  have := sequential_small hd hs hw
  have : FrechetUrysohnSpace (range q) :=
    compact_t2_completelyNormal_sequential_frechetUrysohn
  let y := rangeFactorization q ∘ x
  let V (i : J) := {z : range q | 0 < z.val i}
  have hV (i : J) : y i ∈ V i := by
    change 0 < φ i (x i)
    rw [h1 i (mem_singleton (x i))]
    exact zero_lt_one
  have hright' (i j : J) (h : i < j) : y j ∉ V i := by
    change ¬ 0 < φ i (x j)
    rw [h0 i (hright i j h)]
    exact lt_irrefl _
  have hy : Injective y := by
    intro i j h
    exact le_antisymm (le_of_not_gt fun hlt ↦ hright' _ _ hlt (h.symm ▸ hV j))
      (le_of_not_gt fun hlt ↦ hright' _ _ hlt (h ▸ hV i))
  obtain ⟨r⟩ : Nonempty (Idx ≃ J) := Cardinal.eq.mp (card_index.trans mk_omegaOne.symm)
  have hc (i : J) : Continuous fun z : range q ↦ z.val i :=
    (continuous_apply i).comp continuous_subtypeVal
  refine no_rows hp hb mk_omegaOne.le (y ∘ r) (hy.comp r.injective) V
    (fun i ↦ isOpen_lt continuous_const (hc i)) (fun i ↦ lindelof_pos (hc i))
    (fun a ↦ mem_iUnion.mpr ⟨r a, hV (r a)⟩) ?_
  intro i
  refine (((TopologyByExample.OmegaOne.countable_Iic i).preimage r.injective)).mono ?_
  exact fun a ha ↦ le_of_not_gt fun h ↦ hright' i (r a) h ha

/-- Countable tightness reduces the problem to the closures of countable sets. -/
theorem frechet_of_small [ht : CountablyTightSpace X] (hr : RowEscape) (hp : P22)
    (hd : SmallPPI) (hb : ℵ₁ < boundingNumber) (hs : ℵ₁ < splittingNumber) :
    FrechetUrysohnSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨B, hba, hB, hxB⟩ := ht.out _ x hx
  let K := closure B
  let e := (Subtype.val : K → X)
  let D := e ⁻¹' B
  have hD : e '' D = B :=
    Subset.antisymm (image_preimage_subset _ _) fun b h ↦ ⟨⟨b, subset_closure h⟩, h, rfl⟩
  have hdense : Dense D := by
    intro z
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, hD]
    exact z.property
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : SeparableSpace K := ⟨D, hB.preimage Subtype.val_injective, hdense⟩
  have : HereditarilyLindelofSpace K := by
    apply lindelof_of_small hr hp hd hb hs
    intro S ho hdis
    have hpair : Pairwise (Disjoint on (Subtype.val : S → Set K)) :=
      fun a b h ↦ hdis a.property b.property (fun he ↦ h (Subtype.ext he))
    exact countable_coe_iff.mp (hpair.countable_of_isOpen_disjoint
      (fun i ↦ (ho i.val i.property).1) (fun i ↦ (ho i.val i.property).2))
  have : HereditarilyParacompactSpace K :=
    hereditarilyLindelof_regular_hereditarilyParacompact
  have : FrechetUrysohnSpace K := compact_t2_hereditarilyParacompact_frechetUrysohn
  obtain ⟨z, hz, ht⟩ := mem_closure_iff_seq_limit.mp (hdense (⟨x, hxB⟩ : K))
  exact ⟨e ∘ z, fun n ↦ hba (hz n), (continuous_subtypeVal.tendsto _).comp ht⟩

end TopologyByExample.TightReflection
