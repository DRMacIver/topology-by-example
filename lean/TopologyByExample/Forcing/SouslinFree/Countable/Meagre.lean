/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.SouslinFree.Countable.Family
public import TopologyByExample.Forcing.SouslinFree.Countable.Requirements
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.CantorSpace.Luzin
import TopologyByExample.Forcing.CantorSpace.NullCodes
import TopologyByExample.Forcing.CantorSpace.Rothberger
import TopologyByExample.Forcing.CantorSpace.Sierpinski
import TopologyByExample.Forcing.Cohen.Covering
import TopologyByExample.Forcing.Cohen.Luzin
import TopologyByExample.Forcing.Cohen.Reals
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Sets which are not meagre in countable support iterations

Code the finite binary sequences by natural numbers. A set of reals is not meagre exactly when
the family of sets of initial segments of its members catches the rows consisting of the cones.
So a countable support iteration of row preserving posets keeps every set of reals which
is not meagre in an intermediate model. This applies in particular when each iterand is Miller
forcing, a forcing adding Cohen reals, or totally proper.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- No countable family in V of closed nowhere dense sets covers the set X of reals. -/
@[expose] def NotMeagreIn (V : Set ZFSet.{u}) (X : ZFSet.{u}) : Prop :=
  ∀ ℱ ∈ V, IsCountableIn V ℱ → (∀ T ∈ ℱ, IsNowhereDenseTree T) →
    ∃ x ∈ X, ∀ T ∈ ℱ, ¬ InTreeBody x T

namespace RowHitting

open LaverHitting.Successor (stage)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c X F D e x b : ZFSet.{u}}

/-- The rows are the sets of codes of the extensions of a given sequence. -/
private def coneRows (c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun m i ↦ ∀ s ∈ rndBinSeqs, ZFSet.pair s m ∈ c →
    ∃ t ∈ rndBinSeqs, ZFSet.pair t i ∈ c ∧ s ⊆ t) ZFSet.omega ZFSet.omega

private theorem mem_coneRows {m i : ZFSet.{u}} : ZFSet.pair m i ∈ coneRows c ↔
    m ∈ ZFSet.omega ∧ i ∈ ZFSet.omega ∧ ∀ s ∈ rndBinSeqs, ZFSet.pair s m ∈ c →
      ∃ t ∈ rndBinSeqs, ZFSet.pair t i ∈ c ∧ s ⊆ t := by
  rw [coneRows, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨m', hm, i', hi, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hm, hi, h⟩
  exact fun ⟨hm, hi, h⟩ ↦ ⟨m, hm, i, hi, rfl, h⟩

private theorem coneRows_mem (hc : c ∈ V) : coneRows c ∈ V := by
  refine pairSep_mem ?_ omega_mem omega_mem
  exact ((PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.bex 3
    ((PureDelta0.pair_mem 0 3 5).and (PureDelta0.subset 1 0))))).toDefinable2 (M := V)
      [rndBinSeqs, c] (by simp [rndBinSeqs_mem (M := V), hc])).of_iff fun _ _ ↦ Iff.rfl

variable (hci : IsInjection rndBinSeqs ZFSet.omega c)

include hci

private theorem code_unique {s s' m : ZFSet.{u}} (hs : ZFSet.pair s m ∈ c)
    (hs' : ZFSet.pair s' m ∈ c) : s = s' :=
  hci.2 s (ZFSet.pair_mem_prod.mp (hci.1.1 hs)).1 s' (ZFSet.pair_mem_prod.mp (hci.1.1 hs')).1 m
    (ZFSet.pair_mem_prod.mp (hci.1.1 hs)).2 hs hs'

/-- Every row contains the codes of all extensions of some sequence. -/
private theorem exists_cone {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) : ∃ s ∈ rndBinSeqs,
    ∀ t i, ZFSet.pair t i ∈ c → s ⊆ t → ZFSet.pair m i ∈ coneRows c := by
  have hp {t i : ZFSet.{u}} (h : ZFSet.pair t i ∈ c) := ZFSet.pair_mem_prod.mp (hci.1.1 h)
  by_cases h : ∃ s, ZFSet.pair s m ∈ c
  · obtain ⟨s, hs⟩ := h
    exact ⟨s, (hp hs).1, fun t i ht hst ↦ mem_coneRows.mpr ⟨hm, (hp ht).2, fun s' _ hs' ↦
      ⟨t, (hp ht).1, ht, code_unique hci hs hs' ▸ hst⟩⟩⟩
  exact ⟨∅, empty_mem_rndBinSeqs, fun t i ht _ ↦ mem_coneRows.mpr ⟨hm, (hp ht).2,
    fun s' _ hs' ↦ (h ⟨s', hs'⟩).elim⟩⟩

private theorem nonemptyRows_coneRows : NonemptyRows (coneRows c) := by
  refine ⟨fun x hx ↦ ?_, fun m hm ↦ ?_⟩
  · obtain ⟨m, hm, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩
  obtain ⟨s, hs, h⟩ := exists_cone hci hm
  obtain ⟨i, hi, -⟩ := hci.1.2 s hs
  exact ⟨i, (ZFSet.pair_mem_prod.mp (hci.1.1 hi)).2, h s i hi fun _ h ↦ h⟩

omit hci in
/-- The set b consists of the codes of the initial segments of x. -/
private def IsTrace (c x b : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, i ∈ b ↔ ∃ t ∈ rndBinSeqs, ZFSet.pair t i ∈ c ∧ t ⊆ x

/-- The family of all codes of members of X. -/
private noncomputable def traces (V : Set ZFSet.{u}) [TransitiveModel V] (c X : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun b ↦ ∃ x ∈ X, IsTrace c x b) (powersetIn V ZFSet.omega)

omit hci in
private theorem traces_mem (hc : c ∈ V) (hX : X ∈ V) : traces V c X ∈ V := by
  refine sep_mem_of_definable ?_ (powersetIn_mem omega_mem)
  exact ((PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.mem 0 2).iff (PureDelta0.bex 5
    ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.subset 0 2)))))).toDefinable1 (M := V)
      [X, ZFSet.omega, rndBinSeqs, c]
        (by simp [hX, omega_mem (M := V), rndBinSeqs_mem (M := V), hc])).of_iff fun _ _ ↦ Iff.rfl

omit hci in
private theorem exists_trace (hc : c ∈ V) (hx : x ∈ V) :
    ∃ b ∈ powersetIn V ZFSet.omega, IsTrace c x b := by
  refine ⟨ZFSet.sep (fun i ↦ ∃ t ∈ rndBinSeqs, ZFSet.pair t i ∈ c ∧ t ⊆ x) ZFSet.omega,
    (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable ?_ omega_mem, ZFSet.sep_subset⟩,
    fun i hi ↦ by rw [ZFSet.mem_sep]; exact and_iff_right hi⟩
  exact ((PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and
    (PureDelta0.subset 0 4))).toDefinable1 (M := V) [rndBinSeqs, c, x]
      (by simp [rndBinSeqs_mem (M := V), hc, hx])).of_iff fun _ _ ↦ Iff.rfl

/-- The codes of a set of reals which is not meagre catch the cones. -/
private theorem catches_traces (hc : c ∈ V) (hX : X ∈ V) (h : NotMeagreIn V X) :
    CatchesRows V ZFSet.omega (coneRows c) (traces V c X) := by
  intro D hD hS
  have hB := rndBinSeqs_mem (M := V)
  have hω := omega_mem (M := V)
  -- The tree of sequences whose code is not in the set with index n.
  let R (n T : ZFSet.{u}) := ∀ t ∈ rndBinSeqs, t ∈ T ↔
    ∀ i ∈ ZFSet.omega, ZFSet.pair t i ∈ c → ZFSet.pair n i ∉ D
  have hR : Definable2 V R :=
    ((PureDelta0.ball 2 ((PureDelta0.mem 0 2).iff (PureDelta0.ball 4
      ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.pair_mem 2 0 7).not)))).toDefinable2 (M := V)
        [rndBinSeqs, ZFSet.omega, c, D] (by simp [hB, hω, hc, hD])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨f, hf, hfn, hfR⟩ := exists_selector_of_definable hω (powersetIn_mem hB) hR fun n hn ↦ by
    refine ⟨ZFSet.sep (fun t ↦ ∀ i ∈ ZFSet.omega, ZFSet.pair t i ∈ c → ZFSet.pair n i ∉ D)
      rndBinSeqs, (mem_powersetIn hB).mpr ⟨sep_mem_of_definable ?_ hB, ZFSet.sep_subset⟩,
      fun t ht ↦ by rw [ZFSet.mem_sep]; exact and_iff_right ht⟩
    exact ((PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 3).imp
      (PureDelta0.pair_mem 4 0 5).not)).toDefinable1 (M := V) [ZFSet.omega, c, n, D]
        (by simp [hω, hc, trans hω hn, hD])).of_iff fun _ _ ↦ Iff.rfl
  have hfun := isFunction_of_isFunc hfn
  obtain ⟨x, hx, hxT⟩ := h (ran f) (ran_mem hf)
    (countable_ran_of_isFunction hf hfun ((dom_eq_of_isFunc hfn).symm ▸ isCountableIn_omega))
    fun T hT ↦ by
      obtain ⟨n, hnT⟩ := mem_ran.mp hT
      obtain ⟨hn, hTB⟩ := ZFSet.pair_mem_prod.mp (hfn.1 hnT)
      have hr := hfR n hn
      rw [apply_eq_of_mem hfun hnT] at hr
      refine ⟨((mem_powersetIn hB).mp hTB).2, fun s hs ↦ ?_⟩
      obtain ⟨m, hm, -⟩ := hci.1.2 s hs
      obtain ⟨i, hi, hie, hiD⟩ := hS n hn m (ZFSet.pair_mem_prod.mp (hci.1.1 hm)).2
      obtain ⟨t, ht, hti, hst⟩ := (mem_coneRows.mp hie).2.2 s hs hm
      exact ⟨t, ht, hst, fun htT ↦ (hr t ht).mp htT i hi hti hiD⟩
  obtain ⟨b, hb, hbx⟩ := exists_trace hc (trans hX hx)
  refine ⟨b, ZFSet.mem_sep.mpr ⟨hb, x, hx, hbx⟩, fun n hn ↦ ?_⟩
  have hnf := pair_apply_mem hfun ((dom_eq_of_isFunc hfn).symm ▸ hn)
  have hnot := hxT _ (mem_ran.mpr ⟨n, hnf⟩)
  unfold InTreeBody at hnot
  push Not at hnot
  obtain ⟨t, ht, htx, htT⟩ := hnot
  rw [hfR n hn t ht] at htT
  push Not at htT
  obtain ⟨i, hi, hti, hiD⟩ := htT
  exact ⟨i, hi, hiD, (hbx i hi).mpr ⟨t, ht, hti, htx⟩⟩

/-- If codes of members of X catch the cones then X is not meagre. -/
private theorem notMeagre_of_catches (hc : c ∈ V) (hF : ∀ b ∈ F, ∃ x ∈ X, IsTrace c x b)
    (h : CatchesRows V ZFSet.omega (coneRows c) F) : NotMeagreIn V X := by
  rintro ℱ hℱ ⟨g, hg, hgi⟩ hT
  have hB := rndBinSeqs_mem (M := V)
  have hω := omega_mem (M := V)
  let D := ZFSet.pairSep (fun n i ↦ ∀ T ∈ ℱ, ZFSet.pair T n ∈ g → ∀ t ∈ rndBinSeqs,
    ZFSet.pair t i ∈ c → t ∉ T) ZFSet.omega ZFSet.omega
  have hD : D ∈ V := by
    refine pairSep_mem ?_ hω hω
    exact ((PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.ball 5
      ((PureDelta0.pair_mem 0 3 7).imp (PureDelta0.mem 0 1).not)))).toDefinable2 (M := V)
        [ℱ, g, rndBinSeqs, c] (by simp [hℱ, hg, hB, hc])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨b, hb, hbD⟩ := h D hD fun n hn m hm ↦ by
    obtain ⟨s, hs, hsc⟩ := exists_cone hci hm
    obtain ⟨T, hTn, hTu⟩ : ∃ T, IsNowhereDenseTree T ∧ ∀ T' ∈ ℱ, ZFSet.pair T' n ∈ g → T' = T := by
      by_cases hx : ∃ T ∈ ℱ, ZFSet.pair T n ∈ g
      · obtain ⟨T, hT', hTg⟩ := hx
        exact ⟨T, hT T hT', fun T' h1 h2 ↦ hgi.2 T' h1 T hT' n hn h2 hTg⟩
      exact ⟨∅, ⟨ZFSet.empty_subset _, fun s hs ↦ ⟨s, hs, fun _ h ↦ h, ZFSet.notMem_empty s⟩⟩,
        fun T' h1 h2 ↦ (hx ⟨T', h1, h2⟩).elim⟩
    obtain ⟨t, ht, hst, htT⟩ := hTn.2 s hs
    obtain ⟨i, hti, -⟩ := hci.1.2 t ht
    have hi := (ZFSet.pair_mem_prod.mp (hci.1.1 hti)).2
    refine ⟨i, hi, hsc t i hti hst, ZFSet.mem_pairSep.mpr ⟨n, hn, i, hi, rfl,
      fun T' h1 h2 t' _ ht' ↦ ?_⟩⟩
    rw [hTu T' h1 h2, code_unique hci ht' hti]
    exact htT
  obtain ⟨x, hx, hxb⟩ := hF b hb
  refine ⟨x, hx, fun T hT' hxT ↦ ?_⟩
  obtain ⟨n, hTn, -⟩ := hgi.1.2 T hT'
  obtain ⟨i, hi, hiD, hib⟩ := hbD n (ZFSet.pair_mem_prod.mp (hgi.1.1 hTn)).2
  obtain ⟨t, ht, hti, htx⟩ := (hxb i hi).mp hib
  obtain ⟨n', -, i', -, he, h⟩ := ZFSet.mem_pairSep.mp hiD
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h T hT' hTn t ht hti (hxT t ht htx)

end RowHitting

open RowHitting LaverHitting.Successor

variable {M : CTM.{u}} {κ α β X : ZFSet.{u}} {S : CSIterSpec M κ}

/-- A countable support iteration of row preserving posets keeps every set of reals from
an intermediate model which is not meagre there. -/
theorem NotMeagreIn.csIter (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      RowPreserving (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hb : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hba : β ⊆ α)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G)
    (hX : X ∈ (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier)
    (h : NotMeagreIn (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier X) :
    NotMeagreIn (M.extend _ hG).carrier X := by
  have hproper : CSIterAllProper M S := fun γ hγ K hK ↦ (hrow γ hγ K hK).isProperIn
  obtain ⟨c, hc, hci⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  have hpre := csIter_generic_restrict S hb hα hba hG
  have hc' := subset_genericExtension _ hpre.one_mem hc
  exact notMeagre_of_catches hci (subset_genericExtension _ hG.one_mem hc)
    (fun b hb ↦ (ZFSet.mem_sep.mp hb).2)
    (CatchesRows.preserved hproper hlim (coneRows_mem hc) (nonemptyRows_coneRows hci)
      (fun γ hγ K hK ↦ hrow γ hγ K hK _) hb hα hba hG (traces_mem hc' hX)
      (catches_traces hci hc' hX h))

/-- A countable support iteration of row preserving posets over a model of the continuum
hypothesis gives a model with a set of ℵ₁ reals which is not meagre. Neither the length of the
iteration nor the value of `2^ℵ₁` is restricted. -/
theorem csIter_meagreUniformityEqAleph1In (hCH : CHIn M.carrier)
    (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      RowPreserving (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hα : α ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G) :
    MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  have hproper : CSIterAllProper M S := fun γ hγ K hK ↦ (hrow γ hγ K hK).isProperIn
  have h0 : (∅ : ZFSet.{u}) ∈ insert κ κ := by
    rcases S.κ_ord.mem_trichotomous ZFSet.isOrdinal_empty with h | h | h
    · exact (ZFSet.notMem_empty _ h).elim
    · exact h ▸ ZFSet.mem_insert _ _
    exact ZFSet.mem_insert_of_mem _ h
  have hsub : (∅ : ZFSet.{u}) ⊆ α := ZFSet.empty_subset _
  have hpre := csIter_generic_restrict S h0 hα hsub hG
  have hMG := subset_genericExtension _ hG.one_mem
  obtain ⟨X, hX, hXc, hXs, hXn⟩ :=
    existsLuzinSetIn_implies_meagreUniformityEqAleph1In (chIn_implies_existsLuzinSetIn hCH)
  -- The extension by the trivial initial stage is the ground model.
  have htriv {x : ZFSet.{u}} (hx : x ∈ (M.extend _ hpre).carrier) : x ∈ M.carrier := by
    obtain ⟨τ, hτ, -, rfl⟩ := hx
    refine val_mem_of_transitiveModel (singleton_mem (empty_mem M.carrier)) (fun p ↦ ?_) hτ
    rw [ZFSet.mem_singleton]
    refine ⟨fun e ↦ e.symm ▸ (show (∅ : ZFSet.{u}) ∈ _ from hpre.one_mem), fun hp ↦ ?_⟩
    have h := (mem_csIterP S h0).mp (hpre.subset hp)
    ext z
    simp only [ZFSet.notMem_empty, iff_false]
    intro hz
    obtain ⟨γ, v, rfl⟩ := h.2.1.1 z hz
    exact ZFSet.notMem_empty γ (h.2.2.1 (mem_dom.mpr ⟨v, hz⟩))
  have hnm : NotMeagreIn (M.extend _ hpre).carrier X := fun ℱ hℱ ⟨g, hg, hgi⟩ hT ↦
    hXn ℱ (htriv hℱ) ⟨g, htriv hg, hgi⟩ hT
  have hP := csIter_isProper_of_shelahIH S hα (csIter_shelah_extension S hproper hα)
  refine ⟨X, hMG hX, ?_, fun x hx ↦ ?_, hnm.csIter hlim hrow h0 hα hsub hG
    (subset_genericExtension _ hpre.one_mem hX)⟩
  · rw [proper_preserves_aleph1 M _ hP hG]
    obtain ⟨g, hg, hgi⟩ := hXc
    exact ⟨g, hMG hg, hgi⟩
  have hw := omega_mem (M := M.carrier)
  have h2 := trans hw (zfNat_mem_omega 2)
  obtain ⟨hxM, hxf⟩ := (mem_funsIn hw h2).mp (hXs hx)
  exact (mem_funsIn (M := (M.extend _ hG).carrier) (hMG hw) (hMG h2)).mpr ⟨hMG hxM, hxf⟩

end TopologyByExample.Forcing
