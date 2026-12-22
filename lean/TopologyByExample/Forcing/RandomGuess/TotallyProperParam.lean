/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.TotallyProper
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.PartitionTight.OneStep
import TopologyByExample.Forcing.RandomGuess.TablesInModel
import all TopologyByExample.Forcing.RandomGuess.TotallyProper

/-!
# The one-step property of totally proper posets with a given parameter

Totally proper posets have the one-step property, where the submodels are only assumed to contain a
set `H(l)` to which the sets of tests belong. For then the submodel contains the sets of all
sequences of tests, as well as a largest condition of the poset. All other sets which are used in
the proof are definable by bounded formulas with parameters in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionForcing PartitionTight RowHitting NoNewReals

variable {T : TestSystem.{u}} {M : CTM.{u}} {Q : ForcingPoset M.carrier} {θ N z₀ l A B : ZFSet.{u}}

/-- The submodel contains the power sets of its members of hereditarily small size. -/
private theorem powerset_mem (hm : Model M.carrier θ N) (hl : l ∈ M.carrier)
    (hr : IsRegularCardinalIn M.carrier l) (hH : heredCardLtIn M.carrier l ∈ N) (hA : A ∈ N)
    (hAl : A ∈ heredCardLtIn M.carrier l) : powersetIn M.carrier A ∈ N := by
  have he : powersetIn M.carrier A = ZFSet.sep (· ⊆ A) (heredCardLtIn M.carrier l) := by
    ext x
    rw [mem_powersetIn (hm.trans hA), ZFSet.mem_sep]
    refine ⟨fun h ↦ ⟨subset_mem_heredCardLtIn_of_mem hl hr.1 h.1 hAl h.2, h.2⟩,
      fun h ↦ ⟨((mem_heredCardLtIn hl hr.1).mp h.1).1, h.2⟩⟩
  rw [he]
  exact hm.sep hH (R := fun ρ ↦ ρ 0 ⊆ ρ 1) (PureDelta0.subset 0 1) [A] (by simpa using hA)
    fun _ _ ↦ Iff.rfl

/-- Being a function is a bounded property. -/
private theorem isFunc_iff {X Y F : ZFSet.{u}} : ZFSet.IsFunc X Y F ↔
    (∀ z ∈ F, z ∈ ZFSet.prod X Y) ∧ ∀ x ∈ X, ∃ y ∈ Y, ZFSet.pair x y ∈ F ∧
      ∀ w ∈ Y, ZFSet.pair x w ∈ F → w = y := by
  constructor
  · refine fun h ↦ ⟨fun z hz ↦ h.1 hz, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, hu⟩ := h.2 x hx
    exact ⟨y, (ZFSet.pair_mem_prod.mp (h.1 hy)).2, hy, fun w _ hw ↦ hu w hw⟩
  · refine fun h ↦ ⟨fun z hz ↦ h.1 z hz, fun x hx ↦ ?_⟩
    obtain ⟨y, -, hy, hu⟩ := h.2 x hx
    exact ⟨y, hy, fun w hw ↦ hu w (ZFSet.pair_mem_prod.mp (h.1 _ hw)).2 hw⟩

/-- The one-step property for submodels which contain the given largest condition of the poset and
the sets of sequences of tests. -/
private theorem step (h : TotallyProper M.carrier Q) (hT : T.IsIn M.carrier)
    {D r g : ZFSet.{u}} {c : ℕ} {n : ℕ → ℕ} (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ) (hPN : Q.P ∈ N) (hLN : Q.le ∈ N)
    (ho : Q.one ∈ N)
    (hAN : powersetIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) T.A) ∈ N)
    (hBN : powersetIn M.carrier (ZFSet.prod ZFSet.omega T.B) ∈ N) (hTN : T.Mem N) (hg : T.Good N)
    (hDN : D ∈ N) (hD : NameTable T Q D) (hrN : r ∈ N) (hi : Interprets T Q D c r g)
    (hf : ∀ e < c, T.Free g e (n e)) :
    ∃ q, Q.Le q (apply r (zfNat 0)) ∧ IsNGenericIn M.carrier Q N q ∧ KeepsAt M T Q N D c n q := by
  have hP := Q.P_mem
  have hle := Q.le_mem
  have hA := hT.A
  have hne : ∃ x, x ∈ N := ⟨_, hPN⟩
  have hTA := hTN.A
  have hDM := hm.trans hDN
  have hrM := hm.trans hrN
  have hω : ZFSet.omega.{u} ∈ N :=
    elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
  have hw : ww ∈ N := prod_in hm hω hω
  have hwM := hm.trans hw
  have hrf := isFunction_of_isFunc hi.func
  have hr' (i : ℕ) : apply r (zfNat i) ∈ Q.P := apply_mem_codomain hi.func (zfNat_mem_omega i)
  have hrp (i : ℕ) : ZFSet.pair (zfNat i) (apply r (zfNat i)) ∈ r :=
    pair_apply_mem hrf ((dom_eq_of_isFunc hi.func).symm ▸ zfNat_mem_omega i)
  -- Choose conditions which decide everything, in the submodel.
  obtain ⟨F, hFN, hFc'⟩ : ∃ F ∈ N, Completes Q.P Q.le T.A D r F := by
    obtain ⟨F, hFM, hF, hFp⟩ := exists_selector_of_definable (M := M.carrier)
      (I := ZFSet.omega) (B := Q.P) (P := fun i s ↦
        (∀ t ∈ Q.P, ZFSet.pair i t ∈ r → ZFSet.pair s t ∈ Q.le) ∧
          ∀ x ∈ ww, ∃ a ∈ T.A, ZFSet.pair s (ZFSet.pair x a) ∈ D) omega_mem hP (by zfdef)
      fun i hi' ↦ by
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi'
        obtain ⟨s, hs, hd⟩ := exists_complete h hA hDM hD (hr' i)
        refine ⟨s, hs.mem_left, fun t _ hit ↦ ?_, hd⟩
        obtain rfl := hrf.2 _ _ _ hit (hrp i)
        exact hs
    refine exists_mem_model hm (prod_in hm hω hPN)
      (R := Completes Q.P Q.le T.A D r) ?_ hFM hF.1 ⟨hF, fun i hi s _ his ↦ ?_⟩
    · have hωP := prod_in hm hω hPN
      simp only [Completes, isFunc_iff]
      bdef hne
    · obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hF) his
      exact hFp i hi
  obtain ⟨hFf, hFc⟩ := hFc'
  let s (i : ℕ) := apply F (zfNat i)
  have hsP (i : ℕ) : s i ∈ Q.P := apply_mem_codomain hFf (zfNat_mem_omega i)
  have hsF (i : ℕ) : ZFSet.pair (zfNat i) (s i) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ zfNat_mem_omega i)
  have hsc (i : ℕ) := hFc _ (zfNat_mem_omega i) _ (hsP i) (hsF i)
  have hsr (i : ℕ) : Q.Le (s i) (apply r (zfNat i)) := (hsc i).1 _ (hr' i) (hrp i)
  -- The values decided form double sequences in the submodel.
  let H (e : ℕ) := ZFSet.sep (fun y ↦ ∃ i ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ a ∈ T.A, ∃ s ∈ Q.P,
      ∃ x ∈ ww, ∃ w ∈ ww, x = ZFSet.pair i m ∧ w = ZFSet.pair (zfNat e) m ∧ y = ZFSet.pair x a ∧
        ZFSet.pair i s ∈ F ∧ ZFSet.pair s (ZFSet.pair w a) ∈ D) (ZFSet.prod ww T.A)
  have hHN (e : ℕ) : H e ∈ N := by
    have he : zfNat.{u} e ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2
      ⟨_, hPN⟩ (zfNat_mem_omega e)
    exact sep_mem_model hm (prod_in hm hw hTA) (by bdef hne)
  have hHi {e i m : ℕ} {a} : ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) a ∈ H e ↔
      ZFSet.pair (s i) (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D := by
    constructor
    · intro h
      obtain ⟨-, _, -, _, -, _, -, t, -, _, -, _, -, rfl, rfl, heq, ht, hd⟩ := ZFSet.mem_sep.mp h
      obtain ⟨hp, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rwa [← apply_eq_of_mem (isFunction_of_isFunc hFf) ht] at hd
    · intro h
      have ha := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hD.sub h)).2).2
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨pair_nat, ha⟩, _, zfNat_mem_omega i, _,
        zfNat_mem_omega m, a, ha, _, hsP i, _, pair_nat, _, pair_nat, rfl, rfl, rfl, hsF i, h⟩
  have hHf (e : ℕ) : ZFSet.IsFunc ww T.A (H e) := by
    refine ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩
    obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, -, ha⟩ := (hsc i).2 (ZFSet.pair (zfNat e) (zfNat m)) pair_nat
    exact ⟨a, hHi.mpr ha, fun b hb ↦ hD.unique (hHi.mp hb) ha⟩
  have hHv (e i m : ℕ) : ZFSet.pair (s i) (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m))
      (apply (H e) (ZFSet.pair (zfNat i) (zfNat m)))) ∈ D :=
    hHi.mp (pair_apply_mem (isFunction_of_isFunc (hHf e))
      ((dom_eq_of_isFunc (hHf e)).symm ▸ pair_nat))
  obtain ⟨i, hfree⟩ := hg.avoid_all (c := c) (g := H) (fun e _ ↦ hHN e)
    fun e _ ↦ ⟨hHf e, fun i m ↦ hD.small (hHv e i m)⟩
  have hsN : s i ∈ N := by
    obtain ⟨t, htN, ht⟩ := hm.pick (hm.section_mem hPN hFN (elemSubmodel_omega_subset hm.mem
      hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩ (zfNat_mem_omega i)))
      ⟨s i, ZFSet.mem_sep.mpr ⟨hsP i, hsF i⟩⟩
    rwa [show s i = t from apply_eq_of_mem (isFunction_of_isFunc hFf) (ZFSet.mem_sep.mp ht).2]
  obtain ⟨q, hq, hqd⟩ := h θ hm.mem hm.regular hm.large hpow N hm.elem hPN hLN (s i) (hsP i) hsN
  have hgen : IsNGenericIn M.carrier Q N q := ⟨hq.mem_left, fun E hE hs hd v hv ↦ by
    obtain ⟨d, hd, hdN, hqd⟩ := hqd E hE hs hd
    exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdN⟩, v, hv.mem_left, .refl hv.mem_left, hv.trans hqd⟩⟩
  refine ⟨q, hq.trans ((hsr i).trans (hi.below i)), hgen, fun G hG hqG ↦
    ⟨good_of_totallyProper h hm hpow hPN hLN ho hTN hg hAN hBN hgen hG hqG,
      fun e he m hmn p hpG a ha ↦ ?_⟩⟩
  obtain ⟨t, -, htp, htq⟩ := hG.directed hpG hqG
  obtain rfl := hD.unique (hD.down htp ha) (hD.down (htq.trans hq) (hHv e i m))
  rcases Nat.lt_or_ge m i with him | him
  · rw [hD.unique (hHv e i m) (hD.down (hsr i) (hi.decides i e he m him))]
    exact hf e he m hmn
  · exact hfree e he i le_rfl m him

/-- The poset with another largest condition. -/
private def withOne (Q : ForcingPoset M.carrier) (o : ZFSet.{u}) (ho : o ∈ Q.P)
    (h : ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le) : ForcingPoset M.carrier :=
  { Q with one := o, one_mem := trans Q.P_mem ho, one_mem_P := ho, le_one := h }

/-- **Totally proper posets have the one-step property for a given parameter**, if each submodel
with this parameter contains the sets of all sequences of tests. -/
theorem oneStep_of_powersets {z : ZFSet.{u}} (h : TotallyProper M.carrier Q)
    (hT : T.IsIn M.carrier) (hz : ∀ θ N, Model M.carrier θ N → z ∈ N → T.Mem N →
      powersetIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) T.A) ∈ N ∧
        powersetIn M.carrier (ZFSet.prod ZFSet.omega T.B) ∈ N) : OneStep M T Q z := by
  intro θ N D r g c n hθ hθr hθ1 hpow hN hPN hLN hzN hTN hg hDN hD hrN _ hi hf
  have hm : Model M.carrier θ N := ⟨hθ, hθr, hθ1, hN⟩
  obtain ⟨hAN, hBN⟩ := hz θ N hm hzN hTN
  obtain ⟨o, ho, hoN⟩ : ∃ o ∈ ZFSet.sep (fun o ↦ ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le) Q.P, o ∈ N := by
    obtain ⟨o, h1, h2⟩ := hm.pick (hm.sep hPN (P := fun o ↦ ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le)
      (R := fun ρ ↦ ∀ p ∈ ρ 1, ZFSet.pair p (ρ 0) ∈ ρ 2)
      (PureDelta0.ball 1 (PureDelta0.pair_mem 0 1 3)) [Q.P, Q.le] (by simp [hPN, hLN])
      fun _ _ ↦ Iff.rfl) ⟨Q.one, ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Q.le_one⟩⟩
    exact ⟨o, h2, h1⟩
  obtain ⟨hoP, ho⟩ := ZFSet.mem_sep.mp ho
  let Q' := withOne Q o hoP ho
  obtain ⟨q, hq, hqg, hk⟩ := step (Q := Q') h hT hm hpow hPN hLN hoN hAN hBN hTN hg hDN
    ⟨hD.sub, hD.down, hD.unique, hD.small, hD.dense⟩ hrN
    ⟨hi.func, hi.below, hi.double, hi.decides⟩ hf
  refine ⟨q, hq, hqg, fun G hG hqG ↦ ?_⟩
  have hG' : IsGeneric Q' G := ⟨⟨hG.subset,
    hG.upward hG.one_mem hoP (ho _ Q.one_mem_P), hG.upward, hG.directed⟩, hG.meets_dense⟩
  have he : genericSubmodel Q' N G = genericSubmodel Q N G := ZFSet.ext fun x ↦
    (mem_genericSubmodel_iff Q' hG'.one_mem).trans (mem_genericSubmodel_iff Q hG.one_mem).symm
  exact he ▸ hk G hG' hqG

/-- Totally proper posets have the one-step property, if the parameter contains a set `H(l)` to
which the sets of tests belong. -/
theorem oneStep_pair_of_totallyProper (h : TotallyProper M.carrier Q) (hT : T.IsIn M.carrier)
    (hl : l ∈ M.carrier) (hr : IsRegularCardinalIn M.carrier l) (h1 : aleph1In M.carrier ∈ l)
    (hA : T.A ∈ heredCardLtIn M.carrier l) (hB : T.B ∈ heredCardLtIn M.carrier l) :
    OneStep M T Q (ZFSet.pair z₀ (heredCardLtIn M.carrier l)) := by
  refine oneStep_of_powersets h hT fun θ N hm hz hTN ↦ ?_
  have hH := (elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hz).2
  have hω : ZFSet.omega.{u} ∈ N :=
    elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hTN.A⟩
  have hωl : ZFSet.omega ∈ l := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hωH : ZFSet.omega ∈ heredCardLtIn M.carrier l :=
    omega_mem_heredCardLtIn hl hr.1 hωl
  have hwH := prod_mem_heredCardLtIn hl hr hωl hωH hωH
  exact ⟨powerset_mem hm hl hr hH (prod_in hm (prod_in hm hω hω) hTN.A)
    (prod_mem_heredCardLtIn hl hr hωl hwH hA), powerset_mem hm hl hr hH (prod_in hm hω hTN.B)
    (prod_mem_heredCardLtIn hl hr hωl hωH hB)⟩

end TopologyByExample.Forcing.RandomGuess
