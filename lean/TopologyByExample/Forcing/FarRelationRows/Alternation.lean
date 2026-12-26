/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.FreeStage
public import TopologyByExample.Forcing.SequentialModels.FarReflect
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.Different.Nice
import TopologyByExample.Forcing.Miller.ChainCondition
import TopologyByExample.Forcing.SequentialModels.SizeBound
import TopologyByExample.Forcing.Unpredictable.Twin

/-!
# Free sequences together with another iterand

Let `A` be a definable iterand of a countable support iteration of length `ω₂` which satisfies the
isomorphism condition. The iteration `withFree B A` uses copies of the infinite sets modulo finite
sets at limit stages, the iterand which adds free sequences at the stages after limit stages, and
small copies of `A` at the other stages. Over a model of GCH with the diamond principle for
stationary systems, every splitting relation of being far has a free sequence of length `ω₁` in the
last model.

* `AllPic.stage_facts`: cardinal arithmetic at the stages.
* `withFree_rest`: the iterand at the other stages is a copy of `A`.
* `withFree_free`: the new iterands are totally proper.
* `splittingFarHasFreeSequenceIn_withFree`: the result on free sequences.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect NamedOrder RowHitting SymmetricSystems
open MillerReflect

variable {M : CTM.{u}}

/-! ### Kinds of stages -/

/-- The ordinal `β` has no largest element. -/
def NoLast (β : ZFSet.{u}) : Prop := ∀ y ∈ β, ∃ z ∈ β, y ∈ z

variable (M) in
/-- The stages without a largest element. -/
def limits : ZFSet.{u} := ZFSet.sep NoLast (aleph2In M.carrier)

variable (M) in
/-- The successors of stages without a largest element. -/
def nexts : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ α ∈ β, (∀ w ∈ β, w = α ∨ w ∈ α) ∧ NoLast α) (aleph2In M.carrier)

theorem limits_mem : limits M ∈ M.carrier :=
  sep_mem_of_definable (by unfold NoLast; zfdef) aleph2In_mem

theorem nexts_mem : nexts M ∈ M.carrier :=
  sep_mem_of_definable (by unfold NoLast; zfdef) aleph2In_mem

theorem succ_notMem_limits {α : ZFSet.{u}} : insert α α ∉ limits M := by
  intro h
  obtain ⟨z, hz, hαz⟩ := (ZFSet.mem_sep.mp h).2 α (ZFSet.mem_insert _ _)
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  · exact ZFSet.mem_irrefl _ hαz
  · exact ZFSet.mem_asymm hz hαz

theorem succ_mem_nexts {α : ZFSet.{u}} (hs : insert α α ∈ aleph2In M.carrier) :
    insert α α ∈ nexts M ↔ NoLast α := by
  refine ZFSet.mem_sep.trans ((and_iff_right hs).trans ⟨?_, fun h ↦
    ⟨α, ZFSet.mem_insert _ _, fun w hw ↦ ZFSet.mem_insert_iff.mp hw, h⟩⟩)
  rintro ⟨α', hα', hm, h⟩
  obtain rfl : α = α' := by
    rcases ZFSet.mem_insert_iff.mp hα' with rfl | h'
    · rfl
    · rcases hm α (ZFSet.mem_insert _ _) with h | h
      · exact h
      · exact (ZFSet.mem_asymm h h').elim
  exact h

theorem succ_mem {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 α hα

/-- Above each stage there are two consecutive stages of the third kind. -/
theorem exists_rest {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ (β ∉ limits M ∧ β ∉ nexts M) ∧
      insert β β ∉ limits M ∧ insert β β ∉ nexts M := by
  have hsub (x : ZFSet.{u}) : x ⊆ insert x x := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hn (x : ZFSet.{u}) : ¬NoLast (insert x x) := fun h ↦ by
    obtain ⟨z, hz, hxz⟩ := h x (ZFSet.mem_insert _ _)
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ZFSet.mem_irrefl _ hxz
    · exact ZFSet.mem_asymm hz hxz
  have h1 := succ_mem hα
  have h2 := succ_mem h1
  exact ⟨_, h2, (hsub _).trans (hsub _), ⟨succ_notMem_limits, fun h ↦
    hn _ ((succ_mem_nexts h2).mp h)⟩, succ_notMem_limits, fun h ↦
      hn _ ((succ_mem_nexts (succ_mem h2)).mp h)⟩

/-! ### The iteration -/

variable (B : Book M) (A : CSIterSpec M (aleph2In M.carrier))

/-- **The iteration.** -/
def withFree : CSIterSpec M (aleph2In M.carrier) :=
  mix (infChoice M).orders.spec
    (mix (freeChoice B).orders.spec (copyChoice A).orders.spec nexts_mem) limits_mem

section Eval

variable {B A} {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
  (hK : IsGeneric (csIterPoset M (withFree B A) (ZFSet.mem_insert_of_mem _ hβ)) K)

theorem eval_limit (h : β ∈ limits M) : (csIterStageQ M (withFree B A) hβ).eval hK =
    (infChoice M).orders.stagePoset _ rfl hK (trans aleph2In_mem hβ) := by
  refine (infChoice M).orders.eval_eq (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [withFree, mix, ite_eq_left h]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [withFree, mix, ite_eq_left h]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [withFree, mix, ite_eq_left h]; rfl)

theorem eval_next (h : β ∉ limits M) (h' : β ∈ nexts M) :
    (csIterStageQ M (withFree B A) hβ).eval hK =
      (freeChoice B).orders.stagePoset _ rfl hK (trans aleph2In_mem hβ) := by
  refine (freeChoice B).orders.eval_eq (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans
      (by simp only [withFree, mix, ite_eq_right h, ite_eq_left h']; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans
      (by simp only [withFree, mix, ite_eq_right h, ite_eq_left h']; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans
      (by simp only [withFree, mix, ite_eq_right h, ite_eq_left h']; rfl)

theorem eval_rest (h : β ∉ limits M) (h' : β ∉ nexts M) :
    (csIterStageQ M (withFree B A) hβ).eval hK =
      (copyChoice A).orders.stagePoset _ rfl hK (trans aleph2In_mem hβ) := by
  refine (copyChoice A).orders.eval_eq (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans
      (by simp only [withFree, mix, ite_eq_right h, ite_eq_right h']; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans
      (by simp only [withFree, mix, ite_eq_right h, ite_eq_right h']; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans
      (by simp only [withFree, mix, ite_eq_right h, ite_eq_right h']; rfl)

end Eval

section Properties

variable {B A} {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} {β : ZFSet.{u}}
  (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
  (hK : IsGeneric (csIterPoset M (withFree B A) (ZFSet.mem_insert_of_mem _ hβ)) K)

/-- A property of the infinite sets modulo finite sets at the stages without largest element. -/
theorem stage_limit (hI : Supplies (infChoice M).orders.spec Φ) (h : β ∈ limits M) :
    Φ (M.extend _ hK) ((csIterStageQ M (withFree B A) hβ).eval hK) :=
  mix_of_mem limits_mem hI hβ h hK

/-- A property of the new iterand at the stages after stages without largest element. -/
theorem stage_next (hF : Supplies (freeChoice B).orders.spec Φ) (h : β ∉ limits M)
    (h' : β ∈ nexts M) : Φ (M.extend _ hK) ((csIterStageQ M (withFree B A) hβ).eval hK) := by
  refine hF β hβ _ rfl _ ?_ ?_ ?_ K hK
  · exact (csIterStageQ_QP _ hβ).trans
      (by simp only [withFree, mix, ite_eq_right h, ite_eq_left h']; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans
      (by simp only [withFree, mix, ite_eq_right h, ite_eq_left h']; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans
      (by simp only [withFree, mix, ite_eq_right h, ite_eq_left h']; rfl)

/-- A property of the copy of `A` at the other stages. -/
theorem stage_rest (hC : Supplies (copyChoice A).orders.spec Φ) (h : β ∉ limits M)
    (h' : β ∉ nexts M) : Φ (M.extend _ hK) ((csIterStageQ M (withFree B A) hβ).eval hK) := by
  refine hC β hβ _ rfl _ ?_ ?_ ?_ K hK
  · exact (csIterStageQ_QP _ hβ).trans
      (by simp only [withFree, mix, ite_eq_right h, ite_eq_right h']; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans
      (by simp only [withFree, mix, ite_eq_right h, ite_eq_right h']; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans
      (by simp only [withFree, mix, ite_eq_right h, ite_eq_right h']; rfl)

/-- **The new iterands after the infinite sets are totally proper.** -/
theorem withFree_totallyProper (h : β ∉ limits M) (h' : β ∈ nexts M) :
    TotallyProper (M.extend _ hK).carrier ((csIterStageQ M (withFree B A) hβ).eval hK) :=
  stage_next hβ hK ((supplies_free_isPicIn B).mono fun _ _ h ↦ h.2) h h'

end Properties

variable {A}

/-- All iterands satisfy the isomorphism condition. -/
theorem allPic_withFree (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) :
    AllPic (withFree B A) := by
  intro γ hγ G hG
  by_cases hs : γ ∈ limits M
  · exact stage_limit (Φ := fun N Q ↦ IsPicIn N.carrier Q) hγ hG supplies_inf_isPicIn hs
  by_cases hs' : γ ∈ nexts M
  · exact stage_next (Φ := fun N Q ↦ IsPicIn N.carrier Q) hγ hG
      ((supplies_free_isPicIn B).mono fun _ _ h ↦ h.1) hs hs'
  · exact stage_rest (Φ := fun N Q ↦ IsPicIn N.carrier Q) hγ hG (supplies_copy_isPicIn hA) hs hs'

/-! ### Cardinal arithmetic at the stages -/

section Facts

variable {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S) (hGCH : GCHIn M.carrier)
  (hS : (full S).P ⊆ PartitionForcing.Small M.carrier)

include hAll hGCH hS

/-- The models of the stages satisfy `2^ℵ₁ = ℵ₂` and have the same alephs as the ground model. The
forcings have small antichains and small conditions. -/
theorem stage_facts {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (poset (S := S) hα) K) :
    HasAleph2CC M.carrier (poset (S := S) hα) ∧
      (poset (S := S) hα).P ⊆ PartitionForcing.Small M.carrier ∧
      PowerLe (M.extend _ hK).carrier ∧ CHIn (M.extend _ hK).carrier ∧
      aleph1In (M.extend _ hK).carrier = aleph1In M.carrier ∧
      aleph2In (M.extend _ hK).carrier = aleph2In M.carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hcc := csIter_stage_hasAleph2CC S (hAll.aleph2CC hCH) (ZFSet.mem_insert_of_mem _ hα)
  have hpr := hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hα)
  have hs : (poset (S := S) hα).P ⊆ PartitionForcing.Small M.carrier :=
    fun p hp ↦ hS ((poset_iff (S := S) hα).mp hp).1
  have hsize := hasInjectionIn_trans (poset (S := S) hα).P_mem PartitionForcing.small_mem
    aleph2In_mem (hasInjectionIn_of_subset (poset (S := S) hα).P_mem hs)
    (PartitionForcing.small_card hGCH)
  exact ⟨hcc, hs, powersetIn_aleph1_le_of_size M _ hGCH hpr hcc hsize hK,
    ProperIteration.csIter_ch S hCH hAll hα hK, proper_preserves_aleph1 M _ hpr hK,
    proper_and_aleph2CC_preserves_alephNat M _ hpr hcc hK 2⟩

end Facts

section Split

variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G)

/-- The model of a successor stage is a generic extension of the model of the stage before. -/
theorem exists_split_upTo {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hs : insert α α ∈ aleph2In M.carrier) :
    ∃ H, ∃ hH : IsGeneric ((csIterStageQ M S hα).eval (generic_upTo hG hα)) H,
      (stage hG hs).carrier = ((stage hG hα).extend _ hH).carrier := by
  have hK := generic_upTo hG hs
  have hsub : α ⊆ insert α α := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have key : ∀ K (hK' : IsGeneric (poset (S := S) hα) K),
      Unpredictable.upTo S (ZFSet.mem_insert_of_mem _ hα) (upTo (S := S) (insert α α) G) = K →
      ∃ H, ∃ hH : IsGeneric ((csIterStageQ M S hα).eval hK') H,
        (stage hG hs).carrier = ((M.extend _ hK').extend _ hH).carrier := by
    rintro _ hK' rfl
    exact ⟨_, Unpredictable.coord_generic hα hK, Unpredictable.carrier_succ hα hK⟩
  refine key _ _ (Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩)
  have hp := (poset_iff (S := S) hα).mp h.1
  exact (poset_iff (S := S) hs).mpr ⟨hp.1, hp.2.trans hsub⟩

end Split

/-! ### Free sequences in the last model -/

section Final

variable (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hGCH : GCHIn M.carrier)

include hA hGCH

/-- The conditions are small. -/
theorem small_withFree : (full (withFree B A)).P ⊆ PartitionForcing.Small M.carrier := by
  refine PartitionForcing.Different.small_conditions_of_stage _
    ((allPic_withFree B hA).aleph2CC (gchIn_implies_chIn hGCH)) (fun γ P _ _ ↦ ?_) _ _
  by_cases h : γ ∈ limits M
  · simp only [withFree, mix, ite_eq_left h]
    exact (infChoice M).orders.names_small P
  by_cases h' : γ ∈ nexts M
  · simp only [withFree, mix, ite_eq_right h, ite_eq_left h']
    exact (freeChoice B).orders.names_small P
  · simp only [withFree, mix, ite_eq_right h, ite_eq_right h']
    exact (copyChoice A).orders.names_small P

/-- **The other stages.** If the conditions of `A` are small, then the iterand at each of the other
stages is a copy of a poset with all the properties supplied by `A`. -/
theorem withFree_rest {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hΦ : Supplies A Φ)
    (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (h : β ∉ limits M) (h' : β ∉ nexts M) {K : Set ZFSet.{u}}
    (hK : IsGeneric (poset (S := withFree B A) hβ) K) :
    ∃ Q, Φ (M.extend _ hK) Q ∧ ∃ π,
      IsCopy ((csIterStageQ M (withFree B A) hβ).eval hK) Q π := by
  obtain ⟨hcc, hs', hpw, -, -, h2⟩ := stage_facts (allPic_withFree B hA) hGCH
    (small_withFree B hA hGCH) hβ hK
  obtain ⟨Q, -, h₁, h₂, h₃⟩ := A.stage_forced β hβ (poset (S := withFree B A) hβ) rfl
  refine ⟨Q.eval hK, hΦ β hβ _ rfl Q h₁ h₂ h₃ K hK, ?_⟩
  rw [eval_rest hβ hK h h']
  exact exists_isCopy hβ _ rfl hK hcc hs' hpw h2 Q h₁ h₂ (hs β hβ _ rfl Q h₁ h₂ h₃ K hK)

/-- **Every relation of being far which is splitting has a free sequence of length `ω₁` in the last
model.** -/
theorem splittingFarHasFreeSequenceIn_withFree {G : Set ZFSet.{u}}
    (hG : IsGeneric (full (withFree B A)) G) :
    SplittingFarHasFreeSequenceIn (finalModel hG).carrier := by
  intro R₀ hR₀ hF₀ hsp₀
  have hAll := allPic_withFree B hA
  have hCH := gchIn_implies_chIn hGCH
  have hS := small_withFree B hA hGCH
  -- We may assume that the relation only contains pairs of sets of natural numbers.
  let P := powersetIn (finalModel hG).carrier ZFSet.omega
  have hP : P ∈ (finalModel hG).carrier := powersetIn_mem omega_mem
  let R := R₀ ∩ ZFSet.prod P P
  have hR : R ∈ (finalModel hG).carrier := inter_mem hR₀ (prod_mem hP hP)
  have hRi {a b : ZFSet.{u}} (ha : a ∈ P) (hb : b ∈ P) :
      ZFSet.pair a b ∈ R ↔ ZFSet.pair a b ∈ R₀ :=
    ZFSet.mem_inter.trans (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩))
  have hF : IsFarOn ZFSet.omega P R := by
    obtain ⟨h1, h2, h3, h4, h5⟩ := hF₀
    refine ⟨fun a ha b hb h ↦ (hRi hb ha).mpr (h1 a ha b hb ((hRi ha hb).mp h)),
      fun a ha b hb h ↦ h2 a ha b hb ((hRi ha hb).mp h),
      fun a ha a' ha' b hb hs h ↦ (hRi ha hb).mpr (h3 a ha a' ha' b hb hs ((hRi ha' hb).mp h)),
      fun a ha a' ha' b hb c hc he h h' ↦ (hRi hc hb).mpr
        (h4 a ha a' ha' b hb c hc he ((hRi ha hb).mp h) ((hRi ha' hb).mp h')), fun a ha b hb h ↦ ?_⟩
    obtain ⟨c, hc, h, d, hd, hcd, h'⟩ := h5 a ha b hb ((hRi ha hb).mp h)
    exact ⟨c, hc, (hRi ha hc).mpr h, d, hd, hcd, (hRi hd hb).mpr h'⟩
  have hsp : IsSplittingFarOn ZFSet.omega P R := fun b hb hi ↦
    let ⟨a, ha, a', ha', h, h'⟩ := hsp₀ b hb hi
    ⟨a, ha, a', ha', (hRi ha ha').mpr h, h'⟩
  -- A stage at which the relation is guessed.
  obtain ⟨c, hc, ⟨hcf, hcs⟩, hcl⟩ :=
    exists_list_of_small hGCH B.W_mem B.listing B.e_mem B.pairing hS
  obtain ⟨ν, -, -, hν, hνG⟩ := exists_guessing_relations hAll hCH B.g_mem B.guessing B.e_mem
    B.pairing hc hcf hcs B.i_mem B.tripling
  obtain ⟨α, hα, hb, hRR, hF', hsp'⟩ := exists_stage_far hG hAll hCH (hνG G hG) hR
    (fun z hz ↦ (ZFSet.mem_inter.mp hz).2) hF hsp
  have hαo : ZFSet.IsOrdinal α := isOrdinal_aleph2In.mem hα
  have hlast : NoLast α := fun y hy ↦ by
    have hyN := trans (ground_subset hG (trans aleph2In_mem hα)) hy
    obtain ⟨β, hβ, h⟩ := hb _ (singleton_mem hyN) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hy)
      (isCountableIn_singleton hyN)
    exact ⟨β, hβ, h (ZFSet.mem_singleton.mpr rfl)⟩
  have hs := succ_mem hα
  have hs' := succ_mem hs
  have hl : α ∈ limits M := ZFSet.mem_sep.mpr ⟨hα, hlast⟩
  have hn : insert α α ∈ nexts M := (succ_mem_nexts hs).mpr hlast
  obtain ⟨hcc0, hs0, hpw0, hCH0, h10, h20⟩ := stage_facts hAll hGCH hS hα (generic_upTo hG hα)
  obtain ⟨hcc1, hs1, hpw1, hCH1, h11, h21⟩ := stage_facts hAll hGCH hS hs (generic_upTo hG hs)
  have hY : val (upTo (S := withFree B A) α G) (apply ν α) ∈ (stage hG hα).carrier :=
    ⟨_, trans (codes_mem _ triples_mem) (hν α hα).1, code_name _ triples_mem (hν α hα).1, rfl⟩
  have hαN : α ∈ (stage hG hα).carrier := ground_stage hG hα (trans aleph2In_mem hα)
  have hRm := decodeRel_mem hαN hY
  -- The infinite sets modulo finite sets.
  obtain ⟨H, hH, he⟩ := exists_split_upTo hG hα hs
  rw! (castMode := .all) [eval_limit hα (generic_upTo hG hα) hl] at hH he
  obtain ⟨π, C⟩ := exists_isCopy_inf (trans aleph2In_mem hα) (poset hα) rfl (generic_upTo hG hα)
    hcc0 hs0 hpw0 h20
  obtain ⟨U, hU, heU⟩ := C.exists_extend hH
  obtain ⟨⟨hr, h1⟩, hQ⟩ := exists_poset hCH0 hCH1 hRm (fun z hz ↦ (ZFSet.mem_sep.mp hz).1) hF' hsp'
    hU (he.trans heU.symm)
  have hf0 := stage_aleph1In_eq hG hAll hα
  rcases hQ with hQ | ⟨Q, hQs, hQp, hQt, hQ⟩
  · exact (hQ.lift (stage_subset hG hα) (he ▸ subset_genericExtension _ hH.one_mem)
      (stage_subset hG hs) hf0 (hRR.trans fun z hz ↦ (ZFSet.mem_inter.mp hz).1))
  -- The poset which adds a free sequence.
  obtain ⟨H', hH', he'⟩ := exists_split_upTo hG hs hs'
  rw! (castMode := .all) [eval_next hs (generic_upTo hG hs) succ_notMem_limits hn] at hH' he'
  have hun : ZFSet.sUnion (insert α α) = α := by
    ext x
    refine ZFSet.mem_sUnion.trans ⟨?_, fun h ↦ ⟨α, ZFSet.mem_insert _ _, h⟩⟩
    rintro ⟨y, hy, hx⟩
    rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
    exacts [hx, hαo.isTransitive.mem_trans hx hy]
  have hdec : decodeRel (stage hG hs).carrier (ZFSet.sUnion (insert α α))
      (val (upTo (S := withFree B A) (insert α α) G) (guessName B (ZFSet.sUnion (insert α α))
        (poset (S := withFree B A) hs).P)) =
      decodeRel (stage hG hα).carrier α (val (upTo (S := withFree B A) α G) (apply ν α)) := by
    rw [hun, show guessName B α (poset (S := withFree B A) hs).P =
      guessName B α (csIterP M (withFree B A) (insert α α)) from rfl,
      val_guessName B hG hα hs hcl (hν α hα).1 (hν α hα).2]
    unfold decodeRel
    rw [show powersetIn (stage hG hs).carrier ZFSet.omega =
      powersetIn (stage hG hα).carrier ZFSet.omega from hr]
  have h := free_of_poset B (trans aleph2In_mem hs) _ rfl (generic_upTo hG hs) hcc1 hs1 hpw1 h11 h21
    Q hQs hQp hQt (hdec ▸ hQ) hH'
  rw [hdec] at h
  exact h.lift (stage_subset hG hs) (subset_genericExtension _ hH'.one_mem)
    (he' ▸ stage_subset hG hs') (stage_aleph1In_eq hG hAll hs)
    (hRR.trans fun z hz ↦ (ZFSet.mem_inter.mp hz).1)

end Final

end TopologyByExample.Forcing.FarRelationRows
