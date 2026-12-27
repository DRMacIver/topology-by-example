/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.FreeStage
public import TopologyByExample.Forcing.ProperIteration.SameStage
public import TopologyByExample.Forcing.SequentialModels.FarReflect
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.Different.Nice
import TopologyByExample.Forcing.Miller.Proper
import TopologyByExample.Forcing.Iteration.SequenceIterands
import TopologyByExample.Forcing.SequentialModels.SizeBound
import TopologyByExample.Forcing.Unpredictable.Twin

/-!
# Free sequences together with another iterand

Let `A` be a countable support iteration of length `ω₂` whose iterands satisfy the isomorphism
condition. The iteration `guessStages B A` uses the infinite sets modulo finite sets at limit
stages, the iterand which adds free sequences for guessed relations at the stages after limit
stages, and the iterands of `A` at the other stages. The iteration `withFree B A` uses small copies
of the iterands of `A`. Over a model of GCH with the diamond principle for stationary systems, every
splitting relation of being far has a free sequence of length `ω₁` in the last model.

The iterands at the other stages are arbitrary, provided that the isomorphism condition holds and
that the conditions of the iteration are small. The infinite sets modulo finite sets need not be
used at all limit stages either. Suppose that the guessing sequence has the value `∅` outside a set
`U` of stages. Then a relation which is guessed as a splitting relation is guessed at a stage in
`U`, so the limit stages outside `U` are free for other iterands.

* `AllPic.stage_facts`: cardinal arithmetic at the stages.
* `UsesFree.splittingFarHasFreeSequenceIn`: the general result on free sequences.
* `withFree_rest`: the iterand of `withFree B A` at the other stages is a copy of `A`.
* `withFree_totallyProper`: the new iterands are totally proper.
* `splittingFarHasFreeSequenceIn_withFree`: the free sequences for `withFree B A`.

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

/-- Properties of both iterands are properties of the mixed iterand. -/
theorem supplies_mix {κ S : ZFSet.{u}} {A B : CSIterSpec M κ} (hS : S ∈ M.carrier)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hA : Supplies A Φ) (hB : Supplies B Φ) :
    Supplies (mix A B hS) Φ := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  by_cases hs : β ∈ S
  · simp only [mix, ite_eq_left hs] at h₁ h₂ h₃
    exact hA β hβ P ho Q h₁ h₂ h₃ K hK
  · simp only [mix, ite_eq_right hs] at h₁ h₂ h₃
    exact hB β hβ P ho Q h₁ h₂ h₃ K hK

/-- At a stage at which the names are those of a family of named orders, the iterand is the named
order. -/
theorem eval_eq_of_sameStage {X : ZFSet.{u}} (E : Orders M X)
    {S : CSIterSpec M (aleph2In M.carrier)} {β : ZFSet.{u}} (h : SameStage S E.spec β)
    (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M S hβ).eval hK = E.stagePoset _ rfl hK (trans aleph2In_mem hβ) :=
  E.eval_eq (trans aleph2In_mem hβ) _ rfl _ ((csIterStageQ_QP _ hβ).trans (congrFun₂ h.qp _ _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun₂ h.qle _ _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun₂ h.qone _ _)) hK

variable (B : Book M) (A : CSIterSpec M (aleph2In M.carrier))

/-- The iteration with free sequences which uses the iterands of `A` at the other stages. -/
def guessStages : CSIterSpec M (aleph2In M.carrier) :=
  mix (infChoice M).orders.spec (mix (freeChoice B).orders.spec A nexts_mem) limits_mem

/-- **The iteration** with free sequences which uses small copies of the iterands of `A` at the
other stages. -/
def withFree : CSIterSpec M (aleph2In M.carrier) := guessStages B (copyChoice A).orders.spec

variable {A} {β : ZFSet.{u}}

/-- The iterand at limit stages. -/
theorem sameStage_limit (h : β ∈ limits M) :
    SameStage (guessStages B A) (infChoice M).orders.spec β := .mix_left _ h

/-- The iterand after limit stages. -/
theorem sameStage_next (h : β ∉ limits M) (h' : β ∈ nexts M) :
    SameStage (guessStages B A) (freeChoice B).orders.spec β :=
  (SameStage.mix_right _ h).trans (.mix_left _ h')

/-- The iterands at the other stages. -/
theorem sameStage_rest (h : β ∉ limits M) (h' : β ∉ nexts M) : SameStage (guessStages B A) A β :=
  (SameStage.mix_right _ h).trans (.mix_right _ h')

/-- The iterands have each property which holds for the iterands of `A` and for the two others. -/
theorem supplies_guessStages {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ N Q, IsPicIn N.carrier Q → TotallyProper N.carrier Q → Φ N Q) (hA : Supplies A Φ) :
    Supplies (guessStages B A) Φ :=
  supplies_mix limits_mem
    ((supplies_inf_isPicIn.and supplies_inf_totallyProper).mono fun N Q hQ ↦ h N Q hQ.1 hQ.2)
    (supplies_mix nexts_mem ((supplies_free_isPicIn B).mono fun N Q hQ ↦ h N Q hQ.1 hQ.2) hA)

/-- The names for the conditions are small. -/
theorem guessStages_small
    (hA : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
      P.P ⊆ PartitionForcing.Small M.carrier →
        A.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier)
    (γ : ZFSet.{u}) (P : ForcingPoset M.carrier) (hcc : HasAleph2CC M.carrier P)
    (hs : P.P ⊆ PartitionForcing.Small M.carrier) :
    (guessStages B A).stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier := by
  by_cases h : γ ∈ limits M
  · simp only [guessStages, mix, ite_eq_left h]
    exact (infChoice M).orders.names_small P
  by_cases h' : γ ∈ nexts M
  · simp only [guessStages, mix, ite_eq_right h, ite_eq_left h']
    exact (freeChoice B).orders.names_small P
  · simp only [guessStages, mix, ite_eq_right h, ite_eq_right h']
    exact hA γ P hcc hs

section Properties

variable {B} {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
  (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
  (hK : IsGeneric (csIterPoset M (withFree B A) (ZFSet.mem_insert_of_mem _ hβ)) K)

theorem eval_rest (h : β ∉ limits M) (h' : β ∉ nexts M) :
    (csIterStageQ M (withFree B A) hβ).eval hK =
      (copyChoice A).orders.stagePoset _ rfl hK (trans aleph2In_mem hβ) :=
  eval_eq_of_sameStage _ (sameStage_rest B h h') hβ hK

/-- A property of the infinite sets modulo finite sets at the stages without largest element. -/
theorem stage_limit (hI : Supplies (infChoice M).orders.spec Φ) (h : β ∈ limits M) :
    Φ (M.extend _ hK) ((csIterStageQ M (withFree B A) hβ).eval hK) :=
  (sameStage_limit B h).stage hI hβ hK

/-- A property of the copy of `A` at the other stages. -/
theorem stage_rest (hC : Supplies (copyChoice A).orders.spec Φ) (h : β ∉ limits M)
    (h' : β ∉ nexts M) : Φ (M.extend _ hK) ((csIterStageQ M (withFree B A) hβ).eval hK) :=
  (sameStage_rest B h h').stage hC hβ hK

/-- **The new iterands after the infinite sets are totally proper.** -/
theorem withFree_totallyProper (h : β ∉ limits M) (h' : β ∈ nexts M) :
    TotallyProper (M.extend _ hK).carrier ((csIterStageQ M (withFree B A) hβ).eval hK) :=
  (sameStage_next B h h').stage ((supplies_free_isPicIn B).mono fun _ _ h ↦ h.2) hβ hK

end Properties

/-- All iterands satisfy the isomorphism condition. -/
theorem allPic_withFree (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) :
    AllPic (withFree B A) := fun β hβ _ hG ↦
  (SameStage.refl _ β).stage (supplies_guessStages B (fun _ _ h _ ↦ h) (supplies_copy_isPicIn hA))
    hβ hG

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

/-- The iteration uses the infinite sets modulo finite sets at the limit stages in `U`, and the
iterand which adds free sequences at the stages after limit stages. The guessing sequence has the
value `∅` outside `U`. -/
structure UsesFree (B : Book M) (U : ZFSet.{u}) (S : CSIterSpec M (aleph2In M.carrier)) :
    Prop where
  /-- Outside `U` there are no guesses. -/
  empty : ∀ α ∈ aleph2In M.carrier, α ∉ U → ZFSet.pair α ∅ ∈ B.g
  /-- The iterand at limit stages in `U`. -/
  limit : ∀ β ∈ limits M, β ∈ U → SameStage S (infChoice M).orders.spec β
  /-- The iterand after limit stages. -/
  next : ∀ β ∉ limits M, β ∈ nexts M → SameStage S (freeChoice B).orders.spec β

theorem usesFree_guessStages : UsesFree B (aleph2In M.carrier) (guessStages B A) where
  empty _ hα h := (h hα).elim
  limit _ hβ _ := sameStage_limit B hβ
  next _ hl hβ := sameStage_next B hl hβ

section Mix

variable {C : CSIterSpec M (aleph2In M.carrier)} {s : ZFSet.{u}} (hs : s ∈ M.carrier)

/-- The iteration may use any iterands at a set of stages which are neither limit stages nor stages
after limit stages. -/
theorem usesFree_mix (h : ∀ β ∈ s, β ∉ limits M ∧ β ∉ nexts M) :
    UsesFree B (aleph2In M.carrier) (mix C (guessStages B A) hs) where
  empty _ hα h := (h hα).elim
  limit β hβ _ := (SameStage.mix_right hs fun hs ↦ (h β hs).1 hβ).trans (sameStage_limit B hβ)
  next β hl hβ := (SameStage.mix_right hs fun hs ↦ (h β hs).2 hβ).trans (sameStage_next B hl hβ)

/-- At the remaining stages this iteration uses the iterands of `A`. -/
theorem sameStage_mix (h : β ∉ s) (h' : β ∉ limits M) (h'' : β ∉ nexts M) :
    SameStage (mix C (guessStages B A) hs) A β :=
  (SameStage.mix_right hs h).trans (sameStage_rest B h' h'')

end Mix

/-- **Free sequences.** Suppose that the iteration uses the two iterands at the stages in `U` and
after limit stages. Then every relation of being far which is splitting has a free sequence of
length `ω₁` in the last model. -/
theorem UsesFree.splittingFarHasFreeSequenceIn {B : Book M} {U : ZFSet.{u}}
    {S : CSIterSpec M (aleph2In M.carrier)} (hU : UsesFree B U S) (hAll : AllPic S)
    (hGCH : GCHIn M.carrier) (hS : (full S).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) :
    SplittingFarHasFreeSequenceIn (finalModel hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  refine splittingFarHasFreeSequenceIn_of_subset fun R hR hRs hF hsp ↦ ?_
  -- A stage at which the relation is guessed.
  obtain ⟨c, hc, ⟨hcf, hcs⟩, hcl⟩ :=
    exists_list_of_small hGCH B.W_mem B.listing B.e_mem B.pairing hS
  obtain ⟨ν, -, -, hν, hνG⟩ := exists_guessing_relations hAll hCH B.g_mem B.guessing B.e_mem
    B.pairing hc hcf hcs B.i_mem B.tripling
  obtain ⟨α, hα, hb, hRR, hF', hsp'⟩ := exists_stage_far hG hAll hCH (hνG G hG) hR hRs hF hsp
  -- Outside the set of the guesses the decoded relation is empty.
  have hαU : α ∈ U := by
    by_contra h
    obtain ⟨A, -, A', -, hAA, -⟩ := hsp' ZFSet.omega ((mem_powersetIn omega_mem).mpr
      ⟨omega_mem, fun _ h ↦ h⟩) fun k hk ↦ ⟨insert k k, ZFSet.omega_succ hk, ZFSet.mem_insert _ _⟩
    obtain ⟨-, a, -, b, -, -, x, -, y, -, h1, -⟩ := ZFSet.mem_sep.mp hAA
    obtain ⟨σ, p, hσ, -, -⟩ := mem_val.mp h1
    obtain ⟨hσt, hp⟩ := ZFSet.pair_mem_prod.mp
      (((mem_powersetIn (prod_mem (dom_mem (check_mem (trans (full S).P_mem (full S).one_mem_P)
        triples_mem)) (poset hα).P_mem)).mp (hν α hα).1).2 hσ)
    obtain ⟨-, z, -, -, ξ, -, -, w, -, -, n, -, -, f, -, hf, hf'⟩ := ((hν α hα).2 σ hσt p
      ((poset_iff (S := S) hα).mp hp).1).mp hσ
    obtain rfl := (isFunction_of_isFunc B.guessing.1).2 _ _ _ hf (hU.empty α hα h)
    exact ZFSet.notMem_empty _ hf'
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
  have hY : val (upTo (S := S) α G) (apply ν α) ∈ (stage hG hα).carrier :=
    ⟨_, trans (codes_mem _ triples_mem) (hν α hα).1, code_name _ triples_mem (hν α hα).1, rfl⟩
  have hαN : α ∈ (stage hG hα).carrier := ground_stage hG hα (trans aleph2In_mem hα)
  have hRm := decodeRel_mem hαN hY
  -- The infinite sets modulo finite sets.
  obtain ⟨H, hH, he⟩ := exists_split_upTo hG hα hs
  rw! (castMode := .all) [eval_eq_of_sameStage _ (hU.limit α hl hαU) hα (generic_upTo hG hα)]
    at hH he
  obtain ⟨π, C⟩ := exists_isCopy_inf (trans aleph2In_mem hα) (poset hα) rfl (generic_upTo hG hα)
    hcc0 hs0 hpw0 h20
  obtain ⟨U', hU', heU⟩ := C.exists_extend hH
  obtain ⟨⟨hr, h1⟩, hQ⟩ := exists_poset hCH0 hCH1 hRm (fun z hz ↦ (ZFSet.mem_sep.mp hz).1) hF' hsp'
    hU' (he.trans heU.symm)
  have hf0 := stage_aleph1In_eq hG hAll hα
  rcases hQ with hQ | ⟨Q, hQs, hQp, hQt, hQ⟩
  · exact (hQ.lift (stage_subset hG hα) (he ▸ subset_genericExtension _ hH.one_mem)
      (stage_subset hG hs) hf0 hRR)
  -- The poset which adds a free sequence.
  obtain ⟨H', hH', he'⟩ := exists_split_upTo hG hs hs'
  rw! (castMode := .all) [eval_eq_of_sameStage _ (hU.next _ succ_notMem_limits hn) hs
    (generic_upTo hG hs)] at hH' he'
  have hun : ZFSet.sUnion (insert α α) = α := by
    ext x
    refine ZFSet.mem_sUnion.trans ⟨?_, fun h ↦ ⟨α, ZFSet.mem_insert _ _, h⟩⟩
    rintro ⟨y, hy, hx⟩
    rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
    exacts [hx, hαo.isTransitive.mem_trans hx hy]
  have hdec : decodeRel (stage hG hs).carrier (ZFSet.sUnion (insert α α))
      (val (upTo (S := S) (insert α α) G) (guessName B (ZFSet.sUnion (insert α α))
        (poset (S := S) hs).P)) =
      decodeRel (stage hG hα).carrier α (val (upTo (S := S) α G) (apply ν α)) := by
    rw [hun, show guessName B α (poset (S := S) hs).P =
      guessName B α (csIterP M S (insert α α)) from rfl,
      val_guessName B hG hα hs hcl (hν α hα).1 (hν α hα).2]
    unfold decodeRel
    rw [show powersetIn (stage hG hs).carrier ZFSet.omega =
      powersetIn (stage hG hα).carrier ZFSet.omega from hr]
  have h := free_of_poset B (trans aleph2In_mem hs) _ rfl (generic_upTo hG hs) hcc1 hs1 hpw1 h11 h21
    Q hQs hQp hQt (hdec ▸ hQ) hH'
  rw [hdec] at h
  exact h.lift (stage_subset hG hs) (subset_genericExtension _ hH'.one_mem)
    (he' ▸ stage_subset hG hs') (stage_aleph1In_eq hG hAll hs)
    hRR

section Final

variable (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hGCH : GCHIn M.carrier)

include hA hGCH

/-- The conditions are small. -/
theorem small_withFree : (full (withFree B A)).P ⊆ PartitionForcing.Small M.carrier :=
  PartitionForcing.Different.small_conditions_of_stage _
    ((allPic_withFree B hA).aleph2CC (gchIn_implies_chIn hGCH))
    (guessStages_small B fun _ P _ _ ↦ (copyChoice A).orders.names_small P) _ _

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
    SplittingFarHasFreeSequenceIn (finalModel hG).carrier :=
  (usesFree_guessStages B).splittingFarHasFreeSequenceIn (allPic_withFree B hA) hGCH
    (small_withFree B hA hGCH) hG

end Final

end TopologyByExample.Forcing.FarRelationRows
