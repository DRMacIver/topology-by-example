/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.Solutions.ProperFsigma.Parameters

/-!
# A universal Fσ set for the proper Fσ subsets of Baire space

Miller asks about universal sets for proper additive Borel classes immediately after
Question 33.8 in *Descriptive Set Theory and Forcing*. Hjorth, Humphries and Miller,
*Universal sets for pointsets properly on the nth level of the projective hierarchy*,
Proposition 2.4, treat proper Gδ sets in Cantor space with Baire
parameters. Here both the parameter and the section space are Baire space.

Given a proper Fσ set, adjoin to a closed-set code two sequences on opposite sides
with the same closure. The resulting codes form a nonempty Borel set and so are
continuously parametrized by Baire space. Reading off their closed rows gives an Fσ
universal set, whose every section is proper.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace MeasureTheory
namespace TopologyByExample.OpenProblems.Solutions.ProperFsigma

open PorterWoodsMonkSetTheory

private theorem level_iff {X : Type} [TopologicalSpace X] (A : Set X) :
    A ∈ BorelLevelNat 1 ↔ IsGδ Aᶜ := by
  constructor
  · rintro ⟨F,hF,rfl⟩
    rw [compl_iUnion]
    exact .iInter_of_isOpen hF
  · intro h
    obtain ⟨G,hG,hA⟩ := h.eq_iInter_nat
    refine ⟨fun n ↦ (G n)ᶜ, fun n ↦ ?_, ?_⟩
    · change IsOpen ((G n)ᶜ)ᶜ
      simpa using hG n
    · simpa using congrArg compl hA

private theorem proper_iff (A : Set Baire) :
    (A ∈ BorelLevelNat 1 ∧ Aᶜ ∉ BorelLevelNat 1) ↔ (IsGδ Aᶜ ∧ ¬ IsGδ A) := by
  exact and_congr (level_iff A) (not_congr (by simpa only [compl_compl] using level_iff Aᶜ))

private theorem eval_compl (b : Bits) : IsGδ (eval b)ᶜ := by
  have he : eval b = ⋃ n, {x | Row b n x} := ofPred_exists _
  rw [he, compl_iUnion]
  exact .iInter_of_isOpen fun n ↦
    ((closed_row n).preimage (continuous_const.prodMk continuous_id)).isOpen_compl

/-- A single Fσ set on the product has exactly the proper Fσ sets as sections. -/
theorem universal : ∃ U : Set (Baire × Baire), U ∈ BorelLevelNat 1 ∧
    (∀ x : Baire, ({y | (x,y) ∈ U} : Set Baire) ∈ BorelLevelNat 1 ∧
      ({y | (x,y) ∈ U} : Set Baire)ᶜ ∉ BorelLevelNat 1) ∧
    (∀ A : Set Baire, A ∈ BorelLevelNat 1 ∧ Aᶜ ∉ BorelLevelNat 1 →
      ∃ x : Baire, {y | (x,y) ∈ U} = A) := by
  obtain ⟨f,hf,hr⟩ := parameterization
  let U := {z : Baire × Baire | z.2 ∈ eval (f z.1).1}
  refine ⟨U, ?_, ?_, ?_⟩
  · let F (n : ℕ) := {z : Baire × Baire | Row (f z.1).1 n z.2}
    refine ⟨F,fun n ↦ ?_, ?_⟩
    · exact ((closed_row n).preimage
        (((continuous_fst.comp hf).comp continuous_fst).prodMk continuous_snd)).isOpen_compl
    · exact ofPred_exists _
  · intro x
    have h : f x ∈ valid := hr ▸ mem_range_self x
    change eval (f x).1 ∈ BorelLevelNat 1 ∧ (eval (f x).1)ᶜ ∉ BorelLevelNat 1
    exact (proper_iff _).mpr ⟨eval_compl _, h.not_gdelta (eval_compl _)⟩
  · rintro A hA
    obtain ⟨F,hF,hAF⟩ := hA.1
    obtain ⟨b,hb⟩ := code_for F fun n ↦ isOpen_compl_iff.mp (hF n)
    have he : eval b = A := by
      rw [hAF]
      ext x
      simp only [eval, mem_ofPred_eq, hb, mem_iUnion]
    obtain ⟨p,q,hpq⟩ := exists_cert ((proper_iff A).mp hA).2
    have hw : (b,p,q) ∈ valid := show Cert (eval b) p q from he ▸ hpq
    obtain ⟨x,hx⟩ := hr.symm ▸ hw
    refine ⟨x,?_⟩
    change eval (f x).1 = A
    simpa only [hx] using he

private theorem borel_of_level {X : Type} [TopologicalSpace X] {A : Set X}
    (h : A ∈ BorelLevelNat 1) : IsBorelSet A := by
  obtain ⟨F,hF,rfl⟩ := h
  intro S hO hC hU
  apply hU
  intro n
  simpa using hC _ (hO _ (hF n))

private theorem coanalytic_of_level {A : Set (Baire × Baire)} (h : A ∈ BorelLevelNat 1) :
    IsCoanalyticSet A := by
  have hA := ((level_iff A).mp h).measurableSet.analyticSet
  obtain ⟨Y,tY,hY,g,hg,hr⟩ := analyticSet_iff_exists_polishSpace_range.mp hA
  cases isEmpty_or_nonempty Y with
  | inl hi => exact Or.inl (hr.symm.trans (range_eq_empty g))
  | inr hn =>
    obtain ⟨f,hf,hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
    exact Or.inr ⟨g ∘ f,hg.comp hf,(hs.range_comp g).trans hr⟩

end TopologyByExample.OpenProblems.Solutions.ProperFsigma

namespace TopologyByExample.OpenProblems.Solutions

/-- The universal Fσ set provides the requested Borel universal set. -/
theorem TbeOp2168.proved : PorterWoodsMonkSetTheory.UniversalBorelSetForTrueSigmaZeroTwoSets := by
  obtain ⟨U,hU,h⟩ := ProperFsigma.universal
  exact ⟨U, ProperFsigma.borel_of_level hU,h⟩

/-- The same universal Fσ set is coanalytic. -/
theorem TbeOp2614.proved :
    PorterWoodsMonkSetTheory.UniversalPiOneOneSetForTrueSigmaZeroTwoSets := by
  obtain ⟨U,hU,h⟩ := ProperFsigma.universal
  exact ⟨U, ProperFsigma.coanalytic_of_level hU,h⟩

end TopologyByExample.OpenProblems.Solutions
