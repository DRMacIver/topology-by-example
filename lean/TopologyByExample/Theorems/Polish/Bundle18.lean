/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Inseparable
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.Polish.Bundle16
public import TopologyByExample.Spaces.Polish.Bundle15
public import TopologyByExample.Spaces.Polish.Bundle06
import all TopologyByExample.Spaces.Polish.Bundle06
public import TopologyByExample.Spaces.GroupsAndActions.Bundle01
import all TopologyByExample.Spaces.GroupsAndActions.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.General.Bundle27
import all TopologyByExample.Spaces.General.Bundle27
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle02
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.General.Bundle22
import all TopologyByExample.Theorems.General.Bundle22
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.Separation.Bundle04

/-!
# `TopologyByExample.Theorems.Polish.Bundle18`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BiconnectedBridgeMainClosures
section _Consolidated_001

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
      dsimp [H]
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
    have : (base (B := B)) ⁻¹' {x | isStrictDesc w₀ x} = ∅ := by ext b; simp [isStrictDesc]
    rw [this]; exact isOpen_empty, fun w ↦ ?_⟩
  by_cases hw0 : w = w₀
  · subst hw0
    have heq : copy w ⁻¹' {x | isStrictDesc w x} = ({neg} ∪ range topPt)ᶜ := by
      ext y
      rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨u, rfl⟩
      · simp [not_isStrictDesc_self]
      · simp [isStrictDesc]
      · refine ⟨fun _ ↦ ?_, fun _ ↦ by rw [mem_preimage, copy_ord]; exact Or.inl rfl⟩
        rintro (h | ⟨n, hn⟩)
        · exact u.property.1 h
        · exact u.property.2 n hn.symm
    rw [heq]
    have htop : IsClosed (range topPt) := by simpa using isClosed_topPts univ
    exact (isClosed_singleton.union htop).isOpen_compl
  · by_cases hwd : isStrictDesc w₀ w
    · have heq : copy w ⁻¹' {x | isStrictDesc w₀ x} = (range topPt)ᶜ := by
        ext y
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨u, rfl⟩
        · simp [hwd, topPt_ne_neg]
        · simp [isStrictDesc]
        · refine ⟨fun _ ↦ ?_, fun _ ↦ by rw [mem_preimage, copy_ord]; exact Or.inr hwd⟩
          rintro ⟨n, hn⟩
          exact u.property.2 n hn.symm
      rw [heq]
      have htop : IsClosed (range topPt) := by simpa using isClosed_topPts univ
      exact htop.isOpen_compl
    · have heq : copy w ⁻¹' {x | isStrictDesc w₀ x} = ∅ := by
        ext y
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨u, rfl⟩
        · simp [hwd]
        · simp [isStrictDesc]
        · simp [isStrictDesc, hw0, hwd]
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
      · simp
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
  have h : IsClosed (range topPt) := by simpa using isClosed_topPts univ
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
        simp [ordinarySet, u.property.1, u.property.2, eq_comm]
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
          _ = ℵ₀ + #B := by simp [mk_sum]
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
          _ = #(layer d) * 𝔠 := by simp [mk_prod, mk_ord_eq_continuum]
          _ ≤ κ * κ := mul_le_mul' ih hc
          _ = κ := mul_eq_self hk
    let f : BiconnectedBridgeTree B → Σ d : ℕ, layer d := fun x ↦ ⟨x.depth, ⟨x, rfl⟩⟩
    have hf : Function.Injective f := fun x y h ↦ by
      have := congrArg (fun z : Σ d : ℕ, layer d ↦ z.2.val) h
      exact this
    calc #(BiconnectedBridgeTree B) ≤ #(Σ d : ℕ, layer d) := mk_le_of_injective hf
      _ = Cardinal.sum (fun d : ℕ ↦ #(layer d)) := mk_sigma _
      _ ≤ Cardinal.sum (fun _ : ℕ ↦ κ) := Cardinal.sum_le_sum _ _ hlayer
      _ = ℵ₀ * κ := by simp [Cardinal.sum_const]
      _ = κ := mul_eq_right hk hk aleph0_ne_zero
  · refine max_le (mk_le_of_injective base_injective) ?_
    have hi : Function.Injective (fun p : BiconnectedBridge.Ord ↦ child (B := B) (apex 0) p) :=
      fun _ _ h ↦ (child.inj h).2
    simpa [mk_ord_eq_continuum] using lift_mk_le_lift_mk_of_injective hi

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
      · simp [h0]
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
    _ = 𝔠 * ℵ₀ := by simp [mk_prod]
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

/-- The tree has cardinality continuum. -/
theorem cardinality_eq_continuum : #Plank = 𝔠 :=
  BiconnectedBridgeTree.cardinality_eq_continuum mk_compactPlank_le_continuum

/-- The embedded compact plank obstructs countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Plank :=
  BiconnectedBridgeTree.not_countablyTightSpace_of_not not_countablyTightSpace_compactPlank

/-- A finite bridge row contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace Plank :=
  BiconnectedBridgeTree.not_sequentiallyDiscreteSpace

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

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CantorDoubleLimits
section _Consolidated_002

/-!
# Two limits from a binary expansion and other obstructions to KC

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CantorDoubleLimits

open MultipleLimits

/-- Every sequence of distinct real points converges to both added points. -/
theorem fort : ¬ UniqueSequentialLimitsSpace (ModifiedFort ℝ) := by
  refine cofinite_trace ModifiedFort.some
    (a := ModifiedFort.infty false) (b := ModifiedFort.infty true) (by nofun) ?_ ?_
  all_goals exact fun U ho hu ↦ ModifiedFort.isOpen_iff.mp ho _ hu

open Spaces.CompactT1NonCompactOpenHomeoSpace in
/-- The sequence along the zero column converges to the apex and infinity. -/
theorem grid : ¬ UniqueSequentialLimitsSpace Point := by
  let f := fun n : ℕ ↦ Point.cell n 0
  have hi : Function.Injective f := fun _ _ h ↦ (Point.cell.inj h).1
  refine cofinite_trace f (a := Point.apex) (b := Point.infinity) (by nofun) ?_ ?_
  · intro U ho hu
    exact ((ho.2 hu).preimage hi.injOn).subset fun _ h ↦ ⟨by change (0 : ℤ) ≤ 0; exact le_rfl,h⟩
  · intro U ho hu
    exact (ho.1 hu).preimage hi.injOn

open CompactUltrafilterDoubledCantor in
/-- A punctured sequence in the base copy also tends to the twin point. -/
theorem doubled : ¬ UniqueSequentialLimitsSpace CompactUltrafilterDoubledCantor := by
  obtain ⟨u,ht⟩ := cantor_seq
  refine puncture base cantorBot (b := dup cantorBot) (by nofun) ht
    (fun _ ho ↦ (CompactUltrafilterDoubledCantor.isOpen_iff.mp ho).2.2.1) fun _ ho hu ↦ ?_
  obtain ⟨W,hw,hc,_,hh,_⟩ :=
    (CompactUltrafilterDoubledCantor.isOpen_iff.mp ho).2.2.2 cantorBot hu
  exact ⟨W,hw,hc,hh⟩

private def first (n : ℕ) := decide (n = 0)
private def rest (n : ℕ) := decide (n ≠ 0)

private theorem equal_height : cantorToUnit first = cantorToUnit rest := by
  have hf : cantorToUnit first = 1 / 2 := by
    unfold cantorToUnit
    rw [tsum_eq_single 0]
    · simp [first]
    · intro n hn
      simp [first,hn]
  have hall : cantorToUnit first + cantorToUnit rest = 1 := by
    unfold cantorToUnit
    rw [← (summable_cantorToUnit _).tsum_add (summable_cantorToUnit _)]
    refine Eq.trans ?_ hasSum_half_pow_succ.tsum_eq
    apply tsum_congr
    intro n
    by_cases hn : n = 0 <;> simp [first,rest,hn]
  linarith

private theorem limits : ∃ u : ℕ → CantorFiberSpace,
    Tendsto u atTop (𝓝 ⟨cantorBot,first⟩) ∧ Tendsto u atTop (𝓝 ⟨cantorBot,rest⟩) := by
  obtain ⟨u,ht⟩ := cantor_seq
  obtain ⟨ht,hn⟩ := tendsto_nhdsWithin_iff.mp ht
  have aux (y) (hy : cantorToUnit first = cantorToUnit y) :
      Tendsto (fun n ↦ (⟨u n,first⟩ : CantorFiberSpace)) atTop (𝓝 ⟨cantorBot,y⟩) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨A,B,J,ha,hx,_,_,_,hj,_,h⟩ := CantorFiberSpace.isOpen_iff.mp ho _ hu
    filter_upwards [ht (ha.mem_nhds hx),hn] with n h₁ h₂
    exact h _ h₁ h₂ _ (hy.symm ▸ hj)
  exact ⟨_,aux first rfl,aux rest equal_height⟩

private theorem different : (⟨cantorBot,first⟩ : CantorFiberSpace) ≠ ⟨cantorBot,rest⟩ := by
  intro h
  exact (by decide : true ≠ false) (congrArg (fun p : CantorFiberSpace ↦ p.snd 0) h)

open CompactDispersionCantor in
/-- The apex collapse does not identify the two points of height one half. -/
theorem dispersion : ¬ UniqueSequentialLimitsSpace CompactDispersionCantor := by
  intro h
  obtain ⟨u,hu,hv⟩ := limits
  have he := h.eq_of_tendsto ((continuous_mk.tendsto _).comp hu)
    ((continuous_mk.tendsto _).comp hv)
  exact different ((mk_eq_mk_of_ne_top
    (fun h ↦ Bool.false_ne_true (congrFun h 1))).mp he)

open CompactUltrafilterCantor in
/-- Both limits in the Cantor fibre space persist in the ultrafilter extension. -/
theorem ultra : ¬ UniqueSequentialLimitsSpace CompactUltrafilterCantor := by
  intro h
  obtain ⟨u,hu,hv⟩ := limits
  exact different (pt.inj (h.eq_of_tendsto ((continuous_pt.tendsto _).comp hu)
    ((continuous_pt.tendsto _).comp hv)))

/-- The compact non-Hausdorff factor has a nonclosed diagonal. -/
theorem rationalSquare : ¬ KCSpace (OnePoint ℚ × OnePoint ℚ) := by
  intro h
  have : KCSquare (OnePoint ℚ) := ⟨h⟩
  have := t2Space_of_compactSpace_of_kcSquare (X := OnePoint ℚ)
  exact OnePoint.coe_ne_infty (0 : ℚ) (OpcRationals.apply_eq_apply continuous_id _ _)

end CantorDoubleLimits

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.FrechetCWBaire
section _Consolidated_003

/-!
# Fréchet–Urysohn CW-complexes are Baire spaces

Let `X` be a CW-complex and write `Hₙ` for the union of the open cells of dimension greater
than `n`. A compact set meets only finitely many cells, so it misses `Hₙ` for large `n`.

Suppose that `X` is Fréchet–Urysohn and that `V` is a nonempty open set in which every `Hₙ` is
dense. Take `x ∈ V`, a sequence `bₙ → x` in `V \ {x}`, and for each `n` a sequence `aₙₘ → bₙ`
in `(V ∩ Hₙ) \ {x, bₙ}`. Then `x` lies in the closure of the set of all `aₙₘ`, so a sequence of
these points converges to `x`. That sequence and `x` form a compact set, which misses some `H_D`,
so the sequence uses only the rows `n < D`. The closure of those finitely many rows consists of
the rows together with the limits `bₙ`, which does not contain `x`: a contradiction.

So every nonempty open set `V` has a nonempty open part `U` that meets only cells of dimension at
most some `N`. The part of `U` in a cell of largest dimension meeting `U` is open and lies in a
compact closed cell, so it is a nonempty locally compact open set. Hence `X` is a Baire space,
and there is no Fréchet–Urysohn CW-complex that is not a Baire space.

The declarations are in the namespace `TopologyByExample.FrechetCWBaire`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample.CWComplexes

namespace TopologyByExample.FrechetCWBaire

variable {X : Type*} [TopologicalSpace X]

/-- The union of the open cells of dimension greater than `n`. -/
def high [cw : Topology.CWComplex (univ : Set X)] (n : ℕ) : Set X :=
  ⋃ (k : ℕ) (_ : n < k) (i : cw.cell k), cwOpenCell k i

/-- The sets `high n` decrease with `n`. -/
theorem high_anti [Topology.CWComplex (univ : Set X)] {m n : ℕ} (h : m ≤ n) :
    high (X := X) n ⊆ high m := by
  intro y hy
  simp only [high, mem_iUnion] at hy ⊢
  obtain ⟨k, hk, i, hi⟩ := hy
  exact ⟨k, lt_of_le_of_lt h hk, i, hi⟩

/-- A compact set misses all cells of large dimension. -/
theorem exists_disjoint_high [T2Space X] [cw : Topology.CWComplex (univ : Set X)] {K : Set X}
    (hK : IsCompact K) : ∃ D, Disjoint K (high D) := by
  obtain ⟨D, hD⟩ := ((cw_isCompact_finite_openCells hK).image Sigma.fst).bddAbove
  refine ⟨D, disjoint_left.mpr fun y hyK hy ↦ ?_⟩
  simp only [high, mem_iUnion] at hy
  obtain ⟨k, hk, i, hi⟩ := hy
  exact absurd (hD ⟨⟨k, i⟩, ⟨y, hyK, hi⟩, rfl⟩) (not_le.mpr hk)

/-- If every `high n` is dense in `V`, each point of `V` is a limit of points of `V ∩ high n`
avoiding a given compact set. -/
theorem mem_closure_sdiff [T2Space X] [Topology.CWComplex (univ : Set X)] {V K : Set X}
    (hV : ∀ n, V ⊆ closure (V ∩ high n)) (hK : IsCompact K) {b : X} (hb : b ∈ V) (n : ℕ) :
    b ∈ closure ((V ∩ high n) \ K) := by
  obtain ⟨D, hD⟩ := exists_disjoint_high hK
  refine mem_closure_iff.mpr fun o ho hbo ↦ ?_
  obtain ⟨y, hyo, hyV, hy⟩ := mem_closure_iff.mp (hV (max n D) hb) o ho hbo
  exact ⟨y, hyo, ⟨hyV, high_anti (le_max_left _ _) hy⟩,
    fun hyK ↦ disjoint_left.mp hD hyK (high_anti (le_max_right _ _) hy)⟩

/-- In a Fréchet–Urysohn CW-complex, cells of large dimension are not dense in a nonempty open
set. -/
theorem exists_not_subset_closure_high [T2Space X] [FrechetUrysohnSpace X]
    [Topology.CWComplex (univ : Set X)] {V : Set X} (hne : V.Nonempty) :
    ∃ n, ¬ V ⊆ closure (V ∩ high n) := by
  by_contra! hV
  obtain ⟨x, hx⟩ := hne
  obtain ⟨b, hbm, hbx⟩ := mem_closure_iff_seq_limit.mp
    (mem_closure_sdiff hV (isCompact_singleton (x := x)) hx 0)
  choose a ham hab using fun n ↦ mem_closure_iff_seq_limit.mp
    (mem_closure_sdiff hV ((isCompact_singleton (x := x)).insert (b n)) (hbm n).1.1 n)
  let A := ⋃ n, range (a n)
  have hxA : x ∈ closure A := by
    have hb : range b ⊆ closure A := by
      rintro _ ⟨n, rfl⟩
      exact closure_mono (subset_iUnion (fun n ↦ range (a n)) n)
        (mem_closure_of_tendsto (hab n) (Eventually.of_forall fun m ↦ mem_range_self m))
    exact closure_minimal hb isClosed_closure
      (mem_closure_of_tendsto hbx (Eventually.of_forall fun n ↦ mem_range_self n))
  obtain ⟨u, huA, hux⟩ := mem_closure_iff_seq_limit.mp hxA
  obtain ⟨D, hD⟩ := exists_disjoint_high hux.isCompact_insert_range
  have hsub : range u ⊆ ⋃ n ∈ Iio D, range (a n) := by
    rintro _ ⟨k, rfl⟩
    obtain ⟨n, m, hm⟩ : ∃ n m, a n m = u k := by simpa [A] using huA k
    have hn : n < D := not_le.mp fun hle ↦ disjoint_left.mp hD
      (mem_insert_of_mem _ (mem_range_self k)) (hm ▸ high_anti hle (ham n m).1.2)
    exact mem_biUnion hn ⟨m, hm⟩
  have hx' : x ∈ closure (⋃ n ∈ Iio D, range (a n)) := closure_mono hsub
    (mem_closure_of_tendsto hux (Eventually.of_forall fun k ↦ mem_range_self k))
  rw [(finite_Iio D).closure_biUnion] at hx'
  obtain ⟨n, -, hxn⟩ := mem_iUnion₂.mp hx'
  have hcl : closure (range (a n)) ⊆ insert (b n) (range (a n)) :=
    closure_minimal (subset_insert _ _) (hab n).isCompact_insert_range.isClosed
  rcases hcl hxn with h | ⟨m, hm⟩
  · exact (hbm n).2 (h ▸ rfl)
  · exact (ham n m).2 (Or.inr hm)

/-- Every Fréchet–Urysohn CW-complex is a Baire space. -/
theorem baireSpace [h : CWComplexSpace X] [FrechetUrysohnSpace X] : BaireSpace X := by
  classical
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun U₀ hu₀ hne₀ ↦ ?_⟩
  obtain ⟨N, hN⟩ := exists_not_subset_closure_high hne₀
  obtain ⟨x, hxU, hx⟩ := not_subset.mp hN
  have hx' := mt mem_closure_iff.mpr hx
  push Not at hx'
  obtain ⟨o, hoo, hxo, hdisj⟩ := hx'
  let U := o ∩ U₀
  have hu : IsOpen U := hoo.inter hu₀
  let dims := {m : ℕ | ∃ j : cw.cell m, (U ∩ cwOpenCell m j).Nonempty}
  have hb : BddAbove dims := by
    refine ⟨N, fun m ⟨j, y, hyU, hyj⟩ ↦ not_lt.mp fun hgt ↦ ?_⟩
    refine eq_empty_iff_forall_notMem.mp hdisj y ⟨hyU.1, hyU.2, ?_⟩
    simp only [high, mem_iUnion]
    exact ⟨m, hgt, j, hyj⟩
  have hne : dims.Nonempty := by
    have hcov : (⋃ n, ⋃ i : cw.cell n, cwOpenCell n i) = (univ : Set X) :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x :
      x ∈ ⋃ n, ⋃ i : cw.cell n, cwOpenCell n i)
    exact ⟨n, i, x, ⟨hxo, hxU⟩, hi⟩
  obtain ⟨i, hi⟩ := Nat.sSup_mem hne hb
  let V := U ∩ cwOpenCell (sSup dims) i
  have hv : IsOpen V := open_inter_of_max hu i fun m j hj ↦ le_csSup hb ⟨j, hj⟩
  have hs : V ⊆ cwClosedCell (sSup dims) i := inter_subset_right.trans
    (Topology.CWComplex.openCell_subset_closedCell _ _)
  have : CompactSpace (cwClosedCell (sSup dims) i) :=
    isCompact_iff_compactSpace.mp Topology.CWComplex.isCompact_closedCell
  have : LocallyCompactSpace V :=
    (IsOpenEmbedding.inclusion hs (hv.preimage continuous_subtypeVal)).locallyCompactSpace
  have : Nonempty V := hi.to_subtype
  obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen (fun n ↦ (ho n).preimage
    (continuous_subtypeVal (p := (· ∈ V)))) (fun n ↦
      (hd n).preimage hv.isOpenMap_subtypeVal)).nonempty
  exact ⟨y.val, y.property.1.2, mem_iInter.mpr (fun n ↦ mem_iInter.mp hy n)⟩

end TopologyByExample.FrechetCWBaire

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.LocallyPseudometrizableBaire
section _Consolidated_004

/-!
# Locally pseudometrizable spaces: Baire category, and developable spaces

A weakly locally compact space in which every point has an open neighbourhood that is regular as
a subspace is a Baire space. Locally pseudometrizable spaces satisfy the local regularity
hypothesis, and so do the first countable spaces of the classes treated here: first countable
hemicompact spaces, and `k_{ω,1}`-spaces, are weakly locally compact once one passes to the
Kolmogorov quotient.

A developable collectionwise normal space has a σ-discrete, hence σ-locally finite, base.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace TopologyByExample.CompactTests

namespace TopologyByExample.SatK

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The local regularity condition on an open set `U`: closed-in-`U` neighbourhoods are cofinal
around each of its points. -/
def LocallyRegularOn (U : Set X) : Prop :=
  ∀ y ∈ U, ∀ O ∈ 𝓝 y, ∃ V ∈ 𝓝 y, closure V ∩ U ⊆ O

/-- An open regular subspace satisfies the local regularity condition. -/
theorem locallyRegularOn_of_regularSpace {U : Set X} (hU : IsOpen U) [RegularSpace U] :
    LocallyRegularOn U := by
  intro y hy O hO
  have hO' : (Subtype.val ⁻¹' O : Set U) ∈ 𝓝 (⟨y, hy⟩ : U) :=
    (continuous_subtypeVal.tendsto _) hO
  obtain ⟨C, ⟨hC, hCc⟩, hCO⟩ := (closed_nhds_basis (⟨y, hy⟩ : U)).mem_iff.mp hO'
  refine ⟨Subtype.val '' C, hU.isOpenMap_subtypeVal.image_mem_nhds hC, ?_⟩
  rintro z ⟨hzc, hzU⟩
  have hz : (⟨z, hzU⟩ : U) ∈ closure C :=
    closure_subtype.mpr (by simpa [Set.image_image] using hzc)
  exact hCO (hCc.closure_eq ▸ hz)

/-- Each point of a locally pseudometrizable space has an open neighbourhood satisfying the local
regularity condition. -/
theorem exists_locallyRegularOn [LocallyPseudoMetrizableSpace X] (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ LocallyRegularOn U := by
  obtain ⟨s, hs, hm⟩ := LocallyPseudoMetrizableSpace.out (X := X) x
  have hr : RegularSpace s := inferInstance
  have : RegularSpace (interior s) :=
    (Topology.IsEmbedding.inclusion (interior_subset : interior s ⊆ s)).isInducing.regularSpace
  exact ⟨interior s, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs,
    locallyRegularOn_of_regularSpace isOpen_interior⟩

/-- The inductive step of the Baire argument: given finitely many locally regular open sets,
every nonempty open set contains a smaller nonempty open set whose closure meets their union
inside the original set and a given dense open set. -/
theorem exists_step {t : Finset X} {U : X → Set X} (hU : ∀ x ∈ t, IsOpen (U x))
    (hR : ∀ x ∈ t, LocallyRegularOn (U x)) {V G : Set X} (hV : IsOpen V) (hVn : V.Nonempty)
    (hG : IsOpen G) (hGd : Dense G) :
    ∃ V' : Set X, IsOpen V' ∧ V'.Nonempty ∧ V' ⊆ V ∧
      closure V' ∩ (⋃ x ∈ t, U x) ⊆ V ∩ G := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨V, hV, hVn, subset_rfl, by simp⟩
  | insert a t ha ih =>
    obtain ⟨V', hV'o, hV'n, hV'V, hV'c⟩ :=
      ih (fun x hx ↦ hU x (Finset.mem_insert_of_mem hx))
        (fun x hx ↦ hR x (Finset.mem_insert_of_mem hx))
    rw [Finset.set_biUnion_insert]
    have hUa : IsOpen (U a) := hU a (Finset.mem_insert_self _ _)
    by_cases hmeet : (V' ∩ U a).Nonempty
    · obtain ⟨y, ⟨hyV', hyUa⟩, hyG⟩ :=
        hGd.inter_open_nonempty (V' ∩ U a) (hV'o.inter hUa) hmeet
      have hA : IsOpen (V' ∩ G) := hV'o.inter hG
      obtain ⟨W, hW, hWA⟩ := hR a (Finset.mem_insert_self _ _) y hyUa (V' ∩ G)
        (hA.mem_nhds ⟨hyV', hyG⟩)
      refine ⟨interior W ∩ (V' ∩ G), isOpen_interior.inter hA,
        ⟨y, mem_interior_iff_mem_nhds.mpr hW, hyV', hyG⟩,
        inter_subset_right.trans (inter_subset_left.trans hV'V), ?_⟩
      rintro z ⟨hzc, hzU | hzU⟩
      · have h1 : z ∈ V' ∩ G :=
          hWA ⟨closure_mono (inter_subset_left.trans interior_subset) hzc, hzU⟩
        exact ⟨hV'V h1.1, h1.2⟩
      · exact hV'c ⟨closure_mono (inter_subset_right.trans inter_subset_left) hzc, hzU⟩
    · refine ⟨V', hV'o, hV'n, hV'V, ?_⟩
      rintro z ⟨hzc, hzU | hzU⟩
      · exfalso
        obtain ⟨w, hw, hwU⟩ := mem_closure_iff_nhds.mp hzc (U a) (hUa.mem_nhds hzU)
        exact hmeet ⟨w, hwU, hw⟩
      · exact hV'c ⟨hzc, hzU⟩

/-- A weakly locally compact space in which every point has an open locally regular neighbourhood
is a Baire space. -/
theorem baireSpace_of_locallyRegularOn [WeaklyLocallyCompactSpace X]
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ LocallyRegularOn U) : BaireSpace X := by
  classical
  refine ⟨fun f hfo hfd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro W hWo hWn
  obtain ⟨x, hxW⟩ := hWn
  obtain ⟨K, hKc, hKx⟩ := exists_compact_mem_nhds x
  choose! U hUo hUx hUr using h
  obtain ⟨t, -, ht⟩ := hKc.elim_nhds_subcover U fun y _ ↦ (hUo y).mem_nhds (hUx y)
  have hstep (V G : Set X) (hV : IsOpen V) (hVn : V.Nonempty) (hG : IsOpen G) (hGd : Dense G) :
      ∃ V' : Set X, IsOpen V' ∧ V'.Nonempty ∧ V' ⊆ V ∧ closure V' ∩ K ⊆ V ∩ G := by
    obtain ⟨V', h1, h2, h3, h4⟩ := exists_step (t := t) (U := U) (fun y _ ↦ hUo y)
      (fun y _ ↦ hUr y) hV hVn hG hGd
    exact ⟨V', h1, h2, h3, fun z hz ↦ h4 ⟨hz.1, ht hz.2⟩⟩
  let S : Type u := {V : Set X // IsOpen V ∧ V.Nonempty}
  choose next hno hnn hns hnc using fun (n : ℕ) (V : S) ↦
    hstep V.val (f n) V.property.1 V.property.2 (hfo n) (hfd n)
  let V0 : S := ⟨interior K ∩ W, isOpen_interior.inter hWo,
    ⟨x, mem_interior_iff_mem_nhds.mpr hKx, hxW⟩⟩
  let seq : ℕ → S := fun n ↦ Nat.rec V0 (fun m V ↦ ⟨next m V, hno m V, hnn m V⟩) n
  have hseq (n : ℕ) : (seq (n + 1)).val = next n (seq n) := rfl
  have hsub (n : ℕ) : (seq (n + 1)).val ⊆ (seq n).val := by
    rw [hseq]; exact hns n (seq n)
  have hK (n : ℕ) : (seq n).val ⊆ K := by
    induction n with
    | zero => exact fun z hz ↦ interior_subset hz.1
    | succ n ih => exact (hsub n).trans ih
  have hanti : Antitone fun n ↦ (seq n).val := antitone_nat_of_succ_le hsub
  have hCs (n : ℕ) : closure (seq (n + 1)).val ∩ K ⊆ (seq n).val ∩ f n := by
    have := hnc n (seq n)
    rw [← hseq] at this
    exact this
  obtain ⟨y, hyK, hy⟩ := hKc.inter_iInter_nonempty (fun n ↦ closure (seq n).val)
    (fun n ↦ isClosed_closure) fun u ↦ by
      obtain ⟨N, hN⟩ := Finset.exists_nat_subset_range u
      obtain ⟨z, hz⟩ := (seq N).property.2
      refine ⟨z, hK N hz, mem_iInter₂.mpr fun i hi ↦ subset_closure ?_⟩
      have hi' : i < N := by simpa using hN hi
      exact hanti hi'.le hz
  rw [mem_iInter] at hy
  exact ⟨y, (hCs 0 ⟨hy 1, hyK⟩).1.2, mem_iInter.mpr fun n ↦ (hCs n ⟨hy (n + 1), hyK⟩).2⟩

/-- A locally pseudometrizable weakly locally compact space is a Baire space. -/
theorem baireSpace_of_locallyPseudoMetrizable [LocallyPseudoMetrizableSpace X]
    [WeaklyLocallyCompactSpace X] : BaireSpace X :=
  baireSpace_of_locallyRegularOn exists_locallyRegularOn

/-- Preimages of compact sets under the quotient to the Kolmogorov quotient are compact. -/
theorem isCompact_preimage_separationQuotient_mk {L : Set (SeparationQuotient X)}
    (hL : IsCompact L) : IsCompact (SeparationQuotient.mk ⁻¹' L : Set X) := by
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have hopen := (SeparationQuotient.isOpenQuotientMap_mk (X := X)).isOpenMap
  obtain ⟨t, ht⟩ := hL.elim_finite_subcover (fun i ↦ SeparationQuotient.mk '' U i)
    (fun i ↦ hopen _ (hU i)) fun z hz ↦ by
      obtain ⟨a, rfl⟩ := SeparationQuotient.surjective_mk z
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hz)
      exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ hi⟩
  refine ⟨t, fun a ha ↦ ?_⟩
  obtain ⟨i, hi, hai⟩ := mem_iUnion₂.mp (ht (show SeparationQuotient.mk a ∈ L from ha))
  exact mem_iUnion₂.mpr ⟨i, hi, by
    rw [← SeparationQuotient.preimage_image_mk_open (hU i)]; exact hai⟩

/-- An `R₀` space which is a `k_{ω,1}`-space is hemicompact. -/
theorem hemicompact_of_kOmega [R0Space X] (h : KOmega false X) : Hemicompact X := by
  have h' : KOmega false (SeparationQuotient X) :=
    omega_quotient SeparationQuotient.isQuotientMap_mk h
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  obtain ⟨hQ⟩ := omega_hemi h'
  obtain ⟨L, hL, hc⟩ := hQ
  refine ⟨fun m ↦ SeparationQuotient.mk ⁻¹' L m, fun m ↦
    isCompact_preimage_separationQuotient_mk (hL m), fun A hA ↦ ?_⟩
  obtain ⟨m, hm⟩ := hc _ (hA.image SeparationQuotient.continuous_mk)
  exact ⟨m, fun a ha ↦ hm (mem_image_of_mem _ ha)⟩

/-- A `k_{ω,1}`-space which is locally pseudometrizable is a Baire space. -/
theorem baireSpace_of_kOmega (h : KOmega false X) [LocallyPseudoMetrizableSpace X] :
    BaireSpace X := by
  have : R0Space X := LocallyPseudoMetrizableSpace.r0
  have : FirstCountableTopology X := LocallyPseudoMetrizableSpace.firstCountable
  have := hemicompact_of_kOmega h
  have : WeaklyLocallyCompactSpace X := first_hemi
  exact baireSpace_of_locallyPseudoMetrizable

/-- A developable collectionwise normal space has a σ-locally finite base. -/
theorem sigmaLocallyFiniteBase_of_developable [CollectionwiseNormalSpace X]
    [h : Develop.Developable X] : SigmaLocallyFiniteBase X := by
  obtain ⟨V, ho, hf⟩ := h.out
  have : SigmaDiscreteBase X := sigmaDiscreteBase_of_development {
    cover := fun n ↦ range (V n)
    isOpen := fun n _ ⟨x, he⟩ ↦ he ▸ (ho n x).1
    sUnion_eq := fun n ↦ eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨_, mem_range_self x, (ho n x).2⟩
    refines := by
      intro x U hu hx
      obtain ⟨n, hn⟩ := hf x U (hu.mem_nhds hx)
      exact ⟨n, forall_mem_range.mpr hn⟩ }
  infer_instance

end TopologyByExample.SatK

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.PolishSpacesZeroDimClose
section _Consolidated_005

/-!
# Zero-dimensional Polish closure and crowded wedge CDH transfers

This file proves the small set of sum and closed-point wedge transfer laws that complete the
classification of zero-dimensional Polish spaces (`20/20` patterns resolved with zero unresolved
candidates) and allow crowded locally compact summands to trigger wedge obstructions without an
explicit `Nontrivial` condition:

* `TopologyByExample.PolishSpaces.sum_not_cdh_of_scattered_not_discrete_left`,
  `TopologyByExample.PolishSpaces.sum_not_cdh_of_scattered_not_discrete_right`: disjoint sums with
  a non-discrete scattered summand are not countable dense homogeneous.
* `TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_lc_crowded_left`,
  `TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_lc_crowded_nlc`:
  crowded locally compact summands in a closed-point wedge witness failure of nowhere local
  compactness and homogeneity.
* `TopologyByExample.PolishSpaces.wedge_not_cdh_of_lc_crowded_nlc`:
  a closed-point wedge of a crowded locally compact Hausdorff space with a nowhere locally compact
  space has a non-closed invariant open locally compact locus and therefore fails countable dense
  homogeneity.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

private lemma nontrivial_of_hasClosedPoint_noIsolated {X : Type*} [TopologicalSpace X]
    [hX : HasClosedPoint X] (hno : ¬HasIsolatedPoint X) : Nontrivial X := by
  let x := ClosedPointWedge.canonicalBasepoint hX
  by_contra hnt
  rw [not_nontrivial_iff_subsingleton] at hnt
  have hopen : IsOpen ({x} : Set X) := by
    have : ({x} : Set X) = univ := eq_univ_of_forall fun y ↦ Subsingleton.elim y x
    rw [this]
    exact isOpen_univ
  exact hno ⟨x, hopen⟩

/-- A disjoint sum whose left summand is scattered and not discrete fails countable dense
homogeneity (the isolated points are not closed). -/
theorem sum_not_cdh_of_scattered_not_discrete_left {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology X] [SecondCountableTopology Y]
    [ScatteredSpace X] (hnd : ¬DiscreteTopology X) :
    ¬CountableDenseHomogeneousSpace (X ⊕ Y) := by
  intro _
  have hcl : IsClosed {z : X ⊕ Y | IsOpen ({z} : Set (X ⊕ Y))} :=
    (cdh_isClopen_isolatedPoints (X := X ⊕ Y)).isClosed
  have hnotall : ∃ x : X, ¬IsOpen ({x} : Set X) := by
    by_contra hall
    push Not at hall
    exact hnd (discreteTopology_iff_forall_isOpen.2 fun s ↦ by
      rw [← biUnion_of_singleton s]
      exact isOpen_biUnion fun x _ ↦ hall x)
  obtain ⟨x, hx⟩ := hnotall
  have hmem : Sum.inl x ∈ closure {z : X ⊕ Y | IsOpen ({z} : Set (X ⊕ Y))} := by
    rw [mem_closure_iff]
    intro U hUo hxU
    have hpre : IsOpen (Sum.inl ⁻¹' U : Set X) := hUo.preimage continuous_inl
    obtain ⟨u, huU, V, hVn, hVsub⟩ :=
      ScatteredSpace.exists_isolated (s := (Sum.inl ⁻¹' U : Set X)) ⟨x, hxU⟩
    obtain ⟨W, hWV, hWo, huW⟩ := mem_nhds_iff.1 hVn
    have huOpenX : IsOpen ({u} : Set X) := by
      have heq : ({u} : Set X) = W ∩ (Sum.inl ⁻¹' U) := by
        refine Subset.antisymm (singleton_subset_iff.2 ⟨huW, huU⟩) ?_
        rintro a ⟨haW, haU⟩
        exact hVsub ⟨hWV haW, haU⟩
      rw [heq]
      exact hWo.inter hpre
    refine ⟨Sum.inl u, huU, ?_⟩
    change IsOpen ({Sum.inl u} : Set (X ⊕ Y))
    rw [← image_singleton (f := Sum.inl)]
    exact Topology.IsOpenEmbedding.inl.isOpenMap _ huOpenX
  rw [hcl.closure_eq] at hmem
  have hxOpen : IsOpen ({x} : Set X) := by
    have : ({x} : Set X) = Sum.inl ⁻¹' ({Sum.inl x} : Set (X ⊕ Y)) := by
      ext y; simp
    rw [this]
    exact hmem.preimage continuous_inl
  exact hx hxOpen

/-- A disjoint sum whose right summand is scattered and not discrete fails countable dense
homogeneity. -/
theorem sum_not_cdh_of_scattered_not_discrete_right {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology X] [SecondCountableTopology Y]
    [ScatteredSpace Y] (hnd : ¬DiscreteTopology Y) :
    ¬CountableDenseHomogeneousSpace (X ⊕ Y) := fun _ ↦
  sum_not_cdh_of_scattered_not_discrete_left (X := Y) (Y := X) hnd
    ((Homeomorph.countableDenseHomogeneousSpace_iff (Homeomorph.sumComm X Y)).1 inferInstance)

/-- A closed-point wedge with a crowded locally compact Hausdorff left summand is not nowhere
locally compact. -/
theorem wedge_not_nowhereLocallyCompact_of_lc_crowded_left {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [HasClosedPoint X] [HasClosedPoint Y]
    [LocallyCompactSpace X] (hno : ¬HasIsolatedPoint X) :
    ¬NowhereLocallyCompactSpace (ClosedPointWedge X Y) := by
  have _ : Nontrivial X := nontrivial_of_hasClosedPoint_noIsolated hno
  exact wedge_not_nowhereLocallyCompact_of_locallyCompact_left

/-- A closed-point wedge mixing a crowded locally compact Hausdorff left summand with a nowhere
locally compact right summand is not homogeneous. -/
theorem wedge_not_homogeneous_of_lc_crowded_nlc {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [HasClosedPoint X] [HasClosedPoint Y]
    [LocallyCompactSpace X] (hno : ¬HasIsolatedPoint X)
    [NowhereLocallyCompactSpace Y] :
    ¬HomogeneousSpace (ClosedPointWedge X Y) := by
  have _ : Nontrivial X := nontrivial_of_hasClosedPoint_noIsolated hno
  exact wedge_not_homogeneous_of_locallyCompact_nowhereLocallyCompact

/-- A closed-point wedge mixing a crowded locally compact Hausdorff left summand with a nowhere
locally compact right summand fails countable dense homogeneity, since its locally compact locus
is a non-closed invariant open set. -/
theorem wedge_not_cdh_of_lc_crowded_nlc {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [SecondCountableTopology (ClosedPointWedge X Y)]
    [LocallyCompactSpace X] (hno : ¬HasIsolatedPoint X)
    [NowhereLocallyCompactSpace Y] :
    ¬CountableDenseHomogeneousSpace (ClosedPointWedge X Y) := by
  intro hcdh
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  have hx₀ := ClosedPointWedge.isClosed_canonicalBasepoint hX
  have _ : CountableDenseHomogeneousSpace (WedgeAt X Y x₀ y₀) :=
    (Homeomorph.countableDenseHomogeneousSpace_iff
      (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).1 hcdh
  have _ : SecondCountableTopology (WedgeAt X Y x₀ y₀) :=
    (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.isInducing.secondCountableTopology
  let U : Set (WedgeAt X Y x₀ y₀) :=
    {z | ∃ K : Set (WedgeAt X Y x₀ y₀), IsCompact K ∧ K ∈ 𝓝 z}
  have hUo : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    rintro z ⟨K, hKc, hKz⟩
    exact Filter.mem_of_superset (interior_mem_nhds.2 hKz) fun w hw ↦
      ⟨K, hKc, mem_nhds_iff.2 ⟨interior K, interior_subset, isOpen_interior, hw⟩⟩
  have hUinv : ∀ h : WedgeAt X Y x₀ y₀ ≃ₜ WedgeAt X Y x₀ y₀, h '' U = U := fun h ↦ by
    ext w
    constructor
    · rintro ⟨z, ⟨K, hKc, hKz⟩, rfl⟩
      exact ⟨h '' K, hKc.image h.continuous, h.isOpenMap.image_mem_nhds hKz⟩
    · intro ⟨K, hKc, hKw⟩
      refine ⟨h.symm w, ⟨h.symm '' K, hKc.image h.symm.continuous, ?_⟩, h.apply_symm_apply w⟩
      exact h.symm.isOpenMap.image_mem_nhds hKw
  have hUcl : IsClosed U := (cdh_secondCountable_invariant_open_isClopen hUo hUinv).isClosed
  have hg_notU : (WedgeAt.glue : WedgeAt X Y x₀ y₀) ∉ U := by
    rintro ⟨K, hKc, hKg⟩
    have hclR := WedgeAt.isClosedEmbedding_inr (Y := Y) (y₀ := y₀) hx₀
    exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.1 inferInstance) y₀
      ⟨WedgeAt.inr ⁻¹' K,
        WedgeAt.continuous_inr.continuousAt.preimage_mem_nhds
          (by rw [WedgeAt.inr_base]; exact hKg),
        hclR.isCompact_preimage hKc⟩
  have hg_cl : (WedgeAt.glue : WedgeAt X Y x₀ y₀) ∈ closure U := by
    rw [mem_closure_iff]
    intro V hVo hgV
    have hVpre : IsOpen (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' V) :=
      hVo.preimage WedgeAt.continuous_inl
    have hx₀V : x₀ ∈ WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' V := by
      change WedgeAt.inl x₀ ∈ V
      rwa [WedgeAt.inl_base]
    have hne : ((WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' V) \ {x₀}).Nonempty := by
      by_contra hempty
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
      have heq : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' V = {x₀} :=
        Subset.antisymm hempty (singleton_subset_iff.2 hx₀V)
      exact hno ⟨x₀, heq ▸ hVpre⟩
    obtain ⟨x, hxV, hxx₀⟩ := hne
    obtain ⟨K, hKn, hKsub, hKc⟩ := LocallyCompactSpace.local_compact_nhds x ({x₀}ᶜ)
      (hx₀.isOpen_compl.mem_nhds hxx₀)
    obtain ⟨W, hWK, hWo, hxW⟩ := mem_nhds_iff.1 hKn
    have hWo' : IsOpen (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' W) :=
      WedgeAt.isOpen_image_inl_of_notMem hWo (fun h ↦ hKsub (hWK h) rfl)
    have hxU : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) x ∈ U :=
      ⟨WedgeAt.inl '' K, hKc.image WedgeAt.continuous_inl,
        mem_nhds_iff.2 ⟨WedgeAt.inl '' W, image_mono hWK, hWo', ⟨x, hxW, rfl⟩⟩⟩
    exact ⟨WedgeAt.inl x, hxV, hxU⟩
  exact hg_notU (hUcl.closure_eq ▸ hg_cl)

end TopologyByExample.PolishSpaces

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.WedgeHomotopyAndBaireTransfers
section _Consolidated_006

/-!
# Closed-point wedge sums with an ultraconnected summand

Let `Y` be ultraconnected and `y₀` a closed point of `Y`. Then `y₀` lies in every nonempty
closed set of `Y`, so every open set of the wedge `X ∨ Y` that contains the glued point contains
the whole of `Y`. Consequently collapsing `Y` to the glued point is homotopic to the identity,
and `X` is homotopy equivalent to `X ∨ Y`. This transfers contractibility and simple connectedness.

Other facts about wedges proved here: a nontrivial ultraconnected summand with an isolated point
gives an isolated point of the wedge; wedges reflect acyclicity and asphericity (the summands are
retracts); and a closed-point wedge reflects the Baire property to a summand without isolated
points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology ContinuousMap

universe u v

namespace TopologyByExample.SatX2

namespace Wedge

open TopologyByExample.WedgeAt

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {x₀ : X} {y₀ : Y}

/-- In an ultraconnected space, a closed point lies in the closure of every point. -/
theorem mem_closure_of_closed [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y)) (y : Y) :
    y₀ ∈ closure ({y} : Set Y) := by
  obtain ⟨z, hz, hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty y y₀
  rw [hy₀.closure_eq, mem_singleton_iff] at hz'
  exact hz' ▸ hz

/-- In an ultraconnected space, an open set containing a closed point is everything. -/
theorem eq_univ_of_mem [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y)) {U : Set Y}
    (hU : IsOpen U) (h : y₀ ∈ U) : U = univ := by
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨z, hz, hzy⟩ := mem_closure_iff.mp (mem_closure_of_closed hy₀ y) U hU h
  rw [mem_singleton_iff] at hzy
  exact hzy ▸ hz

/-- An open set of the wedge containing the glued point contains the right summand. -/
theorem inr_mem_of_glue_mem [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y))
    {U : Set (WedgeAt X Y x₀ y₀)} (hU : IsOpen U) (h : (glue : WedgeAt X Y x₀ y₀) ∈ U)
    (y : Y) :
    inr y ∈ U := by
  have h1 : IsOpen (inr ⁻¹' U : Set Y) := hU.2
  have h2 : y₀ ∈ (inr ⁻¹' U : Set Y) := by simpa using h
  have := eq_univ_of_mem hy₀ h1 h2
  have h3 : y ∈ (inr ⁻¹' U : Set Y) := this ▸ mem_univ y
  exact h3

/-- Collapsing the right summand is the end of a homotopy from the identity. -/
def contraction [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y)) :
    Homotopy (ContinuousMap.id (WedgeAt X Y x₀ y₀))
      ((⟨inl, continuous_inl⟩ : C(X, WedgeAt X Y x₀ y₀)).comp
        ⟨retractLeft, continuous_retractLeft⟩) where
  toFun p := if p.1 = 1 then inl (retractLeft p.2) else p.2
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    have hV : IsOpen ((fun w : WedgeAt X Y x₀ y₀ ↦ inl (retractLeft w)) ⁻¹' U) :=
      hU.preimage ((TopologyByExample.WedgeAt.continuous_inl (X := X) (Y := Y) (x₀ := x₀)
        (y₀ := y₀)).comp continuous_retractLeft)
    have hVU : ((fun w : WedgeAt X Y x₀ y₀ ↦ inl (retractLeft w)) ⁻¹' U) ⊆ U := by
      intro w hw
      have hw' : inl (retractLeft w) ∈ U := hw
      have hs := range_inl_union_range_inr (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)
      have hw2 : w ∈ range (inl : X → WedgeAt X Y x₀ y₀) ∪ range inr := by
        rw [hs]; trivial
      rcases hw2 with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · simpa using hw'
      · rw [retractLeft_inr, inl_base] at hw'
        exact inr_mem_of_glue_mem hy₀ hU hw' y
    have : (fun p : unitInterval × WedgeAt X Y x₀ y₀ ↦
        if p.1 = 1 then inl (retractLeft p.2) else p.2) ⁻¹' U =
        ({1}ᶜ ×ˢ U) ∪
          (univ ×ˢ ((fun w : WedgeAt X Y x₀ y₀ ↦ inl (retractLeft w)) ⁻¹' U)) := by
      ext ⟨t, w⟩
      by_cases ht : t = 1
      · simp [ht]
      · simp only [ht, ite_false, mem_preimage, mem_union, mem_prod, mem_compl_iff,
          mem_singleton_iff, not_false_eq_true, true_and, mem_univ]
        constructor
        · exact Or.inl
        · rintro (h | h)
          · exact h
          · exact hVU h
    rw [this]
    exact (isOpen_compl_singleton.prod hU).union (isOpen_univ.prod hV)
  map_zero_left w := by simp
  map_one_left w := by simp

/-- Collapsing an ultraconnected summand is a homotopy equivalence. -/
def homotopyEquivLeft [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y)) :
    X ≃ₕ WedgeAt X Y x₀ y₀ where
  toFun := ⟨inl, continuous_inl⟩
  invFun := ⟨retractLeft, continuous_retractLeft⟩
  left_inv := by
    have : (⟨retractLeft, continuous_retractLeft⟩ : C(WedgeAt X Y x₀ y₀, X)).comp
        ⟨inl, continuous_inl⟩ = ContinuousMap.id X :=
      ContinuousMap.ext fun x ↦ retractLeft_inl x
    rw [this]
  right_inv := ⟨(contraction hy₀).symm⟩

/-! ### Retracts and acyclicity -/

open CategoryTheory TopologyByExample.CWComplexes in
/-- A retract of an acyclic space is acyclic. -/
theorem acyclic_of_retract {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    (i : C(A, B)) (r : C(B, A)) (h : Function.LeftInverse r i) (ht : AcyclicSpace B) :
    AcyclicSpace A := by
  have := ht.pathConnected
  refine ⟨h.surjective.pathConnectedSpace r.continuous, fun n hn ↦ ?_⟩
  have hs := ht.vanish n hn
  have hsplit : Function.LeftInverse (singularHomologyMap ℤ r n).hom
      (singularHomologyMap ℤ i n).hom := by
    intro x
    have he : r.comp i = ContinuousMap.id A := ContinuousMap.ext h
    have hf := singularHomologyMap_comp ℤ r i n
    rw [he, singularHomologyMap_id] at hf
    change (singularHomologyMap ℤ i n ≫ singularHomologyMap ℤ r n) x = x
    rw [← hf]
    rfl
  exact hsplit.injective.subsingleton

/-! ### Closed-point wedges -/

section ClosedPoint

open TopologyByExample.ClosedPointWedge

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- If the right summand is ultraconnected, the left summand is homotopy equivalent to the
closed-point wedge. -/
def closedPointHomotopyEquiv [UltraconnectedSpace Y] : X ≃ₕ ClosedPointWedge X Y :=
  (homotopyEquivLeft (X := X) (x₀ := canonicalBasepoint hX)
    (isClosed_canonicalBasepoint hY)).trans (equivWedgeAt (X := X) (Y := Y)).symm.toHomotopyEquiv

/-- A closed-point wedge with an ultraconnected right summand is contractible if the left summand
is. -/
theorem contractible_wedge_of_ultraconnected [UltraconnectedSpace Y] [ContractibleSpace X] :
    ContractibleSpace (ClosedPointWedge X Y) :=
  (closedPointHomotopyEquiv (X := X) (Y := Y)).contractibleSpace_iff.mp inferInstance

/-- A closed-point wedge with an ultraconnected right summand is simply connected if the left
summand is. -/
theorem simplyConnected_wedge_of_ultraconnected [UltraconnectedSpace Y] [SimplyConnectedSpace X] :
    SimplyConnectedSpace (ClosedPointWedge X Y) :=
  (closedPointHomotopyEquiv (X := X) (Y := Y)).simplyConnectedSpace_iff.mp inferInstance

/-- A closed-point wedge with an ultraconnected right summand is simply connected only if the left
summand is. -/
theorem simplyConnected_left_of_wedge [UltraconnectedSpace Y]
    [SimplyConnectedSpace (ClosedPointWedge X Y)] : SimplyConnectedSpace X :=
  (closedPointHomotopyEquiv (X := X) (Y := Y)).simplyConnectedSpace_iff.mpr inferInstance

/-- The left summand is a retract of the closed-point wedge. -/
theorem exists_retract_left :
    ∃ (i : C(X, ClosedPointWedge X Y)) (r : C(ClosedPointWedge X Y, X)), ∀ x, r (i x) = x := by
  refine ⟨(equivWedgeAt (X := X) (Y := Y)).symm.toContinuousMap.comp
      (⟨WedgeAt.inl, WedgeAt.continuous_inl⟩ : C(X, WedgeAt X Y (canonicalBasepoint hX)
        (canonicalBasepoint hY))),
    (⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩ :
      C(WedgeAt X Y (canonicalBasepoint hX) (canonicalBasepoint hY), X)).comp
      (equivWedgeAt (X := X) (Y := Y)).toContinuousMap,
    fun x ↦ ?_⟩
  simp

/-- The right summand is a retract of the closed-point wedge. -/
theorem exists_retract_right :
    ∃ (i : C(Y, ClosedPointWedge X Y)) (r : C(ClosedPointWedge X Y, Y)), ∀ y, r (i y) = y := by
  refine ⟨(equivWedgeAt (X := X) (Y := Y)).symm.toContinuousMap.comp
      (⟨WedgeAt.inr, WedgeAt.continuous_inr⟩ : C(Y, WedgeAt X Y (canonicalBasepoint hX)
        (canonicalBasepoint hY))),
    (⟨WedgeAt.retractRight, WedgeAt.continuous_retractRight⟩ :
      C(WedgeAt X Y (canonicalBasepoint hX) (canonicalBasepoint hY), Y)).comp
      (equivWedgeAt (X := X) (Y := Y)).toContinuousMap,
    fun y ↦ ?_⟩
  simp

/-- A closed-point wedge with an ultraconnected nontrivial right summand that has an isolated point
has an isolated point. -/
theorem hasIsolatedPoint_wedge_of_ultraconnected [UltraconnectedSpace Y] [Nontrivial Y]
    (h : HasIsolatedPoint Y) : HasIsolatedPoint (ClosedPointWedge X Y) := by
  obtain ⟨y, hy⟩ := h.exists_isOpen_singleton
  set x₀ := canonicalBasepoint hX
  set y₀ := canonicalBasepoint hY
  have hy₀ : IsClosed ({y₀} : Set Y) := isClosed_canonicalBasepoint hY
  have hne : y ≠ y₀ := by
    intro hyy
    obtain ⟨y', hy'⟩ := exists_ne y₀
    have hmem := Wedge.mem_closure_of_closed hy₀ y'
    have := mem_closure_iff.mp hmem {y} hy (by rw [hyy]; rfl)
    obtain ⟨z, hz, hz'⟩ := this
    rw [mem_singleton_iff] at hz hz'
    exact hy' (hz'.symm.trans (hz.trans hyy))
  have hopen : IsOpen (WedgeAt.inr '' ({y} : Set Y) : Set (WedgeAt X Y x₀ y₀)) :=
    WedgeAt.isOpen_image_inr_of_notMem hy (by simpa using hne.symm)
  refine (Homeomorph.hasIsolatedPoint_iff (equivWedgeAt (X := X) (Y := Y))).mpr
    ⟨⟨WedgeAt.inr y, ?_⟩⟩
  simpa [image_singleton] using hopen

/-- A closed-point wedge with an ultraconnected nontrivial left summand that has an isolated point
has an isolated point. -/
theorem hasIsolatedPoint_wedge_of_ultraconnected_left [UltraconnectedSpace X] [Nontrivial X]
    (h : HasIsolatedPoint X) : HasIsolatedPoint (ClosedPointWedge X Y) := by
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  set x₀ := canonicalBasepoint hX
  set y₀ := canonicalBasepoint hY
  have hx₀ : IsClosed ({x₀} : Set X) := isClosed_canonicalBasepoint hX
  have hne : x ≠ x₀ := by
    intro hxx
    obtain ⟨x', hx'⟩ := exists_ne x₀
    have hmem := Wedge.mem_closure_of_closed hx₀ x'
    have := mem_closure_iff.mp hmem {x} hx (by rw [hxx]; rfl)
    obtain ⟨z, hz, hz'⟩ := this
    rw [mem_singleton_iff] at hz hz'
    exact hx' (hz'.symm.trans (hz.trans hxx))
  have hopen : IsOpen (WedgeAt.inl '' ({x} : Set X) : Set (WedgeAt X Y x₀ y₀)) :=
    WedgeAt.isOpen_image_inl_of_notMem hx (by simpa using hne.symm)
  refine (Homeomorph.hasIsolatedPoint_iff (equivWedgeAt (X := X) (Y := Y))).mpr
    ⟨⟨WedgeAt.inl x, ?_⟩⟩
  simpa [image_singleton] using hopen

/-- A closed-point wedge whose left summand has no isolated point is Baire only if the left summand
is Baire. -/
theorem baireSpace_left_of_wedge (hi : ¬ HasIsolatedPoint X)
    (h : BaireSpace (ClosedPointWedge X Y)) : BaireSpace X := by
  set x₀ := canonicalBasepoint hX
  set y₀ := canonicalBasepoint hY
  have hx₀ : IsClosed ({x₀} : Set X) := isClosed_canonicalBasepoint hX
  have hy₀ : IsClosed ({y₀} : Set Y) := isClosed_canonicalBasepoint hY
  have hW : BaireSpace (WedgeAt X Y x₀ y₀) :=
    (Homeomorph.baireSpace_iff (equivWedgeAt (X := X) (Y := Y))).mp h
  let A : Set X := {x₀}ᶜ
  have hAo : IsOpen A := hx₀.isOpen_compl
  have hAd : Dense A := by
    rw [dense_iff_inter_open]
    intro U hU ⟨u, hu⟩
    by_contra hcon
    have hsub : U ⊆ {x₀} := by
      intro z hz
      by_contra hz'
      exact hcon ⟨z, hz, hz'⟩
    have hU1 : U = {x₀} := by
      refine Subset.antisymm hsub ?_
      have : u = x₀ := hsub hu
      subst this
      simpa using hu
    exact hi ⟨⟨x₀, hU1 ▸ hU⟩⟩
  have hemb : Topology.IsOpenEmbedding
      (fun a : A ↦ (WedgeAt.inl a.val : WedgeAt X Y x₀ y₀)) := by
    refine ⟨(WedgeAt.isClosedEmbedding_inl hy₀).isEmbedding.comp
      Topology.IsEmbedding.subtypeVal, ?_⟩
    have : range (fun a : A ↦ (WedgeAt.inl a.val : WedgeAt X Y x₀ y₀)) =
        WedgeAt.inl '' A := by
      ext z
      constructor
      · rintro ⟨a, rfl⟩; exact ⟨a.val, a.property, rfl⟩
      · rintro ⟨a, ha, rfl⟩; exact ⟨⟨a, ha⟩, rfl⟩
    rw [this]
    exact WedgeAt.isOpen_image_inl_of_notMem hAo (by simp [A])
  have hBA : BaireSpace A := hemb.baireSpace
  refine ⟨fun D hDo hDd ↦ ?_⟩
  have hg : ∀ n, Dense ((Subtype.val : A → X) ⁻¹' D n) := fun n ↦
    (hDd n).preimage hAo.isOpenMap_subtypeVal
  have hd := dense_iInter_of_isOpen_nat (fun n ↦ (hDo n).preimage continuous_subtypeVal) hg
  have hd' : Dense ((Subtype.val : A → X) '' ⋂ n, (Subtype.val : A → X) ⁻¹' D n) :=
    hAd.denseRange_subtypeVal.dense_image continuous_subtypeVal hd
  refine hd'.mono ?_
  rintro _ ⟨a, ha, rfl⟩
  exact mem_iInter.mpr fun n ↦ mem_iInter.mp ha n

/-- A closed-point wedge reflects acyclicity to its left summand. -/
theorem acyclic_left_of_wedge {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [HasClosedPoint X] [HasClosedPoint Y] (h : AcyclicSpace (ClosedPointWedge X Y)) :
    AcyclicSpace X := by
  obtain ⟨i, r, hr⟩ := exists_retract_left (X := X) (Y := Y)
  exact acyclic_of_retract i r hr h

/-- A closed-point wedge reflects acyclicity to its right summand. -/
theorem acyclic_right_of_wedge {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [HasClosedPoint X] [HasClosedPoint Y] (h : AcyclicSpace (ClosedPointWedge X Y)) :
    AcyclicSpace Y := by
  obtain ⟨i, r, hr⟩ := exists_retract_right (X := X) (Y := Y)
  exact acyclic_of_retract i r hr h

/-- A closed-point wedge reflects asphericity to its left summand. -/
theorem aspherical_left_of_wedge [AsphericalSpace (ClosedPointWedge X Y)] :
    AsphericalSpace X := by
  obtain ⟨i, r, hr⟩ := exists_retract_left (X := X) (Y := Y)
  exact asphericalSpace_of_retract i r hr

/-- A closed-point wedge reflects asphericity to its right summand. -/
theorem aspherical_right_of_wedge [AsphericalSpace (ClosedPointWedge X Y)] :
    AsphericalSpace Y := by
  obtain ⟨i, r, hr⟩ := exists_retract_right (X := X) (Y := Y)
  exact asphericalSpace_of_retract i r hr

end ClosedPoint

end Wedge

end TopologyByExample.SatX2

end

end _Consolidated_006
