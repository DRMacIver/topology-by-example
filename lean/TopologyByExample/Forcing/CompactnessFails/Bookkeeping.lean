/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.QSetIteration.Bookkeeping

/-!
# Bookkeeping for a class of relations when `2^ℵ₁ = ℵ₂`

The bookkeeping function of `TopologyByExample.Forcing.Book.exists_nice` exists in every model in
which `ω₁` has at most `ℵ₂` subsets. The continuum hypothesis may fail there.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {d : EscapeData.{u}} {Fn I : ZFSet.{u}}

/-- If `ω₁` has at most `ℵ₂` subsets, then there is a bookkeeping function whose stages use only
relations of the class, and which returns to every name that is forced to be in the class at all
late stages. -/
theorem Book.exists_nice_of_pow (M : CTM.{u}) (hpow : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) (s : Prop)
    (hl : ∀ x ∈ niceParams d Fn I, x ∈ M.carrier) :
    ∃ B : Book M,
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Nice d Fn I s (M.extend _ hK).carrier (B.rel hβ K)) ∧ B.Returns d Fn I s := by
  obtain ⟨T, ⟨φ, hφ⟩, hT⟩ := exists_test_formula.{u} s
  replace hl : ∀ x ∈ testParams M.carrier d Fn I, x ∈ M.carrier := by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    exacts [prod_mem aleph1In_mem aleph1In_mem, hl x hx]
  obtain ⟨raw, hraw, hrawf, hhit⟩ := exists_fsBookkeeping_of_pow1To2 hpow
  have hrf := isFunction_of_isFunc hrawf
  have hbad := b3FBad_mem_fsNicePreorders (M := M.carrier)
  have hNM := fsNicePreorders_mem (M := M.carrier)
  let Good (α leα F : ZFSet.{u}) : Prop := ZFSet.pair α F ∈ raw ∧ α ∈ aleph2In M.carrier ∧
    UniformForces M.carrier (fsDomain M.carrier α) leα φ ∅
      (testNames M.carrier d Fn I F (fsDomain M.carrier α))
  have hGd : Definable3 M.carrier Good :=
    (((PureDelta0.pair_mem 0 2 3).toDefinable3 (M := M.carrier) [raw] (by simp [hraw])).of_iff
      fun _ _ ↦ Iff.rfl).and (definable3_test hl φ)
  have hex : DefinablePred M.carrier (fun ρ ↦ ∃ F ∈ M.carrier, Good (ρ 0) (ρ 1) F) :=
    (hGd.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).ex
  obtain ⟨f, hf, hff, hspec⟩ := b3_exists_dynamic_fsBook
    (Choose := fun α leα F ↦ Good α leα F ∨
      (¬ (∃ F' ∈ M.carrier, Good α leα F') ∧ F = b3FBad M.carrier))
    (hGd.or (hex.not.and (DefinablePred.eq_const (i := 2) (trans hNM hbad)))) fun α _ leα _ ↦ by
      by_cases h : ∃ F' ∈ M.carrier, Good α leα F'
      · obtain ⟨F, hF, hG⟩ := h
        refine ⟨F, ⟨(ZFSet.pair_mem_prod.mp (hrawf.1 hG.1)).2, .inl hG⟩, fun F' ⟨_, h'⟩ ↦ ?_⟩
        rcases h' with h' | h'
        exacts [hrf.2 _ _ _ h'.1 hG.1, (h'.1 ⟨F, hF, hG⟩).elim]
      · refine ⟨_, ⟨hbad, .inr ⟨h, rfl⟩⟩, fun F' ⟨hF', h'⟩ ↦ ?_⟩
        rcases h' with h' | h'
        exacts [(h ⟨F', trans hNM hF', h'⟩).elim, h'.2]
  let B : Book M := ⟨f, hf, hff⟩
  have htest {α F : ZFSet.{u}} (hα : B.Index α) (hF : F ∈ fsNicePreorders M.carrier) :=
    test_iff B hl hφ (fun N _ F g ↦ hT M.carrier d Fn I N F g) hα hF
  refine ⟨B, fun β hβ hgood K hK ↦ ?_, fun F hF γ hγ hall ↦ ?_⟩
  · rcases hspec β hβ with h | ⟨-, h⟩
    · exact (htest (B.index_lt hβ) (name_mem hβ)).mp h.2.2 K hK
    · have h' : FSIsPreorder M.carrier β (fsIterLe M.carrier f β) (apply f β) := hgood.1
      rw [h] at h'
      exact (b3_not_fsIsPreorder_fBad (B.poset (B.index_lt hβ)).one_mem_P
        ((B.poset (B.index_lt hβ)).le_refl ∅ (B.poset (B.index_lt hβ)).one_mem_P) h').elim
  · obtain ⟨α, hα, hγα, hFα⟩ := hhit F hF γ hγ
    have hp : ZFSet.pair α F ∈ raw :=
      hFα ▸ pair_apply_mem hrf (dom_eq_of_isFunc hrawf ▸ hα)
    refine ⟨α, hα, hγα, ?_⟩
    rcases hspec α hα with h | ⟨h, -⟩
    · exact hrf.2 _ _ _ h.1 hp
    · exact (h ⟨F, trans hNM hF, hp, hα,
        (htest (B.index_lt hα) hF).mpr (hall α hα hγα)⟩).elim

end TopologyByExample.Forcing
