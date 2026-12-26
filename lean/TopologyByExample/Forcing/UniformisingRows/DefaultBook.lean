/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Bookkeeping
public import TopologyByExample.Forcing.UniformisingRows.NamedBook
import TopologyByExample.Forcing.Examples.MartinAxiom
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerSouslin.Book
import all TopologyByExample.Forcing.QSetIteration.Bookkeeping

/-!
# Bookkeeping for a class of posets and a default property

Let `Φ` and `Θ` be first-order properties of relations on `ω₁`, where relations with property `Φ`
are bounded preorders, and suppose that each stage of each finite support iteration has a relation
with property `Θ`. Over a model of the generalised continuum hypothesis there is an iteration all of
whose iterands have one of the two properties, which uses every name which has property `Φ` at all
late stages, and which uses relations with property `Θ` at arbitrarily late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- **Bookkeeping with a default property.** -/
theorem FSBook.exists_book_or (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Φ Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ) (hΘ : PureFormula Θ)
    {p q : ZFSet.{u}} (hp : p ∈ M.carrier) (hq : q ∈ M.carrier)
    (hpre : ∀ (N : Set ZFSet.{u}) (R : ZFSet.{u}), Φ N (FSBook.env R (aleph1In M.carrier) p) →
      BoundedPreorder N (aleph1In M.carrier) R)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Θ (M.extend _ hK).carrier (FSBook.env R (aleph1In M.carrier) q)) :
    ∃ B : Book M,
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier,
        Always M B.mem B.func Φ p (apply B.f β) hβ ∨ Always M B.mem B.func Θ q (apply B.f β) hβ) ∧
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          Always M B.mem B.func Φ p F hα) →
            ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F) ∧
      ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        Always M B.mem B.func Θ q (apply B.f α) hα := by
  obtain ⟨φ, hφ⟩ := exists_formula hΦ
  obtain ⟨ψ, hψ⟩ := exists_formula hΘ
  obtain ⟨raw, hraw, hrawf, hhit⟩ := exists_fsBookkeeping_of_gch hGCH
  have hrf := isFunction_of_isFunc hrawf
  have hNM := fsNicePreorders_mem (M := M.carrier)
  let Good (α leα F : ZFSet.{u}) : Prop := ZFSet.pair α F ∈ raw ∧ α ∈ aleph2In M.carrier ∧
    Loc M.carrier φ p α leα ∅ F
  have hGd : Definable3 M.carrier Good :=
    (((PureDelta0.pair_mem 0 2 3).toDefinable3 (M := M.carrier) [raw] (by simp [hraw])).of_iff
      fun _ _ ↦ Iff.rfl).and (((DefinablePred.mem_const aleph2In_mem 0).and
        ((definable_loc φ hp 1 2 0 3).spec (empty_mem M.carrier))).of_iff fun _ _ ↦ Iff.rfl)
  have hgex : DefinablePred M.carrier (fun ρ ↦ ∃ F ∈ M.carrier, Good (ρ 0) (ρ 1) F) :=
    (hGd.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).ex
  have hLoc : Definable3 M.carrier (fun α le F ↦ Loc M.carrier ψ q α le ∅ F) :=
    ((definable_loc ψ hq 1 2 0 3).spec (empty_mem M.carrier)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hCu, hCs⟩ :=
    exists_choice (M := M.carrier) fsNicePreorders_mem empty_nice hLoc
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
  have hdefault {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
      (h : C α (fsIterLe M.carrier f α) (apply f α)) : Always M hf hff Θ q (apply f α) hα :=
    fun K hK ↦ (truth M hf hff hα hψ hq (Book.name_mem (B := B) hα) hK).mpr ⟨∅, hK.one_mem,
      (hCs _ _ _ h (exists_loc M hψ hq hf hff hα (hex B α hα))).2⟩
  refine ⟨B, fun β hβ ↦ ?_, fun F hF γ hγ hall ↦ ?_, fun γ hγ ↦ ?_⟩
  · rcases hspec β hβ with h | ⟨-, h⟩
    · exact .inl ((loc_iff M hf hff hφ hp (Book.name_mem (B := B) hβ) hβ).mp h.2.2)
    · exact .inr (hdefault hβ h)
  · obtain ⟨α, hα, hγα, hFα⟩ := hhit F hF γ hγ
    have hp' : ZFSet.pair α F ∈ raw := hFα ▸ pair_apply_mem hrf (dom_eq_of_isFunc hrawf ▸ hα)
    refine ⟨α, hα, hγα, ?_⟩
    rcases hspec α hα with h | ⟨h, -⟩
    · exact hrf.2 _ _ _ h.1 hp'
    · exact (h ⟨F, trans hNM hF, hp', hα,
        (loc_iff M hf hff hφ hp hF hα).mpr (hall α hα hγα)⟩).elim
  · have hbad := b3FBad_mem_fsNicePreorders (M := M.carrier)
    obtain ⟨α, hα, hγα, hFα⟩ := hhit _ hbad γ hγ
    have hp' : ZFSet.pair α (b3FBad M.carrier) ∈ raw :=
      hFα ▸ pair_apply_mem hrf (dom_eq_of_isFunc hrawf ▸ hα)
    refine ⟨α, hα, hγα, ?_⟩
    rcases hspec α hα with h | ⟨-, h⟩
    · refine (b3_not_fsIsPreorder_fBad (B.poset (B.index_lt hα)).one_mem_P
        ((B.poset (B.index_lt hα)).le_refl ∅ (B.poset (B.index_lt hα)).one_mem_P)
          ((fsIter_isPreorder_iff M B.mem B.func (B.index_lt hα) hbad).mpr fun K hK ↦ ?_)).elim
      have hb := hpre _ _ ((loc_iff M hf hff hφ hp hbad hα).mp
        (hrf.2 _ _ _ h.1 hp' ▸ h.2.2) K hK)
      refine ⟨hb.refl, hb.top, fun ξ η ζ h1 h2 ↦ ?_⟩
      obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
      exact hb.trans ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
    · exact hdefault hα h

end TopologyByExample.Forcing
