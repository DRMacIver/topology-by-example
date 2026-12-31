/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CHStages
public import TopologyByExample.Forcing.ProperIteration.ChainCondition
import TopologyByExample.Forcing.Iteration.Splice

/-!
# The continuum hypothesis at the stages before the last

Over a model of the continuum hypothesis, let the iterands of a countable support iteration of
length `ω₂` satisfy the isomorphism condition. Then the continuum hypothesis holds at every stage
below `ω₂`.

The argument adapts the proof for iterands with few conditions written by Codex (OpenAI's AI
model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel CSIterCH

variable {M : CTM.{u}}

/-- Every stage of an iteration whose iterands satisfy the isomorphism condition is proper. -/
theorem AllPic.isProper_stage {κ : ZFSet.{u}} {spec : CSIterSpec M κ} (h : AllPic spec)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : IsProperIn M.carrier (csIterPoset M spec hα) :=
  csIter_isProper_of_shelahIH spec hα (csIter_shelah_extension spec h.proper hα)

/-- Assuming paired masters, at a stage below `i` there is a condition which is generic
for both submodels and forces the isomorphism to respect the generic filter. -/
theorem Frame.exists_agree_of_masters {spec : CSIterSpec M (aleph2In M.carrier)}
    {θ N₁ N₂ h i j α p : ZFSet.{u}} (F : Frame spec θ N₁ N₂ h i j)
    (hL : MasterFor spec N₁ h i)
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
  obtain ⟨r, hr, hg, hm⟩ := hL (ZFSet.mem_insert_of_mem _ hαi) hα₁ hα
    hp hp₁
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

/-- At a stage below `i` there is a condition which is generic for both submodels and forces the
isomorphism to respect the generic filter. -/
theorem Frame.exists_agree {spec : CSIterSpec M (aleph2In M.carrier)}
    {θ N₁ N₂ h i j α p : ZFSet.{u}} (F : Frame spec θ N₁ N₂ h i j)
    (hprop : CSIterAllProper M spec) (hL : LiftsPic spec θ N₁ N₂ h i)
    (hα : α ∈ aleph2In M.carrier) (hαi : α ∈ i) (hα₁ : α ∈ N₁) (hp : p ∈ csIterP M spec α)
    (hp₁ : p ∈ N₁) :
    ∃ r, (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)).Le r p ∧
      IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) N₁ r ∧
      IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) N₂ r ∧
      ∀ K, IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) K → r ∈ K →
        ∀ a ∈ N₁, a ∈ csIterP M spec α → (a ∈ K ↔ apply h a ∈ K) :=
  F.exists_agree_of_masters (fun {_ _} ↦ F.exists_master hprop hL) hα hαi hα₁ hp hp₁

/-- Paired masters guarantee the continuum hypothesis at earlier stages once the
first uncountable ordinal is preserved. -/
theorem HasMasters.ch {spec : CSIterSpec M (aleph2In M.carrier)} (hS : HasMasters spec)
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) G)
    (h₁ : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier) :
    CHIn (M.extend _ hG).carrier := by
  have := M.model
  have hk : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  let P := csIterPoset M spec hα'
  apply ch_of_no_injection_of_aleph1 M P hG h₁
  intro hinj
  obtain ⟨σ, hs, hn, p, hp, hdist⟩ := distinct_rows_name M P hG hk hinj
  obtain ⟨C, hc, hC, hd, he⟩ := mkFuncIn_mem (prod_mem hk hw)
    (F := check P.one) (fun _ hx ↦ check_mem P.one_mem (trans (prod_mem hk hw) hx))
    (definable2_check P.one_mem)
  obtain ⟨θ, N₁, N₂, h, i, j, F, hL, h₁, h₂, hsub⟩ := hS _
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
  obtain ⟨r, hr, hg₁, hg₂, hag⟩ := F.exists_agree_of_masters hL hα hαi hα₁ hp hp₁
  have hS₁ := F.stage₁ hα' hα₁
  have hS₂ := F.stage₂ hα' hα₂
  obtain ⟨K, hK, hrK⟩ := exists_generic M P hr.mem_left
  exact hdist K hK (hK.upward hrK hp hr) i F.left j F.right F.lt
    (rows_agree M P F.iso.mem F.iso.regular F.iso.omega hS₁.2.2 F.iso.left F.iso.right F.iso.iso
      F.fix hS₁.1 hS₁.2.1 hS₂.1 hS₂.2.1 hg₁ hg₂ hK hrK (hag K hK hrK)
      hn hs₁ hs₂ hC hC₁ hC₂ hd he F.left_mem F.map F.left F.right)

/-- A countable support iteration of length `ω₂` whose iterands are proper and satisfy the
isomorphism condition in enough frames forces the continuum hypothesis at every stage below `ω₂`. -/
theorem HasFrames.ch {spec : CSIterSpec M (aleph2In M.carrier)} (hS : HasFrames spec)
    (hprop : CSIterAllProper M spec) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) G) :
    CHIn (M.extend _ hG).carrier :=
  (hS.hasMasters hprop).ch hα hG (proper_preserves_aleph1 M _
    (csIter_isProper_of_shelahIH spec _ (csIter_shelah_extension spec hprop _)) hG)

/-- Over a model of the continuum hypothesis, a countable support iteration of length `ω₂` whose
iterands satisfy the isomorphism condition forces the continuum hypothesis at every stage below
`ω₂`. -/
theorem csIter_ch (spec : CSIterSpec M (aleph2In M.carrier)) (hCH : CHIn M.carrier)
    (hAll : AllPic spec) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) G) :
    CHIn (M.extend _ hG).carrier :=
  (hAll.hasFrames hCH).ch hAll.proper hα hG

/-- An iteration whose iterands are proper and satisfy the isomorphism condition in enough
frames. -/
theorem HasFrames.chStages {spec : CSIterSpec M (aleph2In M.carrier)} (hS : HasFrames spec)
    (hprop : CSIterAllProper M spec) : CHStages spec :=
  ⟨hprop, (hasKappaCC_aleph2In_iff _).mp (hS.hasAleph2CC hprop), hS.ch hprop⟩

/-- An iteration whose iterands satisfy the isomorphism condition, over a model of the continuum
hypothesis. -/
theorem AllPic.chStages {spec : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic spec)
    (hCH : CHIn M.carrier) : CHStages spec :=
  (hAll.hasFrames hCH).chStages hAll.proper

end TopologyByExample.Forcing.ProperIteration
