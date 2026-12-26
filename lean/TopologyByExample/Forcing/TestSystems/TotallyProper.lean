/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Tree
public import TopologyByExample.Forcing.NoNewReals.Induct
public import TopologyByExample.Forcing.RandomGuess.Selection
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.PartitionTight.OneStep
import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.RandomGuess.Names
import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.TestSystems.Submodels

/-!
# Totally proper posets have the one-step property

A totally proper poset adds no new sequences, so a good submodel stays good. To keep the promises
for finitely many interpreted names, choose below each condition of the interpretation one which
decides the names completely. The values which are not already given by the interpretation form a
double sequence for each name, which has the rate of the row of the name. So almost all of these
conditions keep the promises.

The submodels are only assumed to contain the sets of all sequences of tests. This holds if they
contain a set `H(l)` to which the sets of tests belong. Souslin trees are examples. For posets with
a single condition no assumption on the submodels is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionForcing PartitionTight RowHitting NoNewReals

/-! ### Posets with a single condition -/

section Trivial

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V} {T : TestSystem.{u}}
  {θ N C H I R W : ZFSet.{u}}

/-- A table for a trivial poset is a function. -/
private theorem exists_func (hm : Model V θ N) (hP : ∀ p ∈ P.P, p = P.one) (ho : P.one ∈ N)
    (hI : I ∈ N) (hC : C ∈ N) (hH : H ∈ N) (hT : Table P I C W H) :
    ∃ f ∈ N, ZFSet.IsFunc I C f ∧
      ∀ x ∈ I, ∀ a, ZFSet.pair P.one (ZFSet.pair x a) ∈ H ↔ a = apply f x := by
  have hne : ∃ a, a ∈ N := ⟨_, ho⟩
  let f := ZFSet.sep (fun y ↦ ZFSet.pair P.one y ∈ H) (ZFSet.prod I C)
  have hf {x a : ZFSet.{u}} : ZFSet.pair x a ∈ f ↔ ZFSet.pair P.one (ZFSet.pair x a) ∈ H := by
    rw [ZFSet.mem_sep, and_iff_right_iff_imp]
    exact fun h ↦ ZFSet.pair_mem_prod.mpr (hT.mem h).2
  have hfun : ZFSet.IsFunc I C f := by
    refine ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩
    obtain ⟨q, a, hq, ha⟩ := hT.dense _ P.one_mem_P x hx
    obtain rfl := hP q hq.mem_left
    exact ⟨a, hf.mpr ha, fun b hb ↦ hT.unique (hf.mp hb) ha⟩
  refine ⟨f, sep_mem_model hm (prod_in hm hI hC) (by bdef hne), hfun, fun x hx a ↦ ?_⟩
  rw [← hf]
  have hfn := isFunction_of_isFunc hfun
  refine ⟨fun h ↦ (apply_eq_of_mem hfn h).symm, ?_⟩
  rintro rfl
  exact pair_apply_mem hfn ((dom_eq_of_isFunc hfun).symm ▸ hx)

/-- For a trivial poset the condition is good if the submodel is good. -/
theorem goodAt_trivial (hm : Model V θ N) (hP : ∀ p ∈ P.P, p = P.one) (hPN : Has N P)
    (ho : P.one ∈ N) (hT : T.Mem N) (hG : GoodR T R N) : GoodAt T R P N P.one := by
  have hω := omega_in hm hPN
  have hg := grid_in hm hPN
  refine ⟨fun ρ hρ H hH ht u hu ↦ ?_, fun t ht hT' u hu k ↦ ?_⟩
  · obtain ⟨f, hf, hfun, hv⟩ := exists_func hm hP ho hg hT.A hH ht
    have hp (i m : ℕ) : ZFSet.pair (zfNat.{u} i) (zfNat m) ∈ grid :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩
    obtain ⟨k, hk⟩ := hG.avoid ρ hρ f hf hfun fun i m ↦
      (mem_wide.mp (ht.small ((hv _ (hp i m) _).mpr rfl))).2.2.2
    refine ⟨u, .refl hu.mem_left, k, fun i hi m hm w hw a ha ↦ ?_⟩
    obtain rfl := hP w hw.mem_left
    obtain rfl := (hv _ (hp i m) _).mp ha
    exact hk i hi m hm
  · obtain ⟨f, hf, hfun, hv⟩ := exists_func hm hP ho hω hT.B ht hT'
    obtain ⟨n, hn, h⟩ := hG.catch_ f hf ⟨hfun, fun n ↦
      hT'.small ((hv _ (zfNat_mem_omega n) _).mpr rfl)⟩ k
    obtain rfl := hP u hu.mem_left
    exact ⟨_, .refl hu.mem_left, n, hn, _, h, (hv _ (zfNat_mem_omega n) _).mpr rfl⟩

/-- **The one-step property for posets with a single condition.** -/
theorem oneStepR_of_trivial {M : CTM.{u}} {Q : ForcingPoset M.carrier} (hQ : ∀ p ∈ Q.P, p = Q.one)
    (hT : T.IsIn M.carrier) (z : ZFSet.{u}) : OneStepR M T R Q z := by
  intro θ N W D r g c n hθ hreg h1 hpow hN hPc hPo _ hTN hRN hg _ _ hD _ _ _ hi hf
  have hm : Model M.carrier θ N := ⟨hθ, hreg, h1, hN⟩
  have hPN : Has N Q := ⟨hPc, hPo⟩
  have h1P := Q.one_mem_P
  have hall {p q : ZFSet.{u}} (hp : p ∈ Q.P) (hq : q ∈ Q.P) : Q.Le p q := by
    rw [hQ p hp, hQ q hq]
    exact .refl h1P
  have h1N : Q.one ∈ N := by
    obtain ⟨o, hoN, ho⟩ := hm.pick hPc ⟨_, h1P⟩
    exact hQ o ho ▸ hoN
  have hgen : IsNGenericIn M.carrier Q N Q.one := by
    refine ⟨h1P, fun d _ hds hdd p hp ↦ ?_⟩
    obtain ⟨a, ha, -⟩ := hdd _ h1P
    exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, hQ a (hds ha) ▸ h1N⟩, p, hp.mem_left, .refl hp.mem_left,
      hall hp.mem_left (hds ha)⟩
  have hr0 (i : ℕ) : apply r (zfNat i) ∈ Q.P := apply_mem_codomain hi.func (zfNat_mem_omega i)
  refine ⟨Q.one, hall h1P (hr0 0), hgen, fun G hG hqG ↦ ⟨goodR_of_goodAt hm hpow hPN hTN hT hRN
    hg.trace hgen (goodAt_trivial hm hQ hPN h1N hTN hg) hG hqG, fun e he m hmn p hp a ha ↦ ?_⟩⟩
  have h2 := hi.decides (m + 1) e he m (Nat.lt_succ_self m)
  rw [hQ _ (hr0 _)] at h2
  rw [hQ p (hG.subset hp)] at ha
  rw [hD.unique ha h2]
  exact hf e he m hmn

end Trivial

/-! ### Totally proper posets -/

variable {T : TestSystem.{u}} {M : CTM.{u}} {Q : ForcingPoset M.carrier}
  {R θ N A W D : ZFSet.{u}}

theorem pair_nat {i m : ℕ} :
    ZFSet.pair (zfNat.{u} i) (zfNat m) ∈ ZFSet.prod ZFSet.omega ZFSet.omega :=
  ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩

/-- Totally proper posets have master conditions. -/
theorem hasMasters_of_totallyProper (h : TotallyProper M.carrier Q) : HasMasters Q := by
  intro q hq l hl
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier)
    (xs := Q.P :: Q.le :: q :: powersetIn M.carrier Q.P :: l) (by
      simp only [List.mem_cons]
      rintro x (rfl | rfl | rfl | rfl | hx)
      exacts [Q.P_mem, Q.le_mem, trans Q.P_mem hq, powersetIn_mem Q.P_mem, hl x hx])
  obtain ⟨r, hr, hd⟩ := h θ hm.mem hm.regular hm.large (hm.elem.2.2.1 (hN _ (by simp)))
    N hm.elem (hN _ (by simp)) (hN _ (by simp)) q hq (hN _ (by simp))
  refine ⟨θ, N, hm, fun x hx ↦ hN x (by simp [hx]), r, hr, fun D hD hs hden ↦ ?_⟩
  obtain ⟨d, hd, -, hrd⟩ := hd D hD hs hden
  exact ⟨d, hd, hrd⟩

/-- A function in the extended submodel belongs to the submodel if its domain is countable and the
set of all such functions belongs to the submodel. -/
theorem func_mem {θ q A X f : ZFSet.{u}} (h : TotallyProper M.carrier Q)
    (hm : Model M.carrier θ N) (hp : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ)
    (hQ : Has N Q) (hX : X ∈ M.carrier)
    (hA : powersetIn M.carrier (ZFSet.prod X A) ∈ N) (hAM : A ∈ M.carrier)
    (hq : IsNGenericIn M.carrier Q N q) {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (hqG : q ∈ G)
    (hXc : IsCountableIn (M.extend Q hG).carrier X)
    (hf : f ∈ genericSubmodel Q N G) (hfn : ZFSet.IsFunc X A f) : f ∈ N := by
  obtain ⟨τ, hτ, hn, rfl⟩ := (mem_genericSubmodel_iff Q hG.one_mem).mp hf
  have : TransitiveModel (M.extend Q hG).carrier := (M.extend Q hG).model
  have hXA := prod_mem hX hAM
  have he : val G τ ∈ (M.extend Q hG).carrier := ⟨τ, hm.trans hτ, hn, rfl⟩
  have hs : ∀ x ∈ M.carrier, x ∈ (M.extend Q hG).carrier := fun _ hx ↦
    subset_genericExtension Q hG.one_mem hx
  have hr := countable_ran_of_isFunction he (isFunction_of_isFunc hfn)
    ((dom_eq_of_isFunc hfn).symm ▸ hXc)
  refine (mem_genericSubmodel_iff_mem hm hp hQ hq hG hqG hA
    ((mem_powersetIn hXA).mpr ⟨?_, hfn.1⟩)).mp hf
  refine (hasMasters_of_totallyProper h).noNew G hG _ hXA _ he hfn.1
    (isCountableIn_of_subset he (prod_mem (hs _ hX) (ran_mem he)) (fun z hz ↦ ?_)
      (isCountableIn_prod (hs _ hX) (ran_mem he) hXc hr))
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩

/-- The sequence `F` has its `i`-th term below that of `r`, and all its terms decide all values. -/
@[expose] def Completes (P le A D r F : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc ZFSet.omega P F ∧ ∀ i ∈ ZFSet.omega, ∀ s ∈ P, ZFSet.pair i s ∈ F →
    (∀ t ∈ P, ZFSet.pair i t ∈ r → ZFSet.pair s t ∈ le) ∧
    ∀ x ∈ grid, ∃ a ∈ A, ZFSet.pair s (ZFSet.pair x a) ∈ D

/-- Below each condition there is one which decides all values of a table. -/
theorem exists_complete (h : TotallyProper M.carrier Q) (hA : A ∈ M.carrier)
    (hDM : D ∈ M.carrier) (hD : Table Q grid A W D) {p : ZFSet.{u}} (hp : p ∈ Q.P) :
    ∃ s, Q.Le s p ∧ ∀ x ∈ grid, ∃ a ∈ A, ZFSet.pair s (ZFSet.pair x a) ∈ D := by
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier)
    (xs := [Q.P, Q.le, p, powersetIn M.carrier Q.P, D, A, grid]) (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro x (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [Q.P_mem, Q.le_mem, trans Q.P_mem hp, powersetIn_mem Q.P_mem, hDM, hA,
        prod_mem omega_mem omega_mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hN
  obtain ⟨hP, hL, hpN, hpow, hDN, hAN, hw⟩ := hN
  obtain ⟨s, hs, hd⟩ := h θ hm.mem hm.regular hm.large (hm.elem.2.2.1 hpow) N hm.elem hP hL p hp hpN
  refine ⟨s, hs, fun x hx ↦ ?_⟩
  have hxN := elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hw
    (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega) hx
  obtain ⟨d, hd, -, hsd⟩ := hd
    (ZFSet.sep (fun t ↦ ∃ a ∈ A, ZFSet.pair t (ZFSet.pair x a) ∈ D) Q.P)
    (hm.sep hP (R := fun ρ ↦ ∃ a ∈ ρ 1, ZFSet.pair (ρ 0) (ZFSet.pair (ρ 2) a) ∈ ρ 3)
      (.bex 1 (pair_pair_mem 1 3 0 4))
      [A, x, D] (by simp [hAN, hxN, hDN]) fun _ _ ↦ Iff.rfl) ZFSet.sep_subset fun q hq ↦ by
      obtain ⟨t, a, ht, ha⟩ := hD.dense q hq x hx
      exact ⟨t, ZFSet.mem_sep.mpr ⟨ht.mem_left, a, (hD.mem ha).2.2, ha⟩, ht⟩
  obtain ⟨a, ha, had⟩ := (ZFSet.mem_sep.mp hd).2
  exact ⟨a, ha, hD.down hsd had⟩

/-- A good submodel stays good in the extension by a totally proper poset. -/
theorem goodR_of_totallyProper {q : ZFSet.{u}} (h : TotallyProper M.carrier Q)
    (hm : Model M.carrier θ N) (hp : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ)
    (hQ : Has N Q) (hT : T.Mem N) (hg : GoodR T R N)
    (hA : powersetIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) T.A) ∈ N)
    (hB : powersetIn M.carrier (ZFSet.prod ZFSet.omega T.B) ∈ N)
    (hq : IsNGenericIn M.carrier Q N q) {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (hqG : q ∈ G) :
    GoodR T R (genericSubmodel Q N G) := by
  have : TransitiveModel (M.extend Q hG).carrier := (M.extend Q hG).model
  have hc : IsCountableIn (M.extend Q hG).carrier (ZFSet.prod ZFSet.omega ZFSet.omega.{u}) :=
    isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega
  refine ⟨fun ρ hρ g hgN hf hd ↦ hg.avoid ρ hρ g ?_ hf hd, fun t htN hs ↦ hg.catch_ t ?_ hs,
    fun x hx ↦ ?_⟩
  · exact func_mem h hm hp hQ (prod_mem omega_mem omega_mem) hA (hm.trans hT.A) hq hG hqG hc
      hgN hf
  · exact func_mem h hm hp hQ omega_mem hB (hm.trans hT.B) hq hG hqG isCountableIn_omega
      htN hs.func
  · rw [← hg.trace x hx, mem_genericSubmodel_iff_mem hm hp hQ hq hG hqG hT.X hx]

/-- **Totally proper posets have the one-step property for a given parameter**, if each submodel
with this parameter contains the sets of all sequences of tests. -/
theorem oneStepR_of_powersets {z : ZFSet.{u}} (h : TotallyProper M.carrier Q)
    (hT : T.IsIn M.carrier) (hz : ∀ θ N, Model M.carrier θ N → z ∈ N → T.Mem N →
      powersetIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) T.A) ∈ N ∧
        powersetIn M.carrier (ZFSet.prod ZFSet.omega T.B) ∈ N) : OneStepR M T R Q z := by
  intro θ N W D r g c n hθ hθr hθ1 hpow hN hPN hLN hzN hTN _ hg hDN _ hD hW hrN _ hi hf
  have hm : Model M.carrier θ N := ⟨hθ, hθr, hθ1, hN⟩
  obtain ⟨hAN, hBN⟩ := hz θ N hm hzN hTN
  have hP := Q.P_mem
  have hle := Q.le_mem
  have hA := hT.A
  have hne : ∃ x, x ∈ N := ⟨_, hPN⟩
  have hTA := hTN.A
  have hDM := hm.trans hDN
  have hrM := hm.trans hrN
  have hω : ZFSet.omega.{u} ∈ N :=
    elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
  have hw : grid ∈ N := prod_in hm hω hω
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
          ∀ x ∈ grid, ∃ a ∈ T.A, ZFSet.pair s (ZFSet.pair x a) ∈ D) omega_mem hP (by zfdef)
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
      ∃ x ∈ grid, ∃ w ∈ grid, x = ZFSet.pair i m ∧ w = ZFSet.pair (zfNat e) m ∧ y = ZFSet.pair x a ∧
        ZFSet.pair i s ∈ F ∧ ZFSet.pair s (ZFSet.pair w a) ∈ D) (ZFSet.prod grid T.A)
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
  have hHf (e : ℕ) : ZFSet.IsFunc grid T.A (H e) := by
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
  obtain ⟨i, hfree⟩ := hg.avoid_all (c := c) (g := H) (fun e _ ↦ hHN e) (fun e _ ↦ hHf e)
    fun e _ ↦ by
    obtain ⟨ρ, hρ, h1⟩ := hW _ (zfNat_mem_omega e)
    exact ⟨ρ, hρ, fun i m ↦ h1 _ _ (hD.small (hHv e i m))⟩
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
    ⟨goodR_of_totallyProper h hm hpow ⟨hPN, hLN⟩ hTN hg hAN hBN hgen hG hqG,
      fun e he m hmn p hpG a ha ↦ ?_⟩⟩
  obtain ⟨t, -, htp, htq⟩ := hG.directed hpG hqG
  obtain rfl := hD.unique (hD.down htp ha) (hD.down (htq.trans hq) (hHv e i m))
  rcases Nat.lt_or_ge m i with him | him
  · rw [hD.unique (hHv e i m) (hD.down (hsr i) (hi.decides i e he m him))]
    exact hf e he m hmn
  · exact hfree e he i le_rfl m him

/-- Totally proper posets have the one-step property for each system, for a suitable parameter. -/
theorem oneStep_of_totallyProper (h : TotallyProper M.carrier Q) (hT : T.IsIn M.carrier) :
    ∃ z ∈ M.carrier, OneStep M T Q z := by
  obtain ⟨z, hz, hzN⟩ := exists_pack (V := M.carrier) (xs := [powersetIn M.carrier (ZFSet.prod
    grid T.A), powersetIn M.carrier (ZFSet.prod ZFSet.omega T.B)]) (by
      simp [powersetIn_mem (prod_mem (prod_mem omega_mem omega_mem) hT.A),
        powersetIn_mem (prod_mem omega_mem hT.B)])
  refine ⟨z, hz, oneStepR_of_powersets h hT fun θ N hm hz' _ ↦ ?_⟩
  have := hzN θ N hm hz'
  exact ⟨this _ (by simp), this _ (by simp)⟩

end TopologyByExample.Forcing.RandomGuess

namespace TopologyByExample.Forcing.SuppliedRates

open TransitiveModel RowHitting RandomGuess BoundedQSet

variable {T : TestSystem.{u}} {M : CTM.{u}} {Q : ForcingPoset M.carrier} {R z₀ l : ZFSet.{u}}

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

end TopologyByExample.Forcing.SuppliedRates
