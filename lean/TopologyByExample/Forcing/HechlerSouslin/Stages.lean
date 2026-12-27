/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.HechlerSouslin.Admissible
public import TopologyByExample.Forcing.HechlerSouslin.Book
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
import TopologyByExample.Forcing.CoherentTree.Iteration
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.MixedIteration.Book

/-!
# Iterations of Hechler forcing and admissible orders

Let `S` be a Souslin tree. Consider a finite support iteration of length `ω₂` whose iterands are
copies of Hechler forcing or admissible orders on `ω₁`. The product of each stage with `S` is ccc,
so that `S` remains a Souslin tree. If each name for an admissible order is used, then in the final
model a poset of size at most `ℵ₁` with countable traces and a ccc product with `S` has filters
which meet `ℵ₁` given dense sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.HechlerSouslin

open TransitiveModel CoherentTree Hechler Filling

variable {M : CTM.{u}} {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
  {S : ZFSet.{u}} {hS : S ∈ M.carrier} {hT : IsBinarySouslinTreeIn M.carrier S}

private theorem prodAt {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (h : FSBook.Always M hb hbf Adm S F hα ∨ AlwaysCopy M hb hbf F hα)
    (hP : HasCCC M.carrier (b3ProdPoset (FSBook.before M hb hbf hα)
      (b3SouslinTreePoset S hS hT))) (K : Set ZFSet.{u})
    (hK : IsGeneric (FSBook.before M hb hbf hα) K) (Q : ForcingPoset (M.extend _ hK).carrier)
    (hQP : Q.P = aleph1In M.carrier)
    (hQl : Q.le = fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K)) :
    HasCCC (M.extend _ hK).carrier (b3ProdPoset Q ((b3SouslinTreePoset S hS hT).lift
      (subset_genericExtension _ hK.one_mem))) := by
  let T := b3SouslinTreePoset S hS hT
  let P := FSBook.before M hb hbf hα
  have hPc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf α _
  have hs : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension P hK.one_mem
  have h1 : aleph1In (M.extend P hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hPc hK
  rcases h with h | h
  · have hA : Admissible (M.extend P hK).carrier S (aleph1In M.carrier)
      (fsEvalRel M.carrier F (genericSet P K)) := h K hK
    refine Linked.prod_hasCCC (S := S) (hQP.trans h1.symm) rfl (fun s hs s' hs' ⟨t, ht, h, h'⟩ ↦ ?_)
      (by rw [h1, hQl]; exact hA.linked)
    have hle := @b3SouslinTreePoset_le_iff M.carrier _ S hS hT
    exact ⟨t, ht, hle.mpr ⟨ht, hs, h⟩, hle.mpr ⟨ht, hs', h'⟩⟩
  · obtain ⟨e, he, hc⟩ := h K hK
    have hTt := thinIn_of_prod_hasCCC hPc (prod_hasCCC_comm hP) hK
    exact b3_prod_hasCCC_of_sigmaCentred Q _ (hc.isSigmaCentredIn hQP hQl he)
      fun A hA h ↦ hTt A hA h.1 h.2

variable (hbook : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
  FSBook.Always M hb hbf Adm S (apply book α) hα ∨ AlwaysCopy M hb hbf (apply book α) hα)
include hbook

/-- The product of each stage of the iteration with the tree is ccc. -/
theorem stage_prod_hasCCC (α : ZFSet.{u})
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasCCC M.carrier (b3ProdPoset (fsIterPoset M.carrier book hb hbf α hα)
      (b3SouslinTreePoset S hS hT)) :=
  prod_hasCCC_of_step (fsFrame M.carrier) hb hbf (T := fun _ : Unit ↦ b3SouslinTreePoset S hS hT)
    (fun _ ↦ b3SouslinTreePoset_hasCCC S hS hT) (fun β hβ hP K hK Q hQP hQl _ ↦
      prodAt hb hbf hβ (hbook β hβ) (hP ()) K hK Q hQP hQl) α hα ()

/-- The tree remains a Souslin tree at each stage of the iteration. -/
theorem stage_souslin (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S) {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier S :=
  b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hS hT
    (stage_prod_hasCCC hb hbf hbook α hα) hG

/-- A name for an admissible order gives a ccc poset. -/
theorem stageGood_of_always (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S)
    {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hF : F ∈ fsNicePreorders M.carrier)
    (h : FSBook.Always M hb hbf Adm S F hα) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    have hA : Admissible _ S (aleph1In M.carrier) (fsEvalRel M.carrier F _) := h K hK
    refine ⟨hA.refl, fun ξ hξ ↦ hA.top ξ hξ ∅ h0 rfl, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hA.trans ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
  refine ⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre (fsIter_hasCCC M hb hbf α hα')).mpr
    fun K hK ↦ ?_⟩
  exact hasCCC_of_prod (T := (b3SouslinTreePoset S hS hT).lift
    (subset_genericExtension _ hK.one_mem)) (prodAt hb hbf hα (.inl h)
      (stage_prod_hasCCC hb hbf hbook α hα') K hK (fsStagePoset M hb hbf hα' hF hpre hK) rfl rfl)

/-- **Martin's axiom for posets with countable traces.** Suppose that the book uses each name for an
admissible order. In the final model a poset of size at most `ℵ₁` with countable traces and a ccc
product with the tree has a filter which meets any `ℵ₁` given dense sets. -/
theorem exists_filter
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
        FSBook.Always M hb hbf Adm S F hα) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    {hSN : S ∈ (M.extend _ hG).carrier} {hTN : IsBinarySouslinTreeIn (M.extend _ hG).carrier S}
    {Q : ForcingPoset (M.extend _ hG).carrier}
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hQc : HasCCC (M.extend _ hG).carrier (b3ProdPoset Q (b3SouslinTreePoset S hSN hTN)))
    (hQt : HasCountableTraces (M.extend _ hG).carrier Q)
    {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier)
    (h𝒟i : HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In (M.extend _ hG).carrier))
    (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf _ _) hG
  have hw := aleph1In_mem (M := M.carrier)
  rw [h1] at hQ h𝒟i
  refine FilteredBook.exists_filter hb hbf
    (A := fun α _ F ↦ ∀ hα : α ∈ aleph2In M.carrier, FSBook.Always M hb hbf Adm S F hα)
    (fun F hF α₀ hα₀ h ↦ hhit F hF α₀ hα₀ fun α hα h0 ↦ h α hα h0 hα) hG Q hQ
    (fun π hπ l hl hπf hπ0 hπs hls hlπ ↦ ?_) h𝒟 h𝒟i h𝒟d
  rw [← h1] at hπf hπs hlπ
  have hadm := admissible_of_poset hQc hQt hπ hπf hπ0 hπs hlπ
  rw [h1] at hadm
  obtain ⟨F, hF, α₀, hα₀, hFα⟩ := FilteredBook.exists_name hb hbf (Φ := Adm)
    (σ := envCons (aleph1In M.carrier) fun _ ↦ S) pureFormula_adm
    (fun | 0 => hw | _ + 1 => hS) (fun N N' hN X _ h ↦ Admissible.anti hN h)
    (fun α hα K hK ↦ by
      have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
      have h := admissible_full (N := (M.extend _ hK).carrier)
        (subset_genericExtension _ hK.one_mem hS) (stage_souslin hb hbf hbook hS hT hα' hK)
      rw [ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf _ hα') hK] at h
      exact h) hG hl hls hadm
  exact ⟨F, hF, α₀, hα₀, fun α hα h0 ↦ ⟨fun _ ↦ (hFα α hα h0).1,
    stageGood_of_always hb hbf hbook hS hT hα hF (hFα α hα h0).1, (hFα α hα h0).2⟩⟩

end TopologyByExample.Forcing.HechlerSouslin
