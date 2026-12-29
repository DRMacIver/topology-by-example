/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.NonUrysohn
public import TopologyByExample.Theorems.BiconnectedBridgeParacompact
public import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.OnePointTransfers
import Mathlib.Topology.Baire.Lemmas

/-!
# Paracompactness, cardinality and category of ultrafilter bridge trees

This file settles paracompactness on the existing normal bridge trees (`Point`, `Plank`) and adds
the three remaining Hausdorff normal bridge-tree profiles needed for the 30-property classification
in ZFC:

* `ClosedOrdinal` (`BiconnectedBridgeTree (OnePoint OmegaOne)`): $T_5^*$, not $T_6^*$, paracompact.
* `BingH` (`BiconnectedBridgeTree BingExampleH.Space`): $T_6^*$, not metrizable, not paracompact.
* `PlankOrdinal` (`BiconnectedBridgeTree (CompactPlank ⊕ OmegaOne)`): $T_4^*$, not $T_5^*$,
  not paracompact.

The children of a single node give disjoint open descendant sets, and a choice of one
grandchild below each child gives a closed discrete set of cardinality continuum. The
whole tree is meagre. For a totally disconnected seed the countably many apexes form
a dispersion set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
The shared bounds were factored out of proofs by Gemini and Antigravity (Google's AI models)
by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.BridgeProfiles

attribute [local instance] BiconnectedBridgeTree.t1Space BiconnectedBridgeTree.regularSpace
  BiconnectedBridgeTree.biconnectedSpace BiconnectedBridgeTree.functionallyHausdorffSpace
  BiconnectedBridgeTree.completelyRegularSpace BiconnectedBridgeTree.normalSpace
  BiconnectedBridgeTree.completelyNormalSpace BiconnectedBridgeTree.countablyMetacompactSpace

private theorem not_paracompactSpace_omegaOne : ¬ParacompactSpace OmegaOne := fun _ ↦
  OmegaOne.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

private theorem not_paracompactSpace_bingH : ¬ParacompactSpace BingExampleH.Space := fun _ ↦
  BingExampleH.not_metacompactSpace inferInstance

attribute [local instance 100] OnePointTransfers.totallySeparatedSpace

private instance : TotallyDisconnectedSpace BingExampleH.Space := inferInstance

private instance : CompletelyNormalSpace (OnePoint OmegaOne) :=
  (Homeomorph.completelyNormalSpace_iff OmegaOnePlusOne.homeomorphWithTop).mpr inferInstance

private instance : CountablyMetacompactSpace BingExampleH.Space :=
  countablyMetacompactSpace_of_closed_gdelta fun _ hs ↦ PerfectlyNormalSpace.closed_gdelta hs

/-! ### Paracompactness on existing bridge trees -/

/-- The bridge tree over a point is paracompact. -/
theorem Point.paracompactSpace : ParacompactSpace Point :=
  BiconnectedBridgeTree.paracompactSpace

/-- The bridge tree over the compact Tychonoff plank is paracompact. -/
theorem Plank.paracompactSpace : ParacompactSpace Plank :=
  BiconnectedBridgeTree.paracompactSpace

/-! ### Bridge tree over `[0, ω₁]` -/

/-- The bridge tree over the closed ordinal space `[0, ω₁]`. -/
abbrev ClosedOrdinal := BiconnectedBridgeTree (OnePoint OmegaOne)

namespace ClosedOrdinal

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space ClosedOrdinal :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace ClosedOrdinal :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint ClosedOrdinal :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace ClosedOrdinal :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is hereditarily normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace ClosedOrdinal :=
  inferInstance

/-- The open subspace `ω₁` of `[0, ω₁]` obstructs perfect normality. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace ClosedOrdinal := by
  intro _
  have h1 : PerfectlyNormalSpace (OnePoint OmegaOne) :=
    (BiconnectedBridgeTree.isClosedEmbedding_base
      (B := OnePoint OmegaOne)).isInducing.perfectlyNormalSpace
  have h2 : PerfectlyNormalSpace OmegaOne :=
    (OnePoint.isOpenEmbedding_coe (X := OmegaOne)).isInducing.perfectlyNormalSpace
  exact OmegaOne.not_perfectlyNormalSpace h2

/-- Every countable open cover has a point-finite open refinement. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace ClosedOrdinal :=
  inferInstance

/-- The compact seed `[0, ω₁]` yields a paracompact bridge tree. -/
theorem paracompactSpace : ParacompactSpace ClosedOrdinal :=
  BiconnectedBridgeTree.paracompactSpace

end ClosedOrdinal

/-! ### Bridge tree over Bing's Example H -/

/-- The bridge tree over Bing's Example H. -/
abbrev BingH := BiconnectedBridgeTree BingExampleH.Space

namespace BingH

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space BingH :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace BingH :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint BingH :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace BingH :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace BingH :=
  ⟨fun {_} hs ↦ BiconnectedBridgeTree.closed_gdelta hs⟩

/-- The embedded bridge obstructs metrizability. -/
theorem not_metrizableSpace : ¬MetrizableSpace BingH :=
  BiconnectedBridgeTree.not_metrizableSpace

/-- Every countable open cover has a point-finite open refinement. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace BingH :=
  inferInstance

/-- The closed copy of Bing's Example H obstructs paracompactness. -/
theorem not_paracompactSpace : ¬ParacompactSpace BingH :=
  BiconnectedBridgeTree.not_paracompactSpace_of_not not_paracompactSpace_bingH

end BingH

/-! ### Bridge tree over the Tychonoff plank plus `ω₁` -/

/-- The bridge tree over the disjoint sum of the compact Tychonoff plank and `ω₁`. -/
abbrev PlankOrdinal := BiconnectedBridgeTree ((OnePoint OmegaOne × OnePoint ℕ) ⊕ OmegaOne)

namespace PlankOrdinal

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space PlankOrdinal :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace PlankOrdinal :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint PlankOrdinal :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace PlankOrdinal :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is normal. -/
theorem normalSpace : NormalSpace PlankOrdinal :=
  inferInstance

/-- The compact plank summand contains a nonnormal subspace. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace PlankOrdinal := by
  intro _
  have h := (BiconnectedBridgeTree.isClosedEmbedding_base
    (B := (OnePoint OmegaOne × OnePoint ℕ) ⊕ OmegaOne)).comp IsClosedEmbedding.inl
  exact TychonoffPlank.not_completelyNormalSpace_onePoint h.isInducing.completelyNormalSpace

/-- Every countable open cover has a point-finite open refinement. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace PlankOrdinal :=
  inferInstance

/-- The closed `ω₁` summand obstructs paracompactness. -/
theorem not_paracompactSpace : ¬ParacompactSpace PlankOrdinal := by
  intro _
  have h := (BiconnectedBridgeTree.isClosedEmbedding_base
    (B := (OnePoint OmegaOne × OnePoint ℕ) ⊕ OmegaOne)).comp IsClosedEmbedding.inr
  exact not_paracompactSpace_omegaOne h.paracompactSpace

end PlankOrdinal

end TopologyByExample.BridgeProfiles

/-! ### Cardinality, category and dispersion -/

open Filter Cardinal
open TopologyByExample.BiconnectedBridge TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type*}

/-- The foot of row `n` is an ordinary point. -/
def ordFoot (n : ℕ) : BiconnectedBridge.Ord :=
  ⟨slice n p,
    fun h ↦ UltrafilterNat.ofNat_ne_infty n
      (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.2) h),
    fun _ h ↦ p_ne_q (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h)⟩

/-- The foot of the first row. -/
def ordZero : BiconnectedBridge.Ord := ordFoot 0

/-- The ordinary part of a bridge has size continuum. -/
theorem mk_ord_eq_continuum : #BiconnectedBridge.Ord = 𝔠 := by
  apply le_antisymm
  · have hZ : #BiconnectedBridge.Z ≤ 𝔠 :=
      (mk_set_le _).trans_eq (by simp only [mk_prod, lift_id, mk_real, continuum_mul_self])
    have hU : #UltrafilterNat ≤ ℵ₀ := by
      let f : UltrafilterNat → Option ℕ
        | .infty => none
        | .ofNat n => some n
      have hf : Function.Injective f := by
        intro x y h
        cases x with
        | infty => cases y with | infty => rfl | ofNat _ => cases h
        | ofNat m =>
          cases y with
          | infty => cases h
          | ofNat n => exact congrArg _ (Option.some.inj h)
      exact (mk_le_of_injective hf).trans
        (by rw [mk_option, mk_nat, add_eq_left le_rfl one_le_aleph0])
    have hS : #BiconnectedBridge.Space ≤ 𝔠 := by
      refine (mk_subtype_le _).trans ?_
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' hZ (hU.trans aleph0_le_continuum)).trans_eq continuum_mul_self
    exact (mk_subtype_le _).trans hS
  · obtain ⟨c, hc, hce, _⟩ := KnasterKuratowski.exists_not_mem_endpoints zero_mem_cantorSet one_pos
    let H : Set ℝ := Ioo (0 : ℝ) (1 / 2) \ range ((↑) : ℚ → ℝ)
    have hH : #H = 𝔠 := by
      dsimp only [H]
      have hi : (Ioo (0 : ℝ) (1 / 2)).Infinite := aleph0_le_mk_set.1 (by
        rw [mk_Ioo_real (by norm_num : (0 : ℝ) < 1 / 2)]
        exact aleph0_le_continuum)
      rw [mk_sdiff_eq_left hi]
      · exact mk_Ioo_real (by norm_num)
      · rw [mk_Ioo_real (by norm_num : (0 : ℝ) < 1 / 2)]
        exact (le_aleph0_iff_set_countable.2 (countable_range _)).trans_lt aleph0_lt_continuum
    let mkZ (y : H) : BiconnectedBridge.Z :=
      ⟨(c, y.val), hc, Ioo_subset_Ico_self y.property.1, iff_of_false hce y.property.2⟩
    let f (y : H) : BiconnectedBridge.Ord :=
      ⟨slice 0 (mkZ y),
        fun h ↦ UltrafilterNat.ofNat_ne_infty 0
          (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.2) h),
        fun n h ↦ by
          have h1 : mkZ y = q := congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h
          have h2 : c = KnasterKuratowski.someEndpoint :=
            congrArg (fun z : BiconnectedBridge.Z ↦ z.val.1) h1
          exact hce (h2 ▸ KnasterKuratowski.someEndpoint_mem)⟩
    have hf : Function.Injective f := fun y z h ↦
      Subtype.ext (congrArg (fun u : BiconnectedBridge.Ord ↦ u.val.val.1.val.2) h)
    exact hH ▸ mk_le_of_injective hf

/-- Ordinary points already form an uncountable set. -/
theorem not_countable_ord : ¬Countable BiconnectedBridge.Ord := by
  intro h
  exact not_le_of_gt aleph0_lt_continuum (mk_ord_eq_continuum ▸ mk_le_aleph0)

/-! ### Countable dispersion set -/

/-- The countable set of global apexes is a dispersion set whenever the seed is totally
disconnected. -/
theorem hasCountableDispersionSet [TopologicalSpace B] [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (BiconnectedBridgeTree B) where
  exists_set := ⟨range apex, countable_range apex, by
    simpa only [image_univ] using isTotallyDisconnected_compl_apex (B := B) (D := univ) univ_mem⟩

/-! ### Failure of the countable chain condition -/

private def isStrictDesc (w₀ : BiconnectedBridgeTree B) : BiconnectedBridgeTree B → Prop
  | .apex _ => False
  | .base _ => False
  | .child w _ => w = w₀ ∨ isStrictDesc w₀ w

private theorem depth_lt_of_isStrictDesc {w₀ x : BiconnectedBridgeTree B}
    (h : isStrictDesc w₀ x) : w₀.depth < x.depth := by
  induction x with
  | apex _ => exact h.elim
  | base _ => exact h.elim
  | child w _ ih =>
    rcases h with rfl | h'
    · exact Nat.lt_succ_self _
    · exact Nat.lt_succ_of_lt (ih h')

private theorem not_isStrictDesc_self (w₀ : BiconnectedBridgeTree B) :
    ¬isStrictDesc w₀ w₀ := fun h ↦ (Nat.lt_irrefl _) (depth_lt_of_isStrictDesc h)

private theorem isOpen_strictDesc [TopologicalSpace B] (w₀ : BiconnectedBridgeTree B) :
    IsOpen {x : BiconnectedBridgeTree B | isStrictDesc w₀ x} := by
  rw [isOpen_iff]
  refine ⟨by
    have : (base (B := B)) ⁻¹' {x | isStrictDesc w₀ x} = ∅ := by ext b; simp only [
        preimage_ofPred_eq, isStrictDesc, ofPred_false, mem_empty_iff_false]
    rw [this]; exact isOpen_empty, fun w ↦ ?_⟩
  by_cases hw0 : w = w₀
  · subst hw0
    have heq : copy w ⁻¹' {x | isStrictDesc w x} = ({neg} ∪ range topPt)ᶜ := by
      ext y
      rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨u, rfl⟩
      · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_neg, not_isStrictDesc_self,
          singleton_union, mem_compl_iff, mem_insert_iff, mem_range, true_or, not_true_eq_false]
      · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_topPt, isStrictDesc, singleton_union,
          mem_compl_iff, mem_insert_iff, mem_range, exists_apply_eq_apply, or_true,
          not_true_eq_false]
      · refine ⟨fun _ ↦ ?_, fun _ ↦ by rw [mem_preimage, copy_ord]; exact Or.inl rfl⟩
        rintro (h | ⟨n, hn⟩)
        · exact u.property.1 h
        · exact u.property.2 n hn.symm
    rw [heq]
    have htop : IsClosed (range topPt) := by simpa only [image_univ] using isClosed_topPts univ
    exact (isClosed_singleton.union htop).isOpen_compl
  · by_cases hwd : isStrictDesc w₀ w
    · have heq : copy w ⁻¹' {x | isStrictDesc w₀ x} = (range topPt)ᶜ := by
        ext y
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨u, rfl⟩
        · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_neg, hwd, mem_compl_iff, mem_range,
            topPt_ne_neg, exists_const, not_false_eq_true]
        · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_topPt, isStrictDesc, mem_compl_iff,
            mem_range, exists_apply_eq_apply, not_true_eq_false]
        · refine ⟨fun _ ↦ ?_, fun _ ↦ by rw [mem_preimage, copy_ord]; exact Or.inr hwd⟩
          rintro ⟨n, hn⟩
          exact u.property.2 n hn.symm
      rw [heq]
      have htop : IsClosed (range topPt) := by simpa only [image_univ] using isClosed_topPts univ
      exact htop.isOpen_compl
    · have heq : copy w ⁻¹' {x | isStrictDesc w₀ x} = ∅ := by
        ext y
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨u, rfl⟩
        · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_neg, hwd, mem_empty_iff_false]
        · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_topPt, isStrictDesc,
            mem_empty_iff_false]
        · simp only [preimage_ofPred_eq, ne_eq, mem_ofPred_eq, copy_ord, isStrictDesc, hw0, hwd,
            or_self, mem_empty_iff_false]
      rw [heq]
      exact isOpen_empty

private theorem eq_of_isStrictDesc_of_depth_eq {w₁ w₂ x : BiconnectedBridgeTree B}
    (h1 : isStrictDesc w₁ x) (h2 : isStrictDesc w₂ x) (hd : w₁.depth = w₂.depth) :
    w₁ = w₂ := by
  induction x with
  | apex _ => exact h1.elim
  | base _ => exact h1.elim
  | child w _ ih =>
    rcases h1 with rfl | h1'
    · rcases h2 with rfl | h2'
      · rfl
      · exact (Nat.lt_irrefl _ (hd ▸ depth_lt_of_isStrictDesc h2')).elim
    · rcases h2 with rfl | h2'
      · exact (Nat.lt_irrefl _ (hd.symm ▸ depth_lt_of_isStrictDesc h1')).elim
      · exact ih h1' h2'

/-- The strict descendant cones of the continuum-many children of `.apex 0` form an uncountable
pairwise disjoint family of nonempty open sets. -/
theorem not_countableChainCondition [TopologicalSpace B] :
    ¬∀ S : Set (Set (BiconnectedBridgeTree B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let U : BiconnectedBridge.Ord → Set (BiconnectedBridgeTree B) :=
    fun p ↦ {x | isStrictDesc (child (apex 0) p) x}
  have hU_nonempty : ∀ p, (U p).Nonempty := fun p ↦
    ⟨child (child (apex 0) p) ordZero, Or.inl rfl⟩
  have hU_disj : ∀ p q, p ≠ q → Disjoint (U p) (U q) := by
    intro p q hpq
    rw [disjoint_left]
    intro x hxp hxq
    have heq := eq_of_isStrictDesc_of_depth_eq hxp hxq rfl
    exact hpq (child.inj heq).2
  have hU_inj : Function.Injective U := by
    intro p q hpq
    by_contra hne
    obtain ⟨x, hx⟩ := hU_nonempty p
    exact disjoint_left.mp (hU_disj p q hne) hx (hpq ▸ hx)
  have hc : (range U).Countable := hccc (range U)
    (by rintro _ ⟨p, rfl⟩; exact ⟨isOpen_strictDesc _, hU_nonempty p⟩)
    (by rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩ hne; exact hU_disj p q fun hpq ↦ hne (congrArg U hpq))
  have hc' : (univ : Set BiconnectedBridge.Ord).Countable := by
    rw [← preimage_range (f := U)]
    exact hc.preimage hU_inj
  exact not_countable_ord (countable_univ_iff.mp hc')

/-! ### Failure of Lindelöfness -/

/-- The grandchildren `child (child (apex 0) p) ordZero` form an uncountable closed discrete
subset, refuting the Lindelöf property. -/
theorem not_lindelofSpace [TopologicalSpace B] : ¬LindelofSpace (BiconnectedBridgeTree B) := by
  intro hL
  let f : BiconnectedBridge.Ord → BiconnectedBridgeTree B :=
    fun p ↦ child (child (apex 0) p) ordZero
  have hf_inj : Function.Injective f := fun p q h ↦
    (child.inj (child.inj h).1).2
  have hcl_sub : ∀ A ⊆ range f, IsClosed A := by
    intro A hA
    rw [isClosed_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : (base (B := B)) ⁻¹' A = ∅ := by
        ext b; simp only [mem_preimage, mem_empty_iff_false, iff_false]
        intro hb
        obtain ⟨p, hp⟩ := hA hb
        cases hp
      rw [this]; exact isClosed_empty
    · have hfin : (copy w ⁻¹' A).Finite := by
        refine ((Set.finite_singleton neg).union (Set.finite_singleton ordZero.val)).subset ?_
        intro y hy
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨u, rfl⟩
        · exact Or.inl rfl
        · obtain ⟨p, hp⟩ := hA (show apex n ∈ A by simpa only [mem_preimage, copy_topPt] using hy)
          cases hp
        · obtain ⟨p, hp⟩ := hA (show child w u ∈ A by simpa only [mem_preimage, copy_ord] using hy)
          have hu : u = ordZero := (child.inj hp).2.symm
          exact Or.inr (congrArg Subtype.val hu)
      exact hfin.isClosed
  have hcl_range : IsClosed (range f) := hcl_sub _ Subset.rfl
  have hdisc : IsDiscrete (range f) := by
    rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_forall_isClosed]
    intro s
    have hcl1 : IsClosed (Subtype.val '' s : Set (BiconnectedBridgeTree B)) :=
      hcl_sub _ (Subtype.coe_image_subset (range f) s)
    rw [← preimage_image_eq s Subtype.val_injective]
    exact hcl1.preimage continuous_subtypeVal
  have hc : (range f).Countable := hcl_range.isLindelof.countable_of_isDiscrete hdisc
  have hc' : (univ : Set BiconnectedBridge.Ord).Countable := by
    rw [← preimage_range (f := f)]
    exact hc.preimage hf_inj
  exact not_countable_ord (countable_univ_iff.mp hc')

/-- The disjoint open descendant sets also obstruct separability. -/
theorem not_separableSpace [TopologicalSpace B] : ¬SeparableSpace (BiconnectedBridgeTree B) :=
  fun _ ↦ not_countableChainCondition (B := B) fun _ h hd ↦
    hd.countable_of_isOpen (fun s hs ↦ (h s hs).1) (fun s hs ↦ (h s hs).2)

/-! ### Meagreness (failure of second category) -/

private def ordinarySet : Set BiconnectedBridge.Space := ({neg} ∪ range topPt)ᶜ

private theorem isOpen_ordinarySet : IsOpen ordinarySet := by
  have h : IsClosed (range topPt) := by simpa only [image_univ] using isClosed_topPts univ
  exact (isClosed_singleton.union h).isOpen_compl

private def constBand (K : Set BiconnectedBridge.Space) : Set (BiconnectedBridgeTree B) :=
  {x | match x with
    | .child _ p => p.val ∈ K
    | _ => False}

private theorem isClosed_constBand [TopologicalSpace B] {K : Set BiconnectedBridge.Space}
    (hK : IsClosed K) (hKo : K ⊆ ordinarySet) : IsClosed (constBand (B := B) K) := by
  classical
  rw [isClosed_iff]
  refine ⟨isClosed_empty, fun w ↦ ?_⟩
  have heq : copy w ⁻¹' constBand K = K ∪ (if w ∈ constBand K then {neg} else ∅) := by
    ext y
    rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨u, rfl⟩
    · have hn : neg ∉ K := fun hk ↦ (hKo hk) (Or.inl rfl)
      by_cases h : w ∈ constBand K <;> simp [h, hn]
    · have hn : topPt n ∉ K := fun hk ↦ (hKo hk) (Or.inr (mem_range_self n))
      have ha : apex n ∉ constBand (B := B) K := id
      by_cases h : w ∈ constBand K <;> simp [h, hn, ha, topPt_ne_neg]
    · rw [mem_preimage, copy_ord]
      change u.val ∈ K ↔ _
      by_cases h : w ∈ constBand K <;> simp [h, u.property.1]
  rw [heq]
  split <;> first | exact hK.union isClosed_singleton | simpa using hK

/-- Every neighbourhood meets a child outside a prescribed closed trace missing the foot. -/
theorem exists_child_in_open_sdiff [TopologicalSpace B]
    {U : Set (BiconnectedBridgeTree B)} (hU : IsOpen U) {x : BiconnectedBridgeTree B} (hx : x ∈ U)
    {K : Set BiconnectedBridge.Space} (hK : IsClosed K) (hneg : neg ∉ K) :
    ∃ u : BiconnectedBridge.Ord, child x u ∈ U ∧ u.val ∉ K := by
  have hV_open : IsOpen ((copy x ⁻¹' U) ∩ Kᶜ) := (hU.2 x).inter hK.isOpen_compl
  have hnegV : neg ∈ (copy x ⁻¹' U) ∩ Kᶜ := ⟨by simpa only [mem_preimage, copy_neg] using hx, hneg⟩
  have hmem : {n : ℕ | spine (.ofNat n) ∈ (copy x ⁻¹' U) ∩ Kᶜ} ∈ freeU :=
    UltrafilterNat.isOpen_iff.mp (hV_open.preimage continuous_spine) hnegV
  obtain ⟨n, hn⟩ := freeU.nonempty_of_mem hmem
  let u := ordFoot n
  refine ⟨u, ?_, hn.2⟩
  have h1 : slice n p ∈ copy x ⁻¹' U := hn.1
  rwa [mem_preimage, show slice n p = u.val from rfl, copy_ord] at h1

/-- The bridge tree is meagre in itself (a countable union of closed nowhere dense sets). -/
theorem isMeagre_univ [TopologicalSpace B] :
    IsMeagre (univ : Set (BiconnectedBridgeTree B)) := by
  obtain ⟨G, hG, he⟩ := isGδ_iff_eq_iInter_nat.mp isOpen_ordinarySet.isClosed_compl.isGδ
  let K : ℕ → Set BiconnectedBridge.Space := fun n ↦ (G n)ᶜ
  have hKc : ∀ n, IsClosed (K n) := fun n ↦ (hG n).isClosed_compl
  have hKU : ordinarySet = ⋃ n, K n := by rw [← compl_iInter, ← he, compl_compl]
  have hKo : ∀ n, K n ⊆ ordinarySet := fun n ↦ hKU ▸ subset_iUnion K n
  have hnw_base : IsNowhereDense (range (base (B := B))) := by
    rw [IsNowhereDense, isClosedEmbedding_base.isClosed_range.closure_eq]
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    obtain ⟨u, hu, _⟩ :=
      exists_child_in_open_sdiff isOpen_interior hx isClosed_empty (notMem_empty neg)
    obtain ⟨b, hb⟩ := interior_subset hu
    cases hb
  have hnw_apex : IsNowhereDense (range (apex (B := B))) := by
    have hcl : IsClosed (range (apex (B := B))) := by simpa using isClosed_apex_image (B := B) univ
    rw [IsNowhereDense, hcl.closure_eq]
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    obtain ⟨u, hu, _⟩ :=
      exists_child_in_open_sdiff isOpen_interior hx isClosed_empty (notMem_empty neg)
    obtain ⟨n, hn⟩ := interior_subset hu
    cases hn
  have hnw_band : ∀ n, IsNowhereDense (constBand (B := B) (K n)) := fun n ↦ by
    rw [IsNowhereDense, (isClosed_constBand (hKc n) (hKo n)).closure_eq]
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    have hneg : neg ∉ K n := fun hk ↦ (hKo n hk) (Or.inl rfl)
    obtain ⟨u, hu, huK⟩ := exists_child_in_open_sdiff isOpen_interior hx (hKc n) hneg
    have hu' : child x u ∈ constBand (K n) := interior_subset hu
    exact huK hu'
  have hcov : (univ : Set (BiconnectedBridgeTree B)) ⊆
      range base ∪ (range apex ∪ ⋃ n, constBand (K n)) := by
    intro x _
    cases x with
    | base b => exact Or.inl ⟨b, rfl⟩
    | apex n => exact Or.inr (Or.inl ⟨n, rfl⟩)
    | child w u =>
      have hu : u.val ∈ ordinarySet := by
        simp only [ordinarySet, singleton_union, ne_eq, mem_compl_iff, mem_insert_iff,
            u.property.1, mem_range, eq_comm, u.property.2, exists_const, or_self,
            not_false_eq_true]
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hKU ▸ hu)
      exact Or.inr (Or.inr (mem_iUnion.mpr ⟨n, hn⟩))
  exact IsMeagre.mono hcov (hnw_base.isMeagre.union (hnw_apex.isMeagre.union
    (isMeagre_iUnion fun n ↦ (hnw_band n).isMeagre)))

/-- The bridge tree is not of second category in itself. -/
theorem not_secondCategory [TopologicalSpace B] :
    ¬¬IsMeagre (univ : Set (BiconnectedBridgeTree B)) :=
  not_not.mpr isMeagre_univ

/-- A bridge tree is a nonempty meagre space, so it cannot be a Baire space. -/
theorem not_baireSpace [TopologicalSpace B] : ¬BaireSpace (BiconnectedBridgeTree B) :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ ⟨apex 0, mem_univ _⟩ (isMeagre_univ (B := B))

end TopologyByExample.BiconnectedBridgeTree

namespace TopologyByExample.BridgeProfiles

attribute [local instance] TychonoffCorkscrew.scatteredSpace
attribute [local instance 100] OnePointTransfers.totallySeparatedSpace

namespace Corkscrew

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Corkscrew :=
  BiconnectedBridgeTree.hasCountableDispersionSet

end Corkscrew

namespace DeletedPlank

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet DeletedPlank :=
  BiconnectedBridgeTree.hasCountableDispersionSet

end DeletedPlank

namespace OrdinalSeed

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet OrdinalSeed :=
  BiconnectedBridgeTree.hasCountableDispersionSet

end OrdinalSeed

namespace Plank

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Plank :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- An uncountable closed discrete set of grandchildren obstructs Lindelöfness. -/
theorem not_lindelofSpace : ¬LindelofSpace Plank :=
  BiconnectedBridgeTree.not_lindelofSpace

end Plank

namespace BingH

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet BingH :=
  BiconnectedBridgeTree.hasCountableDispersionSet

end BingH

namespace Point

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Point :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- An uncountable closed discrete set of grandchildren obstructs Lindelöfness. -/
theorem not_lindelofSpace : ¬LindelofSpace Point :=
  BiconnectedBridgeTree.not_lindelofSpace

end Point

end TopologyByExample.BridgeProfiles
