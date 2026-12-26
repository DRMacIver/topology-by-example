/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.WideRow
public import TopologyByExample.Forcing.GradedFull.LateFull
public import TopologyByExample.Forcing.GradedFull.SmallSpec
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.HitSystems.Generic
import all TopologyByExample.Forcing.GradedFull.Keep

/-!
# Iterations with posets which destroy Souslin trees

In the iteration theorem for systems which guess graded families, the submodels contain hits for
all neighbourhoods of all late points. So the system is full in the model of each stage. Hence the
poset of codes, which destroys all Souslin trees and keeps full systems, has guarded generic
conditions at all stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel ProperIteration PPointLimit BoundedQSet SubOstaszewski
open LaverHitting.Successor (stage)
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees

/-- The hits for the list `L` belong to all neighbourhoods of all late points. -/
@[expose] def ListFor (V : Set ZFSet.{u}) [TransitiveModel V] (T B N L : ZFSet.{u}) : Prop :=
  ∃ β ∈ aleph1In V, ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u}, ∃ n' ∈ ZFSet.omega.{u},
    ∀ x i z E, ZFSet.pair n' (Tup x i z E) ∈ hitSet V T B N (Model.height V N) L → Near T a n E

/-- **Hits give fullness.** If a submodel has hits for all late points, then the system is full. -/
theorem isFullIn_of_hits {V : Set ZFSet.{u}} [TransitiveModel V] {T B θ N L : ZFSet.{u}}
    (hm : Model V θ N) (hT : T ∈ N) (hl : ListFor V T B N L)
    (hh : Hits (graded V) (rows V) (rel V T) (hitSet V T B N (Model.height V N) L) N) :
    IsFullIn V T := by
  by_contra hno
  unfold IsFullIn at hno
  push Not at hno
  obtain ⟨Y, hY, hYs, -, hYu, hYl⟩ := hno
  have h1 := hm.aleph1 hT
  have hω := hm.omega_mem hT
  have hE : finSets V ∈ N := TreePoset.model_finSubsets_mem hm h1
  have hC : codes V ∈ N :=
    TreePoset.model_finSubsets_mem hm (ProperIteration.prod_mem_submodel hm h1 hω)
  have hH : IsTransitiveClass {z | z ∈ heredCardLtIn V θ} :=
    fun _ _ hu hv ↦ heredCardLtIn_isTransitive hm.mem hm.regular.1 _ hu hv
  obtain ⟨φ, hφ⟩ := def_bad.{u}
  let ρ := envOfList [T, aleph1In V, ZFSet.omega, codes V, finSets V]
  have hρ : ∀ i, ρ i ∈ N := envOfList_mem hm (by simp [hT, h1, hω, hE, hC]) hT
  have hr {Y : ZFSet.{u}} (hY : Y ∈ heredCardLtIn V θ) := hφ _ hH (envCons Y ρ) fun i ↦ by
    cases i with
    | zero => exact hY
    | succ i => exact hm.hered (hρ i)
  have hYH : Y ∈ heredCardLtIn V θ :=
    subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 hY (hm.hered hE) hYs
  obtain ⟨Y, hYN, h⟩ := elemSubmodel_witness hm.elem.2.2 hρ (φ := φ)
    ⟨Y, hYH, (hr hYH).mpr ⟨hYs, hYu, hYl⟩⟩
  obtain ⟨hYs, hYu, hYl⟩ := (hr (hm.hered hYN)).mp h
  obtain ⟨β, hβ, hl⟩ := hl
  refine hYl ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  obtain ⟨n', hn', hnear⟩ := hl a ha hβa n hn
  have hWm := ofFamily_meets (T := T) hYs hYu
  obtain ⟨u, hu, hnu⟩ := hh _ (ofFamily_mem hm hYN) hWm n' hn'
  obtain ⟨x, -, i, -, z, -, E, -, rfl⟩ := exists_tup (hWm.1 hu)
  exact ⟨E, mem_ofFamily hu, hnear x i z E hnu⟩

section Iteration

variable {M : CTM.{u}} {κ T B w₀ : ZFSet.{u}} (S : CSIterSpec M κ)

/-- **Iterations keep full systems.** In the theorem `isFullIn_iteration` it is enough that the
iterands have guarded generic conditions for submodels which contain the system and for lists with
hits for all late points. -/
theorem isFullIn_iteration_of_list (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hT : T ∈ M.carrier) (hB : B ∈ M.carrier) (hTd : IsDenseSystemIn M.carrier T)
    (hg : Guesses M.carrier T B) (hw₀ : w₀ ∈ M.carrier)
    (hstep : ∀ θ N, Model M.carrier θ N → w₀ ∈ N → ∀ L ∈ M.carrier, ∀ γ (hγ : γ ∈ κ), γ ∈ N →
      (stage S hγ).P ∈ N → (stage S hγ).le ∈ N → (stage S hγ).one ∈ N →
      ∀ K (hK : IsGeneric (stage S hγ) K),
      T ∈ genericSubmodel (stage S hγ) N K →
      ListFor (M.extend _ hK).carrier T B (genericSubmodel (stage S hγ) N K) L →
      OneStep (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) θ
        (genericSubmodel (stage S hγ) N K) (graded (M.extend _ hK).carrier)
        (rows (M.extend _ hK).carrier) (rel (M.extend _ hK).carrier T)
        (hitSet (M.extend _ hK).carrier T B (genericSubmodel (stage S hγ) N K)
          (Model.height (M.extend _ hK).carrier (genericSubmodel (stage S hγ) N K)) L))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert κ κ)) G) :
    IsFullIn (M.extend _ hG).carrier T := by
  let Q := csIterPoset M S (ZFSet.mem_insert κ κ)
  have hprop {k : ZFSet.{u}} (hk : k ∈ insert κ κ) := csIter_isProper_of_shelahIH S hk
    (csIter_shelah_extension S hproper hk)
  have h1 {k : ZFSet.{u}} (hk : k ∈ insert κ κ) {K : Set ZFSet.{u}}
      (hK : IsGeneric (csIterPoset M S hk) K) :
      aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (hprop hk) hK
  intro Y hY hYs _ hYu
  by_contra hno
  obtain ⟨σ, hσ, hσn, rfl⟩ := hY
  have hv {K} (hK : IsGeneric Q K) (x : ZFSet.{u}) : val K (check Q.one x) = x :=
    val_check hK.one_mem x
  have hck {x : ZFSet.{u}} (hx : x ∈ M.carrier) := check_mem Q.one_mem hx
  obtain ⟨p, hpG, hbad⟩ := RowHitting.exists_forces hG def_bad (ρ := nms M.carrier Q.one σ T)
    (by
      rintro (_ | _ | _ | _ | _ | _)
      exacts [hσ, hck hT, hck aleph1In_mem, hck omega_mem, hck codes_mem, hck finSets_mem])
    (by rintro (_ | _ | _ | _ | _ | _) <;> first | assumption | exact isName_check Q.one_mem_P _)
    (by
      simp only [Function.comp_apply, nms, hv hG]
      rw [finSets_congr (h1 _ hG)] at hYs
      rw [unbdd_congr (h1 _ hG)] at hYu
      rw [hasLimits_congr (h1 _ hG)] at hno
      exact ⟨hYs, hYu, hno⟩)
  have hκ := csIter_mem_M S (ZFSet.mem_insert κ κ)
  obtain ⟨θ, N, hm, hN, hgood⟩ := hg [σ, w₀, T, κ, Q.P, Q.le, Q.one, p, powersetIn M.carrier Q.P,
    graded M.carrier, rows M.carrier, rel M.carrier T] (by
      simp [hσ, hw₀, hT, hκ, Q.P_mem, Q.le_mem, Q.one_mem, trans Q.P_mem (hG.subset hpG),
        powersetIn_mem Q.P_mem, graded_mem, rows_mem, rel_mem hT])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hN
  obtain ⟨hσN, hwN, hTN, hκN, hPN, hLN, hoN, hpN, hpow, hI, hJ, he⟩ := hN
  replace hpow := hm.elem.2.2.1 hpow
  obtain ⟨L, hL, hhits, β, hβ, hlist⟩ := hgood.exists_list hm hT hTd
  have hctx := ctx_of_model hm hT hB hL hI hJ he
  have hS : Stage S (ZFSet.mem_insert κ κ) θ N := ⟨hPN, hLN, hpow⟩
  obtain ⟨r, hrp, hrg, hrG⟩ := exists_guarded S hctx hproper hS hκN hlim hhits
    (fun γ hγ hγN K hK ⟨q, hqK, hq⟩ ↦ by
      have hk := ZFSet.mem_insert_of_mem κ hγ
      have hSγ := hS.earlier hm hk ((csIter_isOrdinal S (ZFSet.mem_insert κ κ)).isTransitive _ hγ)
        hγN
      have ho : (stage S hγ).one ∈ N :=
        elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hκN⟩
      have h1' : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := h1 hk hK
      have h := hstep θ N hm hwN L hL γ hγ hγN hSγ.carrier hSγ.order ho K hK
        ((mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨_, hm.check_mem ho hTN,
          isName_check (stage S hγ).one_mem_P T, val_check hK.one_mem T⟩) (by
            unfold ListFor
            rw [hitSet_extend hm hSγ.carrier hSγ.order ho hSγ.power hq hK hqK h1', h1']
            exact ⟨β, hβ, hlist⟩)
      rwa [hitSet_extend hm hSγ.carrier hSγ.order ho hSγ.power hq hK hqK h1', graded_congr h1',
        rows_congr h1', rel_congr h1'] at h) hpN (hG.subset hpG)
  obtain ⟨K, hK, hrK⟩ := exists_generic M Q hrg.1
  obtain ⟨hYs', hYu', hno'⟩ := hbad K hK (hK.upward hrK (hG.subset hpG) hrp)
  simp only [Function.comp_apply, nms, hv hK] at hYs' hYu' hno'
  have h1K := h1 _ hK
  have hmK := (hctx.extend (hprop _) hpow hPN hLN hoN hrg hK hrK).model
  have hYK : val K σ ∈ genericSubmodel Q N K :=
    (mem_genericSubmodel_iff Q hK.one_mem).mpr ⟨σ, hσN, hσn, rfl⟩
  have hW := ofFamily_mem hmK hYK
  have hWm := ofFamily_meets (T := T) (by rwa [finSets_congr h1K]) ((unbdd_congr h1K).mpr hYu')
  rw [graded_congr h1K, rows_congr h1K, rel_congr h1K] at hWm
  refine hno' ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  obtain ⟨n', hn', hnear⟩ := hlist a ha hβa n hn
  obtain ⟨u, hu, hnu⟩ := hrG.hits hctx hpow hPN hLN hoN hK hrK _ hW hWm n' hn'
  obtain ⟨x, -, i, -, z, -, E, -, rfl⟩ := exists_tup (hWm.1 hu)
  exact ⟨E, mem_ofFamily hu, hnear x i z E hnu⟩

end Iteration

section Stages

variable {M : CTM.{u}} (D : Ground M.carrier) {b w : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- In extensions with the same `ω₁`, the forcing `Q` has guarded generic conditions for the dense
systems of the ground model, for all submodels which contain the system, the parameters of the
coding forcings and the parameter `w`, and for lists with hits for all late points. -/
@[expose] def KeepsLists (w : ZFSet.{u}) (W : CTM.{u}) (Q : ForcingPoset W.carrier) : Prop :=
  aleph1In W.carrier = aleph1In M.carrier → M.carrier ⊆ W.carrier → ∀ T ∈ M.carrier,
    IsDenseSystemIn M.carrier T → ∀ θ N L, D.A ∈ N → D.B ∈ N → D.e ∈ N → rndBinSeqs ∈ N →
      w ∈ N → T ∈ N → ListFor W.carrier T D.B N L →
        OneStep W.carrier Q θ N (graded W.carrier) (rows W.carrier) (rel W.carrier T)
          (hitSet W.carrier T D.B N (Model.height W.carrier N) L)

variable {D} in
/-- Guarded generic conditions for all systems and all lists suffice. -/
theorem KeepsFrom.keepsLists {W : CTM.{u}} {Q : ForcingPoset W.carrier} (h : KeepsFrom D w W Q) :
    KeepsLists D w W Q :=
  fun h1 hsub T hT _ θ N L hA hB he hs hw _ _ ↦ h h1 T (hsub hT) θ N L hA hB he hs hw

/-- **The poset of codes has guarded generic conditions.** -/
theorem supplies_smallTree_keepsLists : Supplies (smallTreeSpec M) (KeepsLists D w) := by
  refine (supplies_smallTree M).mono fun W Q h h1 hsub T hT hTd θ N L _ _ _ _ _ hTN hl ↦ ?_
  rw [← h1, codedAt_aleph1] at h
  subst h
  intro hctx hP hle hpow hh
  have hf := isFullIn_of_hits hctx.model hTN hl hh
  exact oneStep_of_isFullIn totallyProper_codedPoset (hsub hT) (hTd.mono_full hsub h1 hf)
    (fun K hK ↦ isFullIn_codedPoset (hsub hT) (hTd.mono_full hsub h1 hf) hf hK) hctx hP hle hpow hh

/-- The iterands destroy the Souslin trees of extensions with the same `ω₁`. -/
theorem supplies_smallTree_destroys : Supplies (smallTreeSpec M) fun N Q ↦
    aleph1In N.carrier = aleph1In M.carrier → DestroysSouslinTrees N Q :=
  (supplies_smallTree M).mono fun N Q h h1 ↦ by
    rw [← h1, codedAt_aleph1] at h
    exact h ▸ destroysSouslinTrees_codedPoset

/-- **Iterations over a model of `♢*`.** If all iterands of a proper iteration of length `ω₂` have
guarded generic conditions for lists with hits for all late points, then the last model has a
countably compact dense system. -/
theorem existsCompactDenseSystemIn_of_stages_list (hdia : DiamondStarIn M.carrier)
    (ht : IsTower M.carrier (aleph1In M.carrier) D.B D.A) (hw : w ∈ M.carrier)
    {S : CSIterSpec M (aleph2In M.carrier)} (hproper : CSIterAllProper M S)
    (h : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      KeepsLists D w (M.extend _ hK) ((csIterStageQ M S hγ).eval hK)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsCompactDenseSystemIn (M.extend _ hG).carrier := by
  obtain ⟨T, hT, hTd, hg⟩ := exists_guesses hdia D.memB ht
  let v := ZFSet.pair w (ZFSet.pair (ZFSet.pair D.A D.B) (ZFSet.pair D.e rndBinSeqs))
  have hv : v ∈ M.carrier :=
    pair_mem hw (pair_mem (pair_mem D.memA D.memB) (pair_mem D.meme rndBinSeqs_mem))
  refine existsCompactDenseSystemIn_of_full (subset_genericExtension _ hG.one_mem)
    (ProperIteration.iter_aleph1 hproper (ZFSet.mem_insert _ _) hG) hT hTd
    (isFullIn_iteration_of_list S hproper (isLimitOrdinal_aleph2In).2.2 hT D.memB hTd hg hv ?_ hG)
  intro θ N hm hvN L hL γ hγ hγN hP hle ho K hK hTN hl
  obtain ⟨hwN, h0⟩ := hm.unpair hvN
  obtain ⟨h1, h2⟩ := hm.unpair h0
  obtain ⟨hA, hB⟩ := hm.unpair h1
  obtain ⟨he, hs⟩ := hm.unpair h2
  have sub {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ genericSubmodel (stage S hγ) N K :=
    (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨_, hm.check_mem ho hx,
      isName_check (stage S hγ).one_mem_P x, val_check hK.one_mem x⟩
  exact h γ hγ K hK (ProperIteration.iter_aleph1 hproper (ZFSet.mem_insert_of_mem _ hγ) hK)
    (subset_genericExtension _ hK.one_mem) T hT hTd θ _ L (sub hA) (sub hB) (sub he) (sub hs)
    (sub hwN) hTN hl

end Stages

end TopologyByExample.Forcing.GradedFull
