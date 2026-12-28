/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.HechlerSouslin.Admissible
public import TopologyByExample.Forcing.HechlerSouslin.Book
public import TopologyByExample.Forcing.HechlerSouslin.Trees
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
public import TopologyByExample.Forcing.MixedIteration.NamedBook
public import TopologyByExample.Forcing.MixedIteration.Reserve
import TopologyByExample.Forcing.CoherentTree.Iteration

/-!
# Iterations of σ-centred forcing and admissible orders

Let `S` be a Souslin tree. In a finite support iteration of length `ω₂`, let the active iterands be
σ-centred or admissible orders on `ω₁`. The product of each stage with `S` is ccc,
so that `S` remains a Souslin tree. If each name for an admissible order is used, then in the final
model a poset of size at most `ℵ₁` with countable traces and a ccc product with `S` has filters
which meet `ℵ₁` given dense sets.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.HechlerSouslin

open TransitiveModel CoherentTree Hechler

variable {M : CTM.{u}} {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
  {S : ZFSet.{u}} {hS : S ∈ M.carrier} {hT : IsBinarySouslinTreeIn M.carrier S}

/-- Every realisation of this name at the stage `α` is σ-centred. -/
@[expose] def CentredStage {α : ZFSet.{u}} (F : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) :
    Prop :=
  ∀ K, ∀ hK : IsGeneric (FSBook.before M hb hbf hα) K,
    ∀ Q : ForcingPoset (M.extend _ hK).carrier, Q.P = aleph1In M.carrier →
      Q.le = fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K) →
        IsSigmaCentredIn (M.extend _ hK).carrier Q

/-- This includes any name for a copy of Hechler forcing. -/
theorem centredStage_of_hechler {α F : ZFSet.{u}} {hα : α ∈ aleph2In M.carrier}
    (h : AlwaysCopy M hb hbf F hα) : CentredStage hb hbf F hα := by
  intro K hK Q hQP hQl
  obtain ⟨e, he, hc⟩ := h K hK
  exact hc.isSigmaCentredIn hQP hQl he

theorem prodAt {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (h : FSBook.Always M hb hbf Adm S F hα ∨ CentredStage hb hbf F hα)
    (hP : HasCCC M.carrier (prodPoset (FSBook.before M hb hbf hα)
      (souslinTreePoset S hS hT))) (K : Set ZFSet.{u})
    (hK : IsGeneric (FSBook.before M hb hbf hα) K) (Q : ForcingPoset (M.extend _ hK).carrier)
    (hQP : Q.P = aleph1In M.carrier)
    (hQl : Q.le = fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K)) :
    HasCCC (M.extend _ hK).carrier (prodPoset Q ((souslinTreePoset S hS hT).lift
      (subset_genericExtension _ hK.one_mem))) := by
  let T := souslinTreePoset S hS hT
  let P := FSBook.before M hb hbf hα
  have hPc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf α _
  have hs : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension P hK.one_mem
  have h1 : aleph1In (M.extend P hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hPc hK
  rcases h with h | h
  · have hA : Admissible (M.extend P hK).carrier S (aleph1In M.carrier)
      (fsEvalRel M.carrier F (genericSet P K)) := h K hK
    refine Linked.prod_hasCCC (S := S) (hQP.trans h1.symm) rfl (fun s hs s' hs' ⟨t, ht, h, h'⟩ ↦ ?_)
      (by rw [h1, hQl]; exact hA.linked)
    have hle := @souslinTreePoset_le_iff M.carrier _ S hS hT
    exact ⟨t, ht, hle.mpr ⟨ht, hs, h⟩, hle.mpr ⟨ht, hs', h'⟩⟩
  · have hTt := thinIn_of_prod_hasCCC hPc (prod_hasCCC_comm hP) hK
    exact prod_hasCCC_of_sigmaCentred Q _ (h K hK Q hQP hQl)
      fun A hA h ↦ hTt A hA h.1 h.2

/-- The proof of the trace axiom is independent of how the tree is preserved. -/
theorem trace_axiom (hhit : Book.SchedulesNames (M := M) ⟨book, hb, hbf⟩ Adm S)
    (hS : S ∈ M.carrier)
    (hkeep : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K,
      ∀ hK : IsGeneric (FSBook.before M hb hbf hα) K,
        IsBinarySouslinTreeIn (M.extend _ hK).carrier S)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    {hSN : S ∈ (M.extend _ hG).carrier} {hTN : IsBinarySouslinTreeIn (M.extend _ hG).carrier S} :
    MartinAxiomTraces (M.extend _ hG).carrier (souslinTreePoset S hSN hTN) := by
  intro Q hQc hQt hQ 𝒟 h𝒟 h𝒟i h𝒟d
  exact FSBook.exists_filter_always hb hbf pureFormula_adm hS
    (fun _ _ h ↦ Admissible.toBoundedPreorder h) (fun _ _ hN _ h ↦ Admissible.anti hN h)
    (fun α hα _ hK h1 ↦ by
      have h := admissible_full (N := (M.extend _ hK).carrier)
        (subset_genericExtension _ hK.one_mem hS) (hkeep α hα _ hK)
      rwa [h1] at h) hhit hG hQ
    (fun _ _ hπ _ _ hπf hπ0 hπs hlπ ↦ admissible_of_poset hQc hQt hπ hπf hπ0 hπs hlπ)
    h𝒟 h𝒟i h𝒟d

variable (hbook : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
  FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α) →
    FSBook.Always M hb hbf Adm S (apply book α) hα ∨ CentredStage hb hbf (apply book α) hα)
include hbook

/-- The product of each stage of the iteration with the tree is ccc. -/
theorem stage_prod_hasCCC (α : ZFSet.{u})
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasCCC M.carrier (prodPoset (fsIterPoset M.carrier book hb hbf α hα)
      (souslinTreePoset S hS hT)) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    exact (fsFrame M.carrier).prod_ccc hb hbf _ (souslinTreePoset_hasCCC S hS hT) α hα
      fun β hβ hβα ↦ stageCCC_of_prod (fsFrame M.carrier) hb hbf hβ fun hg K hK ↦
        prodAt hb hbf hβ (hbook β hβ hg) (ih β hβα _) K hK _ rfl rfl

/-- The tree remains a Souslin tree at each stage of the iteration. -/
theorem stage_souslin (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S) {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier S :=
  prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hS hT
    (stage_prod_hasCCC hb hbf hbook α hα) hG

omit hbook in
/-- A name for an admissible order gives a ccc poset. -/
theorem stageGood_of_always {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier) (h : FSBook.Always M hb hbf Adm S F hα) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F :=
  FSBook.stageGood_of_always hb hbf (fun _ _ h ↦ Admissible.toBoundedPreorder h) hα hF h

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
    (hQc : HasCCC (M.extend _ hG).carrier (prodPoset Q (souslinTreePoset S hSN hTN)))
    (hQt : HasCountableTraces (M.extend _ hG).carrier Q)
    {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier)
    (h𝒟i : HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In (M.extend _ hG).carrier))
    (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D :=
  trace_axiom hb hbf hhit hS
    (fun _ hα _ hK ↦ stage_souslin hb hbf hbook hS hT (ZFSet.mem_insert_of_mem _ hα) hK)
    (hSN := hSN) (hTN := hTN) hG Q hQc hQt hQ 𝒟 h𝒟 h𝒟i h𝒟d

end TopologyByExample.Forcing.HechlerSouslin
