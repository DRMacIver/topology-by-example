/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.SparseTwin016
public import TopologyByExample.Theorems.TinyBundle025
import TopologyByExample.Theorems.CompactHausdorffCore
import Mathlib.Tactic.TypeStar

/-!
# Main-property closures for ultrafilter bridge trees

This file establishes general theorems for `BiconnectedBridgeTree B` covering countable dispersion
sets, non-sequentiality, failure of sequential discreteness, failure of the countable chain
condition, non-Lindelöfness, non-pseudocompactness, meagreness, countable tightness (exact
transfer from the base space), cardinality, and closed-subspace obstructions for metacompactness,
countable paracompactness, and full $T_4$ normality, and applies them to the 14 bridge-tree base
spaces.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.BiconnectedBridge TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample.BiconnectedBridgeTree

section General

variable {B : Type*}

/-! ### Helper: row index and cardinality of `BiconnectedBridge.Ord` -/

private def ordRowIndex (v : BiconnectedBridge.Ord) : ℕ :=
  ((eq_neg_or_slice v.val).resolve_left v.property.1).choose

private theorem ord_eq_slice (v : BiconnectedBridge.Ord) :
    v.val = slice (ordRowIndex v) v.val.val.1 := by
  obtain ⟨z, h⟩ := ((eq_neg_or_slice v.val).resolve_left v.property.1).choose_spec
  have hz : v.val.val.1 = z := congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h
  rwa [hz]

private theorem ord_mem_row (v : BiconnectedBridge.Ord) (i : ℕ) :
    v.val ∈ row i ↔ ordRowIndex v = i := by
  nth_rw 1 [ord_eq_slice v]
  exact UltrafilterNat.ofNat_injective.eq_iff

private def ordSample : BiconnectedBridge.Ord :=
  ⟨slice 0 p,
    fun h ↦ UltrafilterNat.ofNat_ne_infty 0
      (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.2) h),
    fun _ h ↦ p_ne_q (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h)⟩

/-- The ordinary part of a bridge has size continuum. -/
theorem mk_ord_eq_continuum : #BiconnectedBridge.Ord = 𝔠 := by
  apply le_antisymm
  · have hZ : #BiconnectedBridge.Z ≤ 𝔠 :=
      (mk_set_le _).trans_eq (by simp [mk_prod, mk_real, continuum_mul_self])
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

private theorem not_countable_ord : ¬Countable BiconnectedBridge.Ord := by
  intro h
  exact not_le_of_gt aleph0_lt_continuum (mk_ord_eq_continuum ▸ mk_le_aleph0)

/-! ### Countable dispersion set -/

/-- The countable set of global apexes is a dispersion set whenever the seed is totally
disconnected. -/
theorem hasCountableDispersionSet [TopologicalSpace B] [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (BiconnectedBridgeTree B) where
  exists_set := ⟨range apex, countable_range apex, by
    simpa only [image_univ] using isTotallyDisconnected_compl_apex (B := B) (D := univ) univ_mem⟩

/-! ### Non-sequentiality -/

private theorem sequentialSpace_of_isClosedEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [SequentialSpace Y] {e : X → Y} (he : IsClosedEmbedding e) :
    SequentialSpace X := by
  refine ⟨fun s hs ↦ ?_⟩
  have hsc : IsSeqClosed (e '' s) := by
    intro u y hu hy
    have hmem : y ∈ range e := he.isClosed_range.mem_of_tendsto hy
      (Eventually.of_forall fun n ↦ ⟨(hu n).choose, (hu n).choose_spec.2⟩)
    obtain ⟨x, rfl⟩ := hmem
    let v : ℕ → X := fun n ↦ (hu n).choose
    have hv_mem : ∀ n, v n ∈ s := fun n ↦ (hu n).choose_spec.1
    have hv_eq : ∀ n, e (v n) = u n := fun n ↦ (hu n).choose_spec.2
    have hvt : Tendsto v atTop (𝓝 x) :=
      he.isInducing.tendsto_nhds_iff.mpr (by simpa only [Function.comp_def, hv_eq] using hy)
    exact ⟨x, hs hv_mem hvt, rfl⟩
  have hcl : IsClosed (e '' s) := hsc.isClosed
  rw [← preimage_image_eq s he.injective]
  exact hcl.preimage he.continuous

private theorem isClosedEmbedding_spine : IsClosedEmbedding BiconnectedBridge.spine := by
  refine ⟨BiconnectedBridge.isEmbedding_spine, ?_⟩
  have hr : range BiconnectedBridge.spine =
      (fun x : BiconnectedBridge.Space ↦ x.val.1) ⁻¹' {p} := by
    ext x
    constructor
    · rintro ⟨t, rfl⟩; rfl
    · intro hx
      exact ⟨x.val.2, Subtype.ext (Prod.ext hx.symm rfl)⟩
  rw [hr]
  exact isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)

/-- A single bridge already fails to be sequential. -/
theorem bridge_not_sequential : ¬SequentialSpace BiconnectedBridge.Space := by
  intro _
  have : SequentialSpace UltrafilterNat :=
    sequentialSpace_of_isClosedEmbedding isClosedEmbedding_spine
  let f : SingleUltrafilter freeU → UltrafilterNat :=
    fun x ↦ (SingleUltrafilter.equivOption freeU x).elim .infty .ofNat
  let g : UltrafilterNat → SingleUltrafilter freeU
    | .infty => SingleUltrafilter.point freeU
    | .ofNat n => SingleUltrafilter.nat freeU n
  have hf : Continuous f := continuous_def.mpr fun s hs ↦
    SingleUltrafilter.isOpen_iff.mpr (UltrafilterNat.isOpen_iff.mp hs)
  have hg : Continuous g := continuous_def.mpr fun s hs ↦
    UltrafilterNat.isOpen_iff.mpr (SingleUltrafilter.isOpen_iff.mp hs)
  have hfg : Function.LeftInverse g f := fun x ↦ by cases x <;> rfl
  have hgf : Function.RightInverse g f := fun x ↦ by cases x <;> rfl
  let e : SingleUltrafilter freeU ≃ₜ UltrafilterNat :=
    { toFun := f, invFun := g, left_inv := hfg, right_inv := hgf,
      continuous_toFun := hf, continuous_invFun := hg }
  have : SequentialSpace (SingleUltrafilter freeU) :=
    sequentialSpace_of_isClosedEmbedding e.isClosedEmbedding
  have : T1Space (SingleUltrafilter freeU) := e.isEmbedding.t1Space
  have : AnticompactSpace (SingleUltrafilter freeU) := SingleUltrafilter.anticompactSpace
  have : AlexandrovDiscrete (SingleUltrafilter freeU) :=
    alexandrovDiscrete_of_anticompactSpace_of_sequentialSpace
  have : DiscreteTopology (SingleUltrafilter freeU) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    let S : Set (Set (SingleUltrafilter freeU)) := {U | ∃ y ≠ x, U = {y}ᶜ}
    have hS : ∀ U ∈ S, IsOpen U := by
      rintro U ⟨y, _, rfl⟩
      exact isClosed_singleton.isOpen_compl
    have heq : ({x} : Set (SingleUltrafilter freeU)) = ⋂₀ S := by
      ext z
      simp only [mem_singleton_iff, mem_sInter, S, mem_ofPred_eq, forall_exists_index, and_imp]
      constructor
      · rintro rfl U y hy rfl
        exact Ne.symm hy
      · intro h
        by_contra hzx
        exact h {z}ᶜ z hzx rfl rfl
    rw [heq]
    exact isOpen_sInter hS
  exact SingleUltrafilter.not_isOpen_singleton_point
    (isOpen_discrete ({SingleUltrafilter.point freeU} : Set (SingleUltrafilter freeU)))

/-- The closed copy of the single ultrafilter space obstructs sequentiality of the bridge tree. -/
theorem not_sequentialSpace [TopologicalSpace B] [T1Space B] [Nonempty B] :
    ¬SequentialSpace (BiconnectedBridgeTree B) := by
  intro _
  let b : B := Classical.ofNonempty
  have : SequentialSpace BiconnectedBridge.Space :=
    sequentialSpace_of_isClosedEmbedding (isClosedEmbedding_copy_base b)
  exact bridge_not_sequential this

/-! ### Failure of sequential discreteness -/

/-- An injective continuous image of the bridge has a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscrete_of_bridge {X : Type*} [TopologicalSpace X]
    {f : BiconnectedBridge.Space → X} (hf : Continuous f) (hi : Function.Injective f) :
    ¬SequentiallyDiscreteSpace X := by
  intro _
  let seqZ : ℕ → BiconnectedBridge.Z := fun n ↦
    ⟨(KnasterKuratowski.someEndpoint, 1 / (n + 3 : ℝ)),
      KnasterKuratowski.someEndpoint_mem.1,
      ⟨by positivity, by
        have h : (3 : ℝ) ≤ (n : ℝ) + 3 := by linarith
        have h2 : (2 : ℝ) < (n : ℝ) + 3 := by linarith
        rw [div_lt_div_iff₀ (by positivity) (by positivity)]
        linarith⟩,
      iff_of_true KnasterKuratowski.someEndpoint_mem
        ⟨1 / (n + 3 : ℚ), by push_cast; rfl⟩⟩
  have hseqZ_inj : Function.Injective seqZ := by
    intro m n h
    have h1 : (1 : ℝ) / (m + 3 : ℝ) = 1 / (n + 3 : ℝ) :=
      congrArg (fun z : BiconnectedBridge.Z ↦ z.val.2) h
    have h2 : (m : ℝ) + 3 = (n : ℝ) + 3 := by
      have hm : (m : ℝ) + 3 ≠ 0 := by positivity
      have hn : (n : ℝ) + 3 ≠ 0 := by positivity
      field_simp at h1
      linarith
    exact Nat.cast_injective (by linarith : (m : ℝ) = n)
  have hseqZ_tendsto : Tendsto seqZ atTop (𝓝 p) := by
    rw [tendsto_subtype_rng, Prod.tendsto_iff]
    refine ⟨tendsto_const_nhds, ?_⟩
    refine ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp
      (tendsto_add_atTop_nat 2)).congr fun n ↦ ?_
    change (1 : ℝ) / (↑(n + 2) + 1) = 1 / (↑n + 3)
    push_cast
    ring
  let u : ℕ → X := fun n ↦ f (slice 0 (seqZ n))
  have hu_inj : Function.Injective u :=
    hi.comp fun m n h ↦
      hseqZ_inj (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h)
  have hu_tendsto : Tendsto u atTop (𝓝 (f (slice 0 p))) :=
    (hf.comp (continuous_slice 0)).continuousAt.tendsto.comp hseqZ_tendsto
  have : HasNontrivialConvergentSequence X :=
    ⟨u, f (slice 0 p), hu_inj, hu_tendsto⟩
  exact CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
    (X := X) inferInstance

/-- A fixed finite row of a bridge contains an injective sequence converging to its foot,
refuting sequential discreteness. -/
theorem not_sequentiallyDiscreteSpace [TopologicalSpace B] [Nonempty B] :
    ¬SequentiallyDiscreteSpace (BiconnectedBridgeTree B) :=
  not_sequentiallyDiscrete_of_bridge (continuous_copy (base (Classical.ofNonempty : B)))
    (injective_copy_base _)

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
    ⟨child (child (apex 0) p) ordSample, Or.inl rfl⟩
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

/-- The grandchildren `child (child (apex 0) p) ordSample` form an uncountable closed discrete
subset, refuting the Lindelöf property. -/
theorem not_lindelofSpace [TopologicalSpace B] : ¬LindelofSpace (BiconnectedBridgeTree B) := by
  intro hL
  let f : BiconnectedBridge.Ord → BiconnectedBridgeTree B :=
    fun p ↦ child (child (apex 0) p) ordSample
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
        refine ((Set.finite_singleton neg).union (Set.finite_singleton ordSample.val)).subset ?_
        intro y hy
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨u, rfl⟩
        · exact Or.inl rfl
        · obtain ⟨p, hp⟩ := hA (show apex n ∈ A by simpa only [mem_preimage, copy_topPt] using hy)
          cases hp
        · obtain ⟨p, hp⟩ := hA (show child w u ∈ A by simpa only [mem_preimage, copy_ord] using hy)
          have hu : u = ordSample := (child.inj hp).2.symm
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

/-! ### Failure of pseudocompactness -/

private def ramp (t : ℝ) : ℝ := max 0 (min 1 (8 * (t - 1 / 8)))

private theorem continuous_ramp : Continuous ramp :=
  continuous_const.max
    (continuous_const.min (continuous_const.mul (continuous_id.sub continuous_const)))

private theorem ramp_eq_zero_of_lt {t : ℝ} (ht : t < 1 / 8) : ramp t = 0 := by
  unfold ramp
  have h1 : 8 * (t - 1 / 8) ≤ 0 := by linarith
  have h2 : min (1 : ℝ) (8 * (t - 1 / 8)) ≤ 0 := min_le_of_right_le h1
  exact max_eq_left h2

private theorem ramp_quarter : ramp (1 / 4) = 1 := by
  unfold ramp
  norm_num

private def unboundedMap : BiconnectedBridgeTree B → ℝ
  | .apex n => (n : ℝ)
  | .base _ => 0
  | .child w u =>
      unboundedMap w + ((ordRowIndex u : ℝ) - unboundedMap w) * ramp u.val.val.1.val.2

private theorem continuous_unboundedMap [TopologicalSpace B] :
    Continuous (unboundedMap (B := B)) := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : (base (B := B)) ⁻¹' (unboundedMap ⁻¹' V) = (fun _ : B ↦ (0 : ℝ)) ⁻¹' V := rfl
    rw [this]; exact hV.preimage continuous_const
  · change IsOpen ((unboundedMap ∘ copy w) ⁻¹' V)
    refine Continuous.isOpen_preimage ?_ V hV
    rw [continuous_iff_continuousAt]
    intro x
    rcases eq_neg_or_slice x with rfl | ⟨n, z, rfl⟩
    · let W : Set BiconnectedBridge.Space :=
        {y : BiconnectedBridge.Space | y.val.1.val.2 < (1 / 8 : ℝ)}
      have hW_open : IsOpen W :=
        isOpen_lt (continuous_snd.comp (continuous_subtypeVal.comp
          (continuous_fst.comp continuous_subtypeVal))) continuous_const
      have hnegW : neg ∈ W := by
        change (0 : ℝ) < 1 / 8
        norm_num
      refine (continuousAt_const (y := unboundedMap w)).congr_of_eventuallyEq ?_
      filter_upwards [hW_open.mem_nhds hnegW] with y hy
      rcases bridge_cases y with rfl | ⟨k, rfl⟩ | ⟨u, rfl⟩
      · simp only [Function.comp_apply, copy_neg]
      · exfalso
        have hq : (topPt k).val.1.val.2 = (1 / 4 : ℝ) := rfl
        have : (1 / 4 : ℝ) < 1 / 8 := hq ▸ hy
        norm_num at this
      · simp only [Function.comp_def, copy_ord, unboundedMap, ramp_eq_zero_of_lt hy, mul_zero,
          add_zero]
    · let g : BiconnectedBridge.Space → ℝ :=
        fun y ↦ unboundedMap w + ((n : ℝ) - unboundedMap w) * ramp y.val.1.val.2
      have hg : Continuous g :=
        continuous_const.add (continuous_const.mul (continuous_ramp.comp
          (continuous_snd.comp (continuous_subtypeVal.comp
            (continuous_fst.comp continuous_subtypeVal)))))
      refine hg.continuousAt.congr_of_eventuallyEq ?_
      filter_upwards [(isClopen_row n).isOpen.mem_nhds (rfl : slice n z ∈ row n)] with y hy
      rcases bridge_cases y with rfl | ⟨k, rfl⟩ | ⟨u, rfl⟩
      · exact (neg_notMem_row n hy).elim
      · obtain rfl := (topPt_mem_row k n).mp hy
        have hq : (topPt k).val.1.val.2 = (1 / 4 : ℝ) := rfl
        simp only [Function.comp_def, copy_topPt, unboundedMap, g, hq, ramp_quarter, mul_one,
          add_sub_cancel]
      · have hu : ordRowIndex u = n := (ord_mem_row u n).mp hy
        simp only [Function.comp_def, copy_ord, unboundedMap, g, hu]

/-- The bridge tree admits an unbounded continuous real-valued function and is therefore not
pseudocompact. -/
theorem not_pseudocompactSpace [TopologicalSpace B] :
    ¬PseudocompactSpace (BiconnectedBridgeTree B) := by
  intro h
  obtain ⟨⟨M, hM⟩, _⟩ := h.bddAbove_and_bddBelow_range ⟨unboundedMap, continuous_unboundedMap⟩
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hle : (n : ℝ) ≤ M := hM ⟨apex n, rfl⟩
  linarith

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
  let u : BiconnectedBridge.Ord :=
    ⟨slice n p,
      fun h ↦ UltrafilterNat.ofNat_ne_infty n
        (congrArg (fun z : BiconnectedBridge.Space ↦ z.val.2) h),
      fun m h ↦ p_ne_q (congrArg (fun z : BiconnectedBridge.Space ↦ z.val.1) h)⟩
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

/-! ### Countable tightness -/

private theorem countablyTightSpace_bridge : CountablyTightSpace BiconnectedBridge.Space := by
  constructor
  intro A x hx
  have hrow : ∀ n : ℕ, ∃ C : Set BiconnectedBridge.Space,
      C ⊆ A ∩ row n ∧ C.Countable ∧ A ∩ row n ⊆ closure C := by
    intro n
    have : SecondCountableTopology (A ∩ row n : Set BiconnectedBridge.Space) := by
      let f : (A ∩ row n : Set BiconnectedBridge.Space) → BiconnectedBridge.Z :=
        fun y ↦ y.val.val.1
      have hf : IsInducing f := by
        have h1 : IsInducing (slice n) := (isOpenEmbedding_slice n).isInducing
        have h2 : ∀ y : (A ∩ row n : Set BiconnectedBridge.Space), slice n (f y) = y.val := by
          intro y
          have hy : UltrafilterNat.ofNat n = y.val.val.2 := y.property.2.symm
          exact Subtype.ext (Prod.ext rfl hy)
        have hcomp : IsInducing (slice n ∘ f) := by
          have : slice n ∘ f = Subtype.val := funext h2
          rw [this]; exact IsInducing.subtypeVal
        exact h1.of_comp_iff.mp hcomp
      exact hf.secondCountableTopology
    obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense
      (A ∩ row n : Set BiconnectedBridge.Space)
    refine ⟨Subtype.val '' D, Subtype.coe_image_subset _ _, hDc.image _, ?_⟩
    intro y hy
    have hy' : (⟨y, hy⟩ : (A ∩ row n : Set BiconnectedBridge.Space)) ∈ closure D :=
      hDd ⟨y, hy⟩
    exact image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem _ hy')
  choose C hCA hCc hCcl using hrow
  let C' : Set BiconnectedBridge.Space := (A ∩ {neg}) ∪ ⋃ n, C n
  have hC'sub : C' ⊆ A :=
    union_subset inter_subset_left (iUnion_subset fun n ↦ (hCA n).trans inter_subset_left)
  have hC'c : C'.Countable :=
    ((countable_singleton neg).mono inter_subset_right).union (countable_iUnion hCc)
  have hAcl : A ⊆ closure C' := by
    intro y hy
    rcases eq_neg_or_slice y with rfl | ⟨n, z, rfl⟩
    · exact subset_closure (Or.inl ⟨hy, rfl⟩)
    · exact closure_mono (subset_union_of_subset_right (subset_iUnion C n) _)
        (hCcl n ⟨hy, rfl⟩)
  exact ⟨C', hC'sub, hC'c, closure_minimal hAcl isClosed_closure hx⟩

/-- The countable closure of a set has closed inverse image under every continuous
map from a space of countable tightness. -/
theorem tightPreimage {T : Type*} [TopologicalSpace T] (A : Set T)
    {Y : Type*} [TopologicalSpace Y] [CountablyTightSpace Y]
    (f : Y → T) (hf : Continuous f) :
    IsClosed (f ⁻¹' {y | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}) := by
  let A' : Set T := {y | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}
  rw [← closure_subset_iff_isClosed]
  intro y hy
  obtain ⟨D, hD, hDc, hyD⟩ := CountablyTightSpace.out (f ⁻¹' A') y hy
  have hD' : ∀ d : D, ∃ C ⊆ A, C.Countable ∧ f d.val ∈ closure C := fun d ↦ hD d.property
  choose C hCA hCc hCmem using hD'
  have : Countable D := hDc.to_subtype
  let U : Set T := ⋃ d : D, C d
  have hUA : U ⊆ A := iUnion_subset hCA
  have hUc : U.Countable := countable_iUnion hCc
  have hDU : D ⊆ f ⁻¹' closure U := fun d hd ↦
    closure_mono (subset_iUnion C ⟨d, hd⟩) (hCmem ⟨d, hd⟩)
  have hfy : f y ∈ closure U :=
    closure_minimal hDU (isClosed_closure.preimage hf) hyD
  exact ⟨U, hUA, hUc, hfy⟩

/-- Countable tightness passes from the seed to the whole bridge tree via the final topology. -/
theorem countablyTightSpace [TopologicalSpace B] [CountablyTightSpace B] :
    CountablyTightSpace (BiconnectedBridgeTree B) := by
  constructor
  intro A x hx
  let A' : Set (BiconnectedBridgeTree B) := {y | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}
  have hA'cl : IsClosed A' := by
    rw [isClosed_iff]
    let : CountablyTightSpace BiconnectedBridge.Space := countablyTightSpace_bridge
    exact ⟨tightPreimage A base continuous_base,
      fun w ↦ tightPreimage A (copy w) (continuous_copy w)⟩
  have hAA' : A ⊆ A' := fun y hy ↦ ⟨{y}, singleton_subset_iff.mpr hy, countable_singleton y,
    subset_closure rfl⟩
  exact closure_minimal hAA' hA'cl hx

/-- Countable tightness passes to subspaces. -/
theorem countablyTightSpace_of_isInducing {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CountablyTightSpace Y] {f : X → Y} (hf : IsInducing f) :
    CountablyTightSpace X := by
  constructor
  intro A x hx
  have hfx : f x ∈ closure (f '' A) :=
    image_closure_subset_closure_image hf.continuous (mem_image_of_mem f hx)
  obtain ⟨C, hC, hCc, hfxC⟩ := CountablyTightSpace.out (f '' A) (f x) hfx
  have hchoose : ∀ y : C, ∃ a ∈ A, f a = y.val := fun y ↦ hC y.property
  choose g hgA hgf using hchoose
  let : Countable C := hCc.to_subtype
  refine ⟨range g, range_subset_iff.mpr hgA, countable_range g, ?_⟩
  rw [hf.closure_eq_preimage_closure_image, mem_preimage]
  have hCsub : C ⊆ f '' range g := fun y hy ↦ ⟨g ⟨y, hy⟩, mem_range_self _, hgf ⟨y, hy⟩⟩
  exact closure_mono hCsub hfxC

/-- Failure of countable tightness passes from the seed to the bridge tree. -/
theorem not_countablyTightSpace_of_not [TopologicalSpace B] (h : ¬CountablyTightSpace B) :
    ¬CountablyTightSpace (BiconnectedBridgeTree B) := fun _ ↦
  h (countablyTightSpace_of_isInducing (isClosedEmbedding_base (B := B)).isInducing)

/-! ### Cardinality -/

/-- The bridge tree has the larger of continuum and the seed cardinality. -/
theorem cardinality_eq_max :
    #(BiconnectedBridgeTree B) = max #B 𝔠 := by
  let κ := max #B 𝔠
  have hc : 𝔠 ≤ κ := le_max_right _ _
  have hB : #B ≤ κ := le_max_left _ _
  have hk := aleph0_le_continuum.trans hc
  apply le_antisymm
  · let layer (d : ℕ) : Set (BiconnectedBridgeTree B) := {x | x.depth = d}
    have hlayer : ∀ d : ℕ, #(layer d) ≤ κ := by
      intro d
      induction d with
      | zero =>
        let e : layer 0 → ℕ ⊕ B := fun ⟨x, hx⟩ ↦
          match x, hx with
          | .apex n, _ => Sum.inl n
          | .base b, _ => Sum.inr b
          | .child _ _, hx => (Nat.succ_ne_zero _ hx).elim
        have he : Function.Injective e := by
          rintro ⟨x, hx⟩ ⟨y, hy⟩ hxy
          cases x with
          | apex n =>
            cases y with
            | apex m => exact Subtype.ext (congrArg apex (Sum.inl.inj hxy))
            | base _ => cases hxy
            | child _ _ => exact (Nat.succ_ne_zero _ hy).elim
          | base b =>
            cases y with
            | apex _ => cases hxy
            | base c => exact Subtype.ext (congrArg base (Sum.inr.inj hxy))
            | child _ _ => exact (Nat.succ_ne_zero _ hy).elim
          | child _ _ => exact (Nat.succ_ne_zero _ hx).elim
        calc #(layer 0) ≤ #(ℕ ⊕ B) := mk_le_of_injective he
          _ = ℵ₀ + #B := by simp only [mk_sum, mk_eq_aleph0, lift_aleph0, lift_uzero]
          _ ≤ κ + κ := add_le_add hk hB
          _ = κ := add_eq_left hk le_rfl
      | succ d ih =>
        let e : layer (d + 1) → layer d × BiconnectedBridge.Ord := fun ⟨x, hx⟩ ↦
          match x, hx with
          | .child w u, hx => (⟨w, Nat.succ.inj hx⟩, u)
          | .apex _, hx => (Nat.zero_ne_add_one d hx).elim
          | .base _, hx => (Nat.zero_ne_add_one d hx).elim
        have he : Function.Injective e := by
          rintro ⟨x, hx⟩ ⟨y, hy⟩ hxy
          cases x with
          | apex _ => exact (Nat.zero_ne_add_one d hx).elim
          | base _ => exact (Nat.zero_ne_add_one d hx).elim
          | child w u =>
            cases y with
            | apex _ => exact (Nat.zero_ne_add_one d hy).elim
            | base _ => exact (Nat.zero_ne_add_one d hy).elim
            | child v t =>
              have hw : w = v := congrArg (fun p : layer d × BiconnectedBridge.Ord ↦ p.1.val) hxy
              have hu : u = t := congrArg Prod.snd hxy
              subst hw; subst hu; rfl
        calc #(layer (d + 1)) ≤ #(layer d × BiconnectedBridge.Ord) := mk_le_of_injective he
          _ = #(layer d) * 𝔠 := by simp only [mk_prod, lift_uzero, mk_ord_eq_continuum,
              lift_continuum]
          _ ≤ κ * κ := mul_le_mul' ih hc
          _ = κ := mul_eq_self hk
    let f : BiconnectedBridgeTree B → Σ d : ℕ, layer d := fun x ↦ ⟨x.depth, ⟨x, rfl⟩⟩
    have hf : Function.Injective f := fun x y h ↦ by
      have := congrArg (fun z : Σ d : ℕ, layer d ↦ z.2.val) h
      exact this
    calc #(BiconnectedBridgeTree B) ≤ #(Σ d : ℕ, layer d) := mk_le_of_injective hf
      _ = Cardinal.sum (fun d : ℕ ↦ #(layer d)) := mk_sigma _
      _ ≤ Cardinal.sum (fun _ : ℕ ↦ κ) := Cardinal.sum_le_sum _ _ hlayer
      _ = ℵ₀ * κ := by simp only [sum_const, mk_eq_aleph0, lift_aleph0, lift_uzero]
      _ = κ := mul_eq_right hk hk aleph0_ne_zero
  · refine max_le (mk_le_of_injective base_injective) ?_
    have hi : Function.Injective (fun p : BiconnectedBridge.Ord ↦ child (B := B) (apex 0) p) :=
      fun _ _ h ↦ (child.inj h).2
    simpa only [ge_iff_le, mk_ord_eq_continuum, lift_continuum,
        lift_uzero] using lift_mk_le_lift_mk_of_injective hi

/-- A seed of size at most continuum gives a tree of size continuum. -/
theorem cardinality_eq_continuum (hB : #B ≤ 𝔠) :
    #(BiconnectedBridgeTree B) = 𝔠 :=
  cardinality_eq_max.trans (max_eq_right hB)

/-- A seed of size $2^{\mathfrak{c}}$ gives a tree of the same size. -/
theorem cardinality_eq_two_pow_continuum (hB : #B = 2 ^ 𝔠) :
    #(BiconnectedBridgeTree B) = 2 ^ 𝔠 := by
  rw [cardinality_eq_max, hB, max_eq_left (cantor 𝔠).le]

/-- If the seed has cardinality exceeding $2^{\mathfrak{c}}$, so does the bridge tree. -/
theorem not_cardinality_atMost_of_not (hB : ¬(#B ≤ 2 ^ 𝔠)) :
    ¬(#(BiconnectedBridgeTree B) ≤ 2 ^ 𝔠) := fun h ↦
  hB ((mk_le_of_injective (base_injective (B := B))).trans h)

/-! ### Closed-subspace obstructions for covering properties -/

/-- Failure of metacompactness passes from the seed to the bridge tree. -/
theorem not_metacompactSpace_of_not [TopologicalSpace B] (h : ¬MetacompactSpace B) :
    ¬MetacompactSpace (BiconnectedBridgeTree B) := fun _ ↦
  h (isClosedEmbedding_base (B := B)).metacompactSpace

/-- Failure of countable paracompactness passes from the seed to the bridge tree. -/
theorem not_countablyParacompactSpace_of_not [TopologicalSpace B]
    (h : ¬CountablyParacompactSpace B) :
    ¬CountablyParacompactSpace (BiconnectedBridgeTree B) := fun _ ↦
  h (isClosedEmbedding_base (B := B)).countablyParacompactSpace

/-- Failure of full $T_4$ normality passes from the seed to the bridge tree. -/
theorem not_fullyT4Space_of_not [TopologicalSpace B] (h : ¬FullyT4Space B) :
    ¬FullyT4Space (BiconnectedBridgeTree B) := fun _ ↦
  h (fullyT4Space_of_isClosedEmbedding (isClosedEmbedding_base (B := B)))

end General

end TopologyByExample.BiconnectedBridgeTree

/-! ### Base-space helper obstructions and cardinalities -/

namespace TopologyByExample.BridgeProfiles

attribute [local instance] TychonoffCorkscrew.scatteredSpace
  DeletedTychonoffCorkscrew.totallySeparatedSpace

private instance : TotallyDisconnectedSpace (OnePoint OmegaOne × OnePoint ℕ) := by
  let : TotallySeparatedSpace (OnePoint OmegaOne) :=
    (Homeomorph.totallySeparatedSpace_iff (onePointHomeomorphWithTop OmegaOne)).2
      totallySeparatedSpace_of_wellFoundedLT
  let : TotallySeparatedSpace (OnePoint ℕ) :=
    (Homeomorph.totallySeparatedSpace_iff (onePointHomeomorphWithTop ℕ)).2
      totallySeparatedSpace_of_wellFoundedLT
  infer_instance

private theorem countablyTightSpace_of_firstCountable {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] : CountablyTightSpace X :=
  CompactHausdorff.sequential_countablyTight

private theorem not_countablyTightSpace_onePoint_omegaOne :
    ¬CountablyTightSpace (OnePoint OmegaOne) := by
  intro h
  let : CountablyTightSpace OmegaOne := countablyTightSpace_of_firstCountable
  have hcomp := (countablyTightSpace_onePoint_iff (X := OmegaOne)).mp h univ fun C _ hCc ↦ by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hCc
    have hcl : closure C ⊆ Iic b := closure_minimal hb isClosed_Iic
    exact (OmegaOne.isCompact_Iic b).of_isClosed_subset isClosed_closure hcl
  exact OmegaOne.not_compactSpace (isCompact_univ_iff.mp (by simpa using hcomp))

private theorem not_countablyTightSpace_compactPlank :
    ¬CountablyTightSpace (OnePoint OmegaOne × OnePoint ℕ) := by
  intro _
  let e : OnePoint OmegaOne → OnePoint OmegaOne × OnePoint ℕ := fun x ↦ (x, (0 : ℕ))
  have he : IsEmbedding e :=
    IsEmbedding.of_leftInverse (f := Prod.fst) (g := e) (fun _ ↦ rfl) continuous_fst
      (continuous_id.prodMk continuous_const)
  exact not_countablyTightSpace_onePoint_omegaOne
    (BiconnectedBridgeTree.countablyTightSpace_of_isInducing he.isInducing)

private theorem not_countablyTightSpace_deletedTychonoffPlank :
    ¬CountablyTightSpace DeletedTychonoffPlank := by
  intro _
  let e : OnePoint OmegaOne → DeletedTychonoffPlank := fun x ↦
    ⟨(x, (0 : ℕ)), fun h ↦ OnePoint.coe_ne_infty 0 (congrArg Prod.snd h)⟩
  have he : IsEmbedding e :=
    IsEmbedding.of_leftInverse (f := fun y : DeletedTychonoffPlank ↦ y.val.1) (g := e)
      (fun _ ↦ rfl) (continuous_fst.comp continuous_subtypeVal)
      ((continuous_id.prodMk continuous_const).subtype_mk _)
  exact not_countablyTightSpace_onePoint_omegaOne
    (BiconnectedBridgeTree.countablyTightSpace_of_isInducing he.isInducing)

private theorem not_countablyTightSpace_tychonoffCorkscrew :
    ¬CountablyTightSpace TychonoffCorkscrew.Space := fun _ ↦
  not_countablyTightSpace_deletedTychonoffPlank
    (BiconnectedBridgeTree.countablyTightSpace_of_isInducing
      (TychonoffCorkscrew.gluing.closedEmbedding_chart 0).isInducing)

private theorem not_countablyTightSpace_deletedTychonoffCorkscrew :
    ¬CountablyTightSpace DeletedTychonoffCorkscrew.Space := fun _ ↦
  not_countablyTightSpace_deletedTychonoffPlank
    (BiconnectedBridgeTree.countablyTightSpace_of_isInducing
      (DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isInducing)

private theorem not_countablyTightSpace_sum_left {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (h : ¬CountablyTightSpace X) : ¬CountablyTightSpace (X ⊕ Y) := fun _ ↦
  h (BiconnectedBridgeTree.countablyTightSpace_of_isInducing
    (IsClosedEmbedding.inl (X := X) (Y := Y)).isInducing)

private theorem not_countablyTightSpace_bingExampleH :
    ¬CountablyTightSpace BingExampleH.Space := by
  classical
  intro hct
  let A : Set BingExampleH.Space :=
    {x | ∃ g : Finset BingExampleG.Coord, ∀ q ∉ g, x.value q % 2 = 0}
  have h0cl : BingExampleH.point 0 ∈ closure A := by
    rw [mem_closure_iff_nhds_basis (BingExampleH.nhds_point 0)]
    rintro ⟨f, n⟩ _
    let x : BingExampleH.Space :=
      ⟨fun q ↦ if q ∈ f then 2 * n + 2 + (if (0 : ℝ) ∈ q then 1 else 0) else 2 * n + 2⟩
    refine ⟨x, ⟨f, fun q hq ↦ by simp [x, hq]⟩, Or.inr ⟨fun q ↦ ?_, fun q hq ↦ ?_⟩⟩
    · dsimp [x]; split_ifs <;> omega
    · simp only [x, hq, ite_true, BingExampleH.point]
      by_cases h0 : (0 : ℝ) ∈ q
      · simp [h0]; omega
      · simp only [h0, ↓reduceIte, add_zero, Nat.add_mod_right, Nat.mul_mod_right, Nat.zero_mod]
  obtain ⟨C, hCA, hCc, h0C⟩ := hct.out A (BingExampleH.point 0) h0cl
  choose g hg using fun x : C ↦ hCA x.property
  let : Countable C := hCc.to_subtype
  let G : Set BingExampleG.Coord := ⋃ x : C, (g x : Set BingExampleG.Coord)
  have hGc : G.Countable := countable_iUnion fun x ↦ (g x).countable_toSet
  have hnot : ¬({q : BingExampleG.Coord | (0 : ℝ) ∈ q} ⊆ G) := fun hsub ↦
    BingExampleG.not_countable_support_point 0 (hGc.mono hsub)
  obtain ⟨q₀, hq₀_mem, hq₀_not⟩ := Set.not_subset.mp hnot
  have hU_nhds : BingExampleH.spike (BingExampleH.point 0) {q₀} 0 ∈ 𝓝 (BingExampleH.point 0) :=
    (BingExampleH.nhds_point 0).mem_of_mem (i := ({q₀}, 0)) trivial
  obtain ⟨x, hxU, hxC⟩ := (mem_closure_iff_nhds.mp h0C) _ hU_nhds
  have hq₀_not_g : q₀ ∉ g ⟨x, hxC⟩ := fun hmem ↦
    hq₀_not (mem_iUnion.mpr ⟨⟨x, hxC⟩, hmem⟩)
  have hx_even : x.value q₀ % 2 = 0 := hg ⟨x, hxC⟩ q₀ hq₀_not_g
  have hpt : (BingExampleH.point 0).value q₀ = 1 := by
    change (if (0 : ℝ) ∈ q₀ then 1 else 0) = 1
    exact ite_eq_left hq₀_mem
  rcases hxU with rfl | htail
  · rw [hpt] at hx_even
    norm_num at hx_even
  · have hpar := htail.2 q₀ (Finset.mem_singleton_self q₀)
    rw [hx_even, hpt] at hpar
    norm_num at hpar

private theorem not_metacompactSpace_omegaOne : ¬MetacompactSpace OmegaOne := fun _ ↦
  OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

private theorem not_fullyT4Space_omegaOne : ¬FullyT4Space OmegaOne := fun _ ↦
  OmegaOne.not_compactSpace compactSpace_of_countablyCompactSpace_of_fullyT4Space

private theorem mk_balogh_le_continuum : #Balogh.Space ≤ 𝔠 := by
  let e : Balogh.Space → Set ℕ × ℕ := fun x ↦ (x.index, x.height)
  have he : Function.Injective e := by
    rintro ⟨a, m⟩ ⟨b, n⟩ h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rfl
  calc #Balogh.Space ≤ #(Set ℕ × ℕ) := mk_le_of_injective he
    _ = 𝔠 * ℵ₀ := by simp only [mk_prod, lift_eq_id, mk_set, mk_eq_aleph0, two_power_aleph0, id_eq,
        continuum_mul_aleph0]
    _ = 𝔠 := mul_eq_left aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero

private theorem mk_onePoint_omegaOne_le_continuum : #(OnePoint OmegaOne) ≤ 𝔠 := by
  change #(Option OmegaOne) ≤ 𝔠
  rw [mk_option, OrdinalCardinalities.omegaOne,
    add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))]
  exact aleph_one_le_continuum

private theorem mk_compactPlank_le_continuum : #(OnePoint OmegaOne × OnePoint ℕ) ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id]
  have hN : #(OnePoint ℕ) ≤ 𝔠 := by
    change #(Option ℕ) ≤ 𝔠
    rw [mk_option, mk_nat, add_eq_left le_rfl one_le_aleph0]
    exact aleph0_le_continuum
  exact (mul_le_mul' mk_onePoint_omegaOne_le_continuum hN).trans_eq continuum_mul_self

private theorem mk_sum_le_continuum {X Y : Type} (hX : #X ≤ 𝔠) (hY : #Y ≤ 𝔠) :
    #(X ⊕ Y) ≤ 𝔠 := by
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add hX hY).trans_eq (add_eq_left aleph0_le_continuum le_rfl)

/-! ### Per-space closures for the 14 bridge-tree spaces -/

namespace CorkscrewBalogh

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet CorkscrewBalogh :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #CorkscrewBalogh = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum
    (mk_sum_le_continuum (TychonoffCorkscrew.cardinality.le.trans aleph_one_le_continuum)
      mk_balogh_le_continuum)

/-- The embedded corkscrew obstructs countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace CorkscrewBalogh :=
  BiconnectedBridgeTree.not_countablyTightSpace_of_not
    (not_countablyTightSpace_sum_left not_countablyTightSpace_tychonoffCorkscrew)

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace CorkscrewBalogh :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- The strict descendant cones of the children of `.apex 0` refute the countable chain
condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set CorkscrewBalogh), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  BiconnectedBridgeTree.not_countableChainCondition

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set CorkscrewBalogh) :=
  BiconnectedBridgeTree.not_secondCategory

/-- The tree admits an unbounded continuous real function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace CorkscrewBalogh :=
  BiconnectedBridgeTree.not_pseudocompactSpace

end CorkscrewBalogh

namespace Corkscrew

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Corkscrew :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #Corkscrew = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum
    (TychonoffCorkscrew.cardinality.le.trans aleph_one_le_continuum)

/-- The embedded corkscrew obstructs countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Corkscrew :=
  BiconnectedBridgeTree.not_countablyTightSpace_of_not not_countablyTightSpace_tychonoffCorkscrew

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace Corkscrew :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- The strict descendant cones of the children of `.apex 0` refute the countable chain
condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Corkscrew), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  BiconnectedBridgeTree.not_countableChainCondition

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set Corkscrew) :=
  BiconnectedBridgeTree.not_secondCategory

/-- The tree admits an unbounded continuous real function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace Corkscrew :=
  BiconnectedBridgeTree.not_pseudocompactSpace

/-- The closed copy of the corkscrew obstructs metacompactness. -/
theorem not_metacompactSpace : ¬MetacompactSpace Corkscrew :=
  BiconnectedBridgeTree.not_metacompactSpace_of_not TychonoffCorkscrew.not_metacompactSpace

/-- The closed copy of the corkscrew obstructs countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Corkscrew :=
  BiconnectedBridgeTree.not_countablyParacompactSpace_of_not
    TychonoffCorkscrew.not_countablyParacompactSpace

end Corkscrew

namespace DeletedCorkscrewBalogh

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet DeletedCorkscrewBalogh :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #DeletedCorkscrewBalogh = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum
    (mk_sum_le_continuum (DeletedTychonoffCorkscrew.cardinality.le.trans aleph_one_le_continuum)
      mk_balogh_le_continuum)

/-- The embedded deleted corkscrew obstructs countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace DeletedCorkscrewBalogh :=
  BiconnectedBridgeTree.not_countablyTightSpace_of_not
    (not_countablyTightSpace_sum_left not_countablyTightSpace_deletedTychonoffCorkscrew)

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace DeletedCorkscrewBalogh :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- The strict descendant cones of the children of `.apex 0` refute the countable chain
condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set DeletedCorkscrewBalogh), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  BiconnectedBridgeTree.not_countableChainCondition

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set DeletedCorkscrewBalogh) :=
  BiconnectedBridgeTree.not_secondCategory

/-- The tree admits an unbounded continuous real function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace DeletedCorkscrewBalogh :=
  BiconnectedBridgeTree.not_pseudocompactSpace

end DeletedCorkscrewBalogh

namespace DeletedCorkscrew

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet DeletedCorkscrew :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #DeletedCorkscrew = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum
    (DeletedTychonoffCorkscrew.cardinality.le.trans aleph_one_le_continuum)

/-- The embedded deleted corkscrew obstructs countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace DeletedCorkscrew :=
  BiconnectedBridgeTree.not_countablyTightSpace_of_not
    not_countablyTightSpace_deletedTychonoffCorkscrew

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace DeletedCorkscrew :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- The strict descendant cones of the children of `.apex 0` refute the countable chain
condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set DeletedCorkscrew), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  BiconnectedBridgeTree.not_countableChainCondition

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set DeletedCorkscrew) :=
  BiconnectedBridgeTree.not_secondCategory

/-- The tree admits an unbounded continuous real function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace DeletedCorkscrew :=
  BiconnectedBridgeTree.not_pseudocompactSpace

/-- The closed copy of the deleted corkscrew obstructs metacompactness. -/
theorem not_metacompactSpace : ¬MetacompactSpace DeletedCorkscrew :=
  BiconnectedBridgeTree.not_metacompactSpace_of_not DeletedTychonoffCorkscrew.not_metacompactSpace

/-- The closed copy of the deleted corkscrew obstructs countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace DeletedCorkscrew :=
  BiconnectedBridgeTree.not_countablyParacompactSpace_of_not
    DeletedTychonoffCorkscrew.not_countablyParacompactSpace

end DeletedCorkscrew

namespace DeletedPlankBalogh

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet DeletedPlankBalogh :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #DeletedPlankBalogh = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum
    (mk_sum_le_continuum (OrdinalCardinalities.deletedTychonoff.le.trans aleph_one_le_continuum)
      mk_balogh_le_continuum)

/-- The embedded deleted plank obstructs countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace DeletedPlankBalogh :=
  BiconnectedBridgeTree.not_countablyTightSpace_of_not
    (not_countablyTightSpace_sum_left not_countablyTightSpace_deletedTychonoffPlank)

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace DeletedPlankBalogh :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- The strict descendant cones of the children of `.apex 0` refute the countable chain
condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set DeletedPlankBalogh), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  BiconnectedBridgeTree.not_countableChainCondition

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set DeletedPlankBalogh) :=
  BiconnectedBridgeTree.not_secondCategory

/-- The tree admits an unbounded continuous real function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace DeletedPlankBalogh :=
  BiconnectedBridgeTree.not_pseudocompactSpace

end DeletedPlankBalogh

namespace DeletedPlank

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet DeletedPlank :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #DeletedPlank = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum
    (OrdinalCardinalities.deletedTychonoff.le.trans aleph_one_le_continuum)

/-- The embedded deleted plank obstructs countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace DeletedPlank :=
  BiconnectedBridgeTree.not_countablyTightSpace_of_not
    not_countablyTightSpace_deletedTychonoffPlank

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace DeletedPlank :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- The strict descendant cones of the children of `.apex 0` refute the countable chain
condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set DeletedPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  BiconnectedBridgeTree.not_countableChainCondition

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set DeletedPlank) :=
  BiconnectedBridgeTree.not_secondCategory

/-- The tree admits an unbounded continuous real function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace DeletedPlank :=
  BiconnectedBridgeTree.not_pseudocompactSpace

/-- The closed copy of the deleted plank obstructs metacompactness. -/
theorem not_metacompactSpace : ¬MetacompactSpace DeletedPlank :=
  BiconnectedBridgeTree.not_metacompactSpace_of_not DeletedTychonoffPlank.not_metacompactSpace

/-- The closed copy of the deleted plank obstructs countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace DeletedPlank :=
  BiconnectedBridgeTree.not_countablyParacompactSpace_of_not
    DeletedTychonoffPlank.not_countablyParacompactSpace

end DeletedPlank

namespace PlankBalogh

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet PlankBalogh :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #PlankBalogh = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum
    (mk_sum_le_continuum mk_compactPlank_le_continuum mk_balogh_le_continuum)

/-- The embedded compact plank obstructs countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace PlankBalogh :=
  BiconnectedBridgeTree.not_countablyTightSpace_of_not
    (not_countablyTightSpace_sum_left not_countablyTightSpace_compactPlank)

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace PlankBalogh :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- The strict descendant cones of the children of `.apex 0` refute the countable chain
condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set PlankBalogh), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  BiconnectedBridgeTree.not_countableChainCondition

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set PlankBalogh) :=
  BiconnectedBridgeTree.not_secondCategory

end PlankBalogh

namespace Plank

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Plank :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #Plank = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum mk_compactPlank_le_continuum

/-- The embedded compact plank obstructs countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Plank :=
  BiconnectedBridgeTree.not_countablyTightSpace_of_not not_countablyTightSpace_compactPlank

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace Plank :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- An uncountable closed discrete set of grandchildren obstructs Lindelöfness. -/
theorem not_lindelofSpace : ¬LindelofSpace Plank :=
  BiconnectedBridgeTree.not_lindelofSpace

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set Plank) :=
  BiconnectedBridgeTree.not_secondCategory

end Plank

namespace BaloghOnly

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet BaloghOnly :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #BaloghOnly = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum mk_balogh_le_continuum

/-- The closed ultrafilter spine obstructs sequentiality. -/
theorem not_sequentialSpace : ¬SequentialSpace BaloghOnly :=
  BiconnectedBridgeTree.not_sequentialSpace

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace BaloghOnly :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- The strict descendant cones of the children of `.apex 0` refute the countable chain
condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set BaloghOnly), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  BiconnectedBridgeTree.not_countableChainCondition

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set BaloghOnly) :=
  BiconnectedBridgeTree.not_secondCategory

end BaloghOnly

namespace OrdinalSeed

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet OrdinalSeed :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #OrdinalSeed = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum
    (OrdinalCardinalities.omegaOne.le.trans aleph_one_le_continuum)

/-- Countable tightness passes from `ω₁` to the bridge tree. -/
theorem countablyTightSpace : CountablyTightSpace OrdinalSeed :=
  let : CountablyTightSpace OmegaOne := countablyTightSpace_of_firstCountable
  BiconnectedBridgeTree.countablyTightSpace

/-- The closed ultrafilter spine obstructs sequentiality. -/
theorem not_sequentialSpace : ¬SequentialSpace OrdinalSeed :=
  BiconnectedBridgeTree.not_sequentialSpace

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace OrdinalSeed :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- The strict descendant cones of the children of `.apex 0` refute the countable chain
condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set OrdinalSeed), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  BiconnectedBridgeTree.not_countableChainCondition

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set OrdinalSeed) :=
  BiconnectedBridgeTree.not_secondCategory

/-- The closed copy of `ω₁` obstructs metacompactness. -/
theorem not_metacompactSpace : ¬MetacompactSpace OrdinalSeed :=
  BiconnectedBridgeTree.not_metacompactSpace_of_not not_metacompactSpace_omegaOne

/-- The closed copy of `ω₁` obstructs full $T_4$ normality. -/
theorem not_fullyT4Space : ¬FullyT4Space OrdinalSeed :=
  BiconnectedBridgeTree.not_fullyT4Space_of_not not_fullyT4Space_omegaOne

end OrdinalSeed

namespace Point

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Point :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #Point = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum
    (by simp [one_le_aleph0.trans aleph0_le_continuum])

/-- Countable tightness passes from the singleton seed to the bridge tree. -/
theorem countablyTightSpace : CountablyTightSpace Point :=
  let : CountablyTightSpace Unit := countablyTightSpace_of_firstCountable
  BiconnectedBridgeTree.countablyTightSpace

/-- The closed ultrafilter spine obstructs sequentiality. -/
theorem not_sequentialSpace : ¬SequentialSpace Point :=
  BiconnectedBridgeTree.not_sequentialSpace

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace Point :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- An uncountable closed discrete set of grandchildren obstructs Lindelöfness. -/
theorem not_lindelofSpace : ¬LindelofSpace Point :=
  BiconnectedBridgeTree.not_lindelofSpace

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set Point) :=
  BiconnectedBridgeTree.not_secondCategory

end Point

namespace ClosedOrdinal

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet ClosedOrdinal :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #ClosedOrdinal = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum mk_onePoint_omegaOne_le_continuum

/-- The embedded closed ordinal space `[0, ω₁]` obstructs countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace ClosedOrdinal :=
  BiconnectedBridgeTree.not_countablyTightSpace_of_not not_countablyTightSpace_onePoint_omegaOne

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace ClosedOrdinal :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- An uncountable closed discrete set of grandchildren obstructs Lindelöfness. -/
theorem not_lindelofSpace : ¬LindelofSpace ClosedOrdinal :=
  BiconnectedBridgeTree.not_lindelofSpace

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set ClosedOrdinal) :=
  BiconnectedBridgeTree.not_secondCategory

end ClosedOrdinal

namespace BingH

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet BingH :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The embedded copy of Bing's Example H forces cardinality above $2^{\mathfrak{c}}$. -/
theorem not_cardinality_atMost : ¬(#BingH ≤ 2 ^ 𝔠) :=
  BiconnectedBridgeTree.not_cardinality_atMost_of_not BingExampleH.not_cardinality_atMost

/-- The embedded copy of Bing's Example H obstructs countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace BingH :=
  BiconnectedBridgeTree.not_countablyTightSpace_of_not not_countablyTightSpace_bingExampleH

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace BingH :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- The strict descendant cones of the children of `.apex 0` refute the countable chain
condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set BingH), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  BiconnectedBridgeTree.not_countableChainCondition

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set BingH) :=
  BiconnectedBridgeTree.not_secondCategory

/-- The closed copy of Bing's Example H obstructs metacompactness. -/
theorem not_metacompactSpace : ¬MetacompactSpace BingH :=
  BiconnectedBridgeTree.not_metacompactSpace_of_not BingExampleH.not_metacompactSpace

/-- The closed copy of Bing's Example H obstructs full $T_4$ normality. -/
theorem not_fullyT4Space : ¬FullyT4Space BingH :=
  BiconnectedBridgeTree.not_fullyT4Space_of_not BingExampleH.not_fullyT4Space

end BingH

namespace PlankOrdinal

/-- The countable set of apexes is a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet PlankOrdinal :=
  BiconnectedBridgeTree.hasCountableDispersionSet

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #PlankOrdinal = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum
    (mk_sum_le_continuum mk_compactPlank_le_continuum
      (OrdinalCardinalities.omegaOne.le.trans aleph_one_le_continuum))

/-- The embedded compact plank obstructs countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace PlankOrdinal :=
  BiconnectedBridgeTree.not_countablyTightSpace_of_not
    (not_countablyTightSpace_sum_left not_countablyTightSpace_compactPlank)

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace PlankOrdinal :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

/-- The strict descendant cones of the children of `.apex 0` refute the countable chain
condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set PlankOrdinal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  BiconnectedBridgeTree.not_countableChainCondition

/-- The tree is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set PlankOrdinal) :=
  BiconnectedBridgeTree.not_secondCategory

/-- The closed `ω₁` summand obstructs metacompactness. -/
theorem not_metacompactSpace : ¬MetacompactSpace PlankOrdinal := fun _ ↦
  not_metacompactSpace_omegaOne
    ((BiconnectedBridgeTree.isClosedEmbedding_base
      (B := (OnePoint OmegaOne × OnePoint ℕ) ⊕ OmegaOne)).comp
        IsClosedEmbedding.inr).metacompactSpace

/-- The closed `ω₁` summand obstructs full $T_4$ normality. -/
theorem not_fullyT4Space : ¬FullyT4Space PlankOrdinal := fun _ ↦
  not_fullyT4Space_omegaOne
    (fullyT4Space_of_isClosedEmbedding
      ((BiconnectedBridgeTree.isClosedEmbedding_base
        (B := (OnePoint OmegaOne × OnePoint ℕ) ⊕ OmegaOne)).comp IsClosedEmbedding.inr))

end PlankOrdinal

end TopologyByExample.BridgeProfiles
