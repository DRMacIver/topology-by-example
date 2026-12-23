/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.OffMaster
public import TopologyByExample.Forcing.LadderRows.OffFrame
public import TopologyByExample.Forcing.ProperIteration.Stages
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.TreePoset.Iso
import TopologyByExample.Forcing.PPoint.LimitMaster
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Iterations with the isomorphism condition at stationarily many heights

Over a model of the continuum hypothesis, consider a countable support iteration of length `ω₂`
whose iterands are proper and satisfy the isomorphism condition for the submodels which contain a
parameter `x` of the ground model and whose height lies in a stationary set `T` of the ground model.
It has the `ℵ₂`-chain condition and forces the continuum hypothesis at every stage before the last.
For `T = ω₁` this is Shelah's theorem.

The argument for the continuum hypothesis adapts the proof for iterands with few conditions written
by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel CSIterCH IndependentSplitting

variable {M : CTM.{u}} {spec : CSIterSpec M (aleph2In M.carrier)} {T x : ZFSet.{u}}

/-- The iterands are proper and satisfy the isomorphism condition for the submodels which contain
`x` and whose height lies in the stationary set `T`. -/
structure PicAt (spec : CSIterSpec M (aleph2In M.carrier)) (T x : ZFSet.{u}) : Prop where
  /-- The iterands are proper. -/
  proper : CSIterAllProper M spec
  /-- The set of heights belongs to the ground model. -/
  mem : T ∈ M.carrier
  /-- The set of heights is stationary. -/
  stationary : IsStationaryIn M.carrier T
  /-- The parameter belongs to the ground model. -/
  par : x ∈ M.carrier
  /-- The iterands satisfy the isomorphism condition at the heights in `T`. -/
  pic : ∀ γ (hγ : γ ∈ aleph2In M.carrier) (G : Set ZFSet.{u})
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)) G),
      IsPicOff (M.extend _ hG).carrier (aleph1In M.carrier \ T) x
        ((csIterStageQ M spec hγ).eval hG)

/-- The extension of a submodel by a filter containing a generic condition has the same height. -/
theorem height_genericSubmodel {P : ForcingPoset M.carrier} {θ K q : ZFSet.{u}}
    {G : Set ZFSet.{u}} (hK : PPointLimit.Model M.carrier θ K)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hP : P.P ∈ K) (hL : P.le ∈ K)
    (h1 : P.one ∈ K) (hq : IsNGenericIn M.carrier P K q) (hG : IsGeneric P G) (hqG : q ∈ G)
    (he : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    PPointLimit.Model.height (M.extend P hG).carrier (genericSubmodel P K G) =
      PPointLimit.Model.height M.carrier K := by
  ext x
  rw [ZFSet.mem_inter, ZFSet.mem_inter, he]
  refine and_congr_left fun hx ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨τ, hτ, hτn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp h
    exact genericSubmodel_val_mem_ground M P hK.mem hK.regular hK.omega hpow hK.elem hP hL h1
      (hK.aleph1 hP) hτ hτn hq hG hqG hx
  · exact (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨_, hK.check_mem h1 h,
      isName_check P.one_mem_P x, val_check hG.one_mem x⟩

namespace PicAt

/-- The parameter with its canonical name. -/
theorem param_mem (h : PicAt spec T x) : ZFSet.pair x (check ∅ x) ∈ M.carrier := by
  have := M.model
  exact pair_mem h.par (check_mem (empty_mem _) h.par)

/-- In a frame with height in `T` the iterands satisfy the isomorphism condition for the lifted
isomorphisms. -/
theorem lifts (hAll : PicAt spec T x) {θ N₁ N₂ h i j : ZFSet.{u}} (F : Frame spec θ N₁ N₂ h i j)
    (h₁ : ZFSet.pair x (check ∅ x) ∈ N₁) (h₂ : ZFSet.pair x (check ∅ x) ∈ N₂)
    (hT : PPointLimit.Model.height M.carrier N₁ ∈ T) : LiftsPic spec θ N₁ N₂ h i := by
  have := M.model
  intro γ hγ hγi hγN q hq G hG hqG g' H' hg'
  let P := csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  have hm := F.iso.model₁
  obtain ⟨hPN, hLN, hpow⟩ := F.stage₁ (ZFSet.mem_insert_of_mem _ hγ) hγN
  have h0 : P.one ∈ N₁ :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
  have hc := (hm.unpair h₁).2
  have hc₂ := (F.iso.model₂.unpair h₂).2
  have hn : IsName (csIterP M spec γ) (check ∅ x) := isName_check P.one_mem_P x
  have hv : val G (check ∅ x) = x := val_check hG.one_mem x
  have hh := height_genericSubmodel hm hpow hPN hLN h0 hq hG hqG
    (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hγ) hG)
  refine hAll.pic γ hγ G hG θ _ _ g' H'
    ((mem_genericSubmodel_iff P hG.one_mem).mpr ⟨_, hc, hn, hv⟩) ?_ fun h ↦ ?_
  · have := hg' _ hc hn
    rwa [F.fix _ hc hc₂, hv] at this
  · exact (ZFSet.mem_sdiff.mp h).2 (hh ▸ hT)

/-- **The `ℵ₂`-chain condition.** Over a model of the continuum hypothesis, a countable support
iteration of length `ω₂` whose iterands are proper and satisfy the isomorphism condition at the
heights in a stationary set has the `ℵ₂`-chain condition. -/
theorem hasAleph2CC (hCH : CHIn M.carrier) (hAll : PicAt spec T x) :
    HasKappaCC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)) (aleph2In M.carrier) := by
  have := M.model
  have hω := isOrdinal_aleph2In (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h2In := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  intro A hAM hA
  by_contra hNo
  obtain ⟨e, heM, he⟩ := hasInjectionIn_of_not_exists_lt_card h2M isCardinalIn_aleph2In hAM hNo
  obtain ⟨θ, N₁, N₂, h, i, j, F, hx₁, hx₂, hsub, hht⟩ := exists_frame_height hCH spec
    (pair_mem heM (hAll.param_mem)) hAll.stationary hAll.mem
  obtain ⟨h₁, hx₁⟩ := F.iso.model₁.unpair hx₁
  obtain ⟨h₂, hx₂⟩ := F.iso.model₂.unpair hx₂
  have hL := hAll.lifts F hx₁ hx₂ hht
  have hf := isFunction_of_isFunc he.1
  have hd := dom_eq_of_isFunc he.1
  obtain ⟨hpN, hhp⟩ := F.map_apply hf hd h₁ h₂
  have hp₁A : apply e i ∈ A := apply_mem_codomain he.1 F.left
  have hp₂A : apply e j ∈ A := apply_mem_codomain he.1 F.right
  have hp₁ := hA.1 hp₁A
  have hp₂ := hA.1 hp₂A
  have hiM : i ∈ M.carrier := trans h2M F.left
  have hiIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) F.left
  have hRN := elemSubmodel_restrict_mem F.iso.mem F.iso.regular F.iso.left hpN F.left_mem
    (trans hAM hp₁A) hiM
  obtain ⟨r, hr, -, hm⟩ := F.exists_master_of_lifts hAll.proper hL
    (ZFSet.mem_insert i i) F.left_mem F.left
    (csIterP_restrict_mem spec F.ord_i hiM h2M hp₁) hRN
  have hr₂ := F.le_image hpN hp₁ hm hr
  rw [hhp] at hr₂
  have hdisj (γ) (hγ₁ : γ ∈ dom (apply e i)) (hγ₂ : γ ∈ dom (apply e j)) : γ ∈ i := by
    have hS := (mem_csIterP spec h2In).mp hp₁
    have hγN := elemSubmodel_dom_subset F.iso.mem F.iso.regular F.iso.omega F.iso.left hpN hS.1
      hS.2.2.2.1 hγ₁
    exact (F.dom_image hpN hp₁ (hhp.symm ▸ hγ₂) (hsub γ hγN (hS.2.2.1 hγ₁))).2.1
  obtain ⟨u, hu, hu₁, hu₂⟩ := csIter_disjoint_merge spec hiIn hp₁ hp₂ hr.mem_left hr hr₂ hdisj
  refine hA.2 _ hp₁A _ hp₂A (fun hEq ↦ ZFSet.mem_irrefl j ?_) ⟨u, hu, hu₁, hu₂⟩
  have hij : i = j := he.2 i F.left j F.right _ hp₂A
    (hEq ▸ pair_apply_mem hf (hd ▸ F.left)) (pair_apply_mem hf (hd ▸ F.right))
  exact hij ▸ F.lt

/-- Over a model of the continuum hypothesis, a countable support iteration of length `ω₂` whose
iterands are proper and satisfy the isomorphism condition at the heights in a stationary set forces
the continuum hypothesis at every stage below `ω₂`. -/
theorem ch (hCH : CHIn M.carrier) (hAll : PicAt spec T x) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) G) :
    CHIn (M.extend _ hG).carrier := by
  have := M.model
  have hk : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  let P := csIterPoset M spec hα'
  apply ch_of_no_injection M P (csIter_isProper_of_shelahIH spec hα'
    (csIter_shelah_extension spec hAll.proper hα')) hG
  intro hinj
  obtain ⟨σ, hs, hn, p, hp, hdist⟩ := distinct_rows_name M P hG hk hinj
  obtain ⟨C, hc, hC, hd, he⟩ := mkFuncIn_mem (prod_mem hk hw)
    (F := check P.one) (fun _ hx ↦ check_mem P.one_mem (trans (prod_mem hk hw) hx))
    (definable2_check P.one_mem)
  obtain ⟨θ, N₁, N₂, h, i, j, F, hx₁, hx₂, hsub, hht⟩ := exists_frame_height hCH spec
    (pair_mem (pair_mem hs (pair_mem (trans P.P_mem hp) (pair_mem (trans hk hα) hc)))
      hAll.param_mem) hAll.stationary hAll.mem
  obtain ⟨h₁, hx₁⟩ := F.iso.model₁.unpair hx₁
  obtain ⟨h₂, hx₂⟩ := F.iso.model₂.unpair hx₂
  have hL := hAll.lifts F hx₁ hx₂ hht
  have split {N} (hN : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
      (h : ZFSet.pair σ (ZFSet.pair p (ZFSet.pair α C)) ∈ N) :
      σ ∈ N ∧ p ∈ N ∧ α ∈ N ∧ C ∈ N := by
    obtain ⟨h1, h⟩ := elemSubmodel_pair_proj_mem F.iso.mem F.iso.regular hN.2.2 h
    obtain ⟨h2, h⟩ := elemSubmodel_pair_proj_mem F.iso.mem F.iso.regular hN.2.2 h
    exact ⟨h1, h2, elemSubmodel_pair_proj_mem F.iso.mem F.iso.regular hN.2.2 h⟩
  obtain ⟨hs₁, hp₁, hα₁, hC₁⟩ := split F.iso.left h₁
  obtain ⟨hs₂, -, hα₂, hC₂⟩ := split F.iso.right h₂
  have hαi : α ∈ i := ((F.init α).mpr ⟨hα₂, hsub α hα₁ hα⟩).2
  obtain ⟨r, hr, hg₁, hg₂, hag⟩ := F.exists_agree_of_lifts hAll.proper hL hα hαi hα₁ hp hp₁
  have hS₁ := F.stage₁ hα' hα₁
  have hS₂ := F.stage₂ hα' hα₂
  obtain ⟨K, hK, hrK⟩ := exists_generic M P hr.mem_left
  exact hdist K hK (hK.upward hrK hp hr) i F.left j F.right F.lt
    (rows_agree M P F.iso.mem F.iso.regular F.iso.omega hS₁.2.2 F.iso.left F.iso.right F.iso.iso
      F.fix hS₁.1 hS₁.2.1 hS₂.1 hS₂.2.1 hg₁ hg₂ hK hrK (hag K hK hrK)
      hn hs₁ hs₂ hC hC₁ hC₂ hd he F.left_mem F.map F.left F.right)

end PicAt

end TopologyByExample.Forcing.ProperIteration
