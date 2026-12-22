/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Bridge.MeagreCovering
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Cantor-space trees and the uniformity number of category

A set of Cantor reals is nonmeagre precisely when it escapes every
countable family of nowhere dense tree bodies. Coding the points and
the trees as sets identifies the internal assertion in the full universe
with the usual equation for the uniformity number of the meagre ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing

open CardinalCharacteristics Set
open scoped Cardinal

namespace CantorCover

private theorem cantor_uniformity : meagreUniformityNumberOf Cantor = meagreUniformityNumber := by
  have : PolishSpace Cantor := {}
  exact meagreUniformityNumberOf_eq_baire _ PolishSpaces.piNat_not_hasIsolatedPoint

private theorem code_bound {α : Type} (f : α → ZFSet.{0}) : (ZFSet.range f).card ≤ #α := by
  simpa only [Cardinal.lift_id] using ZFSet.lift_card_range_le (f := f)

private theorem uniformity_of_internal (h : MeagreUniformityEqAleph1In U) :
    meagreUniformityNumber = ℵ₁ := by
  obtain ⟨X, _, hcard, hx, hescape⟩ := h
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hcard
  choose! decode hd using fun y (hy : y ∈ X) ↦
    extend (fun _ h ↦ h) (mem_cantorRealsIn.mp (hx hy)).2
  let A := decode '' (X : Set ZFSet.{0})
  have hc : #A ≤ X.card := by
    have he : #(X : Set ZFSet.{0}) = Cardinal.lift.{1} X.card := ZFSet.cardinalMk_coe_sort
    have hl := Cardinal.mk_image_le_lift (f := decode) (s := (X : Set ZFSet.{0}))
    rw [Cardinal.lift_id', he] at hl
    exact Cardinal.lift_le.mp hl
  have hn : ¬ IsMeagre A := by
    intro hm
    obtain ⟨F, hF, hcount, hcov⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
    let f (i : F) := tree i.val
    have hcf : IsCountableIn U (ZFSet.range f) :=
      isCountableIn_univ_iff.mpr ((code_bound f).trans
        (Cardinal.le_aleph0_iff_set_countable.mpr hcount))
    obtain ⟨y, hy, hmiss⟩ := hescape _ (mem_univ _) hcf (by
      intro T hT
      obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hT
      exact tree_sparse (hF i.val i.property))
    obtain ⟨B, hb, hyb⟩ := mem_sUnion.mp (hcov ⟨y, hy, rfl⟩)
    refine hmiss (tree B) (ZFSet.mem_range.mpr ⟨⟨B, hb⟩, rfl⟩) (fun s hs hsy ↦ ?_)
    exact ZFSet.mem_sep.mpr ⟨hs, decode y, hyb, fun _ h ↦ hd y hy (hsy h)⟩
  have hle : meagreUniformityNumberOf Cantor ≤ #A := csInf_le' ⟨A, hn, rfl⟩
  rw [cantor_uniformity] at hle
  exact le_antisymm (hle.trans (hc.trans hcard)) aleph_one_le_meagreUniformityNumber

private theorem uniformity_to_internal (h : meagreUniformityNumber = ℵ₁) :
    MeagreUniformityEqAleph1In U := by
  have : PolishSpace Cantor := {}
  have hne : {κ | ∃ A : Set Cantor, ¬ IsMeagre A ∧ #A = κ}.Nonempty :=
    ⟨_, univ, not_isMeagre_of_isGδ_of_dense isOpen_univ.isGδ dense_univ, rfl⟩
  obtain ⟨A, hn, hc⟩ := csInf_mem hne
  change #A = meagreUniformityNumberOf Cantor at hc
  rw [cantor_uniformity, h] at hc
  let f (x : A) := encode x.val
  refine ⟨ZFSet.range f, mem_univ _, ?_, ?_, ?_⟩
  · rw [hasInjectionIn_univ_iff, card_aleph1In_univ]
    exact (code_bound f).trans_eq hc
  · intro y hy
    obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp hy
    exact encoded x.val
  intro F _ hcount hF
  have : Countable F := by
    rw [← Cardinal.mk_le_aleph0_iff, ZFSet.cardinalMk_coe_sort]
    simpa using (isCountableIn_univ_iff.mp hcount)
  have hm : IsMeagre (⋃ i : F, body i.val) :=
    isMeagre_iUnion (fun i ↦ (body_sparse (hF i.val i.property)).isMeagre)
  obtain ⟨x, hx, hmiss⟩ := not_subset.mp (fun hsub ↦ hn (hm.mono hsub))
  refine ⟨encode x, ZFSet.mem_range.mpr ⟨⟨x, hx⟩, rfl⟩, ?_⟩
  exact fun T ht hbody ↦ hmiss (mem_iUnion.mpr ⟨⟨T, ht⟩, hbody⟩)

end CantorCover

/-- In the full universe, a family of at most ℵ₁ binary reals escaping every
countable union of nowhere dense tree bodies expresses the usual equation
for the uniformity number of the meagre ideal. -/
theorem meagreUniformityEqAleph1In_univ_iff :
    MeagreUniformityEqAleph1In (Set.univ : Set ZFSet.{0}) ↔
      meagreUniformityNumber = Cardinal.aleph 1 :=
  ⟨CantorCover.uniformity_of_internal, CantorCover.uniformity_to_internal⟩

end TopologyByExample.Forcing
