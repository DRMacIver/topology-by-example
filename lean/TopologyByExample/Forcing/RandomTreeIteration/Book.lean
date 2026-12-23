/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Bookkeeping
public import TopologyByExample.Forcing.QSetIteration.Hit
public import TopologyByExample.Forcing.HechlerIteration.Book
import TopologyByExample.Forcing.Examples.MartinAxiom
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.QSetIteration.Bookkeeping

/-!
# Bookkeeping with a default property

At each stage of a finite support iteration the bookkeeping proposes a name. If the name is forced
to denote a relation of the class of nice relations, then it is used. Otherwise the iteration uses a
name that is forced to have another first-order property `Φ`. The first case occurs at late stages
for every name that is forced to be nice, and the second case occurs at late stages because the
bookkeeping also proposes a name which does not denote a preorder.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {d : EscapeData.{u}} {Fn I : ZFSet.{u}} {s : Prop}

/-- Suppose that every stage of every finite support iteration of length `ω₂` has a relation on `ω₁`
with the first-order property `Φ`. Then there is an iteration whose stages use nice relations and
relations with property `Φ`. It returns to every name which is forced to be nice at all late stages,
and it uses relations with property `Φ` at arbitrarily late stages. -/
theorem Book.exists_nice_or (M : CTM.{u}) (hGCH : GCHIn M.carrier) (s : Prop)
    (hl : ∀ x ∈ niceParams d Fn I, x ∈ M.carrier) (hdW : d.W = aleph1In M.carrier)
    {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ) {p : ZFSet.{u}}
    (hp : p ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Φ (M.extend _ hK).carrier (FSBook.env R (aleph1In M.carrier) p)) :
    ∃ B : Book M,
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier,
        (∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Nice d Fn I s (M.extend _ hK).carrier (B.rel hβ K)) ∨
        ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Φ (M.extend _ hK).carrier (FSBook.env (B.rel hβ K) (aleph1In M.carrier) p)) ∧
      B.Returns d Fn I s ∧
      ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
          Φ (M.extend _ hK).carrier (FSBook.env (B.rel hα K) (aleph1In M.carrier) p) := by
  obtain ⟨T, ⟨φ, hφ⟩, hT⟩ := exists_test_formula.{u} s
  obtain ⟨ψ, hψ⟩ := FSBook.exists_formula hΦ
  replace hl : ∀ x ∈ testParams M.carrier d Fn I, x ∈ M.carrier := by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    exacts [prod_mem aleph1In_mem aleph1In_mem, hl x hx]
  obtain ⟨raw, hraw, hrawf, hhit⟩ := exists_fsBookkeeping_of_gch hGCH
  have hrf := isFunction_of_isFunc hrawf
  have hNM := fsNicePreorders_mem (M := M.carrier)
  let Good (α leα F : ZFSet.{u}) : Prop := ZFSet.pair α F ∈ raw ∧ α ∈ aleph2In M.carrier ∧
    UniformForces M.carrier (fsDomain M.carrier α) leα φ ∅
      (testNames M.carrier d Fn I F (fsDomain M.carrier α))
  have hGd : Definable3 M.carrier Good :=
    (((PureDelta0.pair_mem 0 2 3).toDefinable3 (M := M.carrier) [raw] (by simp [hraw])).of_iff
      fun _ _ ↦ Iff.rfl).and (definable3_test hl φ)
  have hgex : DefinablePred M.carrier (fun ρ ↦ ∃ F ∈ M.carrier, Good (ρ 0) (ρ 1) F) :=
    (hGd.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).ex
  have hLoc : Definable3 M.carrier (fun α le F ↦ FSBook.Loc M.carrier ψ p α le ∅ F) :=
    ((FSBook.definable_loc ψ hp 1 2 0 3).spec (empty_mem M.carrier)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hCu, hCs⟩ :=
    FSBook.exists_choice (M := M.carrier) fsNicePreorders_mem FSBook.empty_nice hLoc
  obtain ⟨f, hf, hff, hspec⟩ := b3_exists_dynamic_fsBook
    (Choose := fun α leα F ↦ Good α leα F ∨
      (¬ (∃ F' ∈ M.carrier, Good α leα F') ∧ C α leα F))
    (hGd.or (hgex.not.and hC)) fun α hα leα hle ↦ by
      by_cases h : ∃ F' ∈ M.carrier, Good α leα F'
      · obtain ⟨F, hF, hG⟩ := h
        refine ⟨F, ⟨(ZFSet.pair_mem_prod.mp (hrawf.1 hG.1)).2, .inl hG⟩, fun F' ⟨_, h'⟩ ↦ ?_⟩
        rcases h' with h' | h'
        exacts [hrf.2 _ _ _ h'.1 hG.1, (h'.1 ⟨F, hF, hG⟩).elim]
      · obtain ⟨F, ⟨hF, hCF⟩, hu⟩ := hCu α hα leα hle
        refine ⟨F, ⟨hF, .inr ⟨h, hCF⟩⟩, fun F' ⟨hF', h'⟩ ↦ ?_⟩
        rcases h' with h' | h'
        exacts [(h ⟨F', trans hNM hF', h'⟩).elim, hu F' ⟨hF', h'.2⟩]
  let B : Book M := ⟨f, hf, hff⟩
  have htest {α F : ZFSet.{u}} (hα : B.Index α) (hF : F ∈ fsNicePreorders M.carrier) :=
    test_iff B hl hφ (fun N _ F g ↦ hT M.carrier d Fn I N F g) hα hF
  have hdefault {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
      (h : C α (fsIterLe M.carrier f α) (apply f α)) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
      Φ (M.extend _ hK).carrier (FSBook.env (B.rel hα K) (aleph1In M.carrier) p) :=
    (FSBook.truth M hf hff hα hψ hp (name_mem (B := B) hα) hK).mpr ⟨∅, hK.one_mem,
      (hCs _ _ _ h (FSBook.exists_loc M hψ hp hf hff hα (hex B α hα))).2⟩
  refine ⟨B, fun β hβ ↦ ?_, fun F hF γ hγ hall ↦ ?_, fun γ hγ ↦ ?_⟩
  · rcases hspec β hβ with h | ⟨-, h⟩
    · exact .inl fun K hK ↦ (htest (B.index_lt hβ) (name_mem hβ)).mp h.2.2 K hK
    · exact .inr (hdefault hβ h)
  · obtain ⟨α, hα, hγα, hFα⟩ := hhit F hF γ hγ
    have hp : ZFSet.pair α F ∈ raw := hFα ▸ pair_apply_mem hrf (dom_eq_of_isFunc hrawf ▸ hα)
    refine ⟨α, hα, hγα, ?_⟩
    rcases hspec α hα with h | ⟨h, -⟩
    · exact hrf.2 _ _ _ h.1 hp
    · exact (h ⟨F, trans hNM hF, hp, hα,
        (htest (B.index_lt hα) hF).mpr (hall α hα hγα)⟩).elim
  · have hbad := b3FBad_mem_fsNicePreorders (M := M.carrier)
    obtain ⟨α, hα, hγα, hFα⟩ := hhit _ hbad γ hγ
    have hp : ZFSet.pair α (b3FBad M.carrier) ∈ raw :=
      hFα ▸ pair_apply_mem hrf (dom_eq_of_isFunc hrawf ▸ hα)
    refine ⟨α, hα, hγα, ?_⟩
    rcases hspec α hα with h | ⟨-, h⟩
    · refine (b3_not_fsIsPreorder_fBad (B.poset (B.index_lt hα)).one_mem_P
        ((B.poset (B.index_lt hα)).le_refl ∅ (B.poset (B.index_lt hα)).one_mem_P)
          ((fsIter_isPreorder_iff M B.mem B.func (B.index_lt hα) hbad).mpr fun K hK ↦ ?_)).elim
      obtain ⟨_, _, _, _, hb, -⟩ := (htest (B.index_lt hα) hbad).mp
        (hrf.2 _ _ _ h.1 hp ▸ h.2.2) K hK
      rw [hdW] at hb
      refine ⟨hb.refl, hb.top, fun ξ η ζ h1 h2 ↦ ?_⟩
      obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
      exact hb.trans ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
    · exact hdefault hα h

end TopologyByExample.Forcing
