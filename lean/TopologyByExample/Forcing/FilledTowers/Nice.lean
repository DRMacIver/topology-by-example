/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Apply
public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Order
import all TopologyByExample.Forcing.QSetIteration.Bookkeeping
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.FilledTowers.Exists

/-!
# Tower forcings and all nice relations

Over a model of GCH there is a finite support iteration of length `ω₂` which uses tower forcings at
the stages which are not successors and nice relations at the successor stages. Every name which is
forced to be nice at all late stages is used.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel

/-- There is an iteration with tower forcings at the stages which are not successors and nice
relations at the successor stages, which returns to every name of a nice relation. -/
theorem exists_nice_book (M : CTM.{u}) (hGCH : GCHIn M.carrier) {d : EscapeData.{u}}
    {Fn I : ZFSet.{u}} (s : Prop) (hl : ∀ x ∈ niceParams d Fn I, x ∈ M.carrier) :
    ∃ (D : Code.{u}) (B : Book M), D.T = limitStages M.carrier ∧ D.Ok M.carrier ∧
      D.Full M.carrier ∧ IsTower D B ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T → B.Good β → ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Nice d Fn I s (M.extend _ hK).carrier (B.rel hβ K)) ∧ B.Returns d Fn I s := by
  obtain ⟨T, ⟨φ, hφ⟩, hT⟩ := exists_test_formula.{u} s
  replace hl : ∀ x ∈ testParams M.carrier d Fn I, x ∈ M.carrier := by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    exacts [prod_mem aleph1In_mem aleph1In_mem, hl x hx]
  obtain ⟨D, hDT, ok, hF⟩ := exists_code (gchIn_implies_chIn hGCH) limitStages_mem
    limitStages_subset (fun _ ↦ exists_limitStage_above) fun _ ↦ exists_prev
  have hN := fsNicePreorders_mem (M := M.carrier)
  obtain ⟨B, ht, hA, hB⟩ := exists_book ok hDT hGCH (A := fun α l F ↦
      UniformForces M.carrier (fsDomain M.carrier α) l φ ∅
        (testNames M.carrier d Fn I F (fsDomain M.carrier α))) (by
    have h : Definable1 M.carrier fun F : ZFSet.{u} ↦ F ∈ fsNicePreorders M.carrier := by zfdef
    exact ((definable3_test hl φ).and (h.reindex fun _ ↦ 2)).of_iff fun _ _ ↦
      ⟨fun h ↦ ⟨h.1.1, h.2, h.1.2⟩, fun h ↦ ⟨⟨h.1, h.2.2⟩, h.2.1⟩⟩)
  have htest {α F : ZFSet.{u}} (hα : B.Index α) (hF : F ∈ fsNicePreorders M.carrier) :=
    Book.test_iff B hl hφ (fun N _ F g ↦ hT M.carrier d Fn I N F g) hα hF
  refine ⟨D, B, hDT, ok, hF, ht, fun β hβ hβT hg K hK ↦
    (htest (B.index_lt hβ) (Book.name_mem hβ)).mp (hA β hβ hβT hg) K hK, fun F hF γ hγ h ↦ ?_⟩
  obtain ⟨α, hα, hγα, -, hαF⟩ := hB F hF γ hγ fun α hα hγα ↦
    (htest (B.index_lt hα) hF).mpr (h α hα hγα)
  exact ⟨α, hα, hγα, hαF⟩

end TopologyByExample.Forcing.MixedTower
