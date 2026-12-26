/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Induct
public import TopologyByExample.Forcing.RandomGuess.Basic
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Slalom

/-!
# Totally proper posets have the one-step property

A totally proper poset adds no new sequences, so a good submodel stays good. To keep the promises
for finitely many interpreted names, choose below each condition of the interpretation one which
decides the names completely. The values which are not already given by the interpretation form a
double sequence for each name. So almost all of these conditions keep the promises.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionForcing RowHitting NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : TestSystem.{u}}

/-- One parameter for finitely many. -/
theorem exists_pack {xs : List ZFSet.{u}} (h : ∀ x ∈ xs, x ∈ V) :
    ∃ z ∈ V, ∀ θ N, Model V θ N → z ∈ N → ∀ x ∈ xs, x ∈ N := by
  induction xs with
  | nil => exact ⟨∅, empty_mem V, fun _ _ _ _ x hx ↦ (List.not_mem_nil hx).elim⟩
  | cons y ys ih =>
    obtain ⟨z, hz, hk⟩ := ih fun x hx ↦ h x (.tail _ hx)
    refine ⟨ZFSet.pair y z, pair_mem (h y (.head _)) hz, fun θ N hm hN x hx ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
    rcases List.mem_cons.mp hx with rfl | hx
    exacts [h₁, hk θ N hm h₂ x hx]

/-- Finitely many double sequences are free from the diagonal on at almost all rows. -/
theorem TestSystem.Good.avoid_all {N : ZFSet.{u}} (h : T.Good N) {c : ℕ} {g : ℕ → ZFSet.{u}}
    (hg : ∀ e < c, g e ∈ N) (hd : ∀ e < c, T.Double (g e)) :
    ∃ l : ℕ, ∀ e < c, ∀ i ≥ l, T.Free (g e) i i := by
  induction c with
  | zero => exact ⟨0, fun _ h ↦ by omega⟩
  | succ c ih =>
    obtain ⟨l, hl⟩ := ih (fun e he ↦ hg e (by omega)) (fun e he ↦ hd e (by omega))
    obtain ⟨m, hm⟩ := h.avoid _ (hg c (by omega)) (hd c (by omega))
    refine ⟨max l m, fun e he i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp he with he | rfl
    · exact hl e he i (le_trans (le_max_left _ _) hi)
    · exact hm i (le_trans (le_max_right _ _) hi)

private theorem pair_nat {i m : ℕ} :
    ZFSet.pair (zfNat.{u} i) (zfNat m) ∈ ZFSet.prod ZFSet.omega ZFSet.omega :=
  ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {N D r g : ZFSet.{u}} {c : ℕ}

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
private theorem func_mem {θ q A X f : ZFSet.{u}} (h : TotallyProper M.carrier Q)
    (hm : Model M.carrier θ N) (hp : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ)
    (hP : Q.P ∈ N) (hL : Q.le ∈ N) (ho : Q.one ∈ N) (hX : X ∈ M.carrier)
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
  refine genericSubmodel_val_mem_ground M Q hm.mem hm.regular hm.omega hp hm.elem hP hL ho hA hτ
    hn hq hG hqG ((mem_powersetIn hXA).mpr ⟨?_, hfn.1⟩)
  refine (hasMasters_of_totallyProper h).noNew G hG _ hXA _ he hfn.1
    (isCountableIn_of_subset he (prod_mem (hs _ hX) (ran_mem he)) (fun z hz ↦ ?_)
      (isCountableIn_prod (hs _ hX) (ran_mem he) hXc hr))
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩

/-- A good submodel stays good in the extension by a totally proper poset. -/
theorem good_of_totallyProper {θ q : ZFSet.{u}} (h : TotallyProper M.carrier Q)
    (hm : Model M.carrier θ N) (hp : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ)
    (hP : Q.P ∈ N) (hL : Q.le ∈ N) (ho : Q.one ∈ N) (hT : T.Mem N) (hg : T.Good N)
    (hA : powersetIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) T.A) ∈ N)
    (hB : powersetIn M.carrier (ZFSet.prod ZFSet.omega T.B) ∈ N)
    (hq : IsNGenericIn M.carrier Q N q) {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (hqG : q ∈ G) :
    T.Good (genericSubmodel Q N G) := by
  have : TransitiveModel (M.extend Q hG).carrier := (M.extend Q hG).model
  have hc : IsCountableIn (M.extend Q hG).carrier (ZFSet.prod ZFSet.omega ZFSet.omega.{u}) :=
    isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega
  refine ⟨fun g hgN hd ↦ hg.avoid g ?_ hd, fun t htN hs ↦ hg.catch_ t ?_ hs, fun x hx ↦ ?_⟩
  · exact func_mem h hm hp hP hL ho (prod_mem omega_mem omega_mem) hA (hm.trans hT.A) hq hG hqG hc
      hgN hd.func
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

/-- The pairs of natural numbers. -/
private abbrev ww : ZFSet.{u} := ZFSet.prod ZFSet.omega ZFSet.omega

/-- The sequence `F` has its `i`-th term below that of `r`, and all its terms decide all values. -/
private def Completes (P le A D r F : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc ZFSet.omega P F ∧ ∀ i ∈ ZFSet.omega, ∀ s ∈ P, ZFSet.pair i s ∈ F →
    (∀ t ∈ P, ZFSet.pair i t ∈ r → ZFSet.pair s t ∈ le) ∧
    ∀ x ∈ ww, ∃ a ∈ A, ZFSet.pair s (ZFSet.pair x a) ∈ D

/-- Below each condition there is one which decides all values of a table. -/
private theorem exists_complete (h : TotallyProper M.carrier Q) (hT : T.A ∈ M.carrier)
    (hDM : D ∈ M.carrier) (hD : NameTable T Q D) {p : ZFSet.{u}} (hp : p ∈ Q.P) :
    ∃ s, Q.Le s p ∧ ∀ x ∈ ww, ∃ a ∈ T.A, ZFSet.pair s (ZFSet.pair x a) ∈ D := by
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier)
    (xs := [Q.P, Q.le, p, powersetIn M.carrier Q.P, D, T.A, ww]) (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro x (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [Q.P_mem, Q.le_mem, trans Q.P_mem hp, powersetIn_mem Q.P_mem, hDM, hT,
        prod_mem omega_mem omega_mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hN
  obtain ⟨hP, hL, hpN, hpow, hDN, hA, hw⟩ := hN
  obtain ⟨s, hs, hd⟩ := h θ hm.mem hm.regular hm.large (hm.elem.2.2.1 hpow) N hm.elem hP hL p hp hpN
  refine ⟨s, hs, fun x hx ↦ ?_⟩
  have hxN := elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hw
    (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega) hx
  obtain ⟨d, hd, -, hsd⟩ := hd
    (ZFSet.sep (fun t ↦ ∃ a ∈ T.A, ZFSet.pair t (ZFSet.pair x a) ∈ D) Q.P)
    (hm.sep hP (R := fun ρ ↦ ∃ a ∈ ρ 1, ZFSet.pair (ρ 0) (ZFSet.pair (ρ 2) a) ∈ ρ 3)
      (.bex 1 (IndexedRows.pureDelta0_triple 1 3 0 4))
      [T.A, x, D] (by simp [hA, hxN, hDN]) fun _ _ ↦ Iff.rfl) ZFSet.sep_subset fun q hq ↦ by
      obtain ⟨e, he, m, hm', rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      obtain ⟨t, a, ht, ha⟩ := hD.dense q hq e m
      exact ⟨t, ZFSet.mem_sep.mpr ⟨ht.mem_left, a,
        (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hD.sub ha)).2).2, ha⟩, ht⟩
  obtain ⟨a, ha, had⟩ := (ZFSet.mem_sep.mp hd).2
  exact ⟨a, ha, hD.down hsd had⟩

/-- **Totally proper posets have the one-step property.** -/
theorem oneStep_of_totallyProper (h : TotallyProper M.carrier Q) (hT : T.IsIn M.carrier) :
    ∃ z ∈ M.carrier, OneStep M T Q z := by
  have hP := Q.P_mem
  have hle := Q.le_mem
  have hA := hT.A
  have hw : ww ∈ M.carrier := prod_mem omega_mem omega_mem
  have hwA := prod_mem hw hA
  have hFs := powersetIn_mem (prod_mem omega_mem hP)
  have hDs := powersetIn_mem (prod_mem hP hwA)
  obtain ⟨S, hS, hSc⟩ := code_sections (V := M.carrier)
    (domains := [powersetIn M.carrier (ZFSet.prod ZFSet.omega Q.P),
      powersetIn M.carrier (ZFSet.prod Q.P (ZFSet.prod ww T.A))]) hFs (by simp [hFs, hDs])
    (R := fun ρ ↦ Completes Q.P Q.le T.A (ρ 2) (ρ 1) (ρ 0)) (by unfold Completes; zfdef)
  obtain ⟨S', hS', hSc'⟩ := code_sections (V := M.carrier)
    (domains := [powersetIn M.carrier (ZFSet.prod ZFSet.omega Q.P),
      powersetIn M.carrier (ZFSet.prod Q.P (ZFSet.prod ww T.A)), ZFSet.omega]) hwA
    (by simp [hFs, hDs, omega_mem])
    (R := fun ρ ↦ ∃ i ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ a ∈ T.A, ∃ s ∈ Q.P,
      ρ 0 = ZFSet.pair (ZFSet.pair i m) a ∧ ZFSet.pair i s ∈ ρ 1 ∧
        ZFSet.pair s (ZFSet.pair (ZFSet.pair (ρ 3) m) a) ∈ ρ 2) (by zfdef)
  obtain ⟨z, hz, hzN⟩ := exists_pack (V := M.carrier) (xs := [Q.one, S, S',
    powersetIn M.carrier (ZFSet.prod ww T.A), powersetIn M.carrier (ZFSet.prod ZFSet.omega T.B)])
    (by simp [Q.one_mem, hS, hS', powersetIn_mem hwA, powersetIn_mem (prod_mem omega_mem hT.B)])
  refine ⟨z, hz, fun {θ N D r g c n} hθ hr h1 hpow hN hPN hLN hz' hTN hg hDN hD hrN hgN hi hf ↦ ?_⟩
  have hm : Model M.carrier θ N := ⟨hθ, hr, h1, hN⟩
  have hzN := hzN θ N hm hz'
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hzN
  obtain ⟨ho, hSN, hSN', hAN, hBN⟩ := hzN
  have hDM := hm.trans hDN
  have hrM := hm.trans hrN
  have hrs := (mem_powersetIn (prod_mem omega_mem hP)).mpr ⟨hrM, hi.func.1⟩
  have hDs' := (mem_powersetIn (prod_mem hP hwA)).mpr ⟨hDM, hD.sub⟩
  have hrf := isFunction_of_isFunc hi.func
  have hr' (i : ℕ) : apply r (zfNat i) ∈ Q.P := apply_mem_codomain hi.func (zfNat_mem_omega i)
  have hrp (i : ℕ) : ZFSet.pair (zfNat i) (apply r (zfNat i)) ∈ r :=
    pair_apply_mem hrf ((dom_eq_of_isFunc hi.func).symm ▸ zfNat_mem_omega i)
  -- Choose conditions which decide everything, in the submodel.
  obtain ⟨F, hFN, hF⟩ := hm.pick (hSc θ N hm hSN [r, D] (.cons ⟨hrN, hrs⟩ (.cons ⟨hDN, hDs'⟩ .nil)))
    (by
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
      refine ⟨F, ZFSet.mem_sep.mpr ⟨(mem_powersetIn (prod_mem omega_mem hP)).mpr ⟨hFM, hF.1⟩, hF,
        fun i hi s _ his ↦ ?_⟩⟩
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hF) his
      exact hFp i hi)
  obtain ⟨hFs', hFc⟩ := ZFSet.mem_sep.mp hF
  change Completes Q.P Q.le T.A D r F at hFc
  obtain ⟨hFf, hFc⟩ := hFc
  let s (i : ℕ) := apply F (zfNat i)
  have hsP (i : ℕ) : s i ∈ Q.P := apply_mem_codomain hFf (zfNat_mem_omega i)
  have hsF (i : ℕ) : ZFSet.pair (zfNat i) (s i) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ zfNat_mem_omega i)
  have hsc (i : ℕ) := hFc _ (zfNat_mem_omega i) _ (hsP i) (hsF i)
  have hsr (i : ℕ) : Q.Le (s i) (apply r (zfNat i)) := (hsc i).1 _ (hr' i) (hrp i)
  -- The values decided form double sequences in the submodel.
  let H (e : ℕ) := ZFSet.sep (fun y ↦ ∃ i ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ a ∈ T.A, ∃ s ∈ Q.P,
      y = ZFSet.pair (ZFSet.pair i m) a ∧ ZFSet.pair i s ∈ F ∧
        ZFSet.pair s (ZFSet.pair (ZFSet.pair (zfNat e) m) a) ∈ D) (ZFSet.prod ww T.A)
  have hHN (e : ℕ) : H e ∈ N := hSc' θ N hm hSN' [F, D, zfNat e] (.cons ⟨hFN, hFs'⟩
    (.cons ⟨hDN, hDs'⟩ (.cons ⟨elemSubmodel_omega_subset hθ hr hm.omega hN.2.2 ⟨_, hPN⟩
      (zfNat_mem_omega e), zfNat_mem_omega e⟩ .nil)))
  have hHi {e i m : ℕ} {a} : ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) a ∈ H e ↔
      ZFSet.pair (s i) (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D := by
    constructor
    · intro h
      obtain ⟨-, _, -, _, -, _, -, t, -, heq, ht, hd⟩ := ZFSet.mem_sep.mp h
      obtain ⟨hp, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rwa [← apply_eq_of_mem (isFunction_of_isFunc hFf) ht] at hd
    · intro h
      have ha := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hD.sub h)).2).2
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨pair_nat, ha⟩, _, zfNat_mem_omega i, _,
        zfNat_mem_omega m, a, ha, _, hsP i, rfl, hsF i, h⟩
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
    obtain ⟨t, htN, ht⟩ := hm.pick (hm.section_mem hPN hFN (elemSubmodel_omega_subset hθ hr
      hm.omega hN.2.2 ⟨_, hPN⟩ (zfNat_mem_omega i))) ⟨s i, ZFSet.mem_sep.mpr ⟨hsP i, hsF i⟩⟩
    rwa [show s i = t from apply_eq_of_mem (isFunction_of_isFunc hFf) (ZFSet.mem_sep.mp ht).2]
  obtain ⟨q, hq, hqd⟩ := h θ hθ hr h1 hpow N hN hPN hLN (s i) (hsP i) hsN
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

end TopologyByExample.Forcing.RandomGuess
