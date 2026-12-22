/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Tree
public import TopologyByExample.Forcing.MeasuredModel.Ground
public import TopologyByExample.Forcing.RandomGuess.Rates
public import TopologyByExample.Forcing.RandomGuess.TotallyProper
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.PartitionTight.OneStep
import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.RandomGuess.TablesInModel
import all TopologyByExample.Forcing.RandomGuess.TotallyProper
import all TopologyByExample.Forcing.RandomGuess.TotallyProperParam

/-!
# The one-step property of totally proper posets for a set of rates

Totally proper posets have the one-step property for each set of rates, where the submodels are
only assumed to contain a set `H(l)` to which the sets of tests belong. The proof is that for one
rate: the values which are decided by a sequence of conditions form one double sequence for each
row of the table of names, and this double sequence has the rate of the row. Souslin trees and the
trivial poset are examples.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SuppliedRates

open TransitiveModel PPointLimit PartitionForcing PartitionTight RowHitting NoNewReals RandomGuess
open BoundedQSet

variable {T : TestSystem.{u}} {M : CTM.{u}} {Q : ForcingPoset M.carrier}
  {R θ N z₀ l : ZFSet.{u}}

/-- Finitely many double sequences with rates are free from the diagonal on at almost all rows. -/
private theorem avoid_all (h : GoodR T R N) {c : ℕ} {g : ℕ → ZFSet.{u}} (hg : ∀ e, g e ∈ N)
    (hf : ∀ e, ZFSet.IsFunc grid T.A (g e)) (hd : ∀ e : ℕ, ∃ ρ ∈ R, ∀ i m : ℕ,
      ZFSet.pair (zfNat m) (apply (g e) (ZFSet.pair (zfNat i) (zfNat m))) ∈ ρ) :
    ∃ l : ℕ, ∀ e < c, ∀ i ≥ l, T.Free (g e) i i := by
  induction c with
  | zero => exact ⟨0, fun _ h ↦ by omega⟩
  | succ c ih =>
    obtain ⟨l, hl⟩ := ih
    obtain ⟨ρ, hρ, h1⟩ := hd c
    obtain ⟨m, hm⟩ := h.avoid ρ hρ _ (hg c) (hf c) h1
    refine ⟨max l m, fun e he i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp he with he | rfl
    · exact hl e he i (le_trans (le_max_left _ _) hi)
    · exact hm i (le_trans (le_max_right _ _) hi)

/-- A good submodel stays good in the extension by a totally proper poset. -/
theorem goodR_of_totallyProper {q : ZFSet.{u}} (h : TotallyProper M.carrier Q)
    (hm : Model M.carrier θ N) (hp : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ)
    (hP : Q.P ∈ N) (hL : Q.le ∈ N) (ho : Q.one ∈ N) (hT : T.Mem N) (hg : GoodR T R N)
    (hA : powersetIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) T.A) ∈ N)
    (hB : powersetIn M.carrier (ZFSet.prod ZFSet.omega T.B) ∈ N)
    (hq : IsNGenericIn M.carrier Q N q) {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (hqG : q ∈ G) :
    GoodR T R (genericSubmodel Q N G) := by
  have : TransitiveModel (M.extend Q hG).carrier := (M.extend Q hG).model
  have hc : IsCountableIn (M.extend Q hG).carrier (ZFSet.prod ZFSet.omega ZFSet.omega.{u}) :=
    isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega
  refine ⟨fun ρ hρ g hgN hf hd ↦ hg.avoid ρ hρ g ?_ hf hd, fun t htN hs ↦ hg.catch_ t ?_ hs,
    fun x hx ↦ ?_⟩
  · exact func_mem h hm hp hP hL ho (prod_mem omega_mem omega_mem) hA (hm.trans hT.A) hq hG hqG hc
      hgN hf
  · exact func_mem h hm hp hP hL ho omega_mem hB (hm.trans hT.B) hq hG hqG isCountableIn_omega
      htN hs.func
  rw [← hg.trace x hx]
  constructor
  · intro hxN
    obtain ⟨τ, hτ, hn, rfl⟩ := (mem_genericSubmodel_iff Q hG.one_mem).mp hxN
    exact genericSubmodel_val_mem_ground M Q hm.mem hm.regular hm.omega hp hm.elem hP hL ho hT.X hτ
      hn hq hG hqG hx
  · exact fun hxN ↦ (mem_genericSubmodel_iff Q hG.one_mem).mpr
      ⟨_, hm.check_mem ho hxN, isName_check Q.one_mem_P _, val_check hG.one_mem x⟩

/-- The one-step property for submodels which contain the given largest condition of the poset and
the sets of sequences of tests. -/
private theorem step (h : TotallyProper M.carrier Q) (hT : T.IsIn M.carrier)
    {W D r g : ZFSet.{u}} {c : ℕ} {n : ℕ → ℕ} (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ) (hPN : Q.P ∈ N) (hLN : Q.le ∈ N)
    (ho : Q.one ∈ N)
    (hAN : powersetIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) T.A) ∈ N)
    (hBN : powersetIn M.carrier (ZFSet.prod ZFSet.omega T.B) ∈ N) (hTN : T.Mem N) (hg : GoodR T R N)
    (hDN : D ∈ N) (hDW : Table Q grid T.A W D) (hW : Rated R W) (hrN : r ∈ N)
    (hi : InterpretsR T R Q D c r g)
    (hf : ∀ e < c, T.Free g e (n e)) :
    ∃ q, Q.Le q (apply r (zfNat 0)) ∧ IsNGenericIn M.carrier Q N q ∧
      KeepsAtR M T R Q N D c n q := by
  have hP := Q.P_mem
  have hle := Q.le_mem
  let T' : TestSystem.{u} := { T with W := ZFSet.prod ZFSet.omega T.A }
  have hD : NameTable T' Q D := by
    refine ⟨hDW.sub, hDW.down, hDW.unique, fun {p a e m} hp ↦ ?_, fun p hp e m ↦
      hDW.dense p hp _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩)⟩
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, (hDW.mem hp).2.2⟩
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
        obtain ⟨s, hs, hd⟩ := exists_complete (T := T') h hA hDM hD (hr' i)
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
  obtain ⟨i, hfree⟩ := avoid_all hg (c := c) (g := H) hHN hHf fun e ↦ by
    obtain ⟨ρ, hρ, h1⟩ := hW _ (zfNat_mem_omega e)
    exact ⟨ρ, hρ, fun i m ↦ h1 _ _ (hDW.small (hHv e i m))⟩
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
    ⟨goodR_of_totallyProper h hm hpow hPN hLN ho hTN hg hAN hBN hgen hG hqG,
      fun e he m hmn p hpG a ha ↦ ?_⟩⟩
  obtain ⟨t, -, htp, htq⟩ := hG.directed hpG hqG
  obtain rfl := hD.unique (hD.down htp ha) (hD.down (htq.trans hq) (hHv e i m))
  rcases Nat.lt_or_ge m i with him | him
  · rw [hD.unique (hHv e i m) (hD.down (hsr i) (hi.decides i e he m him))]
    exact hf e he m hmn
  · exact hfree e he i le_rfl m him

/-- **Totally proper posets have the one-step property for a given parameter**, if each submodel
with this parameter contains the sets of all sequences of tests. -/
theorem oneStepR_of_powersets {z : ZFSet.{u}} (h : TotallyProper M.carrier Q)
    (hT : T.IsIn M.carrier) (hz : ∀ θ N, Model M.carrier θ N → z ∈ N → T.Mem N →
      powersetIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) T.A) ∈ N ∧
        powersetIn M.carrier (ZFSet.prod ZFSet.omega T.B) ∈ N) : OneStepR M T R Q z := by
  intro θ N W D r g c n hθ hθr hθ1 hpow hN hPN hLN hzN hTN _ hg hDN _ hD hW hrN _ hi hf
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
    ⟨hD.sub, hD.down, hD.unique, hD.small, hD.dense⟩ hW hrN
    ⟨hi.func, hi.below, hi.value, hi.rate, hi.decides⟩ hf
  refine ⟨q, hq, hqg, fun G hG hqG ↦ ?_⟩
  have hG' : IsGeneric Q' G := ⟨⟨hG.subset,
    hG.upward hG.one_mem hoP (ho _ Q.one_mem_P), hG.upward, hG.directed⟩, hG.meets_dense⟩
  have he : genericSubmodel Q' N G = genericSubmodel Q N G := ZFSet.ext fun x ↦
    (mem_genericSubmodel_iff Q' hG'.one_mem).trans (mem_genericSubmodel_iff Q hG.one_mem).symm
  exact he ▸ hk G hG' hqG

/-- Totally proper posets have the one-step property, if the parameter contains a set `H(l)` to
which the sets of tests belong. -/
theorem oneStepR_pair_of_totallyProper (h : TotallyProper M.carrier Q) (hT : T.IsIn M.carrier)
    (hl : l ∈ M.carrier) (hr : IsRegularCardinalIn M.carrier l) (h1 : aleph1In M.carrier ∈ l)
    (hA : T.A ∈ heredCardLtIn M.carrier l) (hB : T.B ∈ heredCardLtIn M.carrier l) :
    OneStepR M T R Q (ZFSet.pair z₀ (heredCardLtIn M.carrier l)) := by
  refine oneStepR_of_powersets h hT fun θ N hm hz hTN ↦ ?_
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

/-- Forcing with a Souslin tree has the one-step property for each set of rates. -/
theorem oneStepR_pair_souslinTree {t : ZFSet.{u}} (ht : t ∈ M.carrier)
    (hS : IsBinarySouslinTreeIn M.carrier t) (hT : T.IsIn M.carrier) (hl : l ∈ M.carrier)
    (hr : IsRegularCardinalIn M.carrier l) (h1 : aleph1In M.carrier ∈ l)
    (hA : T.A ∈ heredCardLtIn M.carrier l) (hB : T.B ∈ heredCardLtIn M.carrier l) :
    OneStepR M T R (b3SouslinTreePoset t ht hS) (ZFSet.pair z₀ (heredCardLtIn M.carrier l)) :=
  oneStepR_pair_of_totallyProper (PartitionQSet.totallyProper_souslinTree ht hS) hT hl hr h1 hA hB

/-- The trivial poset has the one-step property for each set of rates. -/
theorem oneStepR_pair_onePoset (hT : T.IsIn M.carrier) (hl : l ∈ M.carrier)
    (hr : IsRegularCardinalIn M.carrier l) (h1 : aleph1In M.carrier ∈ l)
    (hA : T.A ∈ heredCardLtIn M.carrier l) (hB : T.B ∈ heredCardLtIn M.carrier l) :
    OneStepR M T R (onePoset M.carrier) (ZFSet.pair z₀ (heredCardLtIn M.carrier l)) := by
  refine oneStepR_pair_of_totallyProper ?_ hT hl hr h1 hA hB
  intro θ _ _ _ _ K _ _ _ t ht htK
  refine ⟨t, (onePoset M.carrier).le_refl t ht, fun D hD hs hd ↦ ?_⟩
  obtain ⟨d, hdD, hdt⟩ := hd t ht
  obtain rfl : d = t := (ZFSet.mem_singleton.mp (hs hdD)).trans (ZFSet.mem_singleton.mp ht).symm
  exact ⟨d, hdD, htK, hdt⟩

/-- The sets of tests with values have hereditarily small size. -/
theorem baseSystem_mem_hered {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {U : ZFSet.{u} → Set ℕ} {δ : ZFSet.{u}} (hA : (MeasuredModel.baseSystem V U δ).A ∈ W)
    (hl : l ∈ W) (hr : IsRegularCardinalIn W l) (h1 : aleph1In W ∈ l) :
    (MeasuredModel.baseSystem V U δ).A ∈ heredCardLtIn W l ∧
      (MeasuredModel.baseSystem V U δ).B ∈ heredCardLtIn W l := by
  have hωl : ZFSet.omega ∈ l := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hω := omega_mem_heredCardLtIn hl hr.1 hωl
  exact ⟨subset_mem_heredCardLtIn_of_mem hl hr.1 hA hω (natSet_subset _),
    subset_mem_heredCardLtIn_of_mem hl hr.1 (empty_mem W) hω (ZFSet.empty_subset _)⟩

end TopologyByExample.Forcing.SuppliedRates
