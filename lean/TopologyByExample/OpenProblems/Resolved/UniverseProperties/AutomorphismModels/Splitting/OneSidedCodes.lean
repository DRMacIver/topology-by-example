/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionQSet.Codes
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.OneSidedMix
import TopologyByExample.Forcing.OneSidedCoding.LineLines
import all TopologyByExample.Forcing.PartitionQSet.Codes

/-!
# One-sided codes together with other iterands

The iteration `withOneSidedCodes D hb T` uses the forcing with one-sided codes at the stages where
the bookkeeping gives a set to be coded, and the iterands of `T` at the others. In contrast to
`withOneSided`, the forcings for families of closed sets are not used. If the iterands of `T`
preserve lines, then so do all iterands, so partitions of Cantor space into closed sets can be kept.

* `preservesLines_stagePoset`: the coding forcing at a stage preserves lines.
* `withOneSidedCodes`, `withOneSidedCodes_preservesLines`: the iteration.
* `allPic_withOneSidedCodes`, `small_withOneSidedCodes`, `bounding_withOneSidedCodes`,
  `withOneSidedCodes_rowPreserving`: the hypotheses of the theorems on iterations.
* `codesOccur_withOneSidedCodes`: all sets are coded, so there is an uncountable `Q`-set.
* `no_souslinTree_withOneSidedCodes`: no Souslin trees if `T` also uses the decoded trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing PartitionForcing.Different ProperIteration
open BoundedQSet (Ground tag target target_mem IsBackdrop tagged mem_tagged withTrees digits)
open PartitionQSet (codes codes_mem mem_codes)
open PartitionTight (ArithModel PreservesLines)
open RowHitting (RowPreserving)

/-- The coding forcing for an index set preserves lines. -/
theorem preservesLines_codePoset_index {N : CTM.{u}} {I B A e Y C Ω X : ZFSet.{u}}
    {hI : I ∈ N.carrier} {hB : B ∈ N.carrier} {hA : A ∈ N.carrier} {he : e ∈ N.carrier}
    {hY : Y ∈ N.carrier} (hi : BoundedQSet.IsIndex N.carrier I)
    (hX : ∀ θ N', ArithModel N.carrier θ N' → X ∈ N' → A ∈ N' ∧ e ∈ N' ∧ rndBinSeqs.{u} ∈ N') :
    PreservesLines N.carrier (codePoset N.carrier hI hB hA he hY) C Ω B X := by
  by_cases ht : BoundedQSet.IsCode e ∧ BoundedQSet.IsTower N.carrier I B A
  · obtain rfl := ht.2.eq_aleph1 hI hB hi
    exact OneSidedLines.preservesLines_codePoset hX
  · exact PartitionQSet.preservesLines_of_single
      (fun p hp ↦ (mem_codeP.mp hp).2.resolve_right fun h ↦ ht h.1) C Ω B X

variable {M : CTM.{u}} (D : Ground M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The coding forcing preserves lines, also in extensions of the model which contains the
tower. -/
theorem preservesLines_stagePoset {C Ω X : ZFSet.{u}} (hX : ∀ (W : Set ZFSet.{u})
      [TransitiveModel W], ∀ θ N, ArithModel W θ N → X ∈ N → D.A ∈ N ∧ D.e ∈ N ∧
        rndBinSeqs.{u} ∈ N) {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (h : ∅ ∈ entry b β)
    {P : ForcingPoset M.carrier} {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    PreservesLines (M.extend P hK).carrier ((taskData D).stagePoset P hK hb hβ) C Ω D.B X := by
  rw [stagePoset_code D hb hK hβ h]
  exact preservesLines_codePoset_index (N := M.extend P hK) (BoundedQSet.isIndex_extend M hK) (hX _)

/-- The iteration which uses the forcing with one-sided codes at the stages with a set to be coded,
and the iterands of `T` at the others. -/
noncomputable def withOneSidedCodes (T : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  ProperIteration.mix (taskSpec D hb) T (codes_mem hb)

variable {T : CSIterSpec M (aleph2In M.carrier)}

/-- A property of both kinds of iterands holds at all stages. -/
theorem withOneSidedCodes_stage {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies (taskSpec D hb) Φ) (h' : Supplies T Φ)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withOneSidedCodes D hb T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (withOneSidedCodes D hb T) hγ).eval hK) := by
  by_cases hs : γ ∈ codes M b
  exacts [mix_of_mem _ h hγ hs hK, mix_of_notMem _ h' hγ hs hK]

/-- At a stage with a set to be coded the iterand is the coding forcing. -/
theorem withOneSidedCodes_eval {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hs : β ∈ codes M b)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withOneSidedCodes D hb T) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M (withOneSidedCodes D hb T) hβ).eval hK =
      (taskData D).stagePoset _ hK hb (trans aleph2In_mem hβ) := by
  refine (taskData D).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [withOneSidedCodes, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [withOneSidedCodes, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans
      (by simp only [withOneSidedCodes, mix, ite_eq_left hs]; rfl)

/-- If the iterands of `T` preserve lines, then so do all iterands of the mixed iteration. -/
theorem withOneSidedCodes_preservesLines {C Ω X : ZFSet.{u}} (hX : ∀ (W : Set ZFSet.{u})
      [TransitiveModel W], ∀ θ N, ArithModel W θ N → X ∈ N → D.A ∈ N ∧ D.e ∈ N ∧
        rndBinSeqs.{u} ∈ N) (hf : IsFunction b)
    (hT : Supplies T fun N Q ↦ PreservesLines N.carrier Q C Ω D.B X)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withOneSidedCodes D hb T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    PreservesLines (M.extend _ hK).carrier
      ((csIterStageQ M (withOneSidedCodes D hb T) hγ).eval hK) C Ω D.B X := by
  by_cases hs : γ ∈ codes M b
  · obtain ⟨c, hc⟩ : ∃ c, ZFSet.pair γ c ∈ b ∧ ∅ ∈ c := by
      obtain ⟨-, c, -, hc, h, -⟩ := ZFSet.mem_sep.mp hs
      exact ⟨c, hc, h⟩
    rw [withOneSidedCodes_eval D hb hγ hs hK]
    exact preservesLines_stagePoset D hb hX _ (entry_eq hf hc.1 ▸ hc.2) hK
  · exact mix_of_notMem _ hT hγ hs hK

/-- Equal posets have the same generic extensions. -/
private theorem exists_generic_of_eq {N : CTM.{u}} {Q Q' : ForcingPoset N.carrier} (h : Q = Q')
    {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    ∃ H', ∃ hH' : IsGeneric Q' H', (N.extend Q' hH').carrier ⊆ (N.extend Q hH).carrier := by
  subst h
  exact ⟨H, hH, fun _ h ↦ h⟩

/-- All sets to be coded occur in the mixed iteration. -/
theorem codesOccur_withOneSidedCodes
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) :
    CodesOccur D hb (withOneSidedCodes D hb T) := by
  intro x hx h0 h1 α hα
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs x hx α hα
  exact ⟨β, hβ, hαβ, hbβ, fun K hK H hH ↦ exists_generic_of_eq (withOneSidedCodes_eval D hb hβ
    ((mem_codes (isFunction_of_isFunc hbf) hβ hbβ).mpr ⟨h0, h1⟩) hK) hH⟩

/-- All iterands of the mixed iteration satisfy the isomorphism condition. -/
theorem allPic_withOneSidedCodes (hT : IsBackdrop T) : AllPic (withOneSidedCodes D hb T) :=
  allPic_mix _ (supplies_task_isPicIn D hb) hT.pic

/-- The iterands of the mixed iteration give bounding extensions. -/
theorem bounding_withOneSidedCodes (hT : IsBackdrop T) {γ : ZFSet.{u}}
    (hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withOneSidedCodes D hb T) hγ) K) :
    Different.Bounding M.carrier (M.extend _ hK).carrier :=
  bounding_iteration (allPic_withOneSidedCodes D hb hT).proper (fun _ hγ _ hK _ hH ↦
    withOneSidedCodes_stage D hb (supplies_task_givesBounding D hb) hT.bounding hγ hK _ hH)
      _ hγ _ hK

/-- The iterands of the mixed iteration are row preserving. -/
theorem withOneSidedCodes_rowPreserving (hT : Supplies T fun N Q ↦ RowPreserving N.carrier Q)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withOneSidedCodes D hb T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    RowPreserving (M.extend _ hK).carrier
      ((csIterStageQ M (withOneSidedCodes D hb T) hγ).eval hK) :=
  withOneSidedCodes_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q) D hb
    (supplies_task_rowPreserving D hb) hT hγ hK

/-- The conditions of the mixed iteration are small. -/
theorem small_withOneSidedCodes (hT : IsBackdrop T) (hCH : CHIn M.carrier) :
    (csIterPoset M (withOneSidedCodes D hb T) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier := by
  refine small_conditions_of_stage _ ((allPic_withOneSidedCodes D hb hT).aleph2CC hCH)
    (fun γ P hcc hs ↦ ?_) _ _
  by_cases h : γ ∈ codes M b
  · simp only [withOneSidedCodes, mix, ite_eq_left h]
    exact taskData_small D hcc hs
  · simp only [withOneSidedCodes, mix, ite_eq_right h]
    exact hT.small γ P hcc hs

variable {k : ZFSet.{u}} (hk : k ∈ M.carrier)

/-- The iteration with codes and trees uses the trees at the tagged stages. -/
theorem usesTrees_withOneSidedCodes (hf : IsFunction b) :
    BoundedQSet.UsesTrees hb hk (withOneSidedCodes D hb (withTrees hb hk T)) := by
  intro β hβ c hc h0 K hK
  have hs : β ∉ codes M b := fun h ↦ ((mem_codes hf hβ hc).mp h).2 h0
  have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
  refine (BoundedQSet.treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by
      simp only [withOneSidedCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by
      simp only [withOneSidedCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by
      simp only [withOneSidedCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)

/-- There are no Souslin trees in the last model of the iteration with codes and trees. -/
theorem no_souslinTree_withOneSidedCodes (hT : IsBackdrop T)
    (hkf : IsInjection (digits M.carrier) (aleph1In M.carrier) k) (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (withOneSidedCodes D hb (withTrees hb hk T))
      (ZFSet.mem_insert _ _)) G) : ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  BoundedQSet.not_existsBinarySouslinTreeIn_of_trees hb hk hkf
    (allPic_withOneSidedCodes D hb (hT.withTrees hb hk)) hCH
    (small_withOneSidedCodes D hb (hT.withTrees hb hk) hCH)
    (usesTrees_withOneSidedCodes D hb hk (isFunction_of_isFunc hbf)) hbf hbs hG

end TopologyByExample.Forcing.OneSidedCoding
