/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.DetCodeSub
public import TopologyByExample.Forcing.CaptureTheta.FanBranch
public import TopologyByExample.Forcing.CaptureTheta.FanLift
public import TopologyByExample.Forcing.CaptureTheta.ReadTupleTower
public import TopologyByExample.Forcing.CaptureFan.Branch
import TopologyByExample.Forcing.Layer018

/-!
# Deterministic Borel-code condition reading across Laver-fan (`L`) steps

We prove the condition-reading theorem for `roPoset (fanProdPoset P U_name)`:

1. `exists_countable_max_antichain`: every internal subset `S ∈ M` of a ccc
   forcing poset `P` admits a countable (in `M`) maximal antichain `D ⊆ S`.
2. `exists_surj_of_countable_ne`: every nonempty countable set `D ∈ V` is the
   range of an internal function `g : ω → D` in `V`.
3. `exists_eval_unionCode_of_sub`, `exists_eval_interCode_of_sub`: `unionCode`
   and `interCode` formed in `V` evaluate identically in every transitive
   extension `W' ⊇ V`.
4. `read_cond_fan_single`: reads a single condition
   `(p, s, τ) ∈ (fanProdPoset P U_name).P` by a deterministic Borel code
   `C ∈ W₀` of arity `n`, using a ground `M`-internal antichain table
   `g_tab : finSeqs ω → (ω → P.P)` indexed by `restrict b₀ m`.
5. `read_cond_fan`: reads any regular-open condition
   `A ∈ roCarrier (fanProdPoset P U_name)` by a countable `unionCode` over a
   maximal antichain `D ⊆ A` in `FP`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureFan
open CaptureBorelStep CaptureIteration

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {V W : Set ZFSet.{u}}
  [TransitiveModel V] [TransitiveModel W] {U_name z_name A S D : ZFSet.{u}} {n : ℕ}

/-! ### 1. Countable maximal antichains and `ω`-enumerations -/

private theorem consSeq_mem_all' : ∀ a ∈ V, ∀ b ∈ V, consSeq a b ∈ V :=
  fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem ha hb

private theorem codeLabel_mem_V' (l : ℕ) : codeLabel (zfNat.{u} l) ∈ V := by
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have hlm : zfNat.{u} l ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega l)
  have hpm := prod_mem omega_mem (prod_mem hlm (prod_mem omega_mem omega_mem))
  have hdef : Definable1 V fun y ↦ ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := by
    have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
    zfdef
  exact union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hdef hpm)

private theorem codeBase_mem_V' (l : ℕ) : codeBase (zfNat.{u} l) ∈ V :=
  prod_mem (finSeqs_mem_of_mem omega_mem) (codeLabel_mem_V' l)

/-- Every internal subset `S ∈ M.carrier` of a ccc forcing poset `P` admits a
countable maximal antichain `D ∈ M.carrier`, `D ⊆ S`. -/
theorem exists_countable_max_antichain (hccc : HasCCC M.carrier P)
    (hSM : S ∈ M.carrier) (hSP : S ⊆ P.P) :
    ∃ D ∈ M.carrier, D ⊆ S ∧ IsCountableIn M.carrier D ∧
      ∀ q ∈ S, ∃ d ∈ D, P.Compat q d := by
  obtain ⟨D, hDant, hDS, hDmax⟩ := exists_max_antichain_in_subset P hSM hSP
  obtain ⟨hDM, hDsub, hA⟩ := (mem_antichainsIn P).mp hDant
  exact ⟨D, hDM, hDS, hccc D hDM ⟨hDsub, hA⟩, hDmax⟩

/-- Every nonempty countable set `D ∈ V` is covered by an internal function
`g : ω → D` in `V`. -/
theorem exists_surj_of_countable_ne {D : ZFSet.{u}} (hDV : D ∈ V)
    (hDc : IsCountableIn V D) (d₀ : ZFSet.{u}) (hd₀ : d₀ ∈ D) :
    ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega.{u} D g ∧
      ∀ d ∈ D, ∃ k ∈ ZFSet.omega.{u}, apply g k = d := by
  obtain ⟨e, heV, heF, heInj⟩ := hDc
  have hω := omega_mem (M := V)
  have hdef : Definable2 V fun k d ↦
      (∃ x ∈ D, ZFSet.pair x k ∈ e ∧ d = x) ∨
      ((¬ ∃ x ∈ D, ZFSet.pair x k ∈ e) ∧ d = d₀) := by
    have _ : d₀ ∈ V := TransitiveModel.trans hDV hd₀
    zfdef
  obtain ⟨g, hgV, hgF, hgR⟩ := exists_selector_of_definable hω hDV hdef fun k hk ↦ by
    by_cases hex : ∃ x ∈ D, ZFSet.pair x k ∈ e
    · obtain ⟨x, hxD, hxk⟩ := hex
      exact ⟨x, hxD, .inl ⟨x, hxD, hxk, rfl⟩⟩
    · exact ⟨d₀, hd₀, .inr ⟨hex, rfl⟩⟩
  refine ⟨g, hgV, hgF, fun d hd ↦ ?_⟩
  obtain ⟨k, hdk⟩ := mem_dom.mp ((dom_eq_of_isFunc heF).symm ▸ hd)
  have hkω : k ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (heF.1 hdk)).2
  refine ⟨k, hkω, ?_⟩
  rcases hgR k hkω with ⟨x, hxD, hxk, hgx⟩ | ⟨hno, -⟩
  · rw [hgx]
    exact heInj x hxD d hd k hkω hxk hdk
  · exact (hno ⟨d, hd, hdk⟩).elim

/-- Every `ZFSet.IsFunc` gives a `ZFSet.pair` in the graph at any domain element. -/
private theorem pair_app_mem {A B f a : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (ha : a ∈ A) :
    ZFSet.pair a (apply f a) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ha)

/-! ### 2. Lifting `unionCode` and `interCode` to extensions -/

/-- `unionCode n F ⊆ codeBase (zfNat n)`. -/
theorem unionCode_sub_base (n : ℕ) (F : ZFSet.{u}) :
    unionCode n F ⊆ codeBase (zfNat n) := by
  intro w hw
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsep
  · exact ZFSet.pair_mem_prod.mpr
      ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
        ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
       ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
  · exact ZFSet.sep_subset hsep

/-- `unionCode n F` formed in `V` evaluates identically in every transitive
extension `W' ⊇ V`. -/
theorem exists_eval_unionCode_of_sub {F : ZFSet.{u}} (hFV : F ∈ V)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    (hev : ∀ k ∈ ZFSet.omega.{u},
      ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (apply F k) B) :
    unionCode n F ∈ V ∧ unionCode n F ⊆ codeBase (zfNat n) ∧
      (∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (unionCode n F) B) ∧
      ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], V ⊆ W' →
        ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat n),
          evalCodeOn W' n (unionCode n F) z ↔
            ∃ k ∈ ZFSet.omega.{u}, evalCodeOn W' n (apply F k) z := by
  classical
  have hev_fn : ∀ k, ∀ (hk : k ∈ ZFSet.omega.{u}),
      HasEval V (cantorRealsIn V) (zfNat n) (apply F k) (Classical.choose (hev k hk)) :=
    fun k hk ↦ (Classical.choose_spec (hev k hk)).2
  let AV (k : ZFSet.{u}) : ZFSet.{u} :=
    if hk : k ∈ ZFSet.omega.{u} then Classical.choose (hev k hk) else ∅
  have hUev := hasEval_unionCode cantorRealsIn_mem hFV hsub (A := AV)
    (fun k hk ↦ by dsimp [AV]; rw [dite_eq_left hk]; exact hev_fn k hk)
  have hBU : ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ AV k)
      (tuples V (cantorRealsIn V) (zfNat n)) ∈ V := by
    obtain ⟨_, _, E, hEV, _, _, _, _, _, _, hA⟩ := hUev
    rw [← hA]; exact apply_mem hEV (empty_mem V)
  refine ⟨unionCode_mem n hFV, unionCode_sub_base n F, ⟨_, hBU, hUev⟩, fun W' _ hVW' z hz ↦ ?_⟩
  have hFW' : F ∈ W' := hVW' hFV
  have hevW' : ∀ k ∈ ZFSet.omega.{u},
      ∃ B ∈ W', HasEval W' (cantorRealsIn W') (zfNat n) (apply F k) B := fun k hk ↦
    hasEval_cantor_lift hVW' (apply_mem hFV (TransitiveModel.trans (M := V) omega_mem hk))
      (hev_fn k hk)
  exact evalCodeOn_unionCode hFW' hsub
    (A := fun k ↦ if hk : k ∈ ZFSet.omega.{u} then Classical.choose (hevW' k hk) else ∅)
    (fun k hk ↦ by rw [dite_eq_left hk]; exact (Classical.choose_spec (hevW' k hk)).2) hz

/-- `interCode V n F` formed in `V` evaluates identically in every transitive
extension `W' ⊇ V`. -/
theorem exists_eval_interCode_of_sub {F : ZFSet.{u}} (hFV : F ∈ V)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    (hev : ∀ k ∈ ZFSet.omega.{u},
      ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (apply F k) B) :
    interCode V n F ∈ V ∧ interCode V n F ⊆ codeBase (zfNat n) ∧
      (∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (interCode V n F) B) ∧
      ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], V ⊆ W' →
        ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat n),
          evalCodeOn W' n (interCode V n F) z ↔
            ∀ k ∈ ZFSet.omega.{u}, evalCodeOn W' n (apply F k) z := by
  have hdom : ∀ k ∈ ZFSet.omega.{u}, ∀ s y,
      ZFSet.pair s y ∈ apply F k → s ∈ finSeqs ZFSet.omega.{u} := fun k hk _ _ h ↦
    (ZFSet.pair_mem_prod.mp (hsub k hk h)).1
  classical
  have hev_fn : ∀ k, ∀ (hk : k ∈ ZFSet.omega.{u}),
      HasEval V (cantorRealsIn V) (zfNat n) (apply F k) (Classical.choose (hev k hk)) :=
    fun k hk ↦ (Classical.choose_spec (hev k hk)).2
  let AV (k : ZFSet.{u}) : ZFSet.{u} :=
    if hk : k ∈ ZFSet.omega.{u} then Classical.choose (hev k hk) else ∅
  have hIev := hasEval_interCode cantorRealsIn_mem hFV hsub (A := AV)
    (fun k hk ↦ by dsimp [AV]; rw [dite_eq_left hk]; exact hev_fn k hk)
  have hBI : ZFSet.sep (fun t ↦ ∀ k ∈ ZFSet.omega.{u}, t ∈ AV k)
      (tuples V (cantorRealsIn V) (zfNat n)) ∈ V := by
    obtain ⟨_, _, E, hEV, _, _, _, _, _, _, hA⟩ := hIev
    rw [← hA]; exact apply_mem hEV (empty_mem V)
  refine ⟨interCode_mem n hFV hdom, hIev.1, ⟨_, hBI, hIev⟩, fun W' _ hVW' z hz ↦ ?_⟩
  have hevW' : ∀ k ∈ ZFSet.omega.{u},
      ∃ B ∈ W', HasEval W' (cantorRealsIn W') (zfNat n) (apply F k) B := fun k hk ↦
    hasEval_cantor_lift hVW' (apply_mem hFV (TransitiveModel.trans (M := V) omega_mem hk))
      (hev_fn k hk)
  exact evalCodeOn_interCode_of_sub hVW' hFV hsub
    (A := fun k ↦ if hk : k ∈ ZFSet.omega.{u} then Classical.choose (hevW' k hk) else ∅)
    (fun k hk ↦ by rw [dite_eq_left hk]; exact (Classical.choose_spec (hevW' k hk)).2) hz

/-! ### 3. Ground maximal-antichain table for a `nicePool P` name -/

/-- Helper: downward closure of `{ q ∈ P.P | (check t, q) ∈ τ }`. -/
def downSlice (P : ForcingPoset M.carrier) (τ t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q ↦ ∃ r ∈ P.P, ZFSet.pair (check P.one t) r ∈ τ ∧ P.Le q r) P.P

/-- For any ccc poset `P` and any `τ ∈ nicePool P`, there is a ground function
`D_tab ∈ M.carrier` on `finSeqs ω` mapping each `t` to a countable maximal
antichain of `downSlice P τ t` in `P`. -/
theorem exists_antichain_table (hccc : HasCCC M.carrier P)
    {τ : ZFSet.{u}} (hτ : τ ∈ nicePool P) :
    ∃ D_tab ∈ M.carrier,
      ZFSet.IsFunc (finSeqs ZFSet.omega.{u}) (powersetIn M.carrier P.P) D_tab ∧
      ∀ t ∈ finSeqs ZFSet.omega.{u},
        apply D_tab t ⊆ downSlice P τ t ∧
        IsCountableIn M.carrier (apply D_tab t) ∧
        ∀ q ∈ downSlice P τ t, ∃ d ∈ apply D_tab t, P.Compat q d := by
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hPm := P.P_mem
  have hlm := P.le_mem
  have hτm : τ ∈ M.carrier := TransitiveModel.trans (nicePool_mem P) hτ
  have hchk := definable2_check (M := M.carrier) P.one_mem
  have hdef_sl : Definable2 M.carrier fun t q ↦ q ∈ downSlice P τ t := by
    have h : Definable2 M.carrier fun t q ↦ q ∈ P.P ∧
        ∃ r ∈ P.P, ∃ c ∈ M.carrier, c = check P.one t ∧ ZFSet.pair c r ∈ τ ∧ P.Le q r := by
      zfdef [hchk, CapturePatterns.le_def P]
    refine h.of_iff fun ρ hρ ↦ ?_
    simp only [downSlice, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, he, h1, h2⟩ ↦ ⟨he ▸ h1, h2⟩,
       fun ⟨h1, h2⟩ ↦ ⟨check P.one (ρ 0), check_mem P.one_mem (hρ 0), rfl, h1, h2⟩⟩
  have hdef_cnt : Definable1 M.carrier fun D ↦ IsCountableIn M.carrier D := by
    have _ := omega_mem (M := M.carrier)
    unfold IsCountableIn
    zfdef [PartitionForcing.definable_hasInjectionIn (V := M.carrier)]
  have hdef_rel : Definable2 M.carrier fun t D ↦
      (∀ q ∈ D, q ∈ downSlice P τ t) ∧ IsCountableIn M.carrier D ∧
      ∀ q ∈ P.P, q ∈ downSlice P τ t → ∃ d ∈ D, P.Compat q d := by
    zfdef [hdef_sl, hdef_cnt, compat_def P]
  obtain ⟨D_tab, hDM, hDF, hDR⟩ := exists_selector_of_definable hfm (powersetIn_mem hPm) hdef_rel
    fun t ht ↦ by
      have htm : t ∈ M.carrier := TransitiveModel.trans hfm ht
      have hsm : downSlice P τ t ∈ M.carrier :=
        sep_mem_of_definable (by
          have _ := check_mem P.one_mem htm
          zfdef [CapturePatterns.le_def P]) hPm
      obtain ⟨Dt, hDtM, hDtS, hDtc, hDtmax⟩ :=
        exists_countable_max_antichain hccc hsm ZFSet.sep_subset
      exact ⟨Dt, (mem_powersetIn hPm).mpr ⟨hDtM, hDtS.trans ZFSet.sep_subset⟩,
        hDtS, hDtc, fun q _ hq ↦ hDtmax q hq⟩
  exact ⟨D_tab, hDM, hDF, fun t ht ↦
    let ⟨h1, h2, h3⟩ := hDR t ht
    ⟨h1, h2, fun q hq ↦ h3 q (ZFSet.sep_subset hq) hq⟩⟩

/-- For any ccc poset `P` and any `τ ∈ nicePool P`, there is a ground function
`g_tab ∈ M.carrier` on `finSeqs ω` mapping each `t` either to `∅` (when
`downSlice P τ t = ∅`) or to an internal surjection `ω → D_t` onto a countable
maximal antichain `D_t` of `downSlice P τ t`. -/
theorem exists_enum_table (hccc : HasCCC M.carrier P)
    {τ : ZFSet.{u}} (hτ : τ ∈ nicePool P) :
    ∃ g_tab ∈ M.carrier,
      ZFSet.IsFunc (finSeqs ZFSet.omega.{u})
        (powersetIn M.carrier (ZFSet.prod ZFSet.omega.{u} P.P)) g_tab ∧
      ∀ t ∈ finSeqs ZFSet.omega.{u},
        (downSlice P τ t = ∅ ∧ apply g_tab t = ∅) ∨
        (∃ D ⊆ downSlice P τ t,
          ZFSet.IsFunc ZFSet.omega.{u} D (apply g_tab t) ∧
          (∀ k ∈ ZFSet.omega.{u}, apply (apply g_tab t) k ∈ downSlice P τ t) ∧
          (∀ q ∈ downSlice P τ t, ∃ k ∈ ZFSet.omega.{u},
            P.Compat q (apply (apply g_tab t) k))) := by
  obtain ⟨D_tab, hDM, hDF, hDR⟩ := exists_antichain_table hccc hτ
  have hω := omega_mem (M := M.carrier)
  have hPm := P.P_mem
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hω
  have hdef_isFunc_ω : Definable2 M.carrier fun g D ↦ ZFSet.IsFunc ZFSet.omega.{u} D g := by
    have h : Definable2 M.carrier fun g D ↦
        (∀ z ∈ g, ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ D, z = ZFSet.pair a b) ∧
        (∀ a ∈ ZFSet.omega.{u}, ∃ b ∈ D, ZFSet.pair a b ∈ g ∧
          ∀ b' ∈ D, ZFSet.pair a b' ∈ g → b' = b) := by zfdef
    refine h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩,
      fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := h1 z hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨b, hb, hab, hu⟩ := h2 a ha
      exact ⟨b, hab, fun b' hb' ↦ by
        obtain ⟨_, _, b'', hb'', he⟩ := h1 _ hb'
        obtain ⟨_, hbe⟩ := ZFSet.pair_inj.mp he
        subst hbe
        exact hu b' hb'' hb'⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h1 hz)
      exact ⟨a, ha, b, hb, rfl⟩
    · obtain ⟨b, hab, hu⟩ := h2 a ha
      exact ⟨b, (ZFSet.pair_mem_prod.mp (h1 hab)).2, hab, fun b' _ hb' ↦ hu b' hb'⟩
  have hdef_rel : Definable2 M.carrier fun t g ↦
      (apply D_tab t = ∅ ∧ g = ∅) ∨
      (ZFSet.IsFunc ZFSet.omega.{u} (apply D_tab t) g ∧
        ∀ d ∈ apply D_tab t, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair k d ∈ g) := by
    zfdef [def_app, app_mem, hdef_isFunc_ω]
  obtain ⟨g_tab, hgM, hgF, hgR⟩ := exists_selector_of_definable hfm
    (powersetIn_mem (prod_mem hω hPm)) hdef_rel fun t ht ↦ by
      obtain ⟨hsub, hcnt, _⟩ := hDR t ht
      have hDtM : apply D_tab t ∈ M.carrier := apply_mem hDM (TransitiveModel.trans hfm ht)
      have hDtP : apply D_tab t ⊆ P.P := hsub.trans ZFSet.sep_subset
      by_cases hne : ∃ d₀ ∈ apply D_tab t, True
      · obtain ⟨d₀, hd₀, -⟩ := hne
        obtain ⟨g, hgV, hgFunc, hgSurj⟩ := exists_surj_of_countable_ne hDtM hcnt d₀ hd₀
        have hgsub : g ⊆ ZFSet.prod ZFSet.omega.{u} P.P := fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨ha, hDtP hb⟩
        exact ⟨g, (mem_powersetIn (prod_mem hω hPm)).mpr ⟨hgV, hgsub⟩,
          .inr ⟨hgFunc, fun d hd ↦ by
            obtain ⟨k, hk, hke⟩ := hgSurj d hd
            exact ⟨k, hk, hke ▸ pair_app_mem hgFunc hk⟩⟩⟩
      · push Not at hne
        have hemp : apply D_tab t = ∅ := ZFSet.ext fun x ↦
          ⟨fun hx ↦ (hne x hx).elim, fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
        exact ⟨∅, (mem_powersetIn (prod_mem hω hPm)).mpr
            ⟨empty_mem M.carrier, ZFSet.empty_subset _⟩,
          .inl ⟨hemp, rfl⟩⟩
  refine ⟨g_tab, hgM, hgF, fun t ht ↦ ?_⟩
  obtain ⟨hsub, -, hmax⟩ := hDR t ht
  rcases hgR t ht with ⟨hemp, hg0⟩ | ⟨hgFunc, hgSurj⟩
  · refine .inl ⟨ZFSet.ext fun q ↦ ⟨fun hq ↦ ?_, fun hq ↦ (ZFSet.notMem_empty _ hq).elim⟩, hg0⟩
    obtain ⟨d, hd, -⟩ := hmax q hq
    exact (ZFSet.notMem_empty d (hemp ▸ hd)).elim
  · refine .inr ⟨apply D_tab t, hsub, hgFunc,
      fun k hk ↦ hsub (apply_mem_codomain hgFunc hk), fun q hq ↦ ?_⟩
    obtain ⟨d, hd, hcompat⟩ := hmax q hq
    obtain ⟨k, hk, hkd⟩ := hgSurj d hd
    have hke : apply (apply g_tab t) k = d :=
      apply_eq_of_mem (isFunction_of_isFunc hgFunc) hkd
    exact ⟨k, hk, hke.symm ▸ hcompat⟩

/-! ### 4. Reading a single condition `(p, s, τ)` and any `A ∈ roCarrier` -/

/-- Helper: definability of `restrict b₀ m = t` inside `W₀` for `b₀ ∈ W₀`. -/
theorem def_eq_restrict {b₀ : ZFSet.{u}} (hb₀ : b₀ ∈ V) :
    Definable2 V fun m t ↦ t = restrict b₀ m := by
  have h : Definable2 V fun m t ↦
      ∀ w ∈ V, w ∈ t ↔ w ∈ b₀ ∧ ∃ a ∈ m, ∃ y ∈ V, w = ZFSet.pair a y := by zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun w ↦ ?_, fun he w _ ↦ ?_⟩
  · by_cases hw : w ∈ V
    · refine (hall w hw).trans ?_
      rw [mem_restrict]
      exact and_congr_right fun hwb ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
        ⟨fun ⟨y, _, he⟩ ↦ ⟨y, he⟩, fun ⟨y, he⟩ ↦ ⟨y, TransitiveModel.trans
          (TransitiveModel.trans (TransitiveModel.trans hb₀ hwb)
            (by rw [he]; unfold ZFSet.pair
                exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
          (ZFSet.mem_pair.mpr (.inr rfl)), he⟩⟩
    · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (M := V) (hρ 1) h1)).elim,
        fun h1 ↦ (hw (TransitiveModel.trans (M := V) hb₀ (mem_restrict.mp h1).1)).elim⟩
  · rw [he, mem_restrict]
    exact and_congr_right fun hwb ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
      ⟨fun ⟨y, he⟩ ↦ ⟨y, TransitiveModel.trans
        (TransitiveModel.trans (TransitiveModel.trans hb₀ hwb)
          (by rw [he]; unfold ZFSet.pair
              exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_pair.mpr (.inr rfl)), he⟩,
       fun ⟨y, _, he⟩ ↦ ⟨y, he⟩⟩

/-- Helper: definability of `U = unionCode n (pairSep (k ↦ apply f_read (apply gm k)))`
when every `apply f_read (apply gm k) ⊆ codeBase (zfNat n)`. -/
theorem def_unionCode_comp {f_read : ZFSet.{u}} (hf : f_read ∈ V) (n : ℕ) :
    Definable2 V fun gm U ↦
      (∀ k ∈ ZFSet.omega.{u}, apply f_read (apply gm k) ⊆ codeBase (zfNat n)) ∧
      U = unionCode n (ZFSet.pairSep
        (fun k C ↦ k ∈ ZFSet.omega.{u} ∧ C = apply f_read (apply gm k))
        ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))) := by
  have hω := omega_mem (M := V)
  have h0m : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 1)
  have hfm : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hω
  have hlm : codeLabel (zfNat.{u} n) ∈ V := codeLabel_mem_V' n
  have hcbm : codeBase (zfNat.{u} n) ∈ V := codeBase_mem_V' n
  have hpcbm : powersetIn V (codeBase (zfNat.{u} n)) ∈ V := powersetIn_mem hcbm
  have h : Definable2 V fun gm U ↦
      (∀ k ∈ ZFSet.omega.{u}, apply f_read (apply gm k) ⊆ codeBase (zfNat n)) ∧
      ∀ w ∈ V, w ∈ U ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
        (w ∈ codeBase (zfNat n) ∧
          ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat n),
            ZFSet.pair t y ∈ apply f_read (apply gm k) ∧ w = ZFSet.pair (consSeq k t) y) := by
    zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, consSeq_mem_all']
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hall_sub ↦ ?_
  let G := ZFSet.pairSep
    (fun k C ↦ k ∈ ZFSet.omega.{u} ∧ C = apply f_read (apply (ρ 0) k))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
  have hdef_G : Definable2 V fun k C ↦
      k ∈ ZFSet.omega.{u} ∧ C = apply f_read (apply (ρ 0) k) := by
    have _ : apply (ρ 0) ∅ ∈ V := apply_mem (hρ 0) (empty_mem V)
    have _ : ρ 0 ∈ V := hρ 0
    have h : Definable2 V fun k C ↦ k ∈ ZFSet.omega.{u} ∧
        ∃ a ∈ V, a = apply (ρ 0) k ∧ C = apply f_read a := by
      zfdef [def_app, app_mem]
    refine h.of_iff fun σ hσ ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, he, hC⟩ ↦ he ▸ hC,
       fun hC ↦ ⟨apply (ρ 0) (σ 0), apply_mem (hρ 0) (hσ 0), rfl, hC⟩⟩
  have hGV : G ∈ V := pairSep_mem hdef_G hω hpcbm
  have hGF : IsFunction G := ⟨fun z hz ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦ (Filling.pair_mem_pairSep.mp h1).2.2.2.trans
      (Filling.pair_mem_pairSep.mp h2).2.2.2.symm⟩
  have harg : ∀ k ∈ ZFSet.omega.{u}, apply G k = apply f_read (apply (ρ 0) k) := fun k hk ↦
    apply_eq_of_mem hGF (Filling.pair_mem_pairSep.mpr
      ⟨hk, (mem_powersetIn hcbm).mpr ⟨apply_mem hf (apply_mem (hρ 0)
        (TransitiveModel.trans (M := V) hω hk)), hall_sub k hk⟩, hk, rfl⟩)
  have hUGV : unionCode n G ∈ V := unionCode_mem n hGV
  have hmem_iff : ∀ w, (w ∈ unionCode n G) ↔
      (w = ZFSet.pair ∅ (zfNat 1) ∨
        (w ∈ codeBase (zfNat n) ∧
          ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat n),
            ZFSet.pair t y ∈ apply f_read (apply (ρ 0) k) ∧ w = ZFSet.pair (consSeq k t) y)) := by
    intro w
    rw [unionCode, ZFSet.mem_insert_iff, ZFSet.mem_sep]
    refine or_congr_right (and_congr_right fun _ ↦
      exists_congr fun k ↦ and_congr_right fun hk ↦ ?_)
    rw [harg k hk]
  constructor
  · intro hall; ext w
    by_cases hw : w ∈ V
    · exact (hall w hw).trans (hmem_iff w).symm
    · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
        fun h1 ↦ (hw (TransitiveModel.trans hUGV h1)).elim⟩
  · intro he w _; rw [he]; exact hmem_iff w

/-- Deterministic Borel code reading a single condition `(p, s, τ)` given a
reading table `f_read` on `P`, generic branch `b₀`, and enumeration table
`g_tab` for `downSlice P τ`. -/
def fanCodeAtM (W₀ : Set ZFSet.{u}) [TransitiveModel W₀] (n : ℕ)
    (f_read b₀ g_tab m : ZFSet.{u}) : ZFSet.{u} :=
  have := Classical.propDecidable (apply g_tab (restrict b₀ m) = ∅)
  if apply g_tab (restrict b₀ m) = ∅ then emptyCode W₀ n
  else unionCode n (ZFSet.pairSep
    (fun k C ↦ k ∈ ZFSet.omega.{u} ∧
      C = apply f_read (apply (apply g_tab (restrict b₀ m)) k))
    ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))))

/-- Full deterministic Borel code reading `(p, s, τ)` from `f_read`, `b₀`,
and `g_tab`. -/
def fanCodeOfTable (W₀ : Set ZFSet.{u}) [TransitiveModel W₀] (n : ℕ)
    (f_read b₀ g_tab p : ZFSet.{u}) : ZFSet.{u} :=
  pairInterCode W₀ n (apply f_read p)
    (interCode W₀ n (ZFSet.pairSep
      (fun m C ↦ m ∈ ZFSet.omega.{u} ∧ C = fanCodeAtM W₀ n f_read b₀ g_tab m)
      ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))))

set_option linter.longDeclaration false in
/-- Explicit version of `read_cond_fan_single`: reads `(p, s, τ)` by the
definable code `fanCodeOfTable W₀ n f_read b₀ g_tab p` given any valid
enumeration table `g_tab` for `downSlice P τ`. -/
theorem read_cond_fan_single_code
    (hUn : Name P U_name)
    (hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name))
    (hn : 0 < n) {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    (hMW₀ : M.carrier ⊆ W₀)
    {f_read b₀ g_tab p s τ : ZFSet.{u}}
    (hf_mem : f_read ∈ W₀)
    (hf_func : ZFSet.IsFunc P.P (powersetIn W₀ (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ P.P,
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) B)
    (hb₀_mem : b₀ ∈ omegaFunsIn W₀)
    (hg_tabM : g_tab ∈ M.carrier)
    (hg_tabR : ∀ t ∈ finSeqs ZFSet.omega.{u},
      (downSlice P τ t = ∅ ∧ apply g_tab t = ∅) ∨
      (∃ D ⊆ downSlice P τ t,
        ZFSet.IsFunc ZFSet.omega.{u} D (apply g_tab t) ∧
        (∀ k ∈ ZFSet.omega.{u}, apply (apply g_tab t) k ∈ downSlice P τ t) ∧
        (∀ q ∈ downSlice P τ t, ∃ k ∈ ZFSet.omega.{u},
          P.Compat q (apply (apply g_tab t) k))))
    (hc : ZFSet.pair p (ZFSet.pair s τ) ∈ (fanProdPoset P U_name hUn hfam).P) :
    let C := fanCodeOfTable W₀ n f_read b₀ g_tab p
    C ∈ W₀ ∧ C ⊆ codeBase (zfNat n) ∧
      (∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) C B) ∧
      ∀ (H : Set ZFSet.{u}) (hH : IsGeneric (roPoset (fanProdPoset P U_name hUn hfam)) H),
        let hG_ro := roPreFilter_generic hH
        let G := fanFst P (roPreFilter (fanProdPoset P U_name hUn hfam) H)
        let K := fanSnd P U_name hUn hfam (roPreFilter (fanProdPoset P U_name hUn hfam) H)
          hG_ro.choose
        let W₁ := (M.extend (roPoset (fanProdPoset P U_name hUn hfam)) hH).carrier
        W₀ ⊆ W₁ →
        branch K = b₀ →
        (∀ q ∈ P.P, q ∈ G ↔ evalCodeOn W₁ n (apply f_read q)
          (val H (fanLiftName P U_name hUn hfam z_name))) →
        IsName P.P z_name →
        val G z_name ∈ tuples (M.extend P (fanProd_fst_generic hG_ro.choose)).carrier
          (cantorRealsIn (M.extend P (fanProd_fst_generic hG_ro.choose)).carrier) (zfNat n) →
        (ZFSet.pair p (ZFSet.pair s τ) ∈ roPreFilter (fanProdPoset P U_name hUn hfam) H ↔
          evalCodeOn W₁ n C (val H (fanLiftName P U_name hUn hfam z_name))) := by
  classical
  have ⟨hp, hs, hτ⟩ : p ∈ P.P ∧ s ∈ finSeqs ZFSet.omega.{u} ∧ τ ∈ nicePool P := by
    obtain ⟨p', hp', s', hs', τ', hτ', heq, -⟩ := mem_fanCarrier.mp hc
    obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
    exact ⟨hp', hs', hτ'⟩
  have hω := omega_mem (M := W₀)
  have hCBm : codeBase (zfNat n) ∈ W₀ := codeBase_mem_V' n
  have hg_tabW₀ : g_tab ∈ W₀ := hMW₀ hg_tabM
  have hb₀W₀ := (mem_omegaFunsIn.mp hb₀_mem).1
  have hb₀f := (mem_omegaFunsIn.mp hb₀_mem).2
  have hres_fin : ∀ m ∈ ZFSet.omega.{u}, restrict b₀ m ∈ finSeqs ZFSet.omega.{u} := fun m hm ↦
    mem_finSeqs.mpr ⟨m, hm, ⟨fun w hw ↦ by
        obtain ⟨hwm, a, ha, y, rfl⟩ := mem_restrict.mp hw
        exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hb₀f.1 hwm)).2⟩,
      fun a ha ↦ by
        obtain ⟨y, hy, hu⟩ := hb₀f.2 a (isOrdinal_omega.isTransitive m hm ha)
        exact ⟨y, pair_mem_restrict.mpr ⟨hy, ha⟩,
          fun y' hy' ↦ hu y' (pair_mem_restrict.mp hy').1⟩⟩⟩
  have hdef_u : Definable2 W₀ fun gm U ↦
      (∀ k ∈ ZFSet.omega.{u}, apply f_read (apply gm k) ⊆ codeBase (zfNat n)) ∧
      U = unionCode n (ZFSet.pairSep
        (fun k C ↦ k ∈ ZFSet.omega.{u} ∧ C = apply f_read (apply gm k))
        ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))) :=
    def_unionCode_comp hf_mem n
  -- Define `codeAtM m` directly by `unionCode` of the `g_tab (restrict b₀ m)` sequence
  -- (using `emptyCode` when `g_tab (restrict b₀ m) = ∅`).
  let codeAtM (m : ZFSet.{u}) : ZFSet.{u} :=
    if apply g_tab (restrict b₀ m) = ∅ then emptyCode W₀ n
    else unionCode n (ZFSet.pairSep
      (fun k C ↦ k ∈ ZFSet.omega.{u} ∧
        C = apply f_read (apply (apply g_tab (restrict b₀ m)) k))
      ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))))
  have hcodeAtM_ok : ∀ m ∈ ZFSet.omega.{u},
      codeAtM m ∈ W₀ ∧ codeAtM m ⊆ codeBase (zfNat n) ∧
      (∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (codeAtM m) B) := by
    intro m hm
    obtain ⟨_, hg0⟩ | ⟨_, _, _, hgk, _⟩ := hg_tabR (restrict b₀ m) (hres_fin m hm)
    · unfold codeAtM; simp only [hg0, ite_true]
      exact ⟨emptyCode_mem n, (hasEval_emptyCode cantorRealsIn_mem hn).1,
        ⟨∅, empty_mem W₀, hasEval_emptyCode cantorRealsIn_mem hn⟩⟩
    · by_cases hgm0 : apply g_tab (restrict b₀ m) = ∅
      · unfold codeAtM; simp only [hgm0, ite_true]
        exact ⟨emptyCode_mem n, (hasEval_emptyCode cantorRealsIn_mem hn).1,
          ⟨∅, empty_mem W₀, hasEval_emptyCode cantorRealsIn_mem hn⟩⟩
      · unfold codeAtM; simp only [hgm0, ite_false]
        let F_m := ZFSet.pairSep
          (fun k C ↦ k ∈ ZFSet.omega.{u} ∧
            C = apply f_read (apply (apply g_tab (restrict b₀ m)) k))
          ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
        have hdef_Fm : Definable2 W₀ fun k C ↦
            k ∈ ZFSet.omega.{u} ∧
              C = apply f_read (apply (apply g_tab (restrict b₀ m)) k) := by
          have hgmW₀ : apply g_tab (restrict b₀ m) ∈ W₀ :=
            apply_mem hg_tabW₀ (restrict_mem hb₀W₀ (TransitiveModel.trans (M := W₀) hω hm))
          have h : Definable2 W₀ fun k C ↦ k ∈ ZFSet.omega.{u} ∧
              ∃ a ∈ W₀, a = apply (apply g_tab (restrict b₀ m)) k ∧ C = apply f_read a := by
            zfdef [def_app, app_mem]
          refine h.of_iff fun σ hσ ↦ and_congr_right fun _ ↦
            ⟨fun ⟨_, _, he, hC⟩ ↦ he ▸ hC,
             fun hC ↦ ⟨_, apply_mem hgmW₀ (hσ 0), rfl, hC⟩⟩
        have hFmW₀ : F_m ∈ W₀ := pairSep_mem hdef_Fm hω (powersetIn_mem hCBm)
        have hFmF : IsFunction F_m := ⟨fun z hz ↦ by
            obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
          fun _ _ _ h1 h2 ↦ (Filling.pair_mem_pairSep.mp h1).2.2.2.trans
            (Filling.pair_mem_pairSep.mp h2).2.2.2.symm⟩
        have hFm_app : ∀ k ∈ ZFSet.omega.{u},
            apply F_m k = apply f_read (apply (apply g_tab (restrict b₀ m)) k) := fun k hk ↦
          apply_eq_of_mem hFmF (Filling.pair_mem_pairSep.mpr
            ⟨hk, apply_mem_codomain hf_func (ZFSet.sep_subset (hgk k hk)), hk, rfl⟩)
        have hFm_sub : ∀ k ∈ ZFSet.omega.{u}, apply F_m k ⊆ codeBase (zfNat n) := fun k hk ↦ by
          rw [hFm_app k hk]
          exact ((mem_powersetIn hCBm).mp
            (apply_mem_codomain hf_func (ZFSet.sep_subset (hgk k hk)))).2
        have hFm_ev : ∀ k ∈ ZFSet.omega.{u},
            ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply F_m k) B := fun k hk ↦ by
          rw [hFm_app k hk]; exact hf_ev _ (ZFSet.sep_subset (hgk k hk))
        obtain ⟨hUV, hUsub, hUev, -⟩ := exists_eval_unionCode_of_sub hFmW₀ hFm_sub hFm_ev
        exact ⟨hUV, hUsub, hUev⟩
  have hcodeAtM_def : Definable2 W₀ fun m C ↦ m ∈ ZFSet.omega.{u} ∧ C = codeAtM m := by
    have _ : emptyCode W₀ n ∈ W₀ := emptyCode_mem n
    have _ : (∅ : ZFSet.{u}) ∈ W₀ := empty_mem W₀
    have h := def_eq_restrict hb₀W₀
    have h1 : Definable2 W₀ fun m C ↦
        m ∈ ZFSet.omega.{u} ∧
        ∃ t ∈ W₀, t = restrict b₀ m ∧
          ∃ gm ∈ W₀, gm = apply g_tab t ∧
            ((gm = ∅ ∧ C = emptyCode W₀ n) ∨
             (gm ≠ ∅ ∧
               (∀ k ∈ ZFSet.omega.{u}, apply f_read (apply gm k) ⊆ codeBase (zfNat n)) ∧
               C = unionCode n (ZFSet.pairSep
                 (fun k D ↦ k ∈ ZFSet.omega.{u} ∧ D = apply f_read (apply gm k))
                 ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))))) := by
      zfdef [h, def_app, app_mem, hdef_u]
    refine h1.of_iff fun ρ hρ ↦ and_congr_right fun hmw ↦ ?_
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, ⟨he, hC⟩ | ⟨hne, -, hC⟩⟩
      · unfold codeAtM; simp only [he, ite_true]; exact hC
      · unfold codeAtM; simp only [hne, ite_false]; exact hC
    · intro hC
      have hrm : restrict b₀ (ρ 0) ∈ W₀ := restrict_mem hb₀W₀ (hρ 0)
      refine ⟨restrict b₀ (ρ 0), hrm, rfl,
        apply g_tab (restrict b₀ (ρ 0)), apply_mem hg_tabW₀ hrm, rfl, ?_⟩
      by_cases he : apply g_tab (restrict b₀ (ρ 0)) = ∅
      · exact .inl ⟨he, by unfold codeAtM at hC; simpa [he] using hC⟩
      · refine .inr ⟨he, fun k hk ↦ ?_, by unfold codeAtM at hC; simpa [he] using hC⟩
        rcases hg_tabR (restrict b₀ (ρ 0)) (hres_fin (ρ 0) hmw) with ⟨_, hg0⟩ | ⟨_, _, _, hgk, _⟩
        · exact (he hg0).elim
        · exact ((mem_powersetIn hCBm).mp
            (apply_mem_codomain hf_func (ZFSet.sep_subset (hgk k hk)))).2
  -- Assemble the `ω`-sequence `M_seq : ω → codeBase n` via `pairSep`.
  let M_seq := ZFSet.pairSep (fun m C ↦ m ∈ ZFSet.omega.{u} ∧ C = codeAtM m)
    ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
  have hM_seqW₀ : M_seq ∈ W₀ :=
    pairSep_mem hcodeAtM_def hω (powersetIn_mem hCBm)
  have hM_seqF : IsFunction M_seq := ⟨fun z hz ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦ (Filling.pair_mem_pairSep.mp h1).2.2.2.trans
      (Filling.pair_mem_pairSep.mp h2).2.2.2.symm⟩
  have hM_app : ∀ m ∈ ZFSet.omega.{u}, apply M_seq m = codeAtM m := fun m hm ↦
    apply_eq_of_mem hM_seqF (Filling.pair_mem_pairSep.mpr
      ⟨hm, (mem_powersetIn hCBm).mpr ⟨(hcodeAtM_ok m hm).1, (hcodeAtM_ok m hm).2.1⟩, hm, rfl⟩)
  have hM_sub : ∀ m ∈ ZFSet.omega.{u}, apply M_seq m ⊆ codeBase (zfNat n) := fun m hm ↦ by
    rw [hM_app m hm]; exact (hcodeAtM_ok m hm).2.1
  have hM_ev : ∀ m ∈ ZFSet.omega.{u},
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply M_seq m) B := fun m hm ↦ by
    rw [hM_app m hm]; exact (hcodeAtM_ok m hm).2.2
  obtain ⟨hIV, hIsub, hIev, hIiff⟩ := exists_eval_interCode_of_sub hM_seqW₀ hM_sub hM_ev
  have hp_sub : apply f_read p ⊆ codeBase (zfNat n) :=
    ((mem_powersetIn hCBm).mp (apply_mem_codomain hf_func hp)).2
  have hp_mem : apply f_read p ∈ W₀ :=
    TransitiveModel.trans (powersetIn_mem hCBm) (apply_mem_codomain hf_func hp)
  obtain ⟨Bp, hBpW₀, hp_ev⟩ := hf_ev p hp
  obtain ⟨BI, hBIW₀, hI_ev⟩ := hIev
  let C := pairInterCode W₀ n (apply f_read p) (interCode W₀ n M_seq)
  have hC_ev := hasEval_pairInterCode cantorRealsIn_mem hp_mem hIV hp_ev hI_ev
  have hCW₀ : C ∈ W₀ := by
    have hF_def : Definable2 W₀ fun k D ↦
        (k = zfNat 0 ∧ D = negCode (apply f_read p)) ∨
        (k ≠ zfNat 0 ∧ D = negCode (interCode W₀ n M_seq)) := by
      have _ : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 0)
      have _ : negCode (apply f_read p) ∈ W₀ := negCode_mem hp_mem
      have _ : negCode (interCode W₀ n M_seq) ∈ W₀ := negCode_mem hIV
      zfdef
    exact negCode_mem (unionCode_mem n (pairSep_mem hF_def hω (powersetIn_mem hCBm)))
  have hC_eq_def : C = fanCodeOfTable W₀ n f_read b₀ g_tab p := by
    dsimp [C, fanCodeOfTable, M_seq, codeAtM, fanCodeAtM]
  refine ⟨hC_eq_def ▸ hCW₀, hC_eq_def ▸ hC_ev.1,
    ⟨Bp ∩ BI, inter_mem hBpW₀ hBIW₀, hC_eq_def ▸ hC_ev⟩, ?_⟩
  intro H hH hG_ro G K W₁ hW₀W₁ hb_eq hread hz_n hz_tup
  let hG_fan := hG_ro.choose_spec.1
  let hG := fanProd_fst_generic hG_ro.choose
  let hK := fanProd_snd_generic hG_ro.choose
  have hfor_c :
      fanCondReq.Forced M.carrier P.P P.le p U_name (check P.one s) (check P.one ∅) τ := by
    obtain ⟨_, _, _, _, _, _, he, hf⟩ := mem_fanCarrier.mp hc
    obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
    exact hf
  have hG_mem_iff : ZFSet.pair p (ZFSet.pair s τ) ∈ roPreFilter (fanProdPoset P U_name hUn hfam) H ↔
      p ∈ G ∧ val G τ ∈ K := by
    constructor
    · intro hmem
      have hpG : p ∈ G := ⟨hp, s, hs, τ, hτ, hmem⟩
      have hτP : val G τ ∈ (familySystem (hUn.value hG) (hfam G hG)).poset.P :=
        (fanCond_of_forced (hUn := hUn) (hs := hs) (hτ := hτ) hfor_c hG hpG).2.1
      exact ⟨hpG, hτP, p, hpG, s, hs, τ, hτ, hmem, fun _ h ↦ h⟩
    · rintro ⟨hpG, hτK⟩
      obtain ⟨hτP, p', hp'G, s', hs', τ', hτ', hmem', hsub'⟩ := hτK
      obtain ⟨p₁, _, s₁, _, τ₁, _, he', hf'⟩ := mem_fanCarrier.mp (hG_ro.choose.subset hmem')
      obtain ⟨rfl, hr'⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr'
      have hst_τ := (fanCond_of_forced (hUn := hUn) (hs := hs) (hτ := hτ) hfor_c hG hpG).2.2
      have hst_τ' := (fanCond_of_forced (hUn := hUn) (hs := hs') (hτ := hτ') hf' hG hp'G).2.2
      have hss' : s ⊆ s' := by
        let F := familySystem (hUn.value hG) (hfam G hG)
        rcases hst_τ.2.1 s' (hsub' hst_τ'.1) with h12 | h21
        · obtain ⟨n₁, hn₁, hf₁⟩ := mem_finSeqs.mp hs
          obtain ⟨n₂, hn₂, hf₂⟩ := mem_finSeqs.mp hs'
          obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁
          obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂
          by_cases hme : m₁ = m₂
          · subst hme
            have heq : s' = s := ZFSet.ext fun z ↦ ⟨fun hz ↦ h12 hz, fun hz ↦ by
              obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hf₁.1 hz)
              obtain ⟨b', hb'⟩ := hf₂.2 a ha
              have hbb : b' = b :=
                (apply_eq_of_mem (finSeqs_isFunction hs) (h12 hb'.1)).symm.trans
                  (apply_eq_of_mem (finSeqs_isFunction hs) hz)
              exact hbb ▸ hb'.1⟩
            rw [heq]
          · exfalso
            have hm_lt : m₂ < m₁ := by
              rcases lt_or_gt_of_ne hme with h | h
              · exfalso
                have hm₁_mem : zfNat.{u} m₁ ∈ zfNat m₂ := CaptureVertices.index_mem ⟨m₁, h⟩
                obtain ⟨y, hy⟩ := hf₂.2 (zfNat m₁) hm₁_mem
                have hmem_z : zfNat.{u} m₁ ∈ dom s := mem_dom.mpr ⟨y, h12 hy.1⟩
                rw [dom_eq_of_isFunc hf₁] at hmem_z
                exact ZFSet.mem_irrefl _ hmem_z
              · exact h
            have hm₂_mem : zfNat.{u} m₂ ∈ zfNat m₁ := CaptureVertices.index_mem ⟨m₂, hm_lt⟩
            have hk₀_mem : ZFSet.pair (zfNat m₂) (apply s (zfNat m₂)) ∈ s :=
              pair_apply_mem (isFunction_of_isFunc hf₁) ((dom_eq_of_isFunc hf₁).symm ▸ hm₂_mem)
            have hk₀_ω : apply s (zfNat m₂) ∈ ZFSet.omega.{u} :=
              apply_mem_codomain hf₁ hm₂_mem
            have hlab_in := hst_τ'.2.2 s' hst_τ'.1 (fun _ h ↦ h)
            obtain ⟨k, _, hk_gt, hk_lab⟩ :=
              (F.ultra s' hs').unbounded _ hlab_in _ hk₀_ω
            have hsn_T : snoc s' k ∈ val G τ := hsub' (ZFSet.mem_sep.mp hk_lab).2
            have hdom_s' : dom s' = zfNat m₂ := dom_eq_of_isFunc hf₂
            have hpair_k : ZFSet.pair (zfNat m₂) k ∈ snoc s' k :=
              mem_snoc.mpr (.inl (by rw [hdom_s']))
            rcases hst_τ.2.1 (snoc s' k) hsn_T with ha | hb
            · have hk_eq : k = apply s (zfNat m₂) :=
                (apply_eq_of_mem (finSeqs_isFunction hs) (ha hpair_k)).symm
              exact ZFSet.mem_irrefl _ (hk_eq ▸ hk_gt)
            · rcases mem_snoc.mp (hb hk₀_mem) with he | hs'm
              · have hk_eq : k = apply s (zfNat m₂) := (ZFSet.pair_inj.mp he).2.symm
                exact ZFSet.mem_irrefl _ (hk_eq ▸ hk_gt)
              · have hd : zfNat.{u} m₂ ∈ dom s' := mem_dom.mpr ⟨_, hs'm⟩
                rw [hdom_s'] at hd; exact ZFSet.mem_irrefl _ hd
        · exact h21
      obtain ⟨p'', hp''G, hp''1, hp''2⟩ := hG.directed hpG hp'G
      obtain ⟨s'', hs'', τ'', hτ'', hmem''⟩ := hp''G.2
      obtain ⟨w, hwH, hw1, hw2⟩ := hG_ro.choose.directed hmem' hmem''
      obtain ⟨q, hq, u, hu, σ, hσ, rfl, hf_w⟩ := mem_fanCarrier.mp (hG_ro.choose.subset hwH)
      obtain ⟨-, -, q₁, _, u₁, _, σ₁, _, p₁, _, s₁, _, τ₁, _, he₁, he₂,
        -, hs_le1, hsub_le1⟩ := fanProd_le_iff.mp hw1
      obtain ⟨rfl, hr1⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr1
      obtain ⟨rfl, hr2⟩ := ZFSet.pair_inj.mp he₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr2
      obtain ⟨-, -, q₂, _, u₂, _, σ₂, _, p₂, _, s₂, _, τ₂, _, he₃, he₄,
        hq_p'', -, -⟩ := fanProd_le_iff.mp hw2
      obtain ⟨rfl, hr3⟩ := ZFSet.pair_inj.mp he₃
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr3
      obtain ⟨rfl, hr4⟩ := ZFSet.pair_inj.mp he₄
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr4
      have hτ_sub_forced : ∃ r ∈ G,
          fanSubReq.Forced M.carrier P.P P.le r τ' τ (check P.one ∅) (check P.one ∅) := by
        have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
        have hτ'm := (name_of_mem_nicePool hτ').mem
        have hτm := (name_of_mem_nicePool hτ).mem
        have hcm := check_mem P.one_mem (empty_mem M.carrier)
        have hdef_sub : Definable1 M.carrier fun r ↦
            fanSubReq.Forced M.carrier P.P P.le r τ' τ (check P.one ∅) (check P.one ∅) ∨
            ∃ t ∈ finSeqs ZFSet.omega.{u},
              ForcesMem P r (check P.one t) τ' ∧
              ∀ r' ∈ P.P, P.Le r' r → ¬ ForcesMem P r' (check P.one t) τ := by
          have hPm := P.P_mem; have hlm := P.le_mem
          have hfs : Definable1 M.carrier fun r ↦
              fanSubReq.Forced M.carrier P.P P.le r τ' τ (check P.one ∅) (check P.one ∅) :=
            fanSubReq.forced_term (V := M.carrier)
              (P := fun _ ↦ P.P) (l := fun _ ↦ P.le) (p := fun ρ ↦ ρ 0)
              (a := fun _ ↦ τ') (b := fun _ ↦ τ)
              (c := fun _ ↦ check P.one ∅) (d := fun _ ↦ check P.one ∅)
              (.const hPm) (.const hlm) (.var 0) (.const hτ'm) (.const hτm)
              (.const hcm) (.const hcm)
          have hfm_c := definable3_forcesMem P
          have hchk := definable2_check (M := M.carrier) P.one_mem
          have h1 : Definable1 M.carrier fun r ↦
              fanSubReq.Forced M.carrier P.P P.le r τ' τ (check P.one ∅) (check P.one ∅) ∨
              ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ ct ∈ M.carrier, ct = check P.one t ∧
                ForcesMem P r ct τ' ∧
                ∀ r' ∈ P.P, P.Le r' r → ¬ ForcesMem P r' ct τ := by
            zfdef [hfs, hfm_c, hchk, CapturePatterns.le_def P]
          exact h1.of_iff fun _ _ ↦ or_congr_right (exists_congr fun t ↦ and_congr_right fun ht ↦
            ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
             fun h ↦ ⟨check P.one t,
               check_mem P.one_mem (TransitiveModel.trans (M := M.carrier) hfm ht), rfl, h⟩⟩)
        have hforcesMem_mono : ∀ {r₁ r₂ σ μ : ZFSet.{u}},
            P.Le r₁ r₂ → σ ∈ M.carrier → μ ∈ M.carrier →
            IsName P.P σ → IsName P.P μ → ForcesMem P r₂ σ μ → ForcesMem P r₁ σ μ :=
          fun hle hσm hμm hσn hμn hf ↦
            (forcesMem_iff_forall_generic M P hle.mem_left hσm hμm hσn hμn).mpr fun G' hG' hr₁ ↦
              (forcesMem_iff_forall_generic M P hle.mem_right hσm hμm hσn hμn).mp hf G' hG'
                (hG'.upward hr₁ hle.mem_right hle)
        have hd_sub : P.IsDense (ZFSet.sep (fun r ↦
            fanSubReq.Forced M.carrier P.P P.le r τ' τ (check P.one ∅) (check P.one ∅) ∨
            ∃ t ∈ finSeqs ZFSet.omega.{u},
              ForcesMem P r (check P.one t) τ' ∧
              ∀ r' ∈ P.P, P.Le r' r → ¬ ForcesMem P r' (check P.one t) τ) P.P) := by
          intro r hr
          by_cases hfor : ∀ G' : Set ZFSet.{u}, ∀ hG' : IsGeneric P G',
              r ∈ G' → val G' τ' ⊆ val G' τ
          · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl
              ((forced_fanSub_iff (hq := hr) (hσ := hτ') (hτ := hτ)).mpr hfor)⟩,
              P.le_refl r hr⟩
          · push Not at hfor
            obtain ⟨G', hG', hrG', hnsub⟩ := hfor
            have hex : ∃ t ∈ val G' τ', t ∉ val G' τ := by
              by_contra hno; push Not at hno; exact hnsub hno
            obtain ⟨t, ht1, ht2⟩ := hex
            have ht_seq : t ∈ finSeqs ZFSet.omega.{u} := (mem_val_nicePool hG' hτ').mp ht1 |>.1
            have htm : t ∈ M.carrier :=
              TransitiveModel.trans (M := M.carrier) hfm ht_seq
            obtain ⟨r₁, hr₁G', hf₁⟩ := (truth_mem hG' (check_mem P.one_mem htm) hτ'm
              (isName_check P.one_mem_P t) (name_of_mem_nicePool hτ').isName).mp
              (by rwa [val_check hG'.one_mem])
            have hno2 : ∃ r₂ ∈ G', ∀ r' ∈ P.P, P.Le r' r₂ →
                ¬ ForcesMem P r' (check P.one t) τ := by
              have hdef_n : Definable1 M.carrier fun r' ↦
                  ForcesMem P r' (check P.one t) τ ∨
                  ∀ w ∈ P.P, P.Le w r' → ¬ ForcesMem P w (check P.one t) τ := by
                have _ : check P.one t ∈ M.carrier := check_mem P.one_mem htm
                have _ := P.P_mem; have _ := P.le_mem
                zfdef [definable3_forcesMem P, CapturePatterns.le_def P]
              have hd_n : P.IsDense (ZFSet.sep (fun r' ↦
                  ForcesMem P r' (check P.one t) τ ∨
                  ∀ w ∈ P.P, P.Le w r' → ¬ ForcesMem P w (check P.one t) τ) P.P) := by
                intro a ha
                by_cases hw : ∃ w ∈ P.P, P.Le w a ∧ ForcesMem P w (check P.one t) τ
                · obtain ⟨w, hwP, hwa, hfw⟩ := hw
                  exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, .inl hfw⟩, hwa⟩
                · push Not at hw
                  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, .inr hw⟩, P.le_refl a ha⟩
              obtain ⟨r₂, hr₂G', hr₂E⟩ :=
                hG'.meets_dense _ (sep_mem_of_definable hdef_n P.P_mem) hd_n
              rcases (ZFSet.mem_sep.mp hr₂E).2 with hf2 | hn2
              · exfalso
                have := (truth_mem hG' (check_mem P.one_mem htm) hτm
                  (isName_check P.one_mem_P t) (name_of_mem_nicePool hτ).isName).mpr
                  ⟨r₂, hr₂G', hf2⟩
                rw [val_check hG'.one_mem] at this; exact ht2 this
              · exact ⟨r₂, hr₂G', hn2⟩
            obtain ⟨r₂, hr₂G', hn2⟩ := hno2
            obtain ⟨r₃, hr₃G', hr₃r, hr₃1⟩ := hG'.directed hrG' hr₁G'
            obtain ⟨r₄, hr₄G', hr₄3, hr₄2⟩ := hG'.directed hr₃G' hr₂G'
            have hr₄P := hG'.subset hr₄G'
            have hf₄ : ForcesMem P r₄ (check P.one t) τ' :=
              hforcesMem_mono (hr₄3.trans hr₃1) (check_mem P.one_mem htm) hτ'm
                (isName_check P.one_mem_P t) (name_of_mem_nicePool hτ').isName hf₁
            exact ⟨r₄, ZFSet.mem_sep.mpr ⟨hr₄P, .inr ⟨t, ht_seq, hf₄,
              fun r' hr'P hr'4 ↦ hn2 r' hr'P (hr'4.trans hr₄2)⟩⟩, hr₄3.trans hr₃r⟩
        obtain ⟨r, hrG, hrE⟩ := hG.meets_dense _ (sep_mem_of_definable hdef_sub P.P_mem) hd_sub
        rcases (ZFSet.mem_sep.mp hrE).2 with hfor | ⟨t, ht_seq, hf1, hn2⟩
        · exact ⟨r, hrG, hfor⟩
        · exfalso
          have htm : t ∈ M.carrier := TransitiveModel.trans hfm ht_seq
          have ht1 : t ∈ val G τ' := by
            have := (truth_mem hG (check_mem P.one_mem htm) hτ'm
              (isName_check P.one_mem_P t) (name_of_mem_nicePool hτ').isName).mpr ⟨r, hrG, hf1⟩
            rwa [val_check hG.one_mem] at this
          obtain ⟨r₂, hr₂G, hf2⟩ := (truth_mem hG (check_mem P.one_mem htm) hτm
            (isName_check P.one_mem_P t) (name_of_mem_nicePool hτ).isName).mp
            (by rw [val_check hG.one_mem]; exact hsub' ht1)
          obtain ⟨r₃, hr₃G, hr₃r, hr₃2⟩ := hG.directed hrG hr₂G
          exact hn2 r₃ (hG.subset hr₃G) hr₃r
            (hforcesMem_mono hr₃2 (check_mem P.one_mem htm) hτm
              (isName_check P.one_mem_P t) (name_of_mem_nicePool hτ).isName hf2)
      obtain ⟨r_sub, hr_subG, hr_sub_f⟩ := hτ_sub_forced
      obtain ⟨s_sub, hs_sub, τ_sub, hτ_sub, hmem_sub⟩ := hr_subG.2
      obtain ⟨w', hw'H, hw'1, hw'2⟩ := hG_ro.choose.directed hwH hmem_sub
      obtain ⟨q', hq', u', hu', σ', hσ', rfl, -⟩ := mem_fanCarrier.mp (hG_ro.choose.subset hw'H)
      obtain ⟨-, -, _, _, _, _, _, _, _, _, _, _, _, _, he₅, he₆, hq'q, hu'u, hσ'σ⟩ :=
        fanProd_le_iff.mp hw'1
      obtain ⟨rfl, hr5⟩ := ZFSet.pair_inj.mp he₅
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr5
      obtain ⟨rfl, hr6⟩ := ZFSet.pair_inj.mp he₆
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr6
      obtain ⟨-, -, _, _, _, _, _, _, _, _, _, _, _, _, he₇, he₈, hq'r, -, -⟩ :=
        fanProd_le_iff.mp hw'2
      obtain ⟨rfl, hr7⟩ := ZFSet.pair_inj.mp he₇
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr7
      obtain ⟨rfl, hr8⟩ := ZFSet.pair_inj.mp he₈
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr8
      have hle_target : (fanProdPoset P U_name hUn hfam).Le
          (ZFSet.pair q' (ZFSet.pair u' σ')) (ZFSet.pair p (ZFSet.pair s τ)) :=
        fanProd_le_iff.mpr ⟨hG_ro.choose.subset hw'H, hc,
          q', hq', u', hu', σ', hσ', p, hp, s, hs, τ, hτ, rfl, rfl,
          (hq'q.trans hq_p'').trans hp''1,
          (hss'.trans hs_le1).trans hu'u,
          (forced_fanSub_iff (hq := hq') (hσ := hσ') (hτ := hτ)).mpr fun G' hG' hq'G' ↦
            (((forced_fanSub_iff (hq := hq') (hσ := hσ') (hτ := hσ)).mp
              hσ'σ G' hG' hq'G').trans
              ((forced_fanSub_iff (hq := hq) (hσ := hσ) (hτ := hτ')).mp
                hsub_le1 G' hG' (hG'.upward hq'G' hq hq'q))).trans
              ((forced_fanSub_iff (hq := hr_subG.1) (hσ := hτ') (hτ := hτ)).mp
                hr_sub_f G' hG' (hG'.upward hq'G' hr_subG.1 hq'r))⟩
      exact hG_ro.choose.upward hw'H hc hle_target
  have hzt_W₁ : val H (fanLiftName P U_name hUn hfam z_name) ∈
      tuples W₁ (cantorRealsIn W₁) (zfNat n) := by
    have hv := val_fanLiftName hUn hfam hH hz_n
    rw [hv]
    have hsub : (M.extend P hG).carrier ⊆ W₁ := fun x hx ↦ by
      have h1 := projImage_ext_sub (hasProjection_fanFst hUn hfam) hG_ro.choose (by
        change x ∈ genericExtension _ _ _ at hx ⊢
        rwa [projImage_fanFst_eq_fanFst hUn hfam hG_ro.choose])
      change x ∈ (M.extend (roPoset (fanProdPoset P U_name hUn hfam)) hH).carrier
      rw [← hG_ro.choose_spec.2]
      exact h1
    exact cantor_tuples_sub hsub n hz_tup
  obtain ⟨Bp', hBp'W₁, hp_ev'⟩ := hasEval_cantor_lift hW₀W₁ hp_mem hp_ev
  obtain ⟨BI', hBI'W₁, hI_ev'⟩ := hasEval_cantor_lift hW₀W₁ hIV hI_ev
  have hC_iff : evalCodeOn W₁ n C (val H (fanLiftName P U_name hUn hfam z_name)) ↔
      evalCodeOn W₁ n (apply f_read p) (val H (fanLiftName P U_name hUn hfam z_name)) ∧
      evalCodeOn W₁ n (interCode W₀ n M_seq) (val H (fanLiftName P U_name hUn hfam z_name)) := by
    have hp_sub_W₁ := hp_sub
    have hI_sub_W₁ := hIsub
    let G₂ := ZFSet.pairSep
      (fun k D ↦ (k = zfNat 0 ∧ D = negCode (apply f_read p)) ∨
        (k ≠ zfNat 0 ∧ D = negCode (interCode W₀ n M_seq)))
      ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
    have hG₂_def : Definable2 W₀ fun k D ↦
        (k = zfNat 0 ∧ D = negCode (apply f_read p)) ∨
        (k ≠ zfNat 0 ∧ D = negCode (interCode W₀ n M_seq)) := by
      have _ : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans (M := W₀) hω (zfNat_mem_omega 0)
      have _ : negCode (apply f_read p) ∈ W₀ := negCode_mem hp_mem
      have _ : negCode (interCode W₀ n M_seq) ∈ W₀ := negCode_mem hIV
      zfdef
    have hG₂W₀ : G₂ ∈ W₀ := pairSep_mem hG₂_def hω (powersetIn_mem hCBm)
    have hG₂F : IsFunction G₂ := ⟨fun z hz ↦ by
        obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
      fun k _ _ h1 h2 ↦ by
        have h1' := (Filling.pair_mem_pairSep.mp h1).2.2
        have h2' := (Filling.pair_mem_pairSep.mp h2).2.2
        rcases h1' with ⟨e1, d1⟩ | ⟨n1, d1⟩ <;> rcases h2' with ⟨e2, d2⟩ | ⟨n2, d2⟩
        · exact d1.trans d2.symm
        · exact (n2 e1).elim
        · exact (n1 e2).elim
        · exact d1.trans d2.symm⟩
    have hneg_p := hasEval_negCode cantorRealsIn_mem hp_ev'
    have hneg_I := hasEval_negCode cantorRealsIn_mem hI_ev'
    have hG₂_0 : apply G₂ (zfNat 0) = negCode (apply f_read p) :=
      apply_eq_of_mem hG₂F (Filling.pair_mem_pairSep.mpr
        ⟨zfNat_mem_omega 0, (mem_powersetIn hCBm).mpr ⟨negCode_mem hp_mem,
          (hasEval_negCode cantorRealsIn_mem hp_ev).1⟩, .inl ⟨rfl, rfl⟩⟩)
    have hG₂_ne : ∀ k ∈ ZFSet.omega.{u}, k ≠ zfNat 0 →
        apply G₂ k = negCode (interCode W₀ n M_seq) := fun k hk hne ↦
      apply_eq_of_mem hG₂F (Filling.pair_mem_pairSep.mpr
        ⟨hk, (mem_powersetIn hCBm).mpr ⟨negCode_mem hIV,
          (hasEval_negCode cantorRealsIn_mem hI_ev).1⟩, .inr ⟨hne, rfl⟩⟩)
    have hG₂_sub : ∀ k ∈ ZFSet.omega.{u}, apply G₂ k ⊆ codeBase (zfNat n) := fun k hk ↦ by
      by_cases h0 : k = zfNat 0
      · subst h0; rw [hG₂_0]; exact (hasEval_negCode cantorRealsIn_mem hp_ev).1
      · rw [hG₂_ne k hk h0]; exact (hasEval_negCode cantorRealsIn_mem hI_ev).1
    let AG₂ (k : ZFSet.{u}) : ZFSet.{u} :=
      if k = zfNat 0 then CaptureTraces.neg (tuples W₁ (cantorRealsIn W₁) (zfNat n)) Bp'
      else CaptureTraces.neg (tuples W₁ (cantorRealsIn W₁) (zfNat n)) BI'
    have hG₂_ev : ∀ k ∈ ZFSet.omega.{u},
        HasEval W₁ (cantorRealsIn W₁) (zfNat n) (apply G₂ k) (AG₂ k) := fun k hk ↦ by
      by_cases h0 : k = zfNat 0
      · subst h0; rw [hG₂_0]; dsimp [AG₂]; rw [ite_eq_left rfl]; exact hneg_p
      · rw [hG₂_ne k hk h0]; dsimp [AG₂]; rw [ite_eq_right h0]; exact hneg_I
    have hC_eq : C = negCode (unionCode n G₂) := rfl
    rw [hC_eq, evalCodeOn_negCode
      (hasEval_unionCode cantorRealsIn_mem (hW₀W₁ hG₂W₀) hG₂_sub hG₂_ev) hzt_W₁,
      evalCodeOn_unionCode (hW₀W₁ hG₂W₀) hG₂_sub hG₂_ev hzt_W₁]
    rw [evalCodeOn_iff_of_hasEval hp_ev', evalCodeOn_iff_of_hasEval hI_ev']
    constructor
    · intro hno
      refine ⟨?_, ?_⟩
      · by_contra h1
        refine hno ⟨zfNat 0, zfNat_mem_omega 0, ?_⟩
        rw [hG₂_0, evalCodeOn_iff_of_hasEval hneg_p, ZFSet.mem_sdiff]
        exact ⟨hzt_W₁, h1⟩
      · by_contra h2
        refine hno ⟨zfNat 1, zfNat_mem_omega 1, ?_⟩
        have h10 : zfNat.{u} 1 ≠ zfNat 0 := fun h ↦ (by decide : (1 : ℕ) ≠ 0) (zfNat_injective h)
        rw [hG₂_ne _ (zfNat_mem_omega 1) h10, evalCodeOn_iff_of_hasEval hneg_I,
          ZFSet.mem_sdiff]
        exact ⟨hzt_W₁, h2⟩
    · rintro ⟨h1, h2⟩ ⟨k, hk, hev_k⟩
      by_cases h0 : k = zfNat 0
      · subst h0; rw [hG₂_0, evalCodeOn_iff_of_hasEval hneg_p, ZFSet.mem_sdiff] at hev_k
        exact hev_k.2 h1
      · rw [hG₂_ne k hk h0, evalCodeOn_iff_of_hasEval hneg_I, ZFSet.mem_sdiff] at hev_k
        exact hev_k.2 h2
  rw [hG_mem_iff, ← hC_eq_def, hC_iff, ← hread p hp, hIiff W₁ hW₀W₁ _ hzt_W₁]
  refine and_congr_right fun hpG ↦ ?_
  have hτ_K : val G τ ∈ K ↔ ∀ m ∈ ZFSet.omega.{u}, restrict b₀ m ∈ val G τ := by
    have hτP : val G τ ∈ (familySystem (hUn.value hG) (hfam G hG)).poset.P :=
      (fanCond_of_forced (hUn := hUn) (hs := hs) (hτ := hτ) hfor_c hG hpG).2.1
    rw [← hb_eq]
    exact generic_mem_iff_branch _ hK
      (fun T hTK u hTu z hz ↦ by
        have hseq := ((familySystem (hUn.value hG) (hfam G hG)).mem_poset.mp (hK.subset hTK)).1.2.1
        obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom (hseq hTu.1)).1 hz)
        exact (System.pair_mem_branch hK).mpr ⟨T, hTK, u, hTu, hz⟩)
      (System.isFunc_branch hK) hτP
  rw [hτ_K]
  refine forall₂_congr fun m hm ↦ ?_
  rw [hM_app m hm]
  have hr_fin : restrict b₀ m ∈ finSeqs ZFSet.omega.{u} := hres_fin m hm
  have hmem_val_iff : restrict b₀ m ∈ val G τ ↔ ∃ q ∈ downSlice P τ (restrict b₀ m), q ∈ G := by
    rw [mem_val_nicePool hG hτ, and_iff_right hr_fin]
    constructor
    · rintro ⟨q, hqG, hpair⟩
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hG.subset hqG, q, hG.subset hqG, hpair,
        P.le_refl q (hG.subset hqG)⟩, hqG⟩
    · rintro ⟨q, hqS, hqG⟩
      obtain ⟨_, r, hrP, hpair, hqr⟩ := ZFSet.mem_sep.mp hqS
      exact ⟨r, hG.upward hqG hrP hqr, hpair⟩
  rw [hmem_val_iff]
  rcases hg_tabR (restrict b₀ m) hr_fin with ⟨hemp, hg0⟩ | ⟨D_m, hD_mS, hgFunc, hgk, hmax⟩
  · unfold codeAtM; simp only [hg0, ite_true, hemp]
    rw [evalCodeOn_iff_of_hasEval (hasEval_emptyCode_of_sub hW₀W₁ hn)]
    exact ⟨fun ⟨_, hq, _⟩ ↦ (ZFSet.notMem_empty _ hq).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
  · by_cases hgm0 : apply g_tab (restrict b₀ m) = ∅
    · unfold codeAtM; simp only [hgm0, ite_true]
      rw [evalCodeOn_iff_of_hasEval (hasEval_emptyCode_of_sub hW₀W₁ hn)]
      refine ⟨fun ⟨q, hqS, _⟩ ↦ ?_, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
      obtain ⟨k, hk, _⟩ := hmax q hqS
      have hpair := pair_app_mem hgFunc hk
      rw [hgm0] at hpair; exact (ZFSet.notMem_empty _ hpair).elim
    · unfold codeAtM; simp only [hgm0, ite_false]
      let F_m := ZFSet.pairSep
        (fun k C ↦ k ∈ ZFSet.omega.{u} ∧
          C = apply f_read (apply (apply g_tab (restrict b₀ m)) k))
        ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
      have hdef_Fm : Definable2 W₀ fun k C ↦
          k ∈ ZFSet.omega.{u} ∧
            C = apply f_read (apply (apply g_tab (restrict b₀ m)) k) := by
        have hgmW₀ : apply g_tab (restrict b₀ m) ∈ W₀ :=
          apply_mem hg_tabW₀ (restrict_mem hb₀W₀ (TransitiveModel.trans (M := W₀) hω hm))
        have h : Definable2 W₀ fun k C ↦ k ∈ ZFSet.omega.{u} ∧
            ∃ a ∈ W₀, a = apply (apply g_tab (restrict b₀ m)) k ∧ C = apply f_read a := by
          zfdef [def_app, app_mem]
        refine h.of_iff fun σ hσ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, hC⟩ ↦ he ▸ hC,
           fun hC ↦ ⟨_, apply_mem hgmW₀ (hσ 0), rfl, hC⟩⟩
      have hFmW₀ : F_m ∈ W₀ := pairSep_mem hdef_Fm hω (powersetIn_mem hCBm)
      have hFmF : IsFunction F_m := ⟨fun z hz ↦ by
          obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
        fun _ _ _ h1 h2 ↦ (Filling.pair_mem_pairSep.mp h1).2.2.2.trans
          (Filling.pair_mem_pairSep.mp h2).2.2.2.symm⟩
      have hFm_app : ∀ k ∈ ZFSet.omega.{u},
          apply F_m k = apply f_read (apply (apply g_tab (restrict b₀ m)) k) := fun k hk ↦
        apply_eq_of_mem hFmF (Filling.pair_mem_pairSep.mpr
          ⟨hk, apply_mem_codomain hf_func (ZFSet.sep_subset (hgk k hk)), hk, rfl⟩)
      have hFm_sub : ∀ k ∈ ZFSet.omega.{u}, apply F_m k ⊆ codeBase (zfNat n) := fun k hk ↦ by
        rw [hFm_app k hk]
        exact ((mem_powersetIn hCBm).mp
          (apply_mem_codomain hf_func (ZFSet.sep_subset (hgk k hk)))).2
      have hFm_ev : ∀ k ∈ ZFSet.omega.{u},
          ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply F_m k) B := fun k hk ↦ by
        rw [hFm_app k hk]; exact hf_ev _ (ZFSet.sep_subset (hgk k hk))
      obtain ⟨_, _, _, hUiff⟩ := exists_eval_unionCode_of_sub hFmW₀ hFm_sub hFm_ev
      rw [hUiff W₁ hW₀W₁ _ hzt_W₁]
      constructor
      · rintro ⟨q, hqS, hqG⟩
        have hdef_d : Definable1 M.carrier fun r ↦
            (∃ k ∈ ZFSet.omega.{u}, P.Le r (apply (apply g_tab (restrict b₀ m)) k)) ∨
            ¬ P.Compat r q := by
          have hr_M : restrict b₀ m ∈ M.carrier :=
            TransitiveModel.trans (M := M.carrier) (finSeqs_mem_of_mem omega_mem) hr_fin
          have _ : apply g_tab (restrict b₀ m) ∈ M.carrier := apply_mem hg_tabM hr_M
          have _ : q ∈ M.carrier := TransitiveModel.trans P.P_mem (ZFSet.sep_subset hqS)
          have _ := P.P_mem; have _ := P.le_mem; have _ := omega_mem (M := M.carrier)
          zfdef [def_app, app_mem, CapturePatterns.le_def P, compat_def P]
        have hd_d : P.IsDense (ZFSet.sep (fun r ↦
            (∃ k ∈ ZFSet.omega.{u}, P.Le r (apply (apply g_tab (restrict b₀ m)) k)) ∨
            ¬ P.Compat r q) P.P) := by
          intro r hr
          by_cases hc_rq : P.Compat r q
          · obtain ⟨w, hw, hwr, hwq⟩ := hc_rq
            have hwS : w ∈ downSlice P τ (restrict b₀ m) := by
              obtain ⟨_, q₀, hq₀P, hp₀, hqq₀⟩ := ZFSet.mem_sep.mp hqS
              exact ZFSet.mem_sep.mpr ⟨hw, q₀, hq₀P, hp₀, hwq.trans hqq₀⟩
            obtain ⟨k, hk, w', hw', hw'w, hw'k⟩ := hmax w hwS
            exact ⟨w', ZFSet.mem_sep.mpr ⟨hw', .inl ⟨k, hk, hw'k⟩⟩, hw'w.trans hwr⟩
          · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc_rq⟩, P.le_refl r hr⟩
        obtain ⟨r, hrG, hrE⟩ := hG.meets_dense _ (sep_mem_of_definable hdef_d P.P_mem) hd_d
        rcases (ZFSet.mem_sep.mp hrE).2 with ⟨k, hk, hrk⟩ | hinc
        · exact ⟨k, hk, by
            rw [hFm_app k hk]
            exact (hread _ (ZFSet.sep_subset (hgk k hk))).mp
              (hG.upward hrG (ZFSet.sep_subset (hgk k hk)) hrk)⟩
        · exfalso
          obtain ⟨w, hwG, hwr, hwq⟩ := hG.directed hrG hqG
          exact hinc ⟨w, hG.subset hwG, hwr, hwq⟩
      · rintro ⟨k, hk, hev_k⟩
        rw [hFm_app k hk] at hev_k
        exact ⟨_, hgk k hk, (hread _ (ZFSet.sep_subset (hgk k hk))).mpr hev_k⟩

set_option linter.longDeclaration false in
/-- Read a single condition `c = (p, s, τ) ∈ (fanProdPoset P U_name).P` by a
deterministic Borel code `C ∈ W₀` of arity `n`, given an internal
condition-reading table `f_read ∈ W₀` on `P` and the generic branch `b₀ ∈ W₀`
of the ground Laver-fan generic. -/
theorem read_cond_fan_single (hccc : HasCCC M.carrier P)
    (hUn : Name P U_name)
    (hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name))
    (hn : 0 < n) {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    (hMW₀ : M.carrier ⊆ W₀)
    {f_read b₀ p s τ : ZFSet.{u}}
    (hf_mem : f_read ∈ W₀)
    (hf_func : ZFSet.IsFunc P.P (powersetIn W₀ (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ P.P,
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) B)
    (hb₀_mem : b₀ ∈ omegaFunsIn W₀)
    (hc : ZFSet.pair p (ZFSet.pair s τ) ∈ (fanProdPoset P U_name hUn hfam).P) :
    ∃ C ∈ W₀, C ⊆ codeBase (zfNat n) ∧
      (∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) C B) ∧
      ∀ (H : Set ZFSet.{u}) (hH : IsGeneric (roPoset (fanProdPoset P U_name hUn hfam)) H),
        let hG_ro := roPreFilter_generic hH
        let G := fanFst P (roPreFilter (fanProdPoset P U_name hUn hfam) H)
        let K := fanSnd P U_name hUn hfam (roPreFilter (fanProdPoset P U_name hUn hfam) H)
          hG_ro.choose
        let W₁ := (M.extend (roPoset (fanProdPoset P U_name hUn hfam)) hH).carrier
        W₀ ⊆ W₁ →
        branch K = b₀ →
        (∀ q ∈ P.P, q ∈ G ↔ evalCodeOn W₁ n (apply f_read q)
          (val H (fanLiftName P U_name hUn hfam z_name))) →
        IsName P.P z_name →
        val G z_name ∈ tuples (M.extend P (fanProd_fst_generic hG_ro.choose)).carrier
          (cantorRealsIn (M.extend P (fanProd_fst_generic hG_ro.choose)).carrier) (zfNat n) →
        (ZFSet.pair p (ZFSet.pair s τ) ∈ roPreFilter (fanProdPoset P U_name hUn hfam) H ↔
          evalCodeOn W₁ n C (val H (fanLiftName P U_name hUn hfam z_name))) := by
  have hτ : τ ∈ nicePool P := by
    obtain ⟨_, _, _, _, τ', hτ', heq, -⟩ := mem_fanCarrier.mp hc
    obtain ⟨-, hr⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp hr
    exact hτ'
  obtain ⟨g_tab, hg_tabM, -, hg_tabR⟩ := exists_enum_table hccc hτ
  exact ⟨fanCodeOfTable W₀ n f_read b₀ g_tab p,
    read_cond_fan_single_code hUn hfam hn hMW₀ hf_mem hf_func hf_ev hb₀_mem hg_tabM hg_tabR hc⟩

end TopologyByExample.Forcing.CaptureTheta
