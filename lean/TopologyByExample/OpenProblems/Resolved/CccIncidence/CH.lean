/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module


public import TopologyByExample.Forcing.Iteration.CH
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Chain
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Master
import TopologyByExample.Forcing.Iteration.Splice

/-!
# The continuum hypothesis at bounded stages with common labels

Adapted from the proof in `Forcing.ProperIteration.CH`, written by Claude
under the direction of David R. MacIver. We only assume the isomorphism
condition for pairs fixing their common ground labels.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel CSIterCH

variable {M : CTM.{u}} {A : ZFSet.{u}}

/-- At a stage below `i` there is a condition which is generic for both submodels and forces the
isomorphism to respect the generic filter. -/
theorem Frame.exists_agree_on {spec : CSIterSpec M (aleph2In M.carrier)}
    {θ N₁ N₂ h i j α p : ZFSet.{u}} (F : Frame spec θ N₁ N₂ h i j)
    (labels : LabelData A N₁ N₂) (hAll : AllPicOn spec A)
    (hα : α ∈ aleph2In M.carrier) (hαi : α ∈ i) (hα₁ : α ∈ N₁) (hp : p ∈ csIterP M spec α)
    (hp₁ : p ∈ N₁) :
    ∃ r, (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)).Le r p ∧
      IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) N₁ r ∧
      IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) N₂ r ∧
      ∀ K, IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) K → r ∈ K →
        ∀ a ∈ N₁, a ∈ csIterP M spec α → (a ∈ K ↔ apply h a ∈ K) := by
  have := M.model
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  let P := csIterPoset M spec hα'
  obtain ⟨r, hr, hg, hm⟩ := F.exists_master_on labels hAll
    (ZFSet.mem_insert_of_mem _ hαi) hα₁ hα hp hp₁
  have hS₁ := F.stage₁ hα' hα₁
  have hf := F.fix_stage hαi hα₁
  have hrS := (mem_csIterP spec hα').mp hr.mem_left
  have hmv : Moves P N₁ h (restrict r α) := hm α hα hαi hα₁ fun _ h ↦ h
  rw [CSIter.restrict_self hrS.2.1 hrS.2.2.1] at hmv
  have h2 : IsNGenericIn M.carrier P N₂ r :=
    generic_right (Q := P) F.iso hS₁.1 hS₁.2.1 hf.1 hf.2 hg hmv
  refine ⟨r, hr, hg, h2, fun K hK hrK a ha haP ↦ ?_⟩
  have e₁ : P.P ∈ N₁ := hS₁.1
  have e₂ : P.le ∈ N₁ := hS₁.2.1
  have e₃ : apply h P.le = P.le := hf.2
  exact agree_of_moves (Q := P) (q := r) (G := K) F.iso e₁ e₂ e₃ hg hmv hK hrK a haP ha

/-- Over a model of the continuum hypothesis, a countable support iteration of length `ω₂` whose
iterands satisfy the isomorphism condition forces the continuum hypothesis at every stage below
`ω₂`. -/
theorem csIter_ch_on (spec : CSIterSpec M (aleph2In M.carrier)) (hCH : CHIn M.carrier)
    (hAll : AllPicOn spec A) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) G) :
    CHIn (M.extend _ hG).carrier := by
  have := M.model
  have hk : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  let P := csIterPoset M spec hα'
  apply ch_of_no_injection M P (hAll.isProper_stage hα') hG
  intro hinj
  obtain ⟨σ, hs, hn, p, hp, hdist⟩ := distinct_rows_name M P hG hk hinj
  obtain ⟨C, hc, hC, hd, he⟩ := mkFuncIn_mem (prod_mem hk hw)
    (F := check P.one) (fun _ hx ↦ check_mem P.one_mem (trans (prod_mem hk hw) hx))
    (definable2_check P.one_mem)
  obtain ⟨θ, N₁, N₂, h, i, j, F, labels, h₁, h₂, hsub⟩ := exists_label_frame hCH spec hAll.1
    (pair_mem hs (pair_mem (trans P.P_mem hp) (pair_mem (trans hk hα) hc)))
  have split {N} (hN : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
      (h : ZFSet.pair σ (ZFSet.pair p (ZFSet.pair α C)) ∈ N) :
      σ ∈ N ∧ p ∈ N ∧ α ∈ N ∧ C ∈ N := by
    obtain ⟨h1, h⟩ := elemSubmodel_pair_proj_mem F.iso.mem F.iso.regular hN.2.2 h
    obtain ⟨h2, h⟩ := elemSubmodel_pair_proj_mem F.iso.mem F.iso.regular hN.2.2 h
    exact ⟨h1, h2, elemSubmodel_pair_proj_mem F.iso.mem F.iso.regular hN.2.2 h⟩
  obtain ⟨hs₁, hp₁, hα₁, hC₁⟩ := split F.iso.left h₁
  obtain ⟨hs₂, -, hα₂, hC₂⟩ := split F.iso.right h₂
  have hαi : α ∈ i := ((F.init α).mpr ⟨hα₂, hsub α hα₁ hα⟩).2
  obtain ⟨r, hr, hg₁, hg₂, hag⟩ := F.exists_agree_on labels hAll hα hαi hα₁ hp hp₁
  have hS₁ := F.stage₁ hα' hα₁
  have hS₂ := F.stage₂ hα' hα₂
  obtain ⟨K, hK, hrK⟩ := exists_generic M P hr.mem_left
  exact hdist K hK (hK.upward hrK hp hr) i F.left j F.right F.lt
    (rows_agree M P F.iso.mem F.iso.regular F.iso.omega hS₁.2.2 F.iso.left F.iso.right F.iso.iso
      F.fix hS₁.1 hS₁.2.1 hS₂.1 hS₂.2.1 hg₁ hg₂ hK hrK (hag K hK hrK)
      hn hs₁ hs₂ hC hC₁ hC₂ hd he F.left_mem F.map F.left F.right)

end TopologyByExample.Forcing.ProperIteration
