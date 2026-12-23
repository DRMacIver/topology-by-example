/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Book
public import TopologyByExample.Forcing.QSetIteration.Apply
public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Order
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Bookkeeping
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.MixedIteration.Book
import all TopologyByExample.Forcing.FilledTowers.Book
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.FilledTowers.FreeBook

/-!
# Tower forcings, nice relations and a default property

Over a model of GCH there is a finite support iteration of length `ω₂` which uses tower forcings at
the stages which are not successors, and at each successor stage a nice relation or a relation
with a given first-order property. Every name which is forced to be nice at all late stages is used,
and the given property is used at arbitrarily late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel

variable {D : Code.{u}} {M : CTM.{u}} {d : EscapeData.{u}} {Fn I : ZFSet.{u}}

/-- There is an iteration with tower forcings at the stages which are not successors, and nice
relations or relations with the property `Ψ` at the successor stages. It returns to every name of a
nice relation, and it uses the property `Ψ` at arbitrarily late stages. -/
theorem exists_nice_or_book (hGCH : GCHIn M.carrier) (s : Prop)
    (hl : ∀ x ∈ niceParams d Fn I, x ∈ M.carrier) (hdW : d.W = aleph1In M.carrier)
    (ok : D.Ok M.carrier) (hDT : D.T = limitStages M.carrier)
    {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) {p : ZFSet.{u}}
    (hp : p ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Ψ (M.extend _ hK).carrier (FSBook.env R (aleph1In M.carrier) p)) :
    ∃ B : Book M, IsTower D B ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T →
        (∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Nice d Fn I s (M.extend _ hK).carrier (B.rel hβ K)) ∨
        ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Ψ (M.extend _ hK).carrier (FSBook.env (B.rel hβ K) (aleph1In M.carrier) p)) ∧
      B.Returns d Fn I s ∧
      ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
          Ψ (M.extend _ hK).carrier (FSBook.env (B.rel hα K) (aleph1In M.carrier) p) := by
  obtain ⟨T, ⟨φ, hφ⟩, hT⟩ := exists_test_formula.{u} s
  replace hl : ∀ x ∈ testParams M.carrier d Fn I, x ∈ M.carrier := by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    exacts [prod_mem aleph1In_mem aleph1In_mem, hl x hx]
  obtain ⟨raw, hraw, hrawf, hhit⟩ := exists_fsBookkeeping_of_gch hGCH
  have hrf := isFunction_of_isFunc hrawf
  have hNM := fsNicePreorders_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  -- the names proposed at the successor stages
  have hW : Definable2 M.carrier fun α F ↦ ∃ γ ∈ α, α = insert γ γ ∧ ZFSet.pair γ F ∈ raw := by
    zfdef
  have hmem {α F : ZFSet.{u}} : ZFSet.pair α F ∈ ZFSet.pairSep
      (fun α F ↦ ∃ γ ∈ α, α = insert γ γ ∧ ZFSet.pair γ F ∈ raw) (aleph2In M.carrier)
        (fsNicePreorders M.carrier) ↔ α ∈ aleph2In M.carrier ∧ F ∈ fsNicePreorders M.carrier ∧
          ∃ γ ∈ α, α = insert γ γ ∧ ZFSet.pair γ F ∈ raw := Filling.pair_mem_pairSep
  obtain ⟨B, ht, hB⟩ := exists_free_book ok hΨ hp (pairSep_mem hW h2 hNM) (fun α F h hα ↦ by
      obtain ⟨-, -, γ, -, rfl, -⟩ := hmem.mp h
      exact insert_notMem_limitStages γ (hDT ▸ hα)) (A := fun α l F ↦
      UniformForces M.carrier (fsDomain M.carrier α) l φ ∅
        (testNames M.carrier d Fn I F (fsDomain M.carrier α))) (by
    have h : Definable1 M.carrier fun F : ZFSet.{u} ↦ F ∈ fsNicePreorders M.carrier := by zfdef
    exact ((definable3_test hl φ).and (h.reindex fun _ ↦ 2)).of_iff fun _ _ ↦
      ⟨fun h ↦ ⟨h.1.1, h.2, h.1.2⟩, fun h ↦ ⟨⟨h.1, h.2.2⟩, h.2.1⟩⟩) hex
  have htest {α F : ZFSet.{u}} (hα : B.Index α) (hF : F ∈ fsNicePreorders M.carrier) :=
    Book.test_iff B hl hφ (fun N _ F g ↦ hT M.carrier d Fn I N F g) hα hF
  -- the stage at which a given name is proposed
  have hstage {F γ : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier)
      (hγ : γ ∈ aleph2In M.carrier) : ∃ α ∈ aleph2In M.carrier, γ ∈ α ∧ α ∉ D.T ∧
        ∀ F', ZFSet.pair α F' ∈ ZFSet.pairSep
          (fun α F ↦ ∃ γ ∈ α, α = insert γ γ ∧ ZFSet.pair γ F ∈ raw) (aleph2In M.carrier)
            (fsNicePreorders M.carrier) ↔ F' = F := by
    obtain ⟨δ, hδ, hγδ, hδF⟩ := hhit F hF γ hγ
    have hα : insert δ δ ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 δ hδ
    have hp : ZFSet.pair δ F ∈ raw := hδF ▸ pair_apply_mem hrf (dom_eq_of_isFunc hrawf ▸ hδ)
    refine ⟨_, hα, ZFSet.mem_insert_of_mem _ hγδ, hDT ▸ insert_notMem_limitStages δ,
      fun F' ↦ ⟨fun h ↦ ?_, ?_⟩⟩
    · obtain ⟨-, -, δ', -, he, h⟩ := hmem.mp h
      obtain rfl := insert_inj he
      exact hrf.2 _ _ _ h hp
    · rintro rfl
      exact hmem.mpr ⟨hα, hF, δ, ZFSet.mem_insert _ _, rfl, hp⟩
  refine ⟨B, ht, fun β hβ hβT ↦ ?_, fun F hF γ hγ hall ↦ ?_, fun γ hγ ↦ ?_⟩
  · exact (hB β hβ hβT).imp (fun h ↦ (htest (B.index_lt hβ) (Book.name_mem hβ)).mp h.2) (·.2)
  · obtain ⟨α, hα, hγα, hαT, h⟩ := hstage hF hγ
    refine ⟨α, hα, hγα, ?_⟩
    rcases hB α hα hαT with h' | h'
    · exact (h _).mp h'.1
    · exact (h'.1 F hF ((h F).mpr rfl)
        ((htest (B.index_lt hα) hF).mpr (hall α hα hγα))).elim
  · have hbad := b3FBad_mem_fsNicePreorders (M := M.carrier)
    obtain ⟨α, hα, hγα, hαT, h⟩ := hstage hbad hγ
    refine ⟨α, hα, hγα, ?_⟩
    rcases hB α hα hαT with h' | h'
    · refine (b3_not_fsIsPreorder_fBad (B.poset (B.index_lt hα)).one_mem_P
        ((B.poset (B.index_lt hα)).le_refl ∅ (B.poset (B.index_lt hα)).one_mem_P)
          ((fsIter_isPreorder_iff M B.mem B.func (B.index_lt hα) hbad).mpr fun K hK ↦ ?_)).elim
      obtain ⟨_, _, _, _, hb, -⟩ := (htest (B.index_lt hα) hbad).mp ((h _).mp h'.1 ▸ h'.2) K hK
      rw [hdW] at hb
      refine ⟨hb.refl, hb.top, fun ξ η ζ h1 h2 ↦ ?_⟩
      obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
      exact hb.trans ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
    · exact h'.2

end TopologyByExample.Forcing.MixedTower
