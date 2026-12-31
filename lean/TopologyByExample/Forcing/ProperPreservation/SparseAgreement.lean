/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.SparseAgreement
public import TopologyByExample.Forcing.ProperIteration.Families
public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.Forcing.ProperPreservation.BoundedReals
public import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.Laver.AgreementSlalom
import TopologyByExample.Forcing.Mathias.Slalom
import TopologyByExample.Forcing.Principles.BorelConjecture

/-!
# Borel's conjecture in alternating iterations

Consider a countable support iteration of length `ω₂` in which all iterands have the Laver
property, and Laver or Mathias forcing is used cofinally often. A family of `ℵ₁` functions belongs
to the model of a stage at which a Laver or Mathias real is added. By the Laver property of the
rest of the iteration, every function of the last model below this real is captured by a slalom of
the next stage. All but countably many members of the family, reindexed by the real, avoid this
slalom from some point on. So the last model has the sparse agreement property, which implies
Borel's conjecture.

The argument adapts that for the Laver model written by Codex (OpenAI's AI model) under the
direction of David R. MacIver. This file was written by Claude (Anthropic's AI model) working under
the direction of David R. MacIver. The use of a captured family was revised by Codex (OpenAI's AI
model) working under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing ProperIteration

/-- The poset adds a function such that, for a uniformly separated family of the ground model
reindexed by it, all but countably many members eventually avoid any slalom of ground-model width
below the function. -/
@[expose] def AddsAvoiding (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ r ∈ omegaFunsIn (N.extend Q hH).carrier,
    ∀ X ∈ N.carrier, X ⊆ omegaFunsIn N.carrier → (∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i) →
      (∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
        apply t k = apply x k → apply u k = apply y k →
        ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i) →
      ∀ A ∈ (N.extend Q hH).carrier, IsFunction A → dom A = ZFSet.omega →
        ∀ w ∈ omegaFunsIn N.carrier,
        (∀ n ∈ ZFSet.omega, apply A n ⊆ insert (apply r n) (apply r n) ∧
          HasInjectionIn (N.extend Q hH).carrier (apply A n) (apply w n)) →
        ∃ C ∈ N.carrier, HasInjectionIn N.carrier C ZFSet.omega ∧
          ∀ x ∈ X, x ∉ C → ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
            apply x (apply r n) ∉ apply A n

/-- Laver forcing adds an avoiding real. -/
theorem addsAvoiding_laver (N : CTM.{u}) : AddsAvoiding N (laverPoset N.carrier) := fun _ hH ↦
  ⟨_, laverReal_mem_omegaFunsIn N hH, fun _ hX hs hbd hsep _ hA ha hd _ hw hsl ↦
    let ⟨C, hC, _, hi, h⟩ := AgreementSlalom.avoid N hH hX hs hbd hsep hA ha hd hw hsl
    ⟨C, hC, hi, h⟩⟩

/-- Mathias forcing adds an avoiding real. -/
theorem addsAvoiding_mathias (N : CTM.{u}) : AddsAvoiding N (mathiasPoset N.carrier) :=
  fun _ hH ↦ ⟨_, Mathias.real_mem_omegaFunsIn N hH, fun _ hX hs hbd hsep _ hA ha hd _ hw hsl ↦
    let ⟨C, hC, _, hi, h⟩ := Mathias.avoid N hH hX hs hbd hsep hA ha hd hw hsl
    ⟨C, hC, hi, h⟩⟩

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **Sparse agreement.** If all iterands have the Laver property and avoiding reals are added
cofinally often, then the last model has the sparse agreement property. -/
theorem AllLaver.sparseAgreementIn (hS : AllLaver S) (hAll : CHStages S)
    (hav : Cofinally S AddsAvoiding)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SparseAgreementIn (M.extend _ hG).carrier := by
  intro X hX hs hi hbd hsep
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hww := prod_mem hw hw
  obtain ⟨β, hβ, hXK, hΦ, H, hH, he⟩ := hAll.exists_family_step hG (Φ := AddsAvoiding)
    (fun α hα ↦ by
      obtain ⟨β, hβ, hαβ, h⟩ := hav α hα
      exact ⟨β, hβ, hαβ, h hβ _ (generic_upTo hG hβ)⟩) hww
    (hasInjectionIn_trans hww hw aleph1In_mem hasInjectionIn_omega_prod_omega
      (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1))) hX
    (fun f hf ↦ (mem_omegaFunsIn.mp (hs hf)).2.1) hi
  have hsβ : insert β β ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hβ
  have hd := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hsβ
  have hK := generic_upTo hG hβ
  have hloc : Localizes M.carrier (M.extend _ (generic_upTo hG hsβ)).carrier
      (M.extend _ hG).carrier :=
    laver_iteration hAll.proper hS _ (ZFSet.mem_insert _ _) _ hd (csIter_subset_kappa S hd) G hG
  have hle := upTo_subset hG hsβ
  rw [he] at hloc hle
  obtain ⟨r, hr, hr'⟩ := hΦ H hH
  obtain ⟨w, hw', hsl⟩ := Localizes.exists_slalom (L := M.carrier)
    (V := ((M.extend _ hK).extend _ hH).carrier) (W := (M.extend _ hG).carrier) hle hloc
  obtain ⟨hwM, hwf⟩ := mem_omegaFunsIn.mp hw'
  obtain ⟨hrN, hrf⟩ := mem_omegaFunsIn.mp hr
  have hin : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    (subset_genericExtension _ hH.one_mem).trans hle
  refine ⟨r, mem_omegaFunsIn.mpr ⟨hle hrN, hrf⟩, fun g hg ↦ ?_⟩
  obtain ⟨A, hA, hAf, hAd, hsl⟩ := hsl r hr g hg
  obtain ⟨C, hC, ⟨i, hi, hi'⟩, h⟩ := hr' X hXK
    (fun x hx ↦ mem_omegaFunsIn.mpr ⟨trans hXK hx, (mem_omegaFunsIn.mp (hs hx)).2⟩) hbd hsep
    A hA hAf hAd w (mem_omegaFunsIn.mpr ⟨subset_genericExtension _ hK.one_mem hwM, hwf⟩)
    fun n hn ↦ ⟨(hsl n hn).1, (hsl n hn).2.1⟩
  refine ⟨C, hin hC, ⟨i, hin hi, hi'⟩, fun x hx hxC ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := h x hx hxC
  refine ⟨m, hm, fun n hn hmn he ↦ h n hn hmn ?_⟩
  rw [he]
  exact (hsl n hn).2.2 (he ▸ hbd x hx _ (apply_mem_codomain hrf hn))

/-- **Borel's conjecture.** Let a countable support iteration of length `ω₂` have proper iterands
with the Laver property, the `ℵ₂`-chain condition and CH at every stage before the last. If avoiding
reals are added cofinally often, then Borel's conjecture holds in the last model. -/
theorem AllLaver.borelIn_of_chStages (hS : AllLaver S) (hAll : CHStages S)
    (hav : Cofinally S AddsAvoiding)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    BorelIn (M.extend _ hG).carrier :=
  BorelIn.of_sparseAgreement (hS.sparseAgreementIn hAll hav hG)

/-- **Borel's conjecture.** Over a model of CH, let the iterands of a countable support iteration
of length `ω₂` satisfy the isomorphism condition and have the Laver property. If avoiding reals
are added cofinally often, then Borel's conjecture holds in the last model. -/
theorem AllLaver.borelIn (hS : AllLaver S) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hav : Cofinally S AddsAvoiding)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    BorelIn (M.extend _ hG).carrier :=
  hS.borelIn_of_chStages (hAll.chStages hCH) hav hG

/-- The Laver iterand adds an avoiding real. -/
theorem supplies_laver_addsAvoiding : Supplies (laverIterSpec M) AddsAvoiding :=
  supplies_laver.mono fun _ _ h ↦ h ▸ addsAvoiding_laver _

/-- The Mathias iterand adds an avoiding real. -/
theorem supplies_mathias_addsAvoiding : Supplies (mathiasIterSpec M) AddsAvoiding :=
  supplies_mathias.mono fun _ _ h ↦ h ▸ addsAvoiding_mathias _

/-- Alternating Laver or Mathias forcing with the tree poset gives Borel's conjecture. -/
theorem borelIn_alternate_treePoset {A : CSIterSpec M (aleph2In M.carrier)}
    (hκ : aleph2In M.carrier ∈ M.carrier) (ho : ZFSet.IsOrdinal (aleph2In M.carrier))
    (hCH : CHIn M.carrier) (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAL : Supplies A fun _ Q ↦ HasLaverProperty Q) (hAv : Supplies A AddsAvoiding)
    (hG : IsGeneric (csIterPoset M (alternate A (TreePoset.iterSpec M hκ ho))
      (ZFSet.mem_insert _ _)) G) :
    BorelIn (M.extend _ hG).carrier :=
  (allLaver_alternate hAL (supplies_treePoset_hasLaverProperty hκ ho)).borelIn
    (allPic_alternate hA (supplies_treePoset_isPicIn hκ ho)) hCH hAv.cofinally_left hG

end TopologyByExample.Forcing.ProperPreservation
