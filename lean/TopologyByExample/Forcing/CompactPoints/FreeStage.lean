/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Stages
public import TopologyByExample.Forcing.CompactPoints.TwoStages
import TopologyByExample.Forcing.FarRelationRows.Uniformity

/-!
# Free sequences for the guessed families

In the iteration `points B A` let `α` be a stage without a largest element. Suppose that the
relation guessed at `α` describes a relation of being far, a sequentially compact family of
ultrafilters and an ultrafilter whose point is not in the family. Then the relation of being far has
a free sequence in the last model (`hasFreeSequenceOver_points`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect NamedOrder FarRelationRows
open MillerReflect SymmetricSystems RowHitting

variable {M : CTM.{u}} {B : FarRelationRows.Book M} {A : CSIterSpec M (aleph2In M.carrier)}

private theorem sUnion_succ {x : ZFSet.{u}} (hx : ZFSet.IsOrdinal x) :
    ZFSet.sUnion (insert x x) = x := by
  ext y
  refine ZFSet.mem_sUnion.trans ⟨?_, fun h ↦ ⟨x, ZFSet.mem_insert _ _, h⟩⟩
  rintro ⟨z, hz, hy⟩
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  exacts [hy, hx.isTransitive.mem_trans hy hz]

/-- **Free sequences for the guessed families.** If the relation guessed at a stage without a
largest element describes a sequentially compact family which omits the point of an ultrafilter,
then the relation of being far which it describes has a free sequence in the last model. -/
theorem hasFreeSequenceOver_points (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hGCH : GCHIn M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (full (points B A)) G)
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hl : α ∈ limits M) {C p : ZFSet.{u}}
    (hC : C = decodeRel (stage hG hα).carrier α (val (upTo (S := points B A) α G)
      (guessName B α (poset (S := points B A) hα).P)))
    (hp : p = powersetIn (stage hG hα).carrier ZFSet.omega)
    (hS : Omits (stage hG hα).carrier (relOf p C) (famOf p C) (ultOf p C)) :
    HasFreeSequenceOver (stage hG hα).carrier (finalModel hG).carrier (relOf p C) := by
  have hlast : NoLast α := (ZFSet.mem_sep.mp hl).2
  have hs1 := succ_mem hα
  have hs2 := succ_mem hs1
  have hs3 := succ_mem hs2
  have hs4 := succ_mem hs3
  have ho {x : ZFSet.{u}} (h : x ∈ aleph2In M.carrier) :=
    (isOrdinal_aleph2In (M := M.carrier)).mem h
  have hu1 := sUnion_succ (ho hα)
  have hu2 := sUnion_succ (ho hs1)
  have hu3 := sUnion_succ (ho hs2)
  have hu4 := sUnion_succ (ho hs3)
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
  have hA' := supplies_withTree_isPicIn (B := B) (supplies_withPoints_isPicIn (B := B) hA)
  have h2 : AgreesAt (withTree B (withPoints B A)) β (guessChoice pure_longChainF B) := by
    constructor <;> simp only [withTree, mix, ite_eq_left ht2]
  have h3 : AgreesAt (withTree B (withPoints B A)) γ (firstChoice B) := by
    constructor <;> simp only [withTree, withPoints, mix, ite_eq_right ht3, ite_eq_left hf3]
  have h4 : AgreesAt (withTree B (withPoints B A)) δ (secondChoice B) := by
    constructor <;> simp only [withTree, withPoints, mix, ite_eq_right ht4, ite_eq_right hf4,
      ite_eq_left hv4]
  refine hasFreeSequenceOver_of_chosenAt hG (allPic_points hA) hGCH (small_withFree B hA' hGCH) hα
    hβ.symm hγ.symm hδ.symm
    (keepsRealsAt_of_totallyProper fun hβ K hK ↦ stage_limit
      (Φ := fun N Q ↦ TotallyProper N.carrier Q) hβ hK supplies_inf_totallyProper hl)
    (keepsRealsAt_of_totallyProper fun hβ K hK ↦ withFree_totallyProper hβ hK succ_notMem_limits
      ((succ_mem_nexts hβ).mpr hlast))
    ((h2.chosenAt hA' hGCH hl2 hn2).keepsRealsAt
      ((supplies_guess_isPicIn _ B).mono fun _ _ h ↦ h.2))
    twoBack_mem definable_twoBack threeBack_mem definable_threeBack ?_ ?_
    (h3.chosenAt hA' hGCH hl3 hn3) (h4.chosenAt hA' hGCH hl4 hn4) hC hp hS
  · simp only [twoBack, hu3, hu2, hu1]
  · simp only [threeBack, twoBack, hu4, hu3, hu2, hu1]

end TopologyByExample.Forcing.CompactPoints
