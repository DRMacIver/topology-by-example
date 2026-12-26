/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Alternation
public import TopologyByExample.Forcing.FarRelationRows.Uniformity
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.Different.Nice
import TopologyByExample.Forcing.Miller.ChainCondition
import TopologyByExample.Forcing.SequentialModels.SizeBound
import TopologyByExample.Forcing.Unpredictable.Twin

/-!
# Free sequences beside arbitrary iterands

Suppose that a countable support iteration of length `ω₂` uses the infinite sets modulo finite sets
at the limit stages, and the iterand which adds free sequences for the guessed relations at the
stages after limit stages. Then every splitting relation of being far has a free sequence of length
`ω₁` in the last model (`UsesFree.splittingFarHasFreeSequenceIn`). The iterands at the other stages
are arbitrary, provided that the isomorphism condition holds and that the conditions of the
iteration are small. In particular they need not be replaced by copies.

The iteration `guessStages B A` uses the iterands of `A` at the other stages. Both new iterands are
totally proper. So `guessStages B A` has each property which `A` has and which all totally proper
posets have.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration StageReflect NamedOrder RowHitting SymmetricSystems
open MillerReflect FarRelationRows

variable {M : CTM.{u}}

/-- Two iterations use the same names for the iterand at the stage `β`. -/
@[expose] def SameStage (S A : CSIterSpec M (aleph2In M.carrier)) (β : ZFSet.{u}) : Prop :=
  S.stageB β = A.stageB β ∧ S.stageQP β = A.stageQP β ∧ S.stageQle β = A.stageQle β ∧
    S.stageQone β = A.stageQone β

/-- The iteration uses the infinite sets modulo finite sets at the limit stages, and the iterand
which adds free sequences at the stages after limit stages. -/
structure UsesFree (B : FarRelationRows.Book M) (S : CSIterSpec M (aleph2In M.carrier)) :
    Prop where
  /-- The iterand at limit stages. -/
  limit : ∀ β ∈ limits M, SameStage S (infChoice M).orders.spec β
  /-- The iterand after limit stages. -/
  next : ∀ β ∉ limits M, β ∈ nexts M → SameStage S (freeChoice B).orders.spec β

variable (B : FarRelationRows.Book M) {S A : CSIterSpec M (aleph2In M.carrier)}

/-! ### The iteration -/

/-- The iteration with free sequences which uses the iterands of `A` at the other stages. -/
@[expose] def guessStages (A : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix (infChoice M).orders.spec (mix (freeChoice B).orders.spec A nexts_mem) limits_mem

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

section Mix

variable {T C : CSIterSpec M (aleph2In M.carrier)} {s : ZFSet.{u}} (hs : s ∈ M.carrier)

/-- The iteration may use any iterands at a set of stages which are neither limit stages nor stages
after limit stages. -/
theorem usesFree_mix (h : ∀ β ∈ s, β ∉ limits M ∧ β ∉ nexts M) :
    UsesFree B (mix C (guessStages B A) hs) where
  limit β hβ := by
    have h' : β ∉ s := fun hs ↦ (h β hs).1 hβ
    simp only [SameStage, guessStages, mix, ite_eq_right h', ite_eq_left hβ, and_self]
  next β hl hβ := by
    have h' : β ∉ s := fun hs ↦ (h β hs).2 hβ
    simp only [SameStage, guessStages, mix, ite_eq_right h', ite_eq_right hl, ite_eq_left hβ,
      and_self]

/-- At the remaining stages this iteration uses the iterands of `A`. -/
theorem sameStage_mix {β : ZFSet.{u}} (h : β ∉ s) (h' : β ∉ limits M) (h'' : β ∉ nexts M) :
    SameStage (mix C (guessStages B A) hs) A β := by
  simp only [SameStage, guessStages, mix, ite_eq_right h, ite_eq_right h', ite_eq_right h'',
    and_self]

end Mix

/-- Iterands with the same names have the same properties. -/
theorem SameStage.supplied {β : ZFSet.{u}} (h : SameStage S A β)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hA : Supplies A Φ)
    (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M S hβ).eval hK) :=
  hA β hβ _ rfl _ ((csIterStageQ_QP _ hβ).trans (congrFun₂ h.2.1 _ _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun₂ h.2.2.1 _ _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun₂ h.2.2.2 _ _)) K hK

namespace UsesFree

variable {B} (hU : UsesFree B S)

include hU

section Eval

variable {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
  (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K)

/-- The iterand at a limit stage. -/
theorem eval_limit (h : β ∈ limits M) : (csIterStageQ M S hβ).eval hK =
    (infChoice M).orders.stagePoset _ rfl hK (trans aleph2In_mem hβ) := by
  obtain ⟨-, h₁, h₂, h₃⟩ := hU.limit β h
  exact (infChoice M).orders.eval_eq (trans aleph2In_mem hβ) _ rfl _
    ((csIterStageQ_QP _ hβ).trans (congrFun₂ h₁ _ _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun₂ h₂ _ _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun₂ h₃ _ _)) hK

/-- The iterand after a limit stage. -/
theorem eval_next (h : β ∉ limits M) (h' : β ∈ nexts M) : (csIterStageQ M S hβ).eval hK =
    (freeChoice B).orders.stagePoset _ rfl hK (trans aleph2In_mem hβ) := by
  obtain ⟨-, h₁, h₂, h₃⟩ := hU.next β h h'
  exact (freeChoice B).orders.eval_eq (trans aleph2In_mem hβ) _ rfl _
    ((csIterStageQ_QP _ hβ).trans (congrFun₂ h₁ _ _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun₂ h₂ _ _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun₂ h₃ _ _)) hK

end Eval

/-- **Every relation of being far which is splitting has a free sequence of length `ω₁` in the last
model.** -/
theorem splittingFarHasFreeSequenceIn (hAll : AllPic S) (hGCH : GCHIn M.carrier)
    (hS : (full S).P ⊆ PartitionForcing.Small M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full S) G) : SplittingFarHasFreeSequenceIn (finalModel hG).carrier := by
  intro R₀ hR₀ hF₀ hsp₀
  have hCH := gchIn_implies_chIn hGCH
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
  have hY : val (upTo (S := S) α G) (apply ν α) ∈ (stage hG hα).carrier :=
    ⟨_, trans (codes_mem _ triples_mem) (hν α hα).1, code_name _ triples_mem (hν α hα).1, rfl⟩
  have hαN : α ∈ (stage hG hα).carrier := ground_stage hG hα (trans aleph2In_mem hα)
  have hRm := decodeRel_mem hαN hY
  -- The infinite sets modulo finite sets.
  obtain ⟨H, hH, he⟩ := exists_split_upTo hG hα hs
  rw! (castMode := .all) [hU.eval_limit hα (generic_upTo hG hα) hl] at hH he
  obtain ⟨π, C⟩ := exists_isCopy_inf (trans aleph2In_mem hα) (poset hα) rfl (generic_upTo hG hα)
    hcc0 hs0 hpw0 h20
  obtain ⟨U, hU', heU⟩ := C.exists_extend hH
  obtain ⟨⟨hr, h1⟩, hQ⟩ := exists_poset hCH0 hCH1 hRm (fun z hz ↦ (ZFSet.mem_sep.mp hz).1) hF' hsp'
    hU' (he.trans heU.symm)
  have hf0 := stage_aleph1In_eq hG hAll hα
  rcases hQ with hQ | ⟨Q, hQs, hQp, hQt, hQ⟩
  · exact (hQ.lift (stage_subset hG hα) (he ▸ subset_genericExtension _ hH.one_mem)
      (stage_subset hG hs) hf0 (hRR.trans fun z hz ↦ (ZFSet.mem_inter.mp hz).1))
  -- The poset which adds a free sequence.
  obtain ⟨H', hH', he'⟩ := exists_split_upTo hG hs hs'
  rw! (castMode := .all) [hU.eval_next hs (generic_upTo hG hs) succ_notMem_limits hn] at hH' he'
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
    (hRR.trans fun z hz ↦ (ZFSet.mem_inter.mp hz).1)

end UsesFree

end TopologyByExample.Forcing.FarQSetRows
