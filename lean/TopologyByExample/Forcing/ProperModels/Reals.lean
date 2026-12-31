/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.ProperIteration.Alternate
import TopologyByExample.Forcing.ProperIteration.Families

/-!
# Reals added late in an iteration

Over a model of the continuum hypothesis, let the iterands of a countable support iteration of
length `ω₂` satisfy the isomorphism condition. A family of at most `ℵ₁` reals in the last model
is contained in the models of all late enough stages. If iterands at arbitrarily late stages add a
real of some kind, then there is such a real over a model which contains the family.

So cofinally many Cohen reals give `cov(ℳ) > ℵ₁`, dominating reals give `𝔟 > ℵ₁`, unbounded reals
give `𝔡 > ℵ₁` and unsplit reals give `𝔰 > ℵ₁`. If the old reals become meagre cofinally often, then
`non(ℳ) > ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. The family capture proof was revised by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

/-- The poset adds an element of Cantor space which avoids all closed nowhere dense sets coded in
the ground model. -/
def AddsCohen (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ c ∈ cantorRealsIn (N.extend Q hH).carrier,
    ∀ T ∈ N.carrier, IsNowhereDenseTree T → ¬ InTreeBody c T

/-- The poset adds a function which dominates all functions of the ground model. -/
def AddsDominating (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ h ∈ omegaFunsIn (N.extend Q hH).carrier,
    ∀ f ∈ omegaFunsIn N.carrier, EventuallyLe f h

/-- The poset adds a function which no function of the ground model dominates. -/
def AddsUnbounded (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ h ∈ omegaFunsIn (N.extend Q hH).carrier,
    ∀ f ∈ omegaFunsIn N.carrier, ¬ EventuallyLe h f

/-- The poset adds an infinite set of natural numbers which no set of the ground model splits. -/
def AddsUnsplit (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ A ∈ (N.extend Q hH).carrier, IsInfiniteSubOmega A ∧
    ∀ S ∈ N.carrier, ¬ (IsInfiniteSubOmega (A ∩ S) ∧ IsInfiniteSubOmega (A \ S))

/-- The poset makes Cantor space of the ground model meagre. -/
def MakesMeagre (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ ℱ ∈ (N.extend Q hH).carrier, IsCountableIn (N.extend Q hH).carrier ℱ ∧
    (∀ T ∈ ℱ, IsNowhereDenseTree T) ∧ ∀ x ∈ cantorRealsIn N.carrier, ∃ T ∈ ℱ, InTreeBody x T

variable {M : CTM.{u}}

/-- Iterands with the property `Φ` occur at arbitrarily late stages. -/
def Cofinally (spec : CSIterSpec M (aleph2In M.carrier))
    (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) : Prop :=
  ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ∀ (hβ : β ∈ aleph2In M.carrier) K
    (hK : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβ)) K),
      Φ (M.extend _ hK) ((csIterStageQ M spec hβ).eval hK)

/-- A property of all iterands holds at arbitrarily late stages. -/
theorem Supplies.cofinally {A : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies A Φ) : Cofinally A Φ :=
  fun α hα ↦ ⟨α, hα, subset_rfl, fun hα K hK ↦ h.stage α hα K hK⟩

section Alternate

variable {A B : CSIterSpec M (aleph2In M.carrier)}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- What the first iterand supplies occurs cofinally in the alternating iteration. -/
theorem Supplies.cofinally_left (h : Supplies A Φ) : Cofinally (alternate A B) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, he⟩ := (exists_even_odd hα).1
  exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ mix_of_mem _ h hβ he hK⟩

/-- What the second iterand supplies occurs cofinally in the alternating iteration. -/
theorem Supplies.cofinally_right (h : Supplies B Φ) : Cofinally (alternate A B) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, he⟩ := (exists_even_odd hα).2
  exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ mix_of_notMem _ h hβ he hK⟩

end Alternate

section CHStages

variable {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hAll : CHStages spec)
  (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hAll

/-- **Catching small families.** Let `𝒜` be a family of at most `ℵ₁` subsets of a small set of
the ground model. If iterands with the property `Φ` occur cofinally, then one of them is used over
a model which contains all members of `𝒜`. -/
theorem CHStages.exists_catch (hΦ : Cofinally spec Φ) {a 𝒜 : ZFSet.{u}} (ha : a ∈ M.carrier)
    (ha1 : HasInjectionIn M.carrier a (aleph1In M.carrier)) (h𝒜 : 𝒜 ∈ (M.extend _ hG).carrier)
    (hs : ∀ X ∈ 𝒜, X ⊆ a)
    (hi : HasInjectionIn (M.extend _ hG).carrier 𝒜 (aleph1In (M.extend _ hG).carrier)) :
    ∃ (N : CTM.{u}) (Q : ForcingPoset N.carrier), Φ N Q ∧ (∀ X ∈ 𝒜, X ∈ N.carrier) ∧
      ∃ H, ∃ hH : IsGeneric Q H, (N.extend Q hH).carrier ⊆ (M.extend _ hG).carrier := by
  obtain ⟨β, hβ, hF, hstep, H, hH, he⟩ := hAll.exists_family_step hG (Φ := Φ)
    (fun α hα ↦ by
      obtain ⟨β, hβ, hαβ, h⟩ := hΦ α hα
      exact ⟨β, hβ, hαβ, h hβ _ (generic_upTo hG hβ)⟩)
    ha ha1 h𝒜 hs hi
  refine ⟨_, _, hstep, fun _ hx ↦ trans hF hx, H, hH, ?_⟩
  rw [← he]
  exact upTo_subset hG (isLimitOrdinal_aleph2In.2.2 _ hβ)

omit hAll in
private theorem small_of_countable {a : ZFSet.{u}} (ha : a ∈ M.carrier)
    (hc : IsCountableIn M.carrier a) : HasInjectionIn M.carrier a (aleph1In M.carrier) :=
  hasInjectionIn_trans ha omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))

/-- The version of `CHStages.exists_catch` for families of functions on the natural numbers. -/
private theorem CHStages.catch_funs (hΦ : Cofinally spec Φ) {F : ZFSet.{u}}
    (hF : F ∈ (M.extend _ hG).carrier) (hs : F ⊆ omegaFunsIn (M.extend _ hG).carrier)
    (hi : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ (N : CTM.{u}) (Q : ForcingPoset N.carrier), Φ N Q ∧ F ⊆ omegaFunsIn N.carrier ∧
      ∃ H, ∃ hH : IsGeneric Q H, (N.extend Q hH).carrier ⊆ (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨N, Q, hΦ, hN, h⟩ := hAll.exists_catch hG hΦ (prod_mem hw hw)
    (small_of_countable (prod_mem hw hw) hasInjectionIn_omega_prod_omega) hF
    (fun f hf ↦ (mem_omegaFunsIn.mp (hs hf)).2.1) hi
  exact ⟨N, Q, hΦ, fun f hf ↦ mem_omegaFunsIn.mpr ⟨hN f hf, (mem_omegaFunsIn.mp (hs hf)).2⟩, h⟩

/-- **Cofinally many Cohen reals** give `cov(ℳ) > ℵ₁`. -/
theorem CHStages.not_meagreCovering (h : Cofinally spec AddsCohen) :
    ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨ℱ, hℱ, hi, hn, hc⟩
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.exists_catch hG h rndBinSeqs_mem
    (small_of_countable rndBinSeqs_mem isCountableIn_rndBinSeqs) hℱ (fun T hT ↦ (hn T hT).1) hi
  obtain ⟨c, hcr, hav⟩ := hΦ H hH
  obtain ⟨hcN, hcf⟩ := mem_cantorRealsIn.mp hcr
  obtain ⟨T, hT, h⟩ := hc c (mem_cantorRealsIn.mpr ⟨hsub hcN, hcf⟩)
  exact hav T (hN T hT) (hn T hT) h

/-- **Cofinally many dominating reals** give `𝔟 > ℵ₁`. -/
theorem CHStages.not_bounding (h : Cofinally spec AddsDominating) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨F, hF, hi, hs, hu⟩
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.catch_funs hG h hF hs hi
  obtain ⟨g, hg, hd⟩ := hΦ H hH
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨f, hf, hn⟩ := hu g (mem_omegaFunsIn.mpr ⟨hsub hgN, hgf⟩)
  exact hn (hd f (hN hf))

/-- **Cofinally many unbounded reals** give `𝔡 > ℵ₁`. -/
theorem CHStages.not_dominating (h : Cofinally spec AddsUnbounded) :
    ¬ DominatingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨F, hF, hi, hs, hd⟩
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.catch_funs hG h hF hs hi
  obtain ⟨g, hg, hu⟩ := hΦ H hH
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨f, hf, hn⟩ := hd g (mem_omegaFunsIn.mpr ⟨hsub hgN, hgf⟩)
  exact hu f (hN hf) hn

/-- **Cofinally many unsplit reals** give `𝔰 > ℵ₁`. -/
theorem CHStages.not_splitting (h : Cofinally spec AddsUnsplit) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨𝒮, h𝒮, hinf, hi, hsp⟩
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.exists_catch hG h hw
    (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1)) h𝒮 (fun S hS ↦ (hinf S hS).1) hi
  obtain ⟨A, hA, hAi, hn⟩ := hΦ H hH
  obtain ⟨S, hS, h⟩ := hsp A ((mem_powersetIn omega_mem).mpr ⟨hsub hA, hAi.1⟩) hAi
  exact hn S (hN S hS) h

/-- **If the old reals become meagre cofinally often**, then `non(ℳ) > ℵ₁`. -/
theorem CHStages.not_meagreUniformity (h : Cofinally spec MakesMeagre) :
    ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨X, hX, hi, hs, hn⟩
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2 : zfNat.{u} 2 ∈ M.carrier := trans hw (zfNat_mem_omega 2)
  have hsm : HasInjectionIn M.carrier (ZFSet.prod ZFSet.omega (zfNat.{u} 2)) ZFSet.omega :=
    hasInjectionIn_trans (prod_mem hw h2) (prod_mem hw hw) hw
      (hasInjectionIn_of_subset (prod_mem hw h2) fun z hz ↦ by
        obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr
          ⟨hi, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩)
      hasInjectionIn_omega_prod_omega
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.exists_catch hG h (prod_mem hw h2)
    (small_of_countable (prod_mem hw h2) hsm) hX
    (fun x hx ↦ (mem_cantorRealsIn.mp (hs hx)).2.1) hi
  obtain ⟨ℱ, hℱ, ⟨f, hf, hfi⟩, hnd, hcov⟩ := hΦ H hH
  obtain ⟨x, hx, hxT⟩ := hn ℱ (hsub hℱ) ⟨f, hsub hf, hfi⟩ hnd
  obtain ⟨T, hT, h⟩ := hcov x
    (mem_cantorRealsIn.mpr ⟨hN x hx, (mem_cantorRealsIn.mp (hs hx)).2⟩)
  exact hxT T hT h

end CHStages

section AllPic

variable {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hCH : CHIn M.carrier) (hAll : AllPic spec)
  (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hCH hAll

/-- **Catching small families.** Let `𝒜` be a family of at most `ℵ₁` subsets of a small set of
the ground model. If iterands with the property `Φ` occur cofinally, then one of them is used over
a model which contains all members of `𝒜`. -/
theorem AllPic.exists_catch (hΦ : Cofinally spec Φ) {a 𝒜 : ZFSet.{u}} (ha : a ∈ M.carrier)
    (ha1 : HasInjectionIn M.carrier a (aleph1In M.carrier)) (h𝒜 : 𝒜 ∈ (M.extend _ hG).carrier)
    (hs : ∀ X ∈ 𝒜, X ⊆ a)
    (hi : HasInjectionIn (M.extend _ hG).carrier 𝒜 (aleph1In (M.extend _ hG).carrier)) :
    ∃ (N : CTM.{u}) (Q : ForcingPoset N.carrier), Φ N Q ∧ (∀ X ∈ 𝒜, X ∈ N.carrier) ∧
      ∃ H, ∃ hH : IsGeneric Q H, (N.extend Q hH).carrier ⊆ (M.extend _ hG).carrier :=
  (hAll.chStages hCH).exists_catch hG hΦ ha ha1 h𝒜 hs hi

/-- **Cofinally many Cohen reals** give `cov(ℳ) > ℵ₁`. -/
theorem AllPic.not_meagreCovering (h : Cofinally spec AddsCohen) :
    ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_meagreCovering hG h

/-- **Cofinally many dominating reals** give `𝔟 > ℵ₁`. -/
theorem AllPic.not_bounding (h : Cofinally spec AddsDominating) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_bounding hG h

/-- **Cofinally many unbounded reals** give `𝔡 > ℵ₁`. -/
theorem AllPic.not_dominating (h : Cofinally spec AddsUnbounded) :
    ¬ DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_dominating hG h

/-- **Cofinally many unsplit reals** give `𝔰 > ℵ₁`. -/
theorem AllPic.not_splitting (h : Cofinally spec AddsUnsplit) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_splitting hG h

/-- **If the old reals become meagre cofinally often**, then `non(ℳ) > ℵ₁`. -/
theorem AllPic.not_meagreUniformity (h : Cofinally spec MakesMeagre) :
    ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_meagreUniformity hG h

end AllPic

end TopologyByExample.Forcing.ProperIteration
