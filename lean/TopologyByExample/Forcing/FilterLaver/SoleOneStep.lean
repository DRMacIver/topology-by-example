/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomKept.Base
public import TopologyByExample.Forcing.FilterLaver.CoidealRun
public import TopologyByExample.Forcing.FilterLaver.SoleFormula
public import TopologyByExample.Forcing.FilterLaver.StemOneStep
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.RandomGuess.TotallyProperParam

/-!
# The one-step property of the forcings which fill families

The forcings which fill sequential families are copies of Laver forcing with a selective coideal
which satisfies the condition about sequences of infinite sets. So they are forcings with stems, and
they have the one-step property for tests with values. The parameter which a submodel must contain
is given by one set of the ground model and by a set `H(l)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver.Iteration

open TransitiveModel Mathias CoidealTree CreatureTower RandomGuess RandomKept
open RandomKept.Stem PPointLimit MeasuredQSet MeasuredModel PartitionTight ProperIteration

section Stems

variable {N : Set ZFSet.{u}} [TransitiveModel N] {C J o v s t x F : ZFSet.{u}}

/-- The coideals of positive sets of a sequential family satisfy the condition about sequences. -/
theorem hasSequences_soleFam (ho : o ∈ N) (hne : o.Nonempty) (hv : v ∈ N) :
    HasSequences N (mixed N (positives N o (soleFam N o v)) (positives N o (soleFam N o v))) := by
  intro t ht A hA
  rw [sec_soleFam ho hne hv ht] at hA ⊢
  obtain ⟨hAN, hAω, hAp⟩ := mem_positives.mp hA
  obtain ⟨E, hE, h1, h2⟩ := (isSequentialIn_soleFam hne).sequences A hAN hAp
  exact ⟨E, hE, h1, fun B hB hBA h ↦ mem_positives.mpr
    ⟨hB, fun _ h ↦ hAω (hBA h), h2 B hB (fun _ _ h ↦ hBA h) h⟩⟩

/-- The relation between codes and stems, given by the set `P` of the codes. -/
noncomputable def stemRel (J P : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y ↦ ∃ x ∈ P, ∃ t ∈ finSeqs ZFSet.omega, y = ZFSet.pair x t ∧
    ((x = code ∅ ZFSet.omega ∧ t = ∅) ∨ (¬ x = code ∅ ZFSet.omega ∧
      ∀ u ∈ x, ∃ w ∈ ZFSet.prod (finSeqs ZFSet.omega) full, (∃ z ∈ full, w = ZFSet.pair t z) ∧
        ZFSet.pair w u ∈ J)))
    (ZFSet.prod P (finSeqs ZFSet.omega))

/-- The codes of conditions with a given stem. -/
theorem mem_stemRel (hC : Family N C) (hJ : J ∈ N) (hJc : IsCoding J) :
    ZFSet.pair x t ∈ stemRel J (codedPoset hC hJ hJc).P ↔ StemOf (codeMap hC J) x t := by
  have hone : Codes N C J (ZFSet.pair ∅ full) (code ∅ ZFSet.omega) := codes_one hC J
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨F, h⟩ ↦ ?_⟩
  · rintro ⟨-, x', hx, t', ht, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rcases h with ⟨rfl, rfl⟩ | ⟨hne, h⟩
    · exact ⟨full, (mem_codeMap hC hJ).mpr hone⟩
    · obtain ⟨p, s, hs, F, hF, rfl, hc⟩ := (mem_codedPoset hC hJ hJc).mp hx
      have hx' := hc
      rcases hc with ⟨-, -, rfl⟩ | ⟨-, rfl⟩
      · exact (hne rfl).elim
      obtain ⟨k, hk, hkF, -⟩ := hF.exists_large hC empty_mem_finSeqs_omega ZFSet.omega_zero
      obtain ⟨w, hw⟩ := hJc.total s hs (ZFSet.pair ∅ k)
        (ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hk⟩)
      obtain ⟨_, -, ⟨z, -, rfl⟩, hz⟩ := h w ((mem_enc hJc hs).mpr ⟨_, mem_sec.mp hkF, hw⟩)
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (hJc.inj _ _ _ hw hz)
      exact ⟨F, (mem_codeMap hC hJ).mpr ⟨s, hs, F, hF, rfl, hx'⟩⟩
  · have h := (mem_codeMap hC hJ).mp h
    have hx := (mem_codedPoset hC hJ hJc).mpr ⟨_, h⟩
    have ht : t ∈ finSeqs ZFSet.omega := by
      obtain ⟨s, hs, F', -, he, -⟩ := h
      exact (ZFSet.pair_inj.mp he).1 ▸ hs
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ht⟩, x, hx, t, ht, rfl, ?_⟩
    by_cases hx : x = code ∅ ZFSet.omega
    · subst hx
      exact .inl ⟨rfl, (ZFSet.pair_inj.mp (h.inj hJc hC hone)).1⟩
    · obtain ⟨s, hs, F', hF, he, hc⟩ := h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rcases hc with ⟨-, -, rfl⟩ | ⟨-, rfl⟩
      · exact (hx rfl).elim
      · refine .inr ⟨hx, fun u hu ↦ ?_⟩
        obtain ⟨z, hz, h⟩ := (mem_enc hJc hs).mp hu
        have hz := hF.sub hz
        exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hs, hz⟩, ⟨z, hz, rfl⟩, h⟩

/-- A submodel which contains the parameters contains the relation. -/
theorem stemRel_mem_submodel {θ K P : ZFSet.{u}} (hm : Model N θ K) (hJ : J ∈ K) (hP : P ∈ K)
    (hF : finSeqs ZFSet.omega ∈ K) (ho : code ∅ ZFSet.omega ∈ K) (hω : ZFSet.omega ∈ K) :
    stemRel J P ∈ K := by
  have hne : ∃ a, a ∈ K := ⟨_, hω⟩
  have hf : full ∈ K := prod_in hm hF hω
  have hw := prod_in hm hF hf
  have h0 : ∅ ∈ K := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hω⟩
    ZFSet.omega_zero
  refine sep_mem_model hm (prod_in hm hP hF) ?_
  generalize code ∅ ZFSet.omega = c at ho ⊢
  generalize (∅ : ZFSet.{u}) = d at h0 ⊢
  bdef hne

end Stems

variable {M : CTM.{u}} {ι r : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {J : ZFSet.{u}}

attribute [local irreducible] OneStepR

/-- **The forcings which fill families over larger models have the one-step property for all
systems of the ground model**, with one parameter from the ground model. -/
theorem exists_oneStepR_solePoset (hB : IsBase M.carrier ι r U) (hJ : J ∈ M.carrier)
    (hJc : IsCoding J) : ∃ z₀ ∈ M.carrier, ∀ (N : CTM.{u}) (hMN : M.carrier ⊆ N.carrier),
      aleph1In N.carrier = aleph1In M.carrier → ∀ δ ∈ aleph1In M.carrier, ∀ l ∈ N.carrier,
        IsRegularCardinalIn N.carrier l → aleph1In N.carrier ∈ l →
          ∀ {o v : ZFSet.{u}} (ho : o ∈ N.carrier) (hne : o.Nonempty) (hv : v ∈ N.carrier),
            OneStepR N (baseSystem M.carrier U δ) MeasuredQSet.rates
              (solePoset N.carrier (hMN hJ) hJc ho hne hv)
                (ZFSet.pair z₀ (heredCardLtIn N.carrier l)) := by
  obtain ⟨O, hO, J', hJ', hOJ⟩ := exists_mergesR M.carrier
  have hF : finSeqs ZFSet.omega ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hc : code ∅ ZFSet.omega ∈ M.carrier := code_mem (empty_mem _) omega_mem
  refine ⟨ZFSet.pair (ZFSet.pair primSet (ZFSet.pair O J'))
    (ZFSet.pair J (ZFSet.pair (finSeqs ZFSet.omega) (code ∅ ZFSet.omega))),
    pair_mem (pair_mem primSet_mem (pair_mem hO hJ')) (pair_mem hJ (pair_mem hF hc)),
    fun N hMN h1 δ hδ l hl hr h1' o v ho hne hv ↦ ?_⟩
  have he : baseSystem M.carrier U δ = valueTests N.carrier (ptY (U δ)) (slalom (U δ)) δ := by
    rw [baseSystem, valueTests, valueTests, h1]
  have hI := hB.isIn hδ
  have hI' : (baseSystem M.carrier U δ).IsIn N.carrier := ⟨hMN hI.A, hMN hI.W, hMN hI.bad,
    hMN hI.B, hMN hI.U, hMN hI.hit, hMN hI.X, hMN hI.K⟩
  have hU := pointCode_mem arithClosed_reals (hB.real δ hδ).1
  have hJ₁ : MergesR (baseSystem M.carrier U δ) rates O J' := hOJ _ _ _
  rw [he] at hI' hJ₁ ⊢
  have hfam := family_soleFam ho hne hv
  refine oneStepR_stemmed (stemmed_copy (copy_codedPoset hfam (hMN hJ) hJc)
    (hasSequences_soleFam ho hne hv)) (fun _ _ ↦ mem_stemRel hfam (hMN hJ) hJc) hI' (hMN hU) hJ₁
      fun {θ K} hm hz hP _ ↦ ?_
  have hp {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ K) : x ∈ K ∧ y ∈ K :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  obtain ⟨hz, hH⟩ := hp hz
  obtain ⟨h2, h3⟩ := hp hz
  obtain ⟨h4, h5⟩ := hp h2
  obtain ⟨h6, h7⟩ := hp h3
  obtain ⟨h8, h9⟩ := hp h7
  have hω : ZFSet.omega.{u} ∈ K :=
    elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, h6⟩
  have hωl : ZFSet.omega ∈ l := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1'
  have hωH := omega_mem_heredCardLtIn hl hr.1 hωl
  exact ⟨⟨h4, hp h5⟩, h9, stemRel_mem_submodel hm h6 hP h8 h9 hω,
    RandomGuess.powerset_mem hm hl hr hH hω hωH,
    RandomGuess.powerset_mem hm hl hr hH (prod_in hm hω hω)
      (prod_mem_heredCardLtIn hl hr hωl hωH hωH)⟩

end TopologyByExample.Forcing.FilterLaver.Iteration
