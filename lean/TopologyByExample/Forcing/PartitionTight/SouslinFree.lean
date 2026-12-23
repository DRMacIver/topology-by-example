/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Assembly
public import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.PartitionQSet.Preserve
import TopologyByExample.Forcing.PartitionTight.SacksRows
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.ProperModels.TreeIterand

/-!
# A partition into `ℵ₁` closed sets with Souslin's hypothesis

Alternate Sacks forcing with the poset which destroys all Souslin trees. Both have the one-step
preservation property for lines, so a partition of Cantor space into `ℵ₁` closed sets built from
the continuum hypothesis in the ground model gives such a partition in the last model. Hence
`𝔡 = ℵ₁`. Both iterands are row preserving, so `non(ℳ) = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration TreePoset

namespace PartitionTight

/-- The poset of countable trees which destroys Souslin trees preserves lines. -/
theorem preservesLines_orderPoset {M : CTM.{u}} (w C Ω B X : ZFSet.{u}) :
    PreservesLines M.carrier (orderPoset M.carrier w) C Ω B X := by
  by_cases hw : w = aleph1In M.carrier
  · rw [hw, orderPoset_aleph1]
    exact preservesLines_of_totallyProper totallyProper_treePoset
  · refine PartitionQSet.preservesLines_of_single (fun p hp ↦ ?_) C Ω B X
    have h1 := (orderPoset M.carrier w).one_mem_P
    rw [orderPoset_eq hw, ZFSet.mem_singleton] at hp h1
    exact hp.trans h1.symm

/-- The iterand which destroys Souslin trees preserves lines in every preceding extension. -/
theorem supplies_treePoset_preservesLines {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) (C Ω B X : ZFSet.{u}) :
    Supplies (iterSpec M hκ ho) fun N Q ↦ PreservesLines N.carrier Q C Ω B X :=
  (supplies_treePoset hκ ho).mono fun _ _ h ↦ h ▸ preservesLines_orderPoset _ C Ω B X

/-- **Souslin's hypothesis and a partition into closed sets.** If the given iterand preserves the
lines of a partition in the ground model, then the last model has a partition of Cantor space into
`ℵ₁` closed sets. -/
theorem souslinFree_closedPartitionIn {M : CTM.{u}} {A : CSIterSpec M (aleph2In M.carrier)}
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) {C B A' e X : ZFSet.{u}}
    (h : PartitionQSet.Lines M.carrier C B A' e X)
    (hAl : Supplies A fun N Q ↦ PreservesLines N.carrier Q C (Index M.carrier) B X)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    ClosedPartitionIn (M.extend _ hG).carrier :=
  h.closedPartitionIn (allPic_souslinFree hA).proper (fun _ hγ _ hK ↦
    PartitionPromise.alternate_stage hAl (supplies_treePoset_preservesLines _ _ _ _ _ _) hγ hK) hG

end PartitionTight

open PartitionTight

/-- **Souslin's hypothesis with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔠`, where Cantor space is a
union of `ℵ₁` disjoint nonempty closed sets,** is realised, with `2^ℵ₁ > 𝔠` and with
`2^ℵ₁ = 𝔠`. -/
theorem UniverseProfile.realised_noSouslin_sacks (power : Bool) :
    (withoutTree power true false false false false false true).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ?_
  have hA : Supplies (sacksIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks
  refine ⟨sacksIterSpec M, hA, supplies_sacks.mono fun _ _ h ↦ h ▸ addsReal_sacks _,
    fun G hG ↦ ?_⟩
  obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
  have hP := souslinFree_closedPartitionIn hA h (supplies_sacks.mono fun N _ hQ ↦
    hQ ▸ preservesLines_sacksPoset fun θ N' hN hX ↦ (h.params N.carrier θ N' hN hX).2.2) hG
  have hn := souslinFree_meagreUniformityEqAleph1In hCH
    (supplies_sacks.mono fun _ _ h ↦ h ▸ rowPreserving_sacks) hG
  have hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
    not_not.mp fun hd ↦ not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd hP
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hf := Bool.false_ne_true
  exact ⟨iff_of_true rfl hs, iff_of_false hf (not_not_intro hb), iff_of_false hf (not_not_intro hd),
    iff_of_false hf (not_not_intro hcov), iff_of_false hf (not_not_intro hn),
    iff_of_false hf hB, iff_of_true rfl hP⟩

end TopologyByExample.Forcing
