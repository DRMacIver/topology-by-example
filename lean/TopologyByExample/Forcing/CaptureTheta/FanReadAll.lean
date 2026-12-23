/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanRead

/-!
# Reading arbitrary regular-open conditions on `fanProdPoset`

We extend `CaptureTheta.FanRead` from a single condition `(p, s, τ)` to any
regular-open condition `A ∈ roCarrier (fanProdPoset P U_name hUn hfam)`:

1. `exists_ro_antichain_table`: builds a ground table `H_tab ∈ M.carrier`
   mapping every `A ∈ roCarrier Q` (for ccc `Q`) to an internal surjection
   `ω → D_A` onto a countable maximal antichain `D_A ⊆ A`.
2. `exists_enum_table_all`: builds a single ground table `G_tab ∈ M.carrier`
   indexed by `τ ∈ nicePool P` supplying `exists_enum_table hccc hτ` uniformly.
3. `def_fanCodeOfTable`: definability of `fanCodeOfTable W₀ n f_read b₀ g_tab p`
   in `W₀`.
4. `exists_fan_read_table`: constructs an internal reading table
   `f_read' ∈ W₀` on `(roPoset (fanProdPoset P U_name hUn hfam)).P` from
   `f_read ∈ W₀` on `P.P` and the generic branch `b₀ ∈ omegaFunsIn W₀`.
5. `read_cond_fan`: immediate single-condition specialization reading any
   `A ∈ roCarrier (fanProdPoset P U_name hUn hfam)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureFan
open CaptureBorelStep CaptureIteration

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {W₀ : Set ZFSet.{u}}
  [TransitiveModel W₀] {U_name z_name A : ZFSet.{u}} {n : ℕ}

/-! ### Helpers -/

private theorem codeBase_mem_W (l : ℕ) : codeBase (zfNat.{u} l) ∈ W₀ := by
  have h0m : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hlm : zfNat.{u} l ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega l)
  have hpm := prod_mem omega_mem (prod_mem hlm (prod_mem omega_mem omega_mem))
  have hdef : Definable1 W₀ fun y ↦ ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := by
    zfdef
  exact prod_mem (finSeqs_mem_of_mem omega_mem)
    (union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hdef hpm))

private theorem pair_app_mem' {X Y f a : ZFSet.{u}} (hf : ZFSet.IsFunc X Y f) (ha : a ∈ X) :
    ZFSet.pair a (apply f a) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ha)

private theorem consSeq_mem_W : ∀ a ∈ W₀, ∀ b ∈ W₀, consSeq a b ∈ W₀ :=
  fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem ha hb

private theorem mem_shiftRel_local {k R w : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (hdom : ∀ s y, ZFSet.pair s y ∈ R → s ∈ finSeqs ZFSet.omega.{u}) :
    w ∈ shiftRel k R ↔ ∃ s y, ZFSet.pair s y ∈ R ∧ w = ZFSet.pair (consSeq k s) y := by
  constructor
  · intro hw
    obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hw
    exact ⟨s, _, hsy, rfl⟩
  · rintro ⟨s, y, hsy, rfl⟩
    have hs := hdom s y hsy
    exact (mem_shiftTable hk).mpr
      ⟨consSeq_mem_finSeqs hs hk, mem_ran.mpr ⟨s, hsy⟩, s, hs, rfl, hsy⟩

private theorem codeLabel_mem_W (l : ℕ) : codeLabel (zfNat.{u} l) ∈ W₀ := by
  have h0m : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hlm : zfNat.{u} l ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega l)
  have hpm := prod_mem omega_mem (prod_mem hlm (prod_mem omega_mem omega_mem))
  have hdef : Definable1 W₀ fun y ↦ ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := by
    zfdef
  exact union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hdef hpm)

private theorem def_isFunc_ω (V : Set ZFSet.{u}) [TransitiveModel V] :
    Definable2 V fun g D ↦ ZFSet.IsFunc ZFSet.omega.{u} D g := by
  have h : Definable2 V fun g D ↦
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

/-! ### 1. Uniform ground antichain and enumeration tables -/

/-- Ground table mapping every `A ∈ roCarrier Q` (for ccc `Q`) to an internal
surjection `ω → D_A` onto a countable maximal antichain `D_A ⊆ A`. -/
theorem exists_ro_antichain_table (hccc : HasCCC M.carrier Q) :
    ∃ H_tab ∈ M.carrier,
      ZFSet.IsFunc (roCarrier Q)
        (powersetIn M.carrier (ZFSet.prod ZFSet.omega.{u} Q.P)) H_tab ∧
      ∀ A ∈ roCarrier Q,
        ∃ D ⊆ A, D ∈ M.carrier ∧
          ZFSet.IsFunc ZFSet.omega.{u} D (apply H_tab A) ∧
          (∀ k ∈ ZFSet.omega.{u}, apply (apply H_tab A) k ∈ A) ∧
          (∀ d ∈ D, ∃ k ∈ ZFSet.omega.{u}, apply (apply H_tab A) k = d) ∧
          (∀ q ∈ A, ∃ k ∈ ZFSet.omega.{u}, Q.Compat q (apply (apply H_tab A) k)) := by
  have hω := omega_mem (M := M.carrier)
  have hQm := Q.P_mem
  have hQlm := Q.le_mem
  have hRm := (roPoset Q).P_mem
  have hdef_rel : Definable2 M.carrier fun A h ↦
      ∃ D ∈ powersetIn M.carrier Q.P,
        D ⊆ A ∧ ZFSet.IsFunc ZFSet.omega.{u} D h ∧
        (∀ d ∈ D, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair k d ∈ h) ∧
        ∀ q ∈ A, ∃ d ∈ D, Q.Compat q d := by
    have _ := powersetIn_mem hQm
    zfdef [def_isFunc_ω M.carrier, compat_def Q]
  obtain ⟨H_tab, hHM, hHF, hHR⟩ :=
    exists_selector_of_definable hRm (powersetIn_mem (prod_mem hω hQm)) hdef_rel
      fun A hA ↦ by
        obtain ⟨hAm, hAQ, hAne, -⟩ := mem_roCarrier.mp hA
        obtain ⟨D, hDM, hDA, hDc, hDmax⟩ := exists_countable_max_antichain hccc hAm hAQ
        have hDne : ∃ d₀ ∈ D, True := by
          have hAne' : ∃ q ∈ A, True := by
            by_contra hno; push Not at hno
            exact hAne (ZFSet.ext fun q ↦
              ⟨fun hq ↦ (hno q hq).elim, fun hq ↦ (ZFSet.notMem_empty q hq).elim⟩)
          obtain ⟨q, hqA, -⟩ := hAne'
          obtain ⟨d, hdD, -⟩ := hDmax q hqA
          exact ⟨d, hdD, trivial⟩
        obtain ⟨d₀, hd₀, -⟩ := hDne
        obtain ⟨h, hhM, hhF, hhS⟩ := exists_surj_of_countable_ne hDM hDc d₀ hd₀
        have hhsub : h ⊆ ZFSet.prod ZFSet.omega.{u} Q.P := fun z hz ↦ by
          obtain ⟨k, hk, d, hd, rfl⟩ := ZFSet.mem_prod.mp (hhF.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hk, hAQ (hDA hd)⟩
        exact ⟨h, (mem_powersetIn (prod_mem hω hQm)).mpr ⟨hhM, hhsub⟩,
          D, (mem_powersetIn hQm).mpr ⟨hDM, hDA.trans hAQ⟩,
          hDA, hhF, fun d hd ↦ by
            obtain ⟨k, hk, hke⟩ := hhS d hd
            exact ⟨k, hk, hke ▸ pair_app_mem' hhF hk⟩, hDmax⟩
  refine ⟨H_tab, hHM, hHF, fun A hA ↦ ?_⟩
  obtain ⟨D, hDp, hDA, hhF, hhS, hmax⟩ := hHR A hA
  refine ⟨D, hDA, ((mem_powersetIn hQm).mp hDp).1, hhF,
    fun k hk ↦ hDA (apply_mem_codomain hhF hk),
    fun d hd ↦ by
      obtain ⟨k, hk, hkd⟩ := hhS d hd
      exact ⟨k, hk, apply_eq_of_mem (isFunction_of_isFunc hhF) hkd⟩,
    fun q hq ↦ ?_⟩
  obtain ⟨d, hd, hcompat⟩ := hmax q hq
  obtain ⟨k, hk, hkd⟩ := hhS d hd
  have hke : apply (apply H_tab A) k = d := apply_eq_of_mem (isFunction_of_isFunc hhF) hkd
  exact ⟨k, hk, hke.symm ▸ hcompat⟩

/-- Uniform ground table `G_tab ∈ M.carrier` supplying `exists_enum_table`
simultaneously for every `τ ∈ nicePool P`. -/
theorem exists_enum_table_all (hccc : HasCCC M.carrier P) :
    ∃ G_tab ∈ M.carrier,
      ZFSet.IsFunc (nicePool P)
        (powersetIn M.carrier
          (ZFSet.prod (finSeqs ZFSet.omega.{u})
            (powersetIn M.carrier (ZFSet.prod ZFSet.omega.{u} P.P)))) G_tab ∧
      ∀ τ ∈ nicePool P,
        ZFSet.IsFunc (finSeqs ZFSet.omega.{u})
          (powersetIn M.carrier (ZFSet.prod ZFSet.omega.{u} P.P)) (apply G_tab τ) ∧
        ∀ t ∈ finSeqs ZFSet.omega.{u},
          (downSlice P τ t = ∅ ∧ apply (apply G_tab τ) t = ∅) ∨
          (∃ D ⊆ downSlice P τ t,
            ZFSet.IsFunc ZFSet.omega.{u} D (apply (apply G_tab τ) t) ∧
            (∀ k ∈ ZFSet.omega.{u}, apply (apply (apply G_tab τ) t) k ∈ downSlice P τ t) ∧
            (∀ q ∈ downSlice P τ t, ∃ k ∈ ZFSet.omega.{u},
              P.Compat q (apply (apply (apply G_tab τ) t) k))) := by
  have hω := omega_mem (M := M.carrier)
  have hPm := P.P_mem
  have hlm := P.le_mem
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hω
  have hnp := nicePool_mem P
  have hcod := powersetIn_mem (prod_mem hω hPm)
  have hchk := definable2_check (M := M.carrier) P.one_mem
  have hdef_sl : Definable3 M.carrier fun τ t q ↦ q ∈ downSlice P τ t := by
    have h : Definable3 M.carrier fun τ t q ↦ q ∈ P.P ∧
        ∃ r ∈ P.P, ∃ c ∈ M.carrier, c = check P.one t ∧ ZFSet.pair c r ∈ τ ∧ P.Le q r := by
      zfdef [hchk, CapturePatterns.le_def P]
    refine h.of_iff fun ρ hρ ↦ ?_
    simp only [downSlice, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, he, h1, h2⟩ ↦ ⟨he ▸ h1, h2⟩,
       fun ⟨h1, h2⟩ ↦ ⟨check P.one (ρ 1), check_mem P.one_mem (hρ 1), rfl, h1, h2⟩⟩
  have hdef_rel : Definable2 M.carrier fun τ g_tab ↦
      (∀ z ∈ g_tab, ∃ t ∈ finSeqs ZFSet.omega.{u},
        ∃ g ∈ powersetIn M.carrier (ZFSet.prod ZFSet.omega.{u} P.P), z = ZFSet.pair t g) ∧
      (∀ t ∈ finSeqs ZFSet.omega.{u},
        ∃ g ∈ powersetIn M.carrier (ZFSet.prod ZFSet.omega.{u} P.P),
          ZFSet.pair t g ∈ g_tab ∧
          (∀ g' ∈ powersetIn M.carrier (ZFSet.prod ZFSet.omega.{u} P.P),
            ZFSet.pair t g' ∈ g_tab → g' = g) ∧
          (((∀ q ∈ P.P, q ∉ downSlice P τ t) ∧ g = ∅) ∨
            (∃ D ∈ powersetIn M.carrier P.P,
              (∀ q ∈ D, q ∈ downSlice P τ t) ∧
              ZFSet.IsFunc ZFSet.omega.{u} D g ∧
              (∀ k ∈ ZFSet.omega.{u}, apply g k ∈ downSlice P τ t) ∧
              (∀ q ∈ P.P, q ∈ downSlice P τ t →
                ∃ k ∈ ZFSet.omega.{u}, P.Compat q (apply g k))))) := by
    have _ := powersetIn_mem hPm
    zfdef [hdef_sl, def_isFunc_ω M.carrier, def_app, app_mem, compat_def P]
  obtain ⟨G_tab, hGM, hGF, hGR⟩ :=
    exists_selector_of_definable hnp (powersetIn_mem (prod_mem hfm hcod)) hdef_rel
      fun τ hτ ↦ by
        obtain ⟨D_tab, hDM, -, hDR⟩ := exists_antichain_table hccc hτ
        have hdef_g : Definable2 M.carrier fun t g ↦
            (apply D_tab t = ∅ ∧ g = ∅) ∨
            (ZFSet.IsFunc ZFSet.omega.{u} (apply D_tab t) g ∧
              ∀ d ∈ apply D_tab t, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair k d ∈ g) := by
          zfdef [def_app, app_mem, def_isFunc_ω M.carrier]
        obtain ⟨g_tab, hgM, hgF, hgR⟩ := exists_selector_of_definable hfm hcod hdef_g
          fun t ht ↦ by
            obtain ⟨hsub, hcnt, -⟩ := hDR t ht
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
                  exact ⟨k, hk, hke ▸ pair_app_mem' hgFunc hk⟩⟩⟩
            · push Not at hne
              have hemp : apply D_tab t = ∅ := ZFSet.ext fun x ↦
                ⟨fun hx ↦ (hne x hx).elim, fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
              exact ⟨∅, (mem_powersetIn (prod_mem hω hPm)).mpr
                  ⟨empty_mem M.carrier, ZFSet.empty_subset _⟩, .inl ⟨hemp, rfl⟩⟩
        refine ⟨g_tab, (mem_powersetIn (prod_mem hfm hcod)).mpr ⟨hgM, hgF.1⟩,
          fun z hz ↦ by
            obtain ⟨t, ht, g, hg, rfl⟩ := ZFSet.mem_prod.mp (hgF.1 hz)
            exact ⟨t, ht, g, hg, rfl⟩,
          fun t ht ↦ ?_⟩
        obtain ⟨hsub, -, hmax⟩ := hDR t ht
        refine ⟨apply g_tab t, apply_mem_codomain hgF ht, pair_app_mem' hgF ht,
          fun g' _ hg' ↦ (apply_eq_of_mem (isFunction_of_isFunc hgF) hg').symm, ?_⟩
        rcases hgR t ht with ⟨hemp, hg0⟩ | ⟨hgFunc, hgSurj⟩
        · exact .inl ⟨fun q _ hq ↦ by
            obtain ⟨d, hd, -⟩ := hmax q hq
            exact ZFSet.notMem_empty d (hemp ▸ hd), hg0⟩
        · have hDtM : apply D_tab t ∈ M.carrier := apply_mem hDM (TransitiveModel.trans hfm ht)
          refine .inr ⟨apply D_tab t,
            (mem_powersetIn hPm).mpr ⟨hDtM, hsub.trans ZFSet.sep_subset⟩,
            hsub, hgFunc, fun k hk ↦ hsub (apply_mem_codomain hgFunc hk), fun q _ hq ↦ ?_⟩
          obtain ⟨d, hd, hc⟩ := hmax q hq
          obtain ⟨k, hk, hkd⟩ := hgSurj d hd
          have hke : apply (apply g_tab t) k = d :=
            apply_eq_of_mem (isFunction_of_isFunc hgFunc) hkd
          exact ⟨k, hk, hke.symm ▸ hc⟩
  refine ⟨G_tab, hGM, hGF, fun τ hτ ↦ ?_⟩
  obtain ⟨h1, h2⟩ := hGR τ hτ
  have hfunc : ZFSet.IsFunc (finSeqs ZFSet.omega.{u})
      (powersetIn M.carrier (ZFSet.prod ZFSet.omega.{u} P.P)) (apply G_tab τ) :=
    ⟨fun z hz ↦ by
        obtain ⟨t, ht, g, hg, rfl⟩ := h1 z hz
        exact ZFSet.pair_mem_prod.mpr ⟨ht, hg⟩,
      fun t ht ↦ by
        obtain ⟨g, _, htg, hu, -⟩ := h2 t ht
        exact ⟨g, htg, fun g' hg' ↦ hu g' (by
          obtain ⟨_, _, g'', hg'', he⟩ := h1 _ hg'
          have hpair := (ZFSet.pair_inj.mp he).2
          exact hpair ▸ hg'') hg'⟩⟩
  refine ⟨hfunc, fun t ht ↦ ?_⟩
  obtain ⟨g, _, htg, -, hcases⟩ := h2 t ht
  rw [apply_eq_of_mem (isFunction_of_isFunc hfunc) htg]
  rcases hcases with ⟨hemp, hg0⟩ | ⟨D, _, hDS, hgF, hgk, hmax⟩
  · exact .inl ⟨ZFSet.ext fun q ↦
      ⟨fun hq ↦ (hemp q (ZFSet.sep_subset hq) hq).elim,
       fun hq ↦ (ZFSet.notMem_empty q hq).elim⟩, hg0⟩
  · exact .inr ⟨D, hDS, hgF, hgk, fun q hq ↦ hmax q (ZFSet.sep_subset hq) hq⟩

/-! ### 2. Definability of `fanCodeOfTable` and reading table on `roPoset FP` -/

/-- Definability of `C = negCode D` inside `W₀` when `D ⊆ codeBase (zfNat n)`. -/
private theorem def_eq_negCode_sub (n : ℕ) :
    Definable2 W₀ fun D C ↦ D ⊆ codeBase (zfNat n) ∧ C = negCode D := by
  have hω := omega_mem (M := W₀)
  have h0m : (∅ : ZFSet.{u}) ∈ W₀ := empty_mem W₀
  have h0n : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have hfm : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem hω
  have hlm : codeLabel (zfNat.{u} n) ∈ W₀ := codeLabel_mem_W n
  have hcbm : codeBase (zfNat.{u} n) ∈ W₀ := codeBase_mem_W n
  have h : Definable2 W₀ fun D C ↦ D ⊆ codeBase (zfNat n) ∧ ∀ w ∈ W₀,
      w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 0) ∨
        ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
          ZFSet.pair s y ∈ D ∧ w = ZFSet.pair (consSeq (zfNat 0) s) y := by
    zfdef [CaptureBorelStep.def_consSeq, consSeq_mem_W]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hsub ↦ ?_
  have hmem_neg : ∀ w, w ∈ negCode (ρ 0) ↔ w = ZFSet.pair ∅ (zfNat 0) ∨
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
        ZFSet.pair s y ∈ ρ 0 ∧ w = ZFSet.pair (consSeq (zfNat 0) s) y := by
    intro w
    change w ∈ insert (ZFSet.pair ∅ (zfNat 0)) (shiftRel (zfNat 0) (ρ 0)) ↔ _
    rw [ZFSet.mem_insert_iff, mem_shiftRel_local (zfNat_mem_omega 0)
      (fun _ _ hp ↦ (ZFSet.pair_mem_prod.mp (hsub hp)).1)]
    exact or_congr_right ⟨fun ⟨s, y, hsy, hw⟩ ↦ by
        obtain ⟨hs, hy⟩ := ZFSet.pair_mem_prod.mp (hsub hsy)
        exact ⟨s, hs, y, hy, hsy, hw⟩,
      fun ⟨s, _, y, _, hsy, hw⟩ ↦ ⟨s, y, hsy, hw⟩⟩
  have hnm : negCode (ρ 0) ∈ W₀ := negCode_mem (hρ 0)
  constructor
  · intro hall; ext w
    by_cases hw : w ∈ W₀
    · exact (hall w hw).trans (hmem_neg w).symm
    · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
        fun h1 ↦ (hw (TransitiveModel.trans hnm h1)).elim⟩
  · intro he w _; rw [he]; exact hmem_neg w

/-- Definability of `C = interCode W₀ n F` inside `W₀` when every
`apply F k ⊆ codeBase (zfNat n)`. -/
private theorem def_eq_interCode_sub (n : ℕ) :
    Definable2 W₀ fun F C ↦
      (∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧
      C = interCode W₀ n F := by
  have hω := omega_mem (M := W₀)
  have h0m : (∅ : ZFSet.{u}) ∈ W₀ := empty_mem W₀
  have h0n : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have h1n : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 1)
  have hfm : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem hω
  have hlm : codeLabel (zfNat.{u} n) ∈ W₀ := codeLabel_mem_W n
  have hcbm : codeBase (zfNat.{u} n) ∈ W₀ := codeBase_mem_W n
  have hpcbm : powersetIn W₀ (codeBase (zfNat.{u} n)) ∈ W₀ := powersetIn_mem hcbm
  have hneg := def_eq_negCode_sub (W₀ := W₀) n
  have hmem_neg_sub : ∀ {D : ZFSet.{u}}, D ⊆ codeBase (zfNat n) →
      negCode D ⊆ codeBase (zfNat n) := by
    intro D hD w hw
    rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
    · exact ZFSet.pair_mem_prod.mpr
        ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
          ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
           fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
         ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
    · obtain ⟨s, y, hsy, rfl⟩ := (mem_shiftRel_local (zfNat_mem_omega 0)
        (fun _ _ hp ↦ (ZFSet.pair_mem_prod.mp (hD hp)).1)).mp hsh
      obtain ⟨hs, hy⟩ := ZFSet.pair_mem_prod.mp (hD hsy)
      exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), hy⟩
  have h : Definable2 W₀ fun F C ↦
      (∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧
      ∃ U ∈ powersetIn W₀ (codeBase (zfNat n)),
        (∀ w ∈ W₀, w ∈ U ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
          (w ∈ codeBase (zfNat n) ∧
            ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
            ∃ y ∈ codeLabel (zfNat n),
              ∃ D ∈ W₀, (apply F k ⊆ codeBase (zfNat n) ∧ D = negCode (apply F k)) ∧
              ZFSet.pair t y ∈ D ∧ w = ZFSet.pair (consSeq k t) y)) ∧
        (U ⊆ codeBase (zfNat n) ∧ C = negCode U) := by
    zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, consSeq_mem_W, hneg]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hsub ↦ ?_
  let G := ZFSet.pairSep (fun k D ↦ k ∈ ZFSet.omega.{u} ∧ D = negCode (apply (ρ 0) k))
    ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
  have hdef_G : Definable2 W₀ fun k D ↦
      k ∈ ZFSet.omega.{u} ∧ D = negCode (apply (ρ 0) k) := by
    have _ : ρ 0 ∈ W₀ := hρ 0
    have h1 : Definable2 W₀ fun k D ↦ k ∈ ZFSet.omega.{u} ∧
        ∃ a ∈ W₀, a = apply (ρ 0) k ∧ (a ⊆ codeBase (zfNat n) ∧ D = negCode a) := by
      zfdef [def_app, app_mem, hneg]
    exact h1.of_iff fun σ hσ ↦ and_congr_right fun hk ↦
      ⟨fun ⟨_, _, he, _, hD⟩ ↦ he ▸ hD,
       fun hD ↦ ⟨apply (ρ 0) (σ 0), apply_mem (hρ 0) (hσ 0), rfl, hsub (σ 0) hk, hD⟩⟩
  have hGW₀ : G ∈ W₀ := pairSep_mem hdef_G hω hpcbm
  have hGF : IsFunction G := ⟨fun z hz ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦ (Filling.pair_mem_pairSep.mp h1).2.2.2.trans
      (Filling.pair_mem_pairSep.mp h2).2.2.2.symm⟩
  have hG_app : ∀ k ∈ ZFSet.omega.{u}, apply G k = negCode (apply (ρ 0) k) := fun k hk ↦
    apply_eq_of_mem hGF (Filling.pair_mem_pairSep.mpr
      ⟨hk, (mem_powersetIn hcbm).mpr
        ⟨negCode_mem (apply_mem (hρ 0) (TransitiveModel.trans (M := W₀) hω hk)),
         hmem_neg_sub (hsub k hk)⟩, hk, rfl⟩)
  have hU_mem : unionCode n G ∈ powersetIn W₀ (codeBase (zfNat n)) :=
    (mem_powersetIn hcbm).mpr ⟨unionCode_mem n hGW₀, unionCode_sub_base n G⟩
  have hU_iff : ∀ w, w ∈ unionCode n G ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
      (w ∈ codeBase (zfNat n) ∧
        ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
        ∃ y ∈ codeLabel (zfNat n),
          ∃ D ∈ W₀, (apply (ρ 0) k ⊆ codeBase (zfNat n) ∧ D = negCode (apply (ρ 0) k)) ∧
          ZFSet.pair t y ∈ D ∧ w = ZFSet.pair (consSeq k t) y) := by
    intro w; rw [unionCode, ZFSet.mem_insert_iff, ZFSet.mem_sep]
    refine or_congr_right (and_congr_right fun _ ↦
      exists_congr fun k ↦ and_congr_right fun hk ↦ ?_)
    rw [hG_app k hk]
    exact exists_congr fun t ↦ and_congr_right fun _ ↦
      exists_congr fun y ↦ and_congr_right fun _ ↦
        ⟨fun ⟨hp, he⟩ ↦ ⟨negCode (apply (ρ 0) k),
            negCode_mem (apply_mem (hρ 0) (TransitiveModel.trans hω hk)),
            ⟨hsub k hk, rfl⟩, hp, he⟩,
         fun ⟨_, _, ⟨_, rfl⟩, hp, he⟩ ↦ ⟨hp, he⟩⟩
  constructor
  · rintro ⟨U, hUp, hall, -, hC⟩
    have hUeq : U = unionCode n G := ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ W₀
      · exact (hall w hw).trans (hU_iff w).symm
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans ((mem_powersetIn hcbm).mp hUp).1 h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans ((mem_powersetIn hcbm).mp hU_mem).1 h1)).elim⟩
    rw [hC, hUeq]; rfl
  · intro hC
    exact ⟨unionCode n G, hU_mem, fun w _ ↦ hU_iff w, unionCode_sub_base n G, hC⟩

set_option linter.longDeclaration false in
/-- Definability of `C = fanCodeOfTable W₀ n f_read b₀ g_tab p` inside `W₀`,
assuming `M.carrier ⊆ W₀`, `f_read : P.P → powersetIn W₀ (codeBase n)`, and
`g_tab` maps `finSeqs ω` into `ω → P.P`. -/
theorem def_fanCodeOfTable (P : ForcingPoset M.carrier) (hMW₀ : M.carrier ⊆ W₀)
    {f_read b₀ : ZFSet.{u}}
    (hf_mem : f_read ∈ W₀)
    (hf_func : ZFSet.IsFunc P.P (powersetIn W₀ (codeBase (zfNat n))) f_read)
    (hb₀_mem : b₀ ∈ omegaFunsIn W₀) :
    Definable3 W₀ fun g_tab p C ↦
      p ∈ P.P ∧
      (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
        apply g_tab t = ∅ ∨ apply (apply g_tab t) k ∈ P.P) ∧
      C = fanCodeOfTable W₀ n f_read b₀ g_tab p := by
  have hω := omega_mem (M := W₀)
  have hPm : P.P ∈ W₀ := hMW₀ P.P_mem
  have h0n : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have h1n : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 1)
  have h0m : (∅ : ZFSet.{u}) ∈ W₀ := empty_mem W₀
  have hfm : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem hω
  have hlm : codeLabel (zfNat.{u} n) ∈ W₀ := codeLabel_mem_W n
  have hcbm : codeBase (zfNat.{u} n) ∈ W₀ := codeBase_mem_W n
  have hpcbm : powersetIn W₀ (codeBase (zfNat.{u} n)) ∈ W₀ := powersetIn_mem hcbm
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
  have hf_sub : ∀ q ∈ P.P, apply f_read q ⊆ codeBase (zfNat n) := fun q hq ↦
    ((mem_powersetIn (M := W₀) hcbm).mp (apply_mem_codomain hf_func hq)).2
  have hmem_neg_sub : ∀ {D : ZFSet.{u}}, D ⊆ codeBase (zfNat n) →
      negCode D ⊆ codeBase (zfNat n) := by
    intro D hD w hw
    rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
    · exact ZFSet.pair_mem_prod.mpr
        ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
          ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
           fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
         ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
    · obtain ⟨s, y, hsy, rfl⟩ := (mem_shiftRel_local (zfNat_mem_omega 0)
        (fun _ _ hp ↦ (ZFSet.pair_mem_prod.mp (hD hp)).1)).mp hsh
      obtain ⟨hs, hy⟩ := ZFSet.pair_mem_prod.mp (hD hsy)
      exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), hy⟩
  have hres := def_eq_restrict hb₀W₀
  have huc := def_unionCode_comp hf_mem n
  have hneg := def_eq_negCode_sub (W₀ := W₀) n
  have hic := def_eq_interCode_sub (W₀ := W₀) n
  have hdef_pairInter : Definable3 W₀ fun D₁ D₂ C ↦
      D₁ ⊆ codeBase (zfNat n) ∧ D₂ ⊆ codeBase (zfNat n) ∧ C = pairInterCode W₀ n D₁ D₂ := by
    have h1 : Definable3 W₀ fun D₁ D₂ C ↦
        D₁ ⊆ codeBase (zfNat n) ∧ D₂ ⊆ codeBase (zfNat n) ∧
        ∃ N₁ ∈ powersetIn W₀ (codeBase (zfNat n)), (D₁ ⊆ codeBase (zfNat n) ∧ N₁ = negCode D₁) ∧
        ∃ N₂ ∈ powersetIn W₀ (codeBase (zfNat n)), (D₂ ⊆ codeBase (zfNat n) ∧ N₂ = negCode D₂) ∧
        ∃ U ∈ powersetIn W₀ (codeBase (zfNat n)),
          (∀ w ∈ W₀, w ∈ U ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
            (w ∈ codeBase (zfNat n) ∧
              ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
              ∃ y ∈ codeLabel (zfNat n),
                ((k = zfNat 0 ∧ ZFSet.pair t y ∈ N₁) ∨ (k ≠ zfNat 0 ∧ ZFSet.pair t y ∈ N₂)) ∧
                w = ZFSet.pair (consSeq k t) y)) ∧
          (U ⊆ codeBase (zfNat n) ∧ C = negCode U) := by
      zfdef [hneg, CaptureBorelStep.def_consSeq, consSeq_mem_W]
    refine h1.of_iff fun ρ hρ ↦ and_congr_right fun h1s ↦ and_congr_right fun h2s ↦ ?_
    let G₂ := ZFSet.pairSep
      (fun k D ↦ (k = zfNat 0 ∧ D = negCode (ρ 0)) ∨ (k ≠ zfNat 0 ∧ D = negCode (ρ 1)))
      ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
    have hG₂_def : Definable2 W₀ fun k D ↦
        (k = zfNat 0 ∧ D = negCode (ρ 0)) ∨ (k ≠ zfNat 0 ∧ D = negCode (ρ 1)) := by
      have _ : negCode (ρ 0) ∈ W₀ := negCode_mem (hρ 0)
      have _ : negCode (ρ 1) ∈ W₀ := negCode_mem (hρ 1)
      zfdef
    have hG₂W₀ : G₂ ∈ W₀ := pairSep_mem hG₂_def hω hpcbm
    have hG₂F : IsFunction G₂ := ⟨fun z hz ↦ by
        obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
      fun _ _ _ ha hb ↦ by
        rcases (Filling.pair_mem_pairSep.mp ha).2.2 with ⟨e1, d1⟩ | ⟨n1, d1⟩ <;>
        rcases (Filling.pair_mem_pairSep.mp hb).2.2 with ⟨e2, d2⟩ | ⟨n2, d2⟩
        · exact d1.trans d2.symm
        · exact (n2 e1).elim
        · exact (n1 e2).elim
        · exact d1.trans d2.symm⟩
    have hG₂_0 : apply G₂ (zfNat 0) = negCode (ρ 0) :=
      apply_eq_of_mem hG₂F (Filling.pair_mem_pairSep.mpr
        ⟨zfNat_mem_omega 0, (mem_powersetIn hcbm).mpr
          ⟨negCode_mem (hρ 0), hmem_neg_sub h1s⟩, .inl ⟨rfl, rfl⟩⟩)
    have hG₂_ne : ∀ k ∈ ZFSet.omega.{u}, k ≠ zfNat 0 → apply G₂ k = negCode (ρ 1) :=
      fun k hk hne ↦ apply_eq_of_mem hG₂F (Filling.pair_mem_pairSep.mpr
        ⟨hk, (mem_powersetIn hcbm).mpr
          ⟨negCode_mem (hρ 1), hmem_neg_sub h2s⟩, .inr ⟨hne, rfl⟩⟩)
    have hU_mem : unionCode n G₂ ∈ powersetIn W₀ (codeBase (zfNat n)) :=
      (mem_powersetIn hcbm).mpr ⟨unionCode_mem n hG₂W₀, unionCode_sub_base n G₂⟩
    have hU_iff : ∀ w, w ∈ unionCode n G₂ ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
        (w ∈ codeBase (zfNat n) ∧
          ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat n),
            ((k = zfNat 0 ∧ ZFSet.pair t y ∈ negCode (ρ 0)) ∨
             (k ≠ zfNat 0 ∧ ZFSet.pair t y ∈ negCode (ρ 1))) ∧
            w = ZFSet.pair (consSeq k t) y) := by
      intro w; rw [unionCode, ZFSet.mem_insert_iff, ZFSet.mem_sep]
      refine or_congr_right (and_congr_right fun _ ↦
        exists_congr fun k ↦ and_congr_right fun hk ↦ ?_)
      by_cases h0 : k = zfNat 0
      · subst h0; rw [hG₂_0]; simp
      · rw [hG₂_ne k hk h0]; simp [h0]
    constructor
    · rintro ⟨_, _, ⟨-, rfl⟩, _, _, ⟨-, rfl⟩, U, hUp, hall, -, hC⟩
      have hUeq : U = unionCode n G₂ := ZFSet.ext fun w ↦ by
        by_cases hw : w ∈ W₀
        · exact (hall w hw).trans (hU_iff w).symm
        · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans ((mem_powersetIn hcbm).mp hUp).1 h1)).elim,
            fun h1 ↦ (hw (TransitiveModel.trans ((mem_powersetIn hcbm).mp hU_mem).1 h1)).elim⟩
      rw [hC, hUeq]; rfl
    · intro hC
      exact ⟨negCode (ρ 0), (mem_powersetIn hcbm).mpr ⟨negCode_mem (hρ 0), hmem_neg_sub h1s⟩,
        ⟨h1s, rfl⟩,
        negCode (ρ 1), (mem_powersetIn hcbm).mpr ⟨negCode_mem (hρ 1), hmem_neg_sub h2s⟩,
        ⟨h2s, rfl⟩,
        unionCode n G₂, hU_mem, fun w _ ↦ hU_iff w, unionCode_sub_base n G₂, hC⟩
  have hdef_at : Definable3 W₀ fun g_tab m D ↦
      m ∈ ZFSet.omega.{u} ∧
      (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
        apply g_tab t = ∅ ∨ apply (apply g_tab t) k ∈ P.P) ∧
      D = fanCodeAtM W₀ n f_read b₀ g_tab m := by
    have _ : emptyCode W₀ n ∈ W₀ := emptyCode_mem n
    have h1 : Definable3 W₀ fun g_tab m D ↦ m ∈ ZFSet.omega.{u} ∧
        (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
          apply g_tab t = ∅ ∨ apply (apply g_tab t) k ∈ P.P) ∧
        ∃ t ∈ W₀, t = restrict b₀ m ∧
        ∃ gm ∈ W₀, gm = apply g_tab t ∧
          ((gm = ∅ ∧ D = emptyCode W₀ n) ∨
           (gm ≠ ∅ ∧
             (∀ k ∈ ZFSet.omega.{u}, apply f_read (apply gm k) ⊆ codeBase (zfNat n)) ∧
             D = unionCode n (ZFSet.pairSep
               (fun k E ↦ k ∈ ZFSet.omega.{u} ∧ E = apply f_read (apply gm k))
               ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))))) := by
      zfdef [hres, def_app, app_mem, huc]
    refine h1.of_iff fun ρ hρ ↦ and_congr_right fun hm ↦ and_congr_right fun hgok ↦ ?_
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, ⟨he, hD⟩ | ⟨hne, -, hD⟩⟩
      · unfold fanCodeAtM; simp [he, hD]
      · unfold fanCodeAtM; simp [hne, hD]
    · intro hD
      have hrm : restrict b₀ (ρ 1) ∈ W₀ := restrict_mem hb₀W₀ (hρ 1)
      have hgm : apply (ρ 0) (restrict b₀ (ρ 1)) ∈ W₀ := apply_mem (hρ 0) hrm
      refine ⟨restrict b₀ (ρ 1), hrm, rfl, apply (ρ 0) (restrict b₀ (ρ 1)), hgm, rfl, ?_⟩
      by_cases he : apply (ρ 0) (restrict b₀ (ρ 1)) = ∅
      · exact .inl ⟨he, by unfold fanCodeAtM at hD; simpa [he] using hD⟩
      · refine .inr ⟨he, fun k hk ↦ ?_, by unfold fanCodeAtM at hD; simpa [he] using hD⟩
        exact hf_sub _ ((hgok _ (hres_fin _ hm) k hk).resolve_left he)
  have h1 : Definable3 W₀ fun g_tab p C ↦
      p ∈ P.P ∧
      (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
        apply g_tab t = ∅ ∨ apply (apply g_tab t) k ∈ P.P) ∧
      ∃ M_seq ∈ powersetIn W₀ (ZFSet.prod ZFSet.omega.{u}
          (powersetIn W₀ (codeBase (zfNat n)))),
        (∀ z ∈ M_seq, ∃ m ∈ ZFSet.omega.{u},
          ∃ D ∈ powersetIn W₀ (codeBase (zfNat n)), z = ZFSet.pair m D ∧
          (m ∈ ZFSet.omega.{u} ∧
            (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
              apply g_tab t = ∅ ∨ apply (apply g_tab t) k ∈ P.P) ∧
            D = fanCodeAtM W₀ n f_read b₀ g_tab m)) ∧
        (∀ m ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn W₀ (codeBase (zfNat n)),
          ZFSet.pair m D ∈ M_seq) ∧
        ∃ I ∈ powersetIn W₀ (codeBase (zfNat n)),
          ((∀ k ∈ ZFSet.omega.{u}, apply M_seq k ⊆ codeBase (zfNat n)) ∧
            I = interCode W₀ n M_seq) ∧
          ∃ fp ∈ W₀, fp = apply f_read p ∧
            (fp ⊆ codeBase (zfNat n) ∧ I ⊆ codeBase (zfNat n) ∧ C = pairInterCode W₀ n fp I) := by
    have _ := powersetIn_mem (prod_mem hω hpcbm)
    zfdef [hdef_at, hic, hdef_pairInter, def_app, app_mem]
  have hat_sub : ∀ {g_tab : ZFSet.{u}}, g_tab ∈ W₀ →
      (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
        apply g_tab t = ∅ ∨ apply (apply g_tab t) k ∈ P.P) →
      ∀ m ∈ ZFSet.omega.{u},
        fanCodeAtM W₀ n f_read b₀ g_tab m ∈ powersetIn W₀ (codeBase (zfNat n)) := by
    intro g_tab hgW₀ hgok m hm
    by_cases he : apply g_tab (restrict b₀ m) = ∅
    · unfold fanCodeAtM; simp only [he, ite_true]
      exact (mem_powersetIn hcbm).mpr ⟨emptyCode_mem n,
        hmem_neg_sub (unionCode_sub_base n _)⟩
    · unfold fanCodeAtM; simp only [he, ite_false]
      have hgmW₀ : apply g_tab (restrict b₀ m) ∈ W₀ :=
        apply_mem hgW₀ (restrict_mem hb₀W₀ (TransitiveModel.trans hω hm))
      have hFdef : Definable2 W₀ fun k E ↦ k ∈ ZFSet.omega.{u} ∧
          E = apply f_read (apply (apply g_tab (restrict b₀ m)) k) := by
        have h : Definable2 W₀ fun k E ↦ k ∈ ZFSet.omega.{u} ∧
            ∃ a ∈ W₀, a = apply (apply g_tab (restrict b₀ m)) k ∧ E = apply f_read a := by
          zfdef [def_app, app_mem]
        exact h.of_iff fun σ hσ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, ea, eE⟩ ↦ ea ▸ eE, fun eE ↦ ⟨_, apply_mem hgmW₀ (hσ 0), rfl, eE⟩⟩
      exact (mem_powersetIn hcbm).mpr
        ⟨unionCode_mem n (pairSep_mem hFdef hω hpcbm), unionCode_sub_base n _⟩
  refine h1.of_iff fun ρ hρ ↦ and_congr_right fun hp ↦ and_congr_right fun hgok ↦ ?_
  let M_seq := ZFSet.pairSep (fun m D ↦ m ∈ ZFSet.omega.{u} ∧
      D = fanCodeAtM W₀ n f_read b₀ (ρ 0) m) ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
  have hM_def : Definable2 W₀ fun m D ↦
      m ∈ ZFSet.omega.{u} ∧ D = fanCodeAtM W₀ n f_read b₀ (ρ 0) m := by
    have h' : Definable2 W₀ fun m D ↦ m ∈ ZFSet.omega.{u} ∧
        (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
          apply (ρ 0) t = ∅ ∨ apply (apply (ρ 0) t) k ∈ P.P) ∧
        D = fanCodeAtM W₀ n f_read b₀ (ρ 0) m := by
      have _ : ρ 0 ∈ W₀ := hρ 0
      zfdef [hdef_at]
    exact h'.of_iff fun σ _ ↦ and_congr_right fun _ ↦
      ⟨And.right, fun h ↦ ⟨hgok, h⟩⟩
  have hMW : M_seq ∈ W₀ := pairSep_mem hM_def hω hpcbm
  have hMF : IsFunction M_seq := ⟨fun z hz ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
    fun _ _ _ ha hb ↦ (Filling.pair_mem_pairSep.mp ha).2.2.2.trans
      (Filling.pair_mem_pairSep.mp hb).2.2.2.symm⟩
  have hM_app : ∀ m ∈ ZFSet.omega.{u}, apply M_seq m = fanCodeAtM W₀ n f_read b₀ (ρ 0) m :=
    fun m hm ↦ apply_eq_of_mem hMF (Filling.pair_mem_pairSep.mpr
      ⟨hm, hat_sub (hρ 0) hgok m hm, hm, rfl⟩)
  have hM_sub : ∀ m ∈ ZFSet.omega.{u}, apply M_seq m ⊆ codeBase (zfNat n) := fun m hm ↦ by
    rw [hM_app m hm]; exact ((mem_powersetIn hcbm).mp (hat_sub (hρ 0) hgok m hm)).2
  have hI_mem : interCode W₀ n M_seq ∈ powersetIn W₀ (codeBase (zfNat n)) :=
    (mem_powersetIn hcbm).mpr ⟨interCode_mem n hMW (fun m hm _ _ h ↦
      (ZFSet.pair_mem_prod.mp (hM_sub m hm h)).1), by
      intro w hw
      rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
      · exact ZFSet.pair_mem_prod.mpr
          ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
            ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
             fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
           ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
      · obtain ⟨s, y, hsy, rfl⟩ := (mem_shiftRel_local (zfNat_mem_omega 0)
          (fun _ _ h ↦ (ZFSet.pair_mem_prod.mp (unionCode_sub_base n _ h)).1)).mp hsh
        obtain ⟨hs, hy⟩ := ZFSet.pair_mem_prod.mp (unionCode_sub_base n _ hsy)
        exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), hy⟩⟩
  constructor
  · rintro ⟨M', _, hM'1, hM'2, _, _, ⟨-, rfl⟩, _, _, rfl, ⟨-, -, hC⟩⟩
    have hM'eq : M' = M_seq := ZFSet.ext fun z ↦ by
      constructor
      · intro hz
        obtain ⟨m, hm, D, hDp, rfl, -, -, hDeq⟩ := hM'1 z hz
        exact Filling.pair_mem_pairSep.mpr ⟨hm, hDp, hm, hDeq⟩
      · intro hz
        obtain ⟨m, hm, D, hDp, rfl, -, hDeq⟩ := ZFSet.mem_pairSep.mp hz
        obtain ⟨D', _, hmD'⟩ := hM'2 m hm
        obtain ⟨m', _, D'', _, he, -, -, hD''eq⟩ := hM'1 _ hmD'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rw [hDeq, ← hD''eq]; exact hmD'
    rw [hC, hM'eq]; rfl
  · intro hC
    exact ⟨M_seq, (mem_powersetIn (prod_mem hω hpcbm)).mpr ⟨hMW, Filling.pairSep_subset⟩,
      fun z hz ↦ by
        obtain ⟨m, hm, D, hDp, rfl, -, hDeq⟩ := ZFSet.mem_pairSep.mp hz
        exact ⟨m, hm, D, hDp, rfl, hm, hgok, hDeq⟩,
      fun m hm ↦ ⟨fanCodeAtM W₀ n f_read b₀ (ρ 0) m, hat_sub (hρ 0) hgok m hm,
        Filling.pair_mem_pairSep.mpr ⟨hm, hat_sub (hρ 0) hgok m hm, hm, rfl⟩⟩,
      interCode W₀ n M_seq, hI_mem, ⟨hM_sub, rfl⟩,
      apply f_read (ρ 1), apply_mem hf_mem (hρ 1), rfl,
      hf_sub _ hp, ((mem_powersetIn hcbm).mp hI_mem).2, hC⟩

set_option linter.longDeclaration false in
/-- Construct an internal reading table `f_read' ∈ W₀` on
`(roPoset (fanProdPoset P U_name hUn hfam)).P` from an internal reading table
`f_read ∈ W₀` on `P.P` and the generic branch `b₀ ∈ omegaFunsIn W₀`. -/
theorem exists_fan_read_table (hccc : HasCCC M.carrier P)
    (hUn : Name P U_name)
    (hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name))
    (hn : 0 < n) (hMW₀ : M.carrier ⊆ W₀)
    {f_read b₀ : ZFSet.{u}}
    (hf_mem : f_read ∈ W₀)
    (hf_func : ZFSet.IsFunc P.P (powersetIn W₀ (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ P.P,
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) B)
    (hb₀_mem : b₀ ∈ omegaFunsIn W₀) :
    let FP := fanProdPoset P U_name hUn hfam
    ∃ f_read' ∈ W₀,
      ZFSet.IsFunc (roPoset FP).P (powersetIn W₀ (codeBase (zfNat n))) f_read' ∧
      (∀ A ∈ (roPoset FP).P,
        ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read' A) B) ∧
      ∀ (H : Set ZFSet.{u}) (hH : IsGeneric (roPoset FP) H),
        let hG_ro := roPreFilter_generic hH
        let G := fanFst P (roPreFilter FP H)
        let K := fanSnd P U_name hUn hfam (roPreFilter FP H) hG_ro.choose
        let W₁ := (M.extend (roPoset FP) hH).carrier
        W₀ ⊆ W₁ →
        branch K = b₀ →
        (∀ q ∈ P.P, q ∈ G ↔ evalCodeOn W₁ n (apply f_read q)
          (val H (fanLiftName P U_name hUn hfam z_name))) →
        IsName P.P z_name →
        val G z_name ∈ tuples (M.extend P (fanProd_fst_generic hG_ro.choose)).carrier
          (cantorRealsIn (M.extend P (fanProd_fst_generic hG_ro.choose)).carrier) (zfNat n) →
        ∀ A ∈ (roPoset FP).P,
          A ∈ H ↔ evalCodeOn W₁ n (apply f_read' A)
            (val H (fanLiftName P U_name hUn hfam z_name)) := by
  intro FP
  have hccc_FP : HasCCC M.carrier FP := fanProd_ccc hccc
  obtain ⟨H_tab, hHM, hHF, hHR⟩ := exists_ro_antichain_table hccc_FP
  obtain ⟨G_tab, hGM, hGF, hGR⟩ := exists_enum_table_all hccc
  have hω := omega_mem (M := W₀)
  have hcbm : codeBase (zfNat n) ∈ W₀ := codeBase_mem_W n
  have hpcbm : powersetIn W₀ (codeBase (zfNat n)) ∈ W₀ := powersetIn_mem hcbm
  have hPm : P.P ∈ W₀ := hMW₀ P.P_mem
  have hfm : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem hω
  have hnp : nicePool P ∈ W₀ := hMW₀ (nicePool_mem P)
  have hH_W₀ : H_tab ∈ W₀ := hMW₀ hHM
  have hG_W₀ : G_tab ∈ W₀ := hMW₀ hGM
  have hRm : (roPoset FP).P ∈ W₀ := hMW₀ (roPoset FP).P_mem
  have hdef_s := def_fanCodeOfTable P hMW₀ hf_mem hf_func hb₀_mem
  have hG_ok : ∀ τ ∈ nicePool P, ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      apply (apply G_tab τ) t = ∅ ∨ apply (apply (apply G_tab τ) t) k ∈ P.P := by
    intro τ hτ t ht k hk
    rcases (hGR τ hτ).2 t ht with ⟨-, h0⟩ | ⟨-, -, -, hgk, -⟩
    · exact .inl h0
    · exact .inr (ZFSet.sep_subset (hgk k hk))
  have hdef_seq : Definable2 W₀ fun A F ↦
      ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) F ∧
      ∀ k ∈ ZFSet.omega.{u},
        ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
          apply (apply H_tab A) k = ZFSet.pair p (ZFSet.pair s τ) ∧
          ∃ gt ∈ W₀, gt = apply G_tab τ ∧
            (p ∈ P.P ∧
              (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
                apply gt t = ∅ ∨ apply (apply gt t) j ∈ P.P) ∧
              apply F k = fanCodeOfTable W₀ n f_read b₀ gt p) := by
    zfdef [def_isFunc_ω W₀, def_app, app_mem, hdef_s]
  have hdef_rel : Definable2 W₀ fun A C ↦
      ∃ F ∈ powersetIn W₀ (ZFSet.prod ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))),
        (ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) F ∧
          ∀ k ∈ ZFSet.omega.{u},
            ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
              apply (apply H_tab A) k = ZFSet.pair p (ZFSet.pair s τ) ∧
              ∃ gt ∈ W₀, gt = apply G_tab τ ∧
                (p ∈ P.P ∧
                  (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
                    apply gt t = ∅ ∨ apply (apply gt t) j ∈ P.P) ∧
                  apply F k = fanCodeOfTable W₀ n f_read b₀ gt p)) ∧
        C = unionCode n F := by
    have hdef_uc : Definable2 W₀ fun F C ↦
        (∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧
        C = unionCode n F := by
      have h0m : (∅ : ZFSet.{u}) ∈ W₀ := empty_mem W₀
      have h1n : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 1)
      have hlm : codeLabel (zfNat.{u} n) ∈ W₀ := codeLabel_mem_W n
      have h : Definable2 W₀ fun F C ↦
          (∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧
          ∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
            (w ∈ codeBase (zfNat n) ∧
              ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
              ∃ y ∈ codeLabel (zfNat n),
                ZFSet.pair t y ∈ apply F k ∧ w = ZFSet.pair (consSeq k t) y) := by
        zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, consSeq_mem_W]
      refine h.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦ ?_
      have hUm : unionCode n (ρ 0) ∈ W₀ := unionCode_mem n (hρ 0)
      constructor
      · intro hall; ext w
        by_cases hw : w ∈ W₀
        · refine (hall w hw).trans ?_
          rw [unionCode, ZFSet.mem_insert_iff, ZFSet.mem_sep]
        · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hw (TransitiveModel.trans hUm h1)).elim⟩
      · intro he w _; rw [he, unionCode, ZFSet.mem_insert_iff, ZFSet.mem_sep]
    have h1 : Definable2 W₀ fun A C ↦
        ∃ F ∈ powersetIn W₀ (ZFSet.prod ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))),
          (ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) F ∧
            ∀ k ∈ ZFSet.omega.{u},
              ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
                apply (apply H_tab A) k = ZFSet.pair p (ZFSet.pair s τ) ∧
                ∃ gt ∈ W₀, gt = apply G_tab τ ∧
                  (p ∈ P.P ∧
                    (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
                      apply gt t = ∅ ∨ apply (apply gt t) j ∈ P.P) ∧
                    apply F k = fanCodeOfTable W₀ n f_read b₀ gt p)) ∧
          ((∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧ C = unionCode n F) := by
      have _ := powersetIn_mem (prod_mem hω hpcbm)
      zfdef [hdef_seq, hdef_uc]
    exact h1.of_iff fun _ _ ↦ exists_congr fun F ↦ and_congr_right fun _ ↦
      and_congr_right fun hF ↦
        ⟨And.right, fun hC ↦
          ⟨fun k hk ↦ ((mem_powersetIn hcbm).mp (apply_mem_codomain hF.1 hk)).2, hC⟩⟩
  have hbuild_F : ∀ A ∈ (roPoset FP).P,
      ∃ F ∈ W₀,
        ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) F ∧
        (∀ k ∈ ZFSet.omega.{u},
          ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
            apply (apply H_tab A) k = ZFSet.pair p (ZFSet.pair s τ) ∧
            apply F k = fanCodeOfTable W₀ n f_read b₀ (apply G_tab τ) p) ∧
        (∀ k ∈ ZFSet.omega.{u},
          ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply F k) B) := by
    intro A hA
    obtain ⟨_, _, _, _, hhk, -⟩ := hHR A hA
    have hAsub := (mem_roCarrier.mp hA).2.1
    have hdef_k : Definable2 W₀ fun k C ↦
        ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
          apply (apply H_tab A) k = ZFSet.pair p (ZFSet.pair s τ) ∧
          ∃ gt ∈ W₀, gt = apply G_tab τ ∧
            (p ∈ P.P ∧
              (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
                apply gt t = ∅ ∨ apply (apply gt t) j ∈ P.P) ∧
              C = fanCodeOfTable W₀ n f_read b₀ gt p) := by
      have _ : apply H_tab A ∈ W₀ := apply_mem hH_W₀ (TransitiveModel.trans hRm hA)
      zfdef [def_app, app_mem, hdef_s]
    obtain ⟨F, hFW₀, hFF, hFR⟩ := exists_selector_of_definable hω hpcbm hdef_k fun k hk ↦ by
      have hc : apply (apply H_tab A) k ∈ FP.P := hAsub (hhk k hk)
      obtain ⟨p, hp, s, hs, τ, hτ, heq, -⟩ := mem_fanCarrier.mp hc
      have hgtM : apply G_tab τ ∈ M.carrier :=
        apply_mem hGM (TransitiveModel.trans (nicePool_mem P) hτ)
      obtain ⟨hCW₀, hCsub, _, -⟩ :=
        read_cond_fan_single_code (z_name := z_name) hUn hfam hn hMW₀ hf_mem hf_func hf_ev hb₀_mem
          hgtM (hGR τ hτ).2 (heq ▸ hc)
      exact ⟨fanCodeOfTable W₀ n f_read b₀ (apply G_tab τ) p,
        (mem_powersetIn hcbm).mpr ⟨hCW₀, hCsub⟩,
        p, hp, s, hs, τ, hτ, heq, apply G_tab τ, hMW₀ hgtM, rfl, hp, hG_ok τ hτ, rfl⟩
    refine ⟨F, hFW₀, hFF, fun k hk ↦ ?_, fun k hk ↦ ?_⟩
    · obtain ⟨p, hp, s, hs, τ, hτ, heq, _, _, rfl, -, -, hC⟩ := hFR k hk
      exact ⟨p, hp, s, hs, τ, hτ, heq, hC⟩
    · obtain ⟨p, hp, s, hs, τ, hτ, heq, _, _, rfl, -, -, hC⟩ := hFR k hk
      have hc : ZFSet.pair p (ZFSet.pair s τ) ∈ FP.P := heq ▸ hAsub (hhk k hk)
      have hgtM : apply G_tab τ ∈ M.carrier :=
        apply_mem hGM (TransitiveModel.trans (nicePool_mem P) hτ)
      rw [hC]
      exact (read_cond_fan_single_code (z_name := z_name) hUn hfam hn hMW₀ hf_mem hf_func hf_ev
        hb₀_mem hgtM (hGR τ hτ).2 hc).2.2.1
  obtain ⟨f_read', hf'W₀, hf'F, hf'R⟩ :=
    exists_selector_of_definable hRm hpcbm hdef_rel fun A hA ↦ by
      obtain ⟨F, hFW₀, hFF, hFk, hFev⟩ := hbuild_F A hA
      have hFsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n) := fun k hk ↦
        ((mem_powersetIn hcbm).mp (apply_mem_codomain hFF hk)).2
      obtain ⟨hUV, hUsub, -, -⟩ := exists_eval_unionCode_of_sub hFW₀ hFsub hFev
      refine ⟨unionCode n F, (mem_powersetIn hcbm).mpr ⟨hUV, hUsub⟩,
        F, (mem_powersetIn (prod_mem hω hpcbm)).mpr ⟨hFW₀, hFF.1⟩,
        ⟨hFF, fun k hk ↦ ?_⟩, rfl⟩
      obtain ⟨p, hp, s, hs, τ, hτ, heq, hC⟩ := hFk k hk
      exact ⟨p, hp, s, hs, τ, hτ, heq, apply G_tab τ,
        apply_mem hG_W₀ (TransitiveModel.trans hnp hτ), rfl, hp, hG_ok τ hτ, hC⟩
  refine ⟨f_read', hf'W₀, hf'F, ?_, ?_⟩
  · intro A hA
    obtain ⟨F, hFp, ⟨hFF, hFk⟩, hCeq⟩ := hf'R A hA
    have hFW₀ : F ∈ W₀ := ((mem_powersetIn (prod_mem hω hpcbm)).mp hFp).1
    have hFsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n) := fun k hk ↦
      ((mem_powersetIn hcbm).mp (apply_mem_codomain hFF hk)).2
    have hFev : ∀ k ∈ ZFSet.omega.{u},
        ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply F k) B := by
      intro k hk
      obtain ⟨p, hp, s, hs, τ, hτ, heq, _, _, rfl, -, -, hC⟩ := hFk k hk
      obtain ⟨_, _, _, _, hhk, -, -⟩ := hHR A hA
      have hc : ZFSet.pair p (ZFSet.pair s τ) ∈ FP.P :=
        heq ▸ (mem_roCarrier.mp hA).2.1 (hhk k hk)
      have hgtM : apply G_tab τ ∈ M.carrier :=
        apply_mem hGM (TransitiveModel.trans (nicePool_mem P) hτ)
      rw [hC]
      exact (read_cond_fan_single_code (z_name := z_name) hUn hfam hn hMW₀ hf_mem hf_func hf_ev
        hb₀_mem hgtM (hGR τ hτ).2 hc).2.2.1
    rw [hCeq]
    exact (exists_eval_unionCode_of_sub hFW₀ hFsub hFev).2.2.1
  · intro H hH hG_ro G K W₁ hW₀W₁ hb_eq hread hz_n hz_tup A hA
    obtain ⟨F, hFp, ⟨hFF, hFk⟩, hCeq⟩ := hf'R A hA
    have hFW₀ : F ∈ W₀ := ((mem_powersetIn (prod_mem hω hpcbm)).mp hFp).1
    have hFsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n) := fun k hk ↦
      ((mem_powersetIn hcbm).mp (apply_mem_codomain hFF hk)).2
    obtain ⟨D, hDA, hDM, hhF, hhk, hsurj, hmax⟩ := hHR A hA
    have hDmax : ∀ q ∈ A, ∃ d ∈ D, FP.Compat q d := fun q hq ↦ by
      obtain ⟨k, hk, hc⟩ := hmax q hq
      exact ⟨apply (apply H_tab A) k, apply_mem_codomain hhF hk, hc⟩
    have hzt_W₁ : val H (fanLiftName P U_name hUn hfam z_name) ∈
        tuples W₁ (cantorRealsIn W₁) (zfNat n) := by
      have hv := val_fanLiftName hUn hfam hH hz_n
      rw [hv]
      have hsub : (M.extend P (fanProd_fst_generic hG_ro.choose)).carrier ⊆ W₁ := fun x hx ↦ by
        have h1 := projImage_ext_sub (hasProjection_fanFst hUn hfam) hG_ro.choose (by
          change x ∈ genericExtension _ _ _ at hx ⊢
          rwa [projImage_fanFst_eq_fanFst hUn hfam hG_ro.choose])
        change x ∈ (M.extend (roPoset FP) hH).carrier
        rw [← hG_ro.choose_spec.2]
        exact h1
      exact cantor_tuples_sub hsub n hz_tup
    have hFev : ∀ k ∈ ZFSet.omega.{u},
        ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply F k) B := by
      intro k hk
      obtain ⟨p, hp, s, hs, τ, hτ, heq, _, _, rfl, -, -, hC⟩ := hFk k hk
      have hc : ZFSet.pair p (ZFSet.pair s τ) ∈ FP.P :=
        heq ▸ (mem_roCarrier.mp hA).2.1 (hhk k hk)
      have hgtM : apply G_tab τ ∈ M.carrier :=
        apply_mem hGM (TransitiveModel.trans (nicePool_mem P) hτ)
      rw [hC]
      exact (read_cond_fan_single_code (z_name := z_name) hUn hfam hn hMW₀ hf_mem hf_func hf_ev
        hb₀_mem hgtM (hGR τ hτ).2 hc).2.2.1
    rw [show A ∈ H ↔ A ∈ roFilter FP (roPreFilter FP H) by rw [hG_ro.choose_spec.1],
      ro_generic_mem_iff_antichain FP hG_ro.choose hA hDM hDA hDmax,
      hCeq, (exists_eval_unionCode_of_sub hFW₀ hFsub hFev).2.2.2 W₁ hW₀W₁ _ hzt_W₁]
    constructor
    · rintro ⟨d, hdD, hdG⟩
      obtain ⟨k, hk, rfl⟩ := hsurj d hdD
      obtain ⟨p, hp, s, hs, τ, hτ, heq, _, _, rfl, -, -, hC⟩ := hFk k hk
      have hc : ZFSet.pair p (ZFSet.pair s τ) ∈ FP.P :=
        heq ▸ (mem_roCarrier.mp hA).2.1 (hhk k hk)
      have hgtM : apply G_tab τ ∈ M.carrier :=
        apply_mem hGM (TransitiveModel.trans (nicePool_mem P) hτ)
      refine ⟨k, hk, ?_⟩
      rw [hC]
      exact (read_cond_fan_single_code (z_name := z_name) hUn hfam hn hMW₀ hf_mem hf_func hf_ev
        hb₀_mem hgtM (hGR τ hτ).2 hc).2.2.2 H hH hW₀W₁ hb_eq hread hz_n hz_tup |>.mp (heq ▸ hdG)
    · rintro ⟨k, hk, hev_k⟩
      obtain ⟨p, hp, s, hs, τ, hτ, heq, _, _, rfl, -, -, hC⟩ := hFk k hk
      have hc : ZFSet.pair p (ZFSet.pair s τ) ∈ FP.P :=
        heq ▸ (mem_roCarrier.mp hA).2.1 (hhk k hk)
      have hgtM : apply G_tab τ ∈ M.carrier :=
        apply_mem hGM (TransitiveModel.trans (nicePool_mem P) hτ)
      rw [hC] at hev_k
      have hmem := (read_cond_fan_single_code (z_name := z_name) hUn hfam hn hMW₀ hf_mem hf_func
        hf_ev hb₀_mem hgtM (hGR τ hτ).2 hc).2.2.2 H hH hW₀W₁ hb_eq hread hz_n hz_tup |>.mpr hev_k
      exact ⟨apply (apply H_tab A) k, apply_mem_codomain hhF hk, heq.symm ▸ hmem⟩

end TopologyByExample.Forcing.CaptureTheta
