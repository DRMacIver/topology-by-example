/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Order
public import TopologyByExample.Forcing.FilledTowers.Schedule
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.QSetIteration.Bookkeeping

/-!
# Tower forcings, nice relations and a default property

Over a model of GCH there is a finite support iteration of length `ω₂` which uses tower forcings at
the stages which are not successors, and at each successor stage a nice relation or a relation
with a given first-order property. Every name which is forced to be nice at all late stages is used,
and the given property is used at arbitrarily late stages.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel

variable {D : Code.{u}} {M : CTM.{u}} {d : EscapeData.{u}} {Fn I : ZFSet.{u}}

/-- Being nice can be tested when a name is proposed. -/
theorem isRule_nice (s : Prop) (hl : ∀ x ∈ niceParams d Fn I, x ∈ M.carrier) :
    Book.IsRule (M := M) fun B _ F _ hα ↦
      ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        Nice d Fn I s (M.extend _ hK).carrier (B.listed (B.index_lt hα) F K) := by
  obtain ⟨T, ⟨φ, hφ⟩, hT⟩ := exists_test_formula.{u} s
  replace hl : ∀ x ∈ testParams M.carrier d Fn I, x ∈ M.carrier := by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    exacts [prod_mem aleph1In_mem aleph1In_mem, hl x hx]
  refine ⟨fun _ α l F ↦ α ∈ aleph2In M.carrier ∧
    UniformForces M.carrier (fsDomain M.carrier α) l φ ∅
      (testNames M.carrier d Fn I F (fsDomain M.carrier α)),
    (definable3_test hl φ).reindex (fun i ↦ i + 1), fun B _ _ F hF α hα ↦ ?_⟩
  exact (and_iff_right hα).trans (Book.test_iff B hl hφ
    (fun N _ F g ↦ hT M.carrier d Fn I N F g) (B.index_lt hα) hF)

/-- There is an iteration with tower forcings at the stages which are not successors, and nice
relations or relations with the property `Ψ` at the successor stages. It returns to every name of a
nice relation, and it uses the property `Ψ` at arbitrarily late stages. -/
theorem exists_nice_or_book (hGCH : GCHIn M.carrier) (s : Prop)
    (hl : ∀ x ∈ niceParams d Fn I, x ∈ M.carrier)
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
  obtain ⟨B, ht, hR, hv, hb⟩ :=
    exists_scheduled hGCH ok hDT (isRule_nice s hl) (Book.followable_has hΨ hp hex)
  exact ⟨B, ht, fun β hβ hn ↦ (hb β hβ hn).choose_spec.2, hR.returns, hv _ FSBook.empty_nice⟩

end TopologyByExample.Forcing.MixedTower
