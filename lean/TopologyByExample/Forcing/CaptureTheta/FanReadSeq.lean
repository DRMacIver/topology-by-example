/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanCodeSeq

/-!
# Ground maximal-antichain decision tables and `exists_cantor_code_seq_of_read_table`

We prove the two clean theorems connecting `CaptureTheta.FanCodeSeq` to
`CaptureRank.Limits`:

1. `exists_flat_antichain_table`: for any ccc poset `P : ForcingPoset M.carrier`,
   any ground sets `K, L ∈ M.carrier`, and any `P`-name `σ ∈ M.carrier`, builds
   internal `M.carrier`-tables `D_tab, Y_tab, E_tab` indexed by `x ∈ K` giving
   a countable maximal antichain `D_x ⊆ P.P`, a label map `Y_x : D_x → L`, and
   an injection `e_x : D_x → ω` such that in every `P`-generic `G`, whenever
   `val G σ` assigns a unique `y ∈ L` to `x`, there is a unique `q ∈ D_x ∩ G`
   and `apply Y_x q = y`.
2. `exists_cantor_code_seq_of_read_table`: lifts any internal sequence
   `R ∈ funsIn M[G] ω (borel M[G] X (zfNat k))` to an internal `W₀`-sequence
   `C_seq ∈ funsIn W₀ ω (powersetIn W₀ (codeBase (zfNat (n + k))))` of
   deterministic Cantor codes evaluating in `W₀` such that for all `m ∈ ω`
   and `y ∈ tuples M[G] X (zfNat k)`,
   `y ∈ apply R m ↔ evalCodeOn M[G] (n + k) (apply C_seq m) (concatTuple n k z_n y)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame CaptureIteration

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X f_read z_n R : ZFSet.{u}} {n k : ℕ}

/-! ### 1. Ground maximal-antichain decision table for any `P`-name `σ` -/

/-- Helper: `ZFSet.IsFunc` definability with explicit domain and codomain. -/
private theorem def_isFunc_rs {A B : ZFSet.{u}} (hA : A ∈ V) (hB : B ∈ V) :
    Definable1 V fun f ↦ ZFSet.IsFunc A B f := by
  have h : Definable1 V fun f ↦
      (∀ z ∈ f, ∃ a ∈ A, ∃ b ∈ B, z = ZFSet.pair a b) ∧
      (∀ a ∈ A, ∃ b ∈ B, ZFSet.pair a b ∈ f ∧ ∀ b' ∈ B, ZFSet.pair a b' ∈ f → b' = b) := by
    zfdef
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := h1 z hz; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
    fun a ha ↦ by
      obtain ⟨b, hb, hab, hu⟩ := h2 a ha
      exact ⟨b, hab, fun b' hb' ↦ by
        obtain ⟨_, _, b'', hb'', he⟩ := h1 _ hb'
        obtain ⟨_, hbe⟩ := ZFSet.pair_inj.mp he; subst hbe
        exact hu b' hb'' hb'⟩⟩,
    fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h1 hz); exact ⟨a, ha, b, hb, rfl⟩,
    fun a ha ↦ by
      obtain ⟨b, hab, hu⟩ := h2 a ha
      exact ⟨b, (ZFSet.pair_mem_prod.mp (h1 hab)).2, hab, fun b' _ hb' ↦ hu b' hb'⟩⟩⟩

set_option linter.longDeclaration false in
/-- For any ccc poset `P : ForcingPoset M.carrier`, ground sets `K, L ∈ M.carrier`,
and `P`-name `σ ∈ M.carrier`, there are internal tables `D_tab, Y_tab, E_tab ∈ M.carrier`
assigning to each `x ∈ K`:
- a countable maximal antichain `D_x ⊆ { q ∈ P.P | ∃ y ∈ L, q ⊩ (x, y) ∈ σ }`,
- a label function `Y_x : D_x → L` with `q ⊩ (x, Y_x(q)) ∈ σ`, and
- an injection `e_x : D_x → ω`. -/
theorem exists_flat_antichain_table (hccc : HasCCC M.carrier P)
    {K L σ : ZFSet.{u}} (hKM : K ∈ M.carrier) (hLM : L ∈ M.carrier)
    (hσM : σ ∈ M.carrier) (hσN : IsName P.P σ) :
    ∃ D_tab ∈ M.carrier, ∃ Y_tab ∈ M.carrier, ∃ E_tab ∈ M.carrier,
      (∀ x ∈ K, apply D_tab x ∈ powersetIn M.carrier P.P) ∧
      (∀ x ∈ K, ZFSet.IsFunc (apply D_tab x) L (apply Y_tab x)) ∧
      (∀ x ∈ K, IsInjection (apply D_tab x) ZFSet.omega.{u} (apply E_tab x)) ∧
      (∀ x ∈ K, ∀ q ∈ apply D_tab x,
        ForcesMem P q (check P.one (ZFSet.pair x (apply (apply Y_tab x) q))) σ) ∧
      (∀ x ∈ K, ∀ G : Set ZFSet.{u}, ∀ _hG : IsGeneric P G,
        (∀ y₁ ∈ L, ∀ y₂ ∈ L, ZFSet.pair x y₁ ∈ val G σ → ZFSet.pair x y₂ ∈ val G σ → y₁ = y₂) →
        ∀ y ∈ L, ZFSet.pair x y ∈ val G σ →
          ∃ q ∈ apply D_tab x, q ∈ G ∧ apply (apply Y_tab x) q = y) := by
  have hPm := P.P_mem
  have hω := omega_mem (M := M.carrier)
  have hfm_c := definable3_forcesMem P
  have hchk := definable2_check (M := M.carrier) P.one_mem
  have hdef_dec : Definable2 M.carrier fun x q ↦
      q ∈ P.P ∧ ∃ y ∈ L, ∃ c ∈ M.carrier, c = check P.one (ZFSet.pair x y) ∧
        ForcesMem P q c σ := by
    zfdef [hfm_c, hchk]
  have hdec_iff : ∀ x ∈ M.carrier, ∀ q ∈ M.carrier,
      (q ∈ P.P ∧ ∃ y ∈ L, ForcesMem P q (check P.one (ZFSet.pair x y)) σ) ↔
      (q ∈ P.P ∧ ∃ y ∈ L, ∃ c ∈ M.carrier, c = check P.one (ZFSet.pair x y) ∧
        ForcesMem P q c σ) := fun x hx q _ ↦
    and_congr_right fun _ ↦ exists_congr fun y ↦ and_congr_right fun hy ↦
      ⟨fun hf ↦ ⟨check P.one (ZFSet.pair x y),
          check_mem P.one_mem (pair_mem hx (TransitiveModel.trans hLM hy)), rfl, hf⟩,
       fun ⟨_, _, he, hf⟩ ↦ he ▸ hf⟩
  have hdef_triple : Definable2 M.carrier fun x tr ↦
      ∃ D ∈ powersetIn M.carrier P.P,
      ∃ Y ∈ powersetIn M.carrier (ZFSet.prod P.P L),
      ∃ e ∈ powersetIn M.carrier (ZFSet.prod P.P ZFSet.omega.{u}),
        tr = ZFSet.pair D (ZFSet.pair Y e) ∧
        (∀ q ∈ D, q ∈ P.P ∧ ∃ y ∈ L, ∃ c ∈ M.carrier, c = check P.one (ZFSet.pair x y) ∧
          ForcesMem P q c σ) ∧
        (∀ q ∈ P.P, (q ∈ P.P ∧ ∃ y ∈ L, ∃ c ∈ M.carrier, c = check P.one (ZFSet.pair x y) ∧
          ForcesMem P q c σ) → ∃ d ∈ D, P.Compat q d) ∧
        ZFSet.IsFunc D L Y ∧
        (∀ q ∈ D, ∃ y ∈ L, ZFSet.pair q y ∈ Y ∧
          ∃ c ∈ M.carrier, c = check P.one (ZFSet.pair x y) ∧ ForcesMem P q c σ) ∧
        IsInjection D ZFSet.omega.{u} e := by
    have _ := powersetIn_mem hPm
    have _ := powersetIn_mem (prod_mem hPm hLM)
    have _ := powersetIn_mem (prod_mem hPm hω)
    have hdef_fY : Definable2 M.carrier fun D Y ↦ ZFSet.IsFunc D L Y := by
      have h : Definable2 M.carrier fun D Y ↦
          (∀ z ∈ Y, ∃ a ∈ D, ∃ b ∈ L, z = ZFSet.pair a b) ∧
          (∀ a ∈ D, ∃ b ∈ L, ZFSet.pair a b ∈ Y ∧ ∀ b' ∈ L, ZFSet.pair a b' ∈ Y → b' = b) := by
        zfdef
      exact h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := h1 z hz; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
        fun a ha ↦ by
          obtain ⟨b, hb, hab, hu⟩ := h2 a ha
          exact ⟨b, hab, fun b' hb' ↦ by
            obtain ⟨_, _, b'', hb'', he⟩ := h1 _ hb'
            obtain ⟨_, hbe⟩ := ZFSet.pair_inj.mp he; subst hbe
            exact hu b' hb'' hb'⟩⟩,
        fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h1 hz); exact ⟨a, ha, b, hb, rfl⟩,
        fun a ha ↦ by
          obtain ⟨b, hab, hu⟩ := h2 a ha
          exact ⟨b, (ZFSet.pair_mem_prod.mp (h1 hab)).2, hab, fun b' _ hb' ↦ hu b' hb'⟩⟩⟩
    have hdef_inj : Definable2 M.carrier fun D e ↦ IsInjection D ZFSet.omega.{u} e := by
      have h : Definable2 M.carrier fun D e ↦
          ((∀ z ∈ e, ∃ a ∈ D, ∃ b ∈ ZFSet.omega.{u}, z = ZFSet.pair a b) ∧
           (∀ a ∈ D, ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair a b ∈ e ∧
             ∀ b' ∈ ZFSet.omega.{u}, ZFSet.pair a b' ∈ e → b' = b)) ∧
          (∀ a₁ ∈ D, ∀ a₂ ∈ D, ∀ b ∈ ZFSet.omega.{u},
            ZFSet.pair a₁ b ∈ e → ZFSet.pair a₂ b ∈ e → a₁ = a₂) := by zfdef
      exact h.of_iff fun _ _ ↦ ⟨fun ⟨⟨h1, h2⟩, hi⟩ ↦ ⟨⟨fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := h1 z hz; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
        fun a ha ↦ by
          obtain ⟨b, hb, hab, hu⟩ := h2 a ha
          exact ⟨b, hab, fun b' hb' ↦ by
            obtain ⟨_, _, b'', hb'', he⟩ := h1 _ hb'
            obtain ⟨_, hbe⟩ := ZFSet.pair_inj.mp he; subst hbe
            exact hu b' hb'' hb'⟩⟩, hi⟩,
        fun ⟨⟨h1, h2⟩, hi⟩ ↦ ⟨⟨fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h1 hz); exact ⟨a, ha, b, hb, rfl⟩,
        fun a ha ↦ by
          obtain ⟨b, hab, hu⟩ := h2 a ha
          exact ⟨b, (ZFSet.pair_mem_prod.mp (h1 hab)).2, hab, fun b' _ hb' ↦ hu b' hb'⟩⟩, hi⟩⟩
    zfdef [hdef_dec, compat_def P, hdef_fY, hdef_inj, hfm_c, hchk]
  let cod := ZFSet.prod (powersetIn M.carrier P.P)
    (ZFSet.prod (powersetIn M.carrier (ZFSet.prod P.P L))
      (powersetIn M.carrier (ZFSet.prod P.P ZFSet.omega.{u})))
  have hcodm : cod ∈ M.carrier := prod_mem (powersetIn_mem hPm)
    (prod_mem (powersetIn_mem (prod_mem hPm hLM)) (powersetIn_mem (prod_mem hPm hω)))
  obtain ⟨Tr, hTrM, hTrF, hTrR⟩ := exists_selector_of_definable hKM hcodm hdef_triple
    fun x hx ↦ by
      have hxm : x ∈ M.carrier := TransitiveModel.trans hKM hx
      let Sx := ZFSet.sep (fun q ↦ ∃ y ∈ L, ForcesMem P q (check P.one (ZFSet.pair x y)) σ) P.P
      have hSxm : Sx ∈ M.carrier := sep_mem_of_definable (by
        have h1 : Definable1 M.carrier fun q ↦ ∃ y ∈ L, ∃ c ∈ M.carrier,
            c = check P.one (ZFSet.pair x y) ∧ ForcesMem P q c σ := by zfdef [hchk, hfm_c]
        exact h1.of_iff fun _ _ ↦ exists_congr fun y ↦ and_congr_right fun hy ↦
          ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
           fun hf ↦ ⟨check P.one (ZFSet.pair x y),
             check_mem P.one_mem (pair_mem hxm (TransitiveModel.trans hLM hy)), rfl, hf⟩⟩) hPm
      obtain ⟨D, hDM, hDS, hDc, hDmax⟩ :=
        exists_countable_max_antichain hccc hSxm ZFSet.sep_subset
      have hDP : D ⊆ P.P := hDS.trans ZFSet.sep_subset
      obtain ⟨e, heM, heI⟩ := hDc
      have hdef_y : Definable2 M.carrier fun q y ↦
          ∃ c ∈ M.carrier, c = check P.one (ZFSet.pair x y) ∧ ForcesMem P q c σ := by
        zfdef [hchk, hfm_c]
      obtain ⟨Y, hYM, hYF, hYR⟩ := exists_selector_of_definable hDM hLM hdef_y fun q hq ↦ by
        obtain ⟨_, y, hy, hf⟩ := ZFSet.mem_sep.mp (hDS hq)
        exact ⟨y, hy, check P.one (ZFSet.pair x y),
          check_mem P.one_mem (pair_mem hxm (TransitiveModel.trans hLM hy)), rfl, hf⟩
      have hYsub : Y ⊆ ZFSet.prod P.P L := fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hYF.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hDP ha, hb⟩
      have hesub : e ⊆ ZFSet.prod P.P ZFSet.omega.{u} := fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (heI.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hDP ha, hb⟩
      refine ⟨ZFSet.pair D (ZFSet.pair Y e),
        ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn hPm).mpr ⟨hDM, hDP⟩,
          ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn (prod_mem hPm hLM)).mpr ⟨hYM, hYsub⟩,
            (mem_powersetIn (prod_mem hPm hω)).mpr ⟨heM, hesub⟩⟩⟩,
        D, (mem_powersetIn hPm).mpr ⟨hDM, hDP⟩,
        Y, (mem_powersetIn (prod_mem hPm hLM)).mpr ⟨hYM, hYsub⟩,
        e, (mem_powersetIn (prod_mem hPm hω)).mpr ⟨heM, hesub⟩,
        rfl,
        fun q hq ↦ (hdec_iff x hxm q (TransitiveModel.trans hPm (hDP hq))).mp
          ⟨hDP hq, (ZFSet.mem_sep.mp (hDS hq)).2⟩,
        fun q hqP hqd ↦ hDmax q (ZFSet.mem_sep.mpr
          ((hdec_iff x hxm q (TransitiveModel.trans hPm hqP)).mpr hqd)),
        hYF,
        fun q hq ↦ ⟨apply Y q, apply_mem_codomain hYF hq,
          pair_apply_mem (isFunction_of_isFunc hYF) ((dom_eq_of_isFunc hYF).symm ▸ hq), hYR q hq⟩,
        heI⟩
  -- Unpack `Tr` into `D_tab, Y_tab, E_tab`.
  have _ := powersetIn_mem hPm
  have _ := powersetIn_mem (prod_mem hPm hLM)
  have _ := powersetIn_mem (prod_mem hPm hω)
  have hdef_1 : Definable2 M.carrier fun x D ↦
      ∃ Y ∈ powersetIn M.carrier (ZFSet.prod P.P L),
      ∃ e ∈ powersetIn M.carrier (ZFSet.prod P.P ZFSet.omega.{u}),
        apply Tr x = ZFSet.pair D (ZFSet.pair Y e) := by zfdef [def_app, app_mem]
  have hdef_2 : Definable2 M.carrier fun x Y ↦
      ∃ D ∈ powersetIn M.carrier P.P,
      ∃ e ∈ powersetIn M.carrier (ZFSet.prod P.P ZFSet.omega.{u}),
        apply Tr x = ZFSet.pair D (ZFSet.pair Y e) := by zfdef [def_app, app_mem]
  have hdef_3 : Definable2 M.carrier fun x e ↦
      ∃ D ∈ powersetIn M.carrier P.P,
      ∃ Y ∈ powersetIn M.carrier (ZFSet.prod P.P L),
        apply Tr x = ZFSet.pair D (ZFSet.pair Y e) := by zfdef [def_app, app_mem]
  obtain ⟨D_tab, hDM, hDF, hDR⟩ := exists_selector_of_definable hKM (powersetIn_mem hPm) hdef_1
    fun x hx ↦ let ⟨D, hD, Y, hY, e, he, htr, _⟩ := hTrR x hx; ⟨D, hD, Y, hY, e, he, htr⟩
  obtain ⟨Y_tab, hYM, hYF, hYR⟩ := exists_selector_of_definable hKM
    (powersetIn_mem (prod_mem hPm hLM)) hdef_2
    fun x hx ↦ let ⟨D, hD, Y, hY, e, he, htr, _⟩ := hTrR x hx; ⟨Y, hY, D, hD, e, he, htr⟩
  obtain ⟨E_tab, hEM, hEF, hER⟩ := exists_selector_of_definable hKM
    (powersetIn_mem (prod_mem hPm hω)) hdef_3
    fun x hx ↦ let ⟨D, hD, Y, hY, e, he, htr, _⟩ := hTrR x hx; ⟨e, he, D, hD, Y, hY, htr⟩
  have heq_of : ∀ x ∈ K, ∃ D Y e,
      apply D_tab x = D ∧ apply Y_tab x = Y ∧ apply E_tab x = e ∧
      apply Tr x = ZFSet.pair D (ZFSet.pair Y e) := fun x hx ↦ by
    obtain ⟨D, -, Y, -, e, -, htr, _⟩ := hTrR x hx
    obtain ⟨Y', -, e', -, htr1⟩ := hDR x hx
    obtain ⟨D', -, e'', -, htr2⟩ := hYR x hx
    obtain ⟨D'', -, Y'', -, htr3⟩ := hER x hx
    refine ⟨D, Y, e, ?_, ?_, ?_, htr⟩
    · exact (ZFSet.pair_inj.mp (htr1.symm.trans htr)).1
    · exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (htr2.symm.trans htr)).2).1
    · exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (htr3.symm.trans htr)).2).2
  refine ⟨D_tab, hDM, Y_tab, hYM, E_tab, hEM,
    fun x hx ↦ apply_mem_codomain hDF hx,
    fun x hx ↦ ?_,
    fun x hx ↦ ?_,
    fun x hx q hq ↦ ?_,
    fun x hx G hG huniq y hy hxyG ↦ ?_⟩
  · obtain ⟨D, Y, e, hD, hY, -, htr⟩ := heq_of x hx
    obtain ⟨D', -, Y', -, e', -, htr', -, -, hfy, -, -⟩ := hTrR x hx
    obtain ⟨rfl, hp⟩ := ZFSet.pair_inj.mp (htr.symm.trans htr')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rwa [hD, hY]
  · obtain ⟨D, Y, e, hD, -, he, htr⟩ := heq_of x hx
    obtain ⟨D', -, Y', -, e', -, htr', -, -, -, -, hinj⟩ := hTrR x hx
    obtain ⟨rfl, hp⟩ := ZFSet.pair_inj.mp (htr.symm.trans htr')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rwa [hD, he]
  · obtain ⟨D, Y, e, hD, hY, -, htr⟩ := heq_of x hx
    obtain ⟨D', -, Y', -, e', -, htr', -, -, hfy, hqf, -⟩ := hTrR x hx
    obtain ⟨rfl, hp⟩ := ZFSet.pair_inj.mp (htr.symm.trans htr')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rw [hD] at hq; rw [hY]
    obtain ⟨y', -, hqy', _, _, hce, hf⟩ := hqf q hq
    have hye := apply_eq_of_mem (isFunction_of_isFunc hfy) hqy'
    exact hye ▸ hce ▸ hf
  · obtain ⟨D, Y, e, hD, hY, -, htr⟩ := heq_of x hx
    obtain ⟨D', hDp, Y', -, e', -, htr', -, hmax, hfy, hqf, -⟩ := hTrR x hx
    obtain ⟨rfl, hp⟩ := ZFSet.pair_inj.mp (htr.symm.trans htr')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rw [hD, hY]
    have hxm := TransitiveModel.trans hKM hx
    have hpm : ZFSet.pair x y ∈ M.carrier := pair_mem hxm (TransitiveModel.trans hLM hy)
    obtain ⟨p, hpG, hpf⟩ := (truth_mem hG (check_mem P.one_mem hpm) hσM
      (isName_check P.one_mem_P _) hσN).mp (by rwa [val_check hG.one_mem _])
    have hdef_d : Definable1 M.carrier fun r ↦
        (∃ d ∈ D, P.Le r d) ∨ ¬ P.Compat r p := by
      have _ := ((mem_powersetIn hPm).mp hDp).1
      have _ := TransitiveModel.trans hPm (hG.subset hpG)
      zfdef [CapturePatterns.le_def P, compat_def P]
    have hdd : P.IsDense (ZFSet.sep (fun r ↦ (∃ d ∈ D, P.Le r d) ∨ ¬ P.Compat r p) P.P) := by
      intro r hr
      by_cases hc : P.Compat r p
      · obtain ⟨w, hw, hwr, hwp⟩ := hc
        obtain ⟨d, hdD, u, hu, huw, hud⟩ := hmax w hw
          ((hdec_iff x hxm w (TransitiveModel.trans hPm hw)).mp
            ⟨hw, y, hy, ForcesMem.mono hpf hwp⟩)
        exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inl ⟨d, hdD, hud⟩⟩, huw.trans hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
    obtain ⟨r, hrG, hrE⟩ := hG.meets_dense _ (sep_mem_of_definable hdef_d hPm) hdd
    rcases (ZFSet.mem_sep.mp hrE).2 with ⟨d, hdD, hrd⟩ | hinc
    · have hdG : d ∈ G := hG.upward hrG (((mem_powersetIn hPm).mp hDp).2 hdD) hrd
      obtain ⟨y', hy', hdy', _, _, hce, hfd⟩ := hqf d hdD
      have hy'eq : apply Y d = y' := apply_eq_of_mem (isFunction_of_isFunc hfy) hdy'
      have hxy'G : ZFSet.pair x y' ∈ val G σ := by
        have := (truth_mem hG (check_mem P.one_mem (pair_mem hxm (TransitiveModel.trans hLM hy')))
          hσM (isName_check P.one_mem_P _) hσN).mpr ⟨d, hdG, hce ▸ hfd⟩
        rwa [val_check hG.one_mem _] at this
      exact ⟨d, hdD, hdG, hy'eq.trans (huniq y' hy' y hy hxy'G hxyG)⟩
    · obtain ⟨w, hwG, hwr, hwp⟩ := hG.directed hrG hpG
      exact (hinc ⟨w, hG.subset hwG, hwr, hwp⟩).elim

end TopologyByExample.Forcing.CaptureTheta
