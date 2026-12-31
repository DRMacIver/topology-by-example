/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Model
public import TopologyByExample.Forcing.CompactPoints.Stages
public import TopologyByExample.Forcing.CompactPoints.TwoStages
public import TopologyByExample.Forcing.Model.Elements

/-!
# Free sequences for the guessed families

In an iteration let `α` be a stage without a largest element. Suppose that the
relation guessed at `α` describes a relation of being far, a sequentially compact family of
ultrafilters and an ultrafilter whose point is not in the family. Then the relation of being far has
a free sequence in the last model provided five successive stages are reserved for this
purpose. Other stages may have prescribed iterands, including iterands with particular
names for their generic reals. The iteration `points B A` gives one such schedule.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect NamedOrder FarRelationRows
open MillerReflect SymmetricSystems RowHitting

variable {M : CTM.{u}} {B : FarRelationRows.Book M} {A S : CSIterSpec M (aleph2In M.carrier)}

/-- Using the chosen order itself is allowed wherever a copy would suffice. -/
theorem chosenAt_of_sameStage {E : Choice M (Pairs M)} {β : ZFSet.{u}}
    (h : SameStage S E.orders.spec β) : ChosenAt S β E := by
  intro hβ K hK
  rw [E.orders.eval_of_sameStage h hβ hK]
  exact ⟨_, IsCopy.refl _⟩

/-- A schedule for free sequences and for omitted compact points. Only limit stages in
`U` are reserved, provided that guesses outside `U` are empty. The third stage may be
any iterand adding no reals. The last two may use the chosen orders themselves or copies. -/
structure UsesPoints (B : FarRelationRows.Book M) (S : CSIterSpec M (aleph2In M.carrier))
    (U : ZFSet.{u} := aleph2In M.carrier) : Prop extends UsesFree B U S where
  third : ∀ β ∉ limits M, β ∉ nexts M → β ∈ thirds M → KeepsRealsAt S β
  fourth : ∀ β ∉ limits M, β ∉ nexts M → β ∉ thirds M → β ∈ fourths M →
    ChosenAt S β (firstChoice B)
  fifth : ∀ β ∉ limits M, β ∉ nexts M → β ∉ thirds M → β ∉ fourths M → β ∈ fifths M →
    ChosenAt S β (secondChoice B)

/-- A nonempty decoded relation can occur only on the support of the guesses. -/
theorem mem_of_mem_decodeRel {U α z : ZFSet.{u}} {G : Set ZFSet.{u}} (hU : UsesFree B U S)
    (hG : IsGeneric (full S) G) (hα : α ∈ aleph2In M.carrier)
    (hc : z ∈ decodeRel (stage hG hα).carrier α (val (upTo (S := S) α G)
      (guessName B α (poset (S := S) hα).P))) : α ∈ U := by
  by_contra h
  obtain ⟨-, _, -, _, -, -, _, -, _, -, hy, -⟩ := ZFSet.mem_sep.mp hc
  obtain ⟨σ, q, hq, -, -⟩ := mem_val.mp hy
  obtain ⟨-, -, -, _, -, -, _, -, -, _, -, -, _, -, -, f, -, hf, hf'⟩ :=
    pair_mem_pairSep.mp hq
  obtain rfl := (isFunction_of_isFunc B.guessing.1).2 _ _ _ hf (hU.empty α hα h)
  exact ZFSet.notMem_empty _ hf'

/-- **Free sequences for the guessed families.** If the relation guessed at a stage without a
largest element describes a sequentially compact family which omits the point of an ultrafilter,
then the relation of being far which it describes has a free sequence in the last model. -/
theorem UsesPoints.freesGuesses {U : ZFSet.{u}} (hU : UsesPoints B S U) (hAll : CHStages S)
    (hGCH : GCHIn M.carrier) (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) : FreesGuesses B hG := by
  intro α hα hl C p hC hp hS
  have hu : α ∈ U := by
    by_contra h
    -- If the guess is empty, so is the relation. No point is then omitted.
    refine hS.not_point ⟨_, omega_reals, fun _ _ _ _ hR ↦ ?_⟩
    have hc := (mem_relOf.mp hR).2
    rw [hC] at hc
    exact (h (mem_of_mem_decodeRel hU.toUsesFree hG hα hc)).elim
  have hlast : NoLast α := (ZFSet.mem_sep.mp hl).2
  have hs1 := insert_self_mem_aleph2In hα
  have hs2 := insert_self_mem_aleph2In hs1
  have hs3 := insert_self_mem_aleph2In hs2
  have hs4 := insert_self_mem_aleph2In hs3
  have ho {x : ZFSet.{u}} (h : x ∈ aleph2In M.carrier) :=
    (isOrdinal_aleph2In (M := M.carrier)).mem h
  have hu1 := sUnion_insert_self (ho hα)
  have hu2 := sUnion_insert_self (ho hs1)
  have hu3 := sUnion_insert_self (ho hs2)
  have hu4 := sUnion_insert_self (ho hs3)
  generalize hβ : insert (insert α α) (insert α α) = β at *
  generalize hγ : insert β β = γ at *
  generalize hδ : insert γ γ = δ at *
  have ht2 : β ∈ thirds M := by
    subst hβ
    exact (succ_succ_mem_thirds hs2).mpr hlast
  have ht3 : γ ∉ thirds M := by
    subst hγ hβ
    exact fun h ↦ noLast_succ _ ((succ_succ_mem_thirds hs3).mp h)
  have ht4 : δ ∉ thirds M := by
    subst hδ hγ
    exact fun h ↦ noLast_succ _ (hβ ▸ (succ_succ_mem_thirds hs4).mp h)
  have hf3 : γ ∈ fourths M := by
    subst hγ
    exact (succ_mem_fourths hs3).mpr ht2
  have hf4 : δ ∉ fourths M := by
    subst hδ
    exact fun h ↦ ht3 ((succ_mem_fourths hs4).mp h)
  have hv4 : δ ∈ fifths M := by
    subst hδ
    exact (succ_mem_fifths hs4).mpr hf3
  have hl2 : β ∉ limits M := hβ ▸ succ_notMem_limits
  have hl3 : γ ∉ limits M := hγ ▸ succ_notMem_limits
  have hl4 : δ ∉ limits M := hδ ▸ succ_notMem_limits
  have hn2 : β ∉ nexts M := by
    subst hβ
    exact fun h ↦ noLast_succ _ ((succ_mem_nexts hs2).mp h)
  have hn3 : γ ∉ nexts M := by
    subst hγ hβ
    exact fun h ↦ noLast_succ _ ((succ_mem_nexts hs3).mp h)
  have hn4 : δ ∉ nexts M := by
    subst hδ hγ
    exact fun h ↦ noLast_succ _ ((succ_mem_nexts hs4).mp h)
  refine hasFreeSequenceOver_of_chosenAt hG hAll hGCH hSm hα
    hβ.symm hγ.symm hδ.symm
    (keepsRealsAt_of_totallyProper fun hβ K hK ↦
      (hU.limit _ hl hu).stage supplies_inf_totallyProper hβ hK)
    (keepsRealsAt_of_totallyProper fun hβ K hK ↦
      (hU.next _ succ_notMem_limits ((succ_mem_nexts hβ).mpr hlast)).stage
        ((supplies_free_isPicIn B).mono fun _ _ h ↦ h.2) hβ hK)
    (hU.third _ hl2 hn2 ht2)
    twoBack_mem definable_twoBack threeBack_mem definable_threeBack ?_ ?_
    (hU.fourth _ hl3 hn3 ht3 hf3) (hU.fifth _ hl4 hn4 ht4 hf4 hv4) hC hp hS
  · simp only [twoBack, hu3, hu2, hu1]
  · simp only [threeBack, twoBack, hu4, hu3, hu2, hu1]

/-- The free sequences and compact points principles in the same extension. -/
theorem UsesPoints.last_of_chStages {U : ZFSet.{u}} (hU : UsesPoints B S U) (hAll : CHStages S)
    (hGCH : GCHIn M.carrier) (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) :
    SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
      SeqCompactPointsFullIn (finalModel hG).carrier :=
  ⟨hU.toUsesFree.splittingFarHasFreeSequenceIn hAll hGCH hSm hG,
    seqCompactPointsFullIn_of_chStages hAll hGCH hSm hG (hU.freesGuesses hAll hGCH hSm hG)⟩

@[inherit_doc UsesPoints.last_of_chStages]
theorem UsesPoints.last {U : ZFSet.{u}} (hU : UsesPoints B S U) (hAll : AllPic S)
    (hGCH : GCHIn M.carrier) (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) :
    SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
      SeqCompactPointsFullIn (finalModel hG).carrier :=
  hU.last_of_chStages (hAll.chStages (gchIn_implies_chIn hGCH)) hGCH hSm hG

/-- The schedule using small copies of the chosen orders. -/
theorem usesPoints_points (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hGCH : GCHIn M.carrier) : UsesPoints B (points B A) := by
  have hA' := supplies_withTree_isPicIn (B := B) (supplies_withPoints_isPicIn (B := B) hA)
  refine ⟨usesFree_guessStages B, fun β hl hn ht ↦ ?_, fun β hl hn ht hf ↦ ?_,
    fun β hl hn ht hf hv ↦ ?_⟩
  · have h : SameStage (withTree B (withPoints B A))
        (guessChoice pure_longChainF B).orders.spec β := .mix_left _ ht
    exact (chosenAt_withFree hA' hGCH h hl hn).keepsRealsAt
      ((supplies_guess_isPicIn _ B).mono fun _ _ h ↦ h.2)
  · exact chosenAt_withFree hA' hGCH ((SameStage.mix_right _ ht).trans (.mix_left _ hf)) hl hn
  · exact chosenAt_withFree hA' hGCH ((SameStage.mix_right _ ht).trans
      ((SameStage.mix_right _ hf).trans (.mix_left _ hv))) hl hn

/-- A guessed omission in `points B A` yields a free sequence in the last model. -/
theorem hasFreeSequenceOver_points (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hGCH : GCHIn M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (full (points B A)) G)
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hl : α ∈ limits M) {C p : ZFSet.{u}}
    (hC : C = decodeRel (stage hG hα).carrier α (val (upTo (S := points B A) α G)
      (guessName B α (poset (S := points B A) hα).P)))
    (hp : p = powersetIn (stage hG hα).carrier ZFSet.omega)
    (hS : Omits (stage hG hα).carrier (relOf p C) (famOf p C) (ultOf p C)) :
    HasFreeSequenceOver (stage hG hα).carrier (finalModel hG).carrier (relOf p C) :=
  (usesPoints_points hA hGCH).freesGuesses ((allPic_points hA).chStages (gchIn_implies_chIn hGCH))
    hGCH (small_points hA hGCH) hG
    α hα hl C p hC hp hS

end TopologyByExample.Forcing.CompactPoints
