/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelBad
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelConeCodeUnif
public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanDone

/-!
# Reading a single Case 2 cone condition into `N₀`

Constructs, for any `r ∈ (S.iters m).poset.P ∩ N` with a Borel-evaluation witness
`(α, σ_C, σ_D, σ_rk) ∈ N` for `apply (T m) e`, a condition `p₀ ∈ (S.iters 0).poset.P`
with `roElem (S.iters 0).poset p₀ ∈ G₀`, a `P₀`-name `τ_p ∈ N`, and its regular-open
pushforward `σ_p = roName (S.iters 0).poset τ_p` such that below `p₀`:

- `val G₀' σ_p` is a valid `(l + m)`-code in `W₀'` (and belongs to `N₀` for `G₀'`);
- for every `G_lm` projecting to `G₀'` and `G_m` projecting to `G₀'` with
  `val G_m (iterZName S m) = dropFirst l m (val G_lm (iterZName S (l + m)))` and
  `W_m ⊆ W_lm`:
  - `evalCodeOn W_lm (l + m) (val G₀' σ_p) z_lm → roElem (S.iters m).poset r ∈ G_m`, and
  - `roElem (S.iters m).poset r ∈ G_m → (evalCodeOn W_lm (l + m) (val G₀' σ_p) z_lm ↔
     evalCodeOn W_lm l (val G_m (apply C_map e)) (takeFirst l m z_lm))`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep TagPartition Forcing
open TopologyByExample.Forcing.Tools (HThetaFormula HThetaTerm elem_witness_of_HTheta)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Small set-theoretic helpers in `N` and `W` -/

private theorem htake_zero_cd {W : Set ZFSet.{u}} [TransitiveModel W] {l : ℕ}
    {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (l + 0))) :
    takeFirst l 0 z = z := by
  have ht : takeFirst l 0 z ∈ tuples W (cantorRealsIn W) (zfNat l) :=
    (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mpr
      (tuple_func fun i ↦ apply_mem_codomain
        ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + 0))).mp hz)
        (index_mem ⟨i.val, by omega⟩))
  exact func_ext
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp ht)
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hz)
    fun idx hi ↦ by obtain ⟨i, rfl⟩ := index_cases hi; exact tuple_apply _ i

private theorem htake_mem_cd {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    {z : ZFSet.{u}} (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (l + m))) :
    takeFirst l m z ∈ tuples W (cantorRealsIn W) (zfNat l) :=
  (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mpr
    (tuple_func fun i ↦ apply_mem_codomain
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + m))).mp hz)
      (index_mem ⟨i.val, by omega⟩))

private theorem unionCode_sub_cd {n : ℕ} {F : ZFSet.{u}} :
    unionCode n F ⊆ codeBase (zfNat n) := fun _ hw ↦ by
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
  · exact (ZFSet.mem_sep.mp hsh).1

private theorem negCode_sub_cd {n : ℕ} {C : ZFSet.{u}} (hC : C ⊆ codeBase (zfNat n)) :
    negCode C ⊆ codeBase (zfNat n) := fun _ hw ↦ by
  unfold negCode at hw
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
  · obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hsh
    exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0),
      (ZFSet.pair_mem_prod.mp (hC hsy)).2⟩

private theorem pairInterCode_eq_of_sub_cd {W W' : Set ZFSet.{u}}
    [TransitiveModel W] [TransitiveModel W'] (hWW' : W ⊆ W') {n : ℕ}
    {C₁ C₂ : ZFSet.{u}} (h1m : C₁ ∈ W) (h2m : C₂ ∈ W)
    (h1s : C₁ ⊆ codeBase (zfNat n)) (h2s : C₂ ⊆ codeBase (zfNat n)) :
    pairInterCode W n C₁ C₂ = pairInterCode W' n C₁ C₂ := by
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hpu : ∀ {D₁ D₂ : ZFSet.{u}}, D₁ ∈ W → D₂ ∈ W →
      D₁ ⊆ codeBase (zfNat n) → D₂ ⊆ codeBase (zfNat n) →
      pairUnionCode W n D₁ D₂ = pairUnionCode W' n D₁ D₂ := fun h1 h2 _ _ ↦ by
    unfold pairUnionCode; congr 1
    refine ZFSet.ext fun x ↦ ?_
    simp only [ZFSet.mem_pairSep, mem_powersetIn hcb_m, mem_powersetIn (hWW' hcb_m)]
    exact ⟨fun ⟨k, hk, C, ⟨hCW, hCs⟩, he, hd⟩ ↦ ⟨k, hk, C, ⟨hWW' hCW, hCs⟩, he, hd⟩,
      fun ⟨k, hk, C, ⟨_, hCs⟩, he, hd⟩ ↦ ⟨k, hk, C, ⟨hd.elim (·.2 ▸ h1) (·.2 ▸ h2), hCs⟩, he, hd⟩⟩
  unfold pairInterCode; congr 1
  exact hpu (negCode_mem h1m) (negCode_mem h2m) (negCode_sub_cd h1s) (negCode_sub_cd h2s)

private theorem emptyCode_eq_of_sub_cd {W W' : Set ZFSet.{u}}
    [TransitiveModel W] [TransitiveModel W'] (hWW' : W ⊆ W') {n : ℕ} (hn : 0 < n) :
    emptyCode W n = emptyCode W' n :=
  pairInterCode_eq_of_sub_cd hWW' (cylCode_mem 0 0 0) (cylCode_mem 0 0 1)
    (hasEval_cylCode (empty_mem W) hn 0 0).1
    (hasEval_cylCode (empty_mem W) hn 0 1).1

private theorem isCountableIn_mono_cd {W W' : Set ZFSet.{u}} (hWW' : W ⊆ W') {A : ZFSet.{u}}
    (h : IsCountableIn W A) : IsCountableIn W' A :=
  let ⟨f, hfm, hff, hfs⟩ := h; ⟨f, hWW' hfm, hff, hfs⟩

set_option linter.longDeclaration false in
private theorem isRegularCardinalIn_of_ccc_cd {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hccc : HasCCC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    IsRegularCardinalIn (M.extend P hG).carrier θ := by
  have hθCard := ccc_preserves_cardinals M P hccc hG hθM hθReg.1
  refine ⟨hθCard, hθReg.2.1, fun α hα f hfM hfFunc ↦ ?_⟩
  have hαM : α ∈ M.carrier := TransitiveModel.trans hθM hα
  obtain ⟨F, hFM, hFf, hFdom, hFc, hFmem⟩ := ccc_countable_approx M P hccc hG hαM hθM hfM hfFunc
  classical
  have hord_succ : ∀ γ ∈ θ, insert γ γ ∈ θ := fun γ hγ ↦ by
    have hγo : γ.IsOrdinal := hθReg.1.1.mem hγ
    have hso : (insert γ γ).IsOrdinal := ZFSet.isOrdinal_succ hγo
    rcases ZFSet.IsOrdinal.mem_trichotomous hso hθReg.1.1 with h | he | h
    · exact h
    · exfalso
      have hω_le : ZFSet.omega.{u} ⊆ γ := fun n hn ↦ by
        rcases ZFSet.mem_insert_iff.mp (he ▸ hωθ) with hωγ | hωγ
        · exact hωγ ▸ hn
        · exact (hθReg.1.1.mem hγ).isTransitive _ hωγ hn
      let g := ZFSet.pairSep (fun x y ↦
          (x = γ ∧ y = zfNat 0) ∨
          (x ∈ ZFSet.omega.{u} ∧ y = insert x x) ∨
          (x ≠ γ ∧ x ∉ ZFSet.omega.{u} ∧ y = x)) (insert γ γ) γ
      have hgf : ZFSet.IsFunc (insert γ γ) γ g := ⟨Filling.pairSep_subset, fun x hx ↦ by
        by_cases hxγ : x = γ
        · refine ⟨zfNat 0, Filling.pair_mem_pairSep.mpr
            ⟨hx, hω_le (zfNat_mem_omega 0), .inl ⟨hxγ, rfl⟩⟩, fun y hy ↦ ?_⟩
          obtain ⟨_, _, _, _, he', hd⟩ := ZFSet.mem_pairSep.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
          rcases hd with ⟨_, h⟩ | ⟨hw, _⟩ | ⟨hn', _, _⟩
          · exact h
          · exact (ZFSet.mem_irrefl _ (hxγ ▸ hω_le hw)).elim
          · exact (hn' hxγ).elim
        · have hxγm : x ∈ γ := (ZFSet.mem_insert_iff.mp hx).resolve_left hxγ
          by_cases hxw : x ∈ ZFSet.omega.{u}
          · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hxw
            refine ⟨zfNat (k + 1), Filling.pair_mem_pairSep.mpr
              ⟨hx, hω_le (zfNat_mem_omega (k + 1)), .inr (.inl ⟨hxw, rfl⟩)⟩, fun y hy ↦ ?_⟩
            obtain ⟨_, _, _, _, he', hd⟩ := ZFSet.mem_pairSep.mp hy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
            rcases hd with ⟨h', _⟩ | ⟨_, h⟩ | ⟨_, hn', _⟩
            · exact (hxγ h').elim
            · exact h
            · exact (hn' hxw).elim
          · refine ⟨x, Filling.pair_mem_pairSep.mpr
              ⟨hx, hxγm, .inr (.inr ⟨hxγ, hxw, rfl⟩)⟩, fun y hy ↦ ?_⟩
            obtain ⟨_, _, _, _, he', hd⟩ := ZFSet.mem_pairSep.mp hy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
            rcases hd with ⟨h', _⟩ | ⟨hw, _⟩ | ⟨_, _, h⟩
            · exact (hxγ h').elim
            · exact (hxw hw).elim
            · exact h⟩
      have hinj : IsInjection (insert γ γ) γ g := ⟨hgf, fun x1 _ x2 _ y _ h1 h2 ↦ by
        obtain ⟨_, _, _, _, e1, d1⟩ := ZFSet.mem_pairSep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
        obtain ⟨_, _, _, _, e2, d2⟩ := ZFSet.mem_pairSep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
        rcases d1 with ⟨rfl, rfl⟩ | ⟨hw1, rfl⟩ | ⟨_, hn1, rfl⟩ <;>
        rcases d2 with ⟨rfl, h⟩ | ⟨hw2, h⟩ | ⟨_, hn2, h⟩
        · rfl
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw2
          have : zfNat k ∈ zfNat 0 := by
            change zfNat k ∈ (∅ : ZFSet.{u})
            rw [show (∅ : ZFSet.{u}) = zfNat 0 from rfl, h]
            exact ZFSet.mem_insert_iff.mpr (.inl rfl)
          exact (ZFSet.notMem_empty _ this).elim
        · exact (hn2 (h ▸ zfNat_mem_omega 0)).elim
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw1
          have : zfNat k ∈ zfNat 0 := by
            change zfNat k ∈ (∅ : ZFSet.{u})
            rw [show (∅ : ZFSet.{u}) = zfNat 0 from rfl, h.symm]
            exact ZFSet.mem_insert_iff.mpr (.inl rfl)
          exact (ZFSet.notMem_empty _ this).elim
        · obtain ⟨k1, rfl⟩ := mem_omega_iff.mp hw1
          obtain ⟨k2, rfl⟩ := mem_omega_iff.mp hw2
          have hk : zfNat.{u} (k1 + 1) = zfNat (k2 + 1) := h
          have := zfNat_injective hk
          exact congrArg zfNat (by omega)
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw1
          exact (hn2 (h.symm ▸ zfNat_mem_omega (k + 1))).elim
        · exact (hn1 (h.symm ▸ zfNat_mem_omega 0)).elim
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw2
          exact (hn1 (h ▸ zfNat_mem_omega (k + 1))).elim
        · exact h⟩
      have hgm : g ∈ M.carrier := by
        have hsm : insert γ γ ∈ M.carrier := by rw [he]; exact hθM
        have _ := hsm; have _ := TransitiveModel.trans (M := M.carrier) hθM hγ
        have _ := omega_mem (M := M.carrier)
        exact pairSep_mem (by zfdef) hsm (TransitiveModel.trans (M := M.carrier) hθM hγ)
      exact hθReg.1.2 γ hγ ⟨g, hgm, by rwa [he] at hinj⟩
    · exfalso
      rcases ZFSet.mem_insert_iff.mp h with rfl | h'
      · exact ZFSet.mem_irrefl _ hγ
      · exact ZFSet.mem_irrefl _ (hθReg.1.1.isTransitive γ hγ h')
  have hbdd : ∀ x ∈ α, ∃ β ∈ θ, ∀ y ∈ apply F x, y ∈ β := fun x hx ↦ by
    have ⟨hsub, hcnt⟩ := hFc x hx
    by_cases he : apply F x = ∅
    · exact ⟨zfNat 0, hθReg.1.1.isTransitive _ hωθ (zfNat_mem_omega 0),
        fun y hy ↦ by rw [he] at hy; exact (ZFSet.notMem_empty _ hy).elim⟩
    · have hex : ∃ y₀, y₀ ∈ apply F x := by
        by_contra h
        exact he (ZFSet.ext fun y ↦ ⟨fun hy ↦ (h ⟨y, hy⟩).elim,
          fun hy ↦ (ZFSet.notMem_empty _ hy).elim⟩)
      obtain ⟨y₀, hy₀⟩ := hex
      obtain ⟨e, hem, hef, heinj⟩ := hcnt
      let g := ZFSet.pairSep (fun k y ↦
          ZFSet.pair y k ∈ e ∨ ((∀ z ∈ apply F x, ZFSet.pair z k ∉ e) ∧ y = y₀))
        ZFSet.omega.{u} θ
      have hgm : g ∈ M.carrier := by
        have _ := hem; have _ := hθM; have _ := omega_mem (M := M.carrier)
        have hFxm : apply F x ∈ M.carrier := apply_mem hFM (TransitiveModel.trans hαM hx)
        have _ := hFxm
        have _ := TransitiveModel.trans (M := M.carrier) hFxm hy₀
        exact pairSep_mem (by zfdef) omega_mem hθM
      have hgf : ZFSet.IsFunc ZFSet.omega.{u} θ g := ⟨Filling.pairSep_subset, fun k hk ↦ by
        by_cases hhit : ∃ z ∈ apply F x, ZFSet.pair z k ∈ e
        · obtain ⟨z, hzF, hzk⟩ := hhit
          refine ⟨z, Filling.pair_mem_pairSep.mpr ⟨hk, hsub hzF, .inl hzk⟩, fun y hy ↦ ?_⟩
          obtain ⟨_, _, _, _, he', hd⟩ := ZFSet.mem_pairSep.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
          rcases hd with hyk | ⟨hn, _⟩
          · exact heinj y (ZFSet.pair_mem_prod.mp (hef.1 hyk)).1 z hzF k hk hyk hzk
          · exact (hn z hzF hzk).elim
        · have hn : ∀ z ∈ apply F x, ZFSet.pair z k ∉ e := fun z hz h ↦ hhit ⟨z, hz, h⟩
          refine ⟨y₀, Filling.pair_mem_pairSep.mpr ⟨hk, hsub hy₀, .inr ⟨hn, rfl⟩⟩, fun y hy ↦ ?_⟩
          obtain ⟨_, _, _, _, he', hd⟩ := ZFSet.mem_pairSep.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
          rcases hd with hyk | ⟨_, h⟩
          · exact (hn y (ZFSet.pair_mem_prod.mp (hef.1 hyk)).1 hyk).elim
          · exact h⟩
      obtain ⟨β, hβθ, hβ⟩ := hθReg.2.2 ZFSet.omega.{u} hωθ g hgm hgf
      refine ⟨β, hβθ, fun y hy ↦ ?_⟩
      obtain ⟨k, hyk, _⟩ := hef.2 y hy
      have hkw : k ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hef.1 hyk)).1 |> fun _ ↦
        (ZFSet.pair_mem_prod.mp (hef.1 hyk)).2
      have hgk : apply g k = y := apply_eq_of_mem (isFunction_of_isFunc hgf)
        (Filling.pair_mem_pairSep.mpr ⟨hkw, hsub hy, .inl hyk⟩)
      exact hgk ▸ hβ k hkw
  have hb_ex : ∀ x ∈ α, ZFSet.sUnion (apply F x) ∈ θ := fun x hx ↦ by
    obtain ⟨β, hβθ, hβ⟩ := hbdd x hx
    have hsub : ZFSet.sUnion (apply F x) ⊆ β := fun z hz ↦ by
      obtain ⟨y, hyF, hzy⟩ := ZFSet.mem_sUnion.mp hz
      exact (hθReg.1.1.mem hβθ).isTransitive y (hβ y hyF) hzy
    have hord_u : (ZFSet.sUnion (apply F x)).IsOrdinal :=
      isOrdinal_sUnion fun y hy ↦ hθReg.1.1.mem ((hFc x hx).1 hy)
    rcases ZFSet.IsOrdinal.mem_trichotomous hord_u (hθReg.1.1.mem hβθ) with h | he | h
    · exact hθReg.1.1.isTransitive β hβθ h
    · exact he ▸ hβθ
    · exact (ZFSet.mem_irrefl β (hsub h)).elim
  let b := ZFSet.pairSep (fun x γ ↦ γ = insert (ZFSet.sUnion (apply F x))
      (ZFSet.sUnion (apply F x))) α θ
  have hbm : b ∈ M.carrier := by
    have hdef : Definable2 M.carrier fun x γ ↦
        γ = insert (ZFSet.sUnion (apply F x)) (ZFSet.sUnion (apply F x)) := by
      have _ := hFM
      have h : Definable2 M.carrier fun x γ ↦
          ∃ fx ∈ M.carrier, fx = apply F x ∧
            ∃ u ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ u ↔ ∃ y ∈ fx, z ∈ y) ∧
              ∀ w ∈ M.carrier, w ∈ γ ↔ w = u ∨ w ∈ u := by zfdef [def_app, app_mem]
      exact h.of_iff fun ρ hρ ↦ by
        have hfxm : ∀ x ∈ M.carrier, apply F x ∈ M.carrier := fun x hx ↦
          by_cases (fun _ : x ∈ dom F ↦ apply_mem hFM hx) fun hxd ↦ by
            rw [apply_eq_empty_of_notMem_dom hxd]; exact empty_mem M.carrier
        constructor
        · rintro ⟨fx, _, rfl, u, huM, hu_iff, hγ_iff⟩
          have hu_eq : u = ZFSet.sUnion (apply F (ρ 0)) := ZFSet.ext fun z ↦ by
            by_cases hz : z ∈ M.carrier
            · rw [hu_iff z hz, ZFSet.mem_sUnion]
            · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans huM h1)).elim, fun h1 ↦ by
                obtain ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp h1
                exact (hz (TransitiveModel.trans
                  (TransitiveModel.trans (hfxm _ (hρ 0)) hy) hzy)).elim⟩
          have heq' : ρ 1 = insert u u := ZFSet.ext fun w ↦ by
            by_cases hw : w ∈ M.carrier
            · rw [hγ_iff w hw, ZFSet.mem_insert_iff]
            · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim, fun h1 ↦ by
                rcases ZFSet.mem_insert_iff.mp h1 with rfl | hw'
                · exact (hw huM).elim
                · exact (hw (TransitiveModel.trans huM hw')).elim⟩
          rw [hu_eq] at heq'; exact heq'
        · intro he
          have hfxM := hfxm _ (hρ 0)
          have huM := sUnion_mem hfxM
          refine ⟨apply F (ρ 0), hfxM, rfl, ZFSet.sUnion (apply F (ρ 0)), huM,
            fun z _ ↦ ZFSet.mem_sUnion, fun w _ ↦ by rw [he, ZFSet.mem_insert_iff]⟩
    exact pairSep_mem hdef hαM hθM
  have hbf : ZFSet.IsFunc α θ b := ⟨Filling.pairSep_subset, fun x hx ↦
    ⟨_, Filling.pair_mem_pairSep.mpr ⟨hx, hord_succ _ (hb_ex x hx), rfl⟩,
      fun y hy ↦ by
        obtain ⟨_, _, _, _, he, hd⟩ := ZFSet.mem_pairSep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hd⟩⟩
  obtain ⟨β, hβθ, hβ⟩ := hθReg.2.2 α hα b hbm hbf
  refine ⟨β, hβθ, fun x hx ↦ ?_⟩
  have hfx := hFmem x hx
  have hbapp : apply b x = insert (ZFSet.sUnion (apply F x)) (ZFSet.sUnion (apply F x)) :=
    apply_eq_of_mem (isFunction_of_isFunc hbf)
      (Filling.pair_mem_pairSep.mpr ⟨hx, hord_succ _ (hb_ex x hx), rfl⟩)
  have hmem_s : apply f x ∈ insert (ZFSet.sUnion (apply F x)) (ZFSet.sUnion (apply F x)) := by
    by_cases h1 : apply f x = ZFSet.sUnion (apply F x)
    · rw [h1]; exact ZFSet.mem_insert_iff.mpr (.inl rfl)
    · have hsub : apply f x ⊆ ZFSet.sUnion (apply F x) := fun z hz ↦
        ZFSet.mem_sUnion.mpr ⟨apply f x, hfx, hz⟩
      refine ZFSet.mem_insert_iff.mpr (.inr ?_)
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθReg.1.1.mem (apply_mem_codomain hfFunc hx))
        (hθReg.1.1.mem (hb_ex x hx)) with h | he | h
      · exact h
      · exact (h1 he).elim
      · exact (ZFSet.mem_irrefl _ (hsub h)).elim
  exact (hθReg.1.1.mem hβθ).isTransitive (apply b x) (hβ x hx) (hbapp ▸ hmem_s)

private theorem empty_not_mem_prod_cd {A B : ZFSet.{u}} :
    (∅ : ZFSet.{u}) ∉ ZFSet.prod A B := fun h ↦ by
  obtain ⟨a, _, _, _, he⟩ := ZFSet.mem_prod.mp h
  have hm : ({a} : ZFSet.{u}) ∈ (∅ : ZFSet.{u}) := by
    rw [he]; exact ZFSet.mem_pair.mpr (.inl rfl)
  exact ZFSet.notMem_empty _ hm

private theorem val_roName_eq_roPreFilter {M : CTM.{u}} (P : ForcingPoset M.carrier)
    {τ : ZFSet.{u}} (hτ_is : IsName P.P τ)
    {G₀' : Set ZFSet.{u}} (hG₀' : IsGeneric (roPoset P) G₀') :
    val G₀' (roName P τ) = val (roPreFilter P G₀') τ := by
  obtain ⟨hGp, hEq⟩ := roPreFilter_generic hG₀'
  exact (congrArg (fun F ↦ val F (roName P τ)) hEq.1.symm).trans (val_roName P hGp hτ_is)

private theorem mem_elem_singleton_N {M : CTM.{u}} {θ N x : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N) (hxN : x ∈ N) :
    ({x} : ZFSet.{u}) ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hR : HThetaFormula M.carrier θ fun ρ ↦
      ∀ z ∈ heredCardLtIn M.carrier θ, z ∈ ρ 0 ↔ z = ρ 1 := by htheta_auto
  obtain ⟨w, hwN, hw⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hR (l := [x])
    (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hxN)
    ⟨∅, h0N⟩
    ⟨{x}, singleton_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hxN),
      fun z _ ↦ by simp [envCons_zero, envCons_succ, ZFSet.mem_singleton]⟩
  have heq : w = {x} := ZFSet.ext fun z ↦ by
    by_cases hz : z ∈ heredCardLtIn M.carrier θ
    · simpa [envCons_zero, envCons_succ, envOfList, ZFSet.mem_singleton] using hw z hz
    · exact ⟨fun h' ↦ (hz (hH _ (hEl.1 hwN) h')).elim,
        fun h' ↦ (hz (hH _ (singleton_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hxN)) h')).elim⟩
  exact heq ▸ hwN

private theorem mem_elem_union_N {M : CTM.{u}} {θ N A B : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N) (hAN : A ∈ N) (hBN : B ∈ N) :
    A ∪ B ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hR : HThetaFormula M.carrier θ fun ρ ↦
      ∀ z ∈ heredCardLtIn M.carrier θ, z ∈ ρ 0 ↔ z ∈ ρ 1 ∨ z ∈ ρ 2 := by htheta_auto
  obtain ⟨w, hwN, hw⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hR (l := [A, B])
    (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
    ⟨∅, h0N⟩
    ⟨A ∪ B, union_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hAN) (hEl.1 hBN),
      fun z _ ↦ by simp [envCons_zero, envCons_succ, ZFSet.mem_union]⟩
  have heq : w = A ∪ B := ZFSet.ext fun z ↦ by
    by_cases hz : z ∈ heredCardLtIn M.carrier θ
    · simpa [envCons_zero, envCons_succ, envOfList, ZFSet.mem_union] using hw z hz
    · exact ⟨fun h' ↦ (hz (hH _ (hEl.1 hwN) h')).elim,
        fun h' ↦ (hz (hH _ (union_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hAN) (hEl.1 hBN))
          h')).elim⟩
  exact heq ▸ hwN

private theorem mem_elem_ran_N {M : CTM.{u}} {θ N f : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N) (hfN : f ∈ N) :
    ran f ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hR : HThetaFormula M.carrier θ fun ρ ↦
      ∀ y ∈ heredCardLtIn M.carrier θ, y ∈ ρ 0 ↔
        ∃ x ∈ heredCardLtIn M.carrier θ, ZFSet.pair x y ∈ ρ 1 := by
    htheta_auto
  have hrfH : ran f ∈ heredCardLtIn M.carrier θ := by
    have hfm := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hfN)).1
    exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (ran_mem hfm)
      (sUnion_mem_heredCardLtIn hθM hθReg hωθ (sUnion_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hfN)))
      fun y hy ↦ by
        obtain ⟨x, hp⟩ := mem_ran.mp hy
        exact ZFSet.mem_sUnion.mpr ⟨{x, y},
          ZFSet.mem_sUnion.mpr ⟨ZFSet.pair x y, hp, ZFSet.mem_pair.mpr (.inr rfl)⟩,
          ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)⟩
  obtain ⟨w, hwN, hw⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hR (l := [f])
    (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hfN)
    ⟨∅, h0N⟩
    ⟨ran f, hrfH, fun y _ ↦ by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, mem_ran]
      exact ⟨fun ⟨x, hp⟩ ↦ ⟨x, hH _ (hH _ (hH _ (hEl.1 hfN) hp) (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl), hp⟩,
        fun ⟨x, _, hp⟩ ↦ ⟨x, hp⟩⟩⟩
  have heq : w = ran f := ZFSet.ext fun y ↦ by
    by_cases hy : y ∈ heredCardLtIn M.carrier θ
    · have := hw y hy
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero] at this
      rw [this, mem_ran]
      exact ⟨fun ⟨x, _, hp⟩ ↦ ⟨x, hp⟩,
        fun ⟨x, hp⟩ ↦ ⟨x, hH _ (hH _ (hH _ (hEl.1 hfN) hp) (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl), hp⟩⟩
    · exact ⟨fun h' ↦ (hy (hH _ (hEl.1 hwN) h')).elim,
        fun h' ↦ (hy (hH _ hrfH h')).elim⟩
  exact heq ▸ hwN

private theorem mem_elem_prod_N {M : CTM.{u}} {θ N A B : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N) (hAN : A ∈ N) (hBN : B ∈ N) :
    ZFSet.prod A B ∈ N := by
  have hRp : HThetaFormula M.carrier θ fun ρ ↦
      (∀ z ∈ ρ 0, ∃ a ∈ ρ 1, ∃ b ∈ ρ 2, z = ZFSet.pair a b) ∧
      (∀ a ∈ ρ 1, ∀ b ∈ ρ 2, ZFSet.pair a b ∈ ρ 0) := by htheta_auto
  obtain ⟨w, hwN, ha, hb⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hRp (l := [A, B])
    (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
    ⟨∅, h0N⟩
    ⟨ZFSet.prod A B, prod_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hAN) (hEl.1 hBN),
      fun z hz ↦ ZFSet.mem_prod.mp hz, fun _ ha _ hb ↦ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩
  exact (ZFSet.ext fun z ↦
    ⟨fun hz ↦ let ⟨a, ha, b, hb', he⟩ := ha z hz; he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb'⟩,
     fun hz ↦ let ⟨a, ha, b, hb', he⟩ := ZFSet.mem_prod.mp hz; he ▸ hb a ha b hb'⟩ :
    w = ZFSet.prod A B) ▸ hwN

private theorem isCountableIn_insert_cd {W : Set ZFSet.{u}} [TransitiveModel W]
    {a B : ZFSet.{u}} (ha : a ∈ W) (hB : B ∈ W) (hc : IsCountableIn W B) :
    IsCountableIn W (insert a B) := by
  have heq : insert a B = {a} ∪ B := ZFSet.ext fun x ↦ by
    simp [ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton]
  rw [heq]
  exact isCountableIn_union (singleton_mem ha) hB (isCountableIn_singleton ha) hc

private theorem isCountableIn_finSeqs_omega_cd {W : Set ZFSet.{u}} [TransitiveModel W] :
    IsCountableIn W (finSeqs ZFSet.omega.{u}) := by
  have heq : finSeqs ZFSet.omega.{u} =
      ZFSet.sep (fun f ↦ ∃ n ∈ ZFSet.omega.{u}, f ∈ funsIn W n ZFSet.omega.{u})
        (ZFSet.powerset (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) := ZFSet.ext fun f ↦ by
    simp only [ZFSet.mem_sep, ZFSet.mem_powerset]
    constructor
    · intro hf
      have hfm : f ∈ W := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hf
      obtain ⟨k, hk, hff⟩ := mem_finSeqs.mp hf
      refine ⟨fun z hz ↦ ?_, k, hk,
        (mem_funsIn (TransitiveModel.trans omega_mem hk) omega_mem).mpr ⟨hfm, hff⟩⟩
      obtain ⟨i, hi, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive k hk hi, ha⟩
    · rintro ⟨_, k, hk, hfk⟩
      exact mem_finSeqs.mpr ⟨k, hk,
        ((mem_funsIn (TransitiveModel.trans omega_mem hk) omega_mem).mp hfk).2⟩
  rw [heq]; exact isCountableIn_finSeqs_in omega_mem (isCountableIn_omega (M := W))

private theorem isCountableIn_codeLabel_cd {W : Set ZFSet.{u}} [TransitiveModel W] (l : ℕ) :
    IsCountableIn W (codeLabel (zfNat l)) := by
  have hωm : ZFSet.omega.{u} ∈ W := omega_mem
  have hlm : zfNat.{u} l ∈ W := TransitiveModel.trans hωm (zfNat_mem_omega l)
  have h01m : ({zfNat.{u} 0, zfNat.{u} 1} : ZFSet.{u}) ∈ W :=
    insert_mem (TransitiveModel.trans hωm (zfNat_mem_omega 0))
      (singleton_mem (TransitiveModel.trans hωm (zfNat_mem_omega 1)))
  have h01c : IsCountableIn W ({zfNat.{u} 0, zfNat.{u} 1} : ZFSet.{u}) :=
    isCountableIn_insert_cd (TransitiveModel.trans hωm (zfNat_mem_omega 0))
      (singleton_mem (TransitiveModel.trans hωm (zfNat_mem_omega 1)))
      (isCountableIn_singleton (TransitiveModel.trans hωm (zfNat_mem_omega 1)))
  have hpc : IsCountableIn W
      (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod (zfNat l) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))) :=
    isCountableIn_prod_bc hωm (prod_mem hlm (prod_mem hωm hωm)) isCountableIn_omega
      (isCountableIn_prod_bc hlm (prod_mem hωm hωm)
        (isCountableIn_of_subset hlm hωm
          (fun _ hx ↦ isOrdinal_omega.isTransitive _ (zfNat_mem_omega l) hx) isCountableIn_omega)
        (isCountableIn_prod_bc hωm hωm isCountableIn_omega isCountableIn_omega))
  have hsm : ZFSet.sep (fun y ↦ ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))
      (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod (zfNat l) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))) ∈ W := by
    have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans hωm (zfNat_mem_omega 2)
    exact sep_mem_of_definable (by zfdef) (prod_mem hωm (prod_mem hlm (prod_mem hωm hωm)))
  exact isCountableIn_union h01m hsm h01c
    (isCountableIn_of_subset hsm (prod_mem hωm (prod_mem hlm (prod_mem hωm hωm)))
      ZFSet.sep_subset hpc)

private theorem isCountableIn_codeBase_cd {W : Set ZFSet.{u}} [TransitiveModel W] (l : ℕ) :
    IsCountableIn W (codeBase (zfNat l)) :=
  isCountableIn_prod_bc (finSeqs_mem_of_mem omega_mem) (codeLabel_mem_as W l)
    isCountableIn_finSeqs_omega_cd (isCountableIn_codeLabel_cd l)

/-- Unpack the countable support raw table
`raw = { (u, q) ∈ U × P.P | (check P.one u, q) ∈ σ }` inside `N` (with dummy `(∅, r)` so
`raw` is always nonempty), assuming `∅ ∉ U`. -/
private theorem rawTable_mem_N {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ N U σ r : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (h1N : P.one ∈ N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hUN : U ∈ N) (hUcnt : IsCountableIn M.carrier U) (h0U : (∅ : ZFSet.{u}) ∉ U)
    (hσN : σ ∈ N) (hσ_sub : σ ⊆ ZFSet.prod (dom (check P.one U)) P.P)
    (hσ_rcnt : IsCountableIn M.carrier (ran σ))
    (hrN : r ∈ N) (hrP : r ∈ P.P) :
    let raw := insert (ZFSet.pair ∅ r)
      (ZFSet.sep (fun z ↦ ∃ u ∈ U, ∃ q ∈ P.P,
        z = ZFSet.pair u q ∧ ZFSet.pair (check P.one u) q ∈ σ)
        (ZFSet.prod U P.P))
    raw ∈ N ∧ IsCountableIn M.carrier raw ∧
      (∀ u ∈ U, ∀ q ∈ P.P, ZFSet.pair u q ∈ raw ↔ ZFSet.pair (check P.one u) q ∈ σ) ∧
      (∀ z ∈ raw, z = ZFSet.pair ∅ r ∨ ∃ u ∈ U, ∃ q ∈ P.P,
        z = ZFSet.pair u q ∧ ZFSet.pair (check P.one u) q ∈ σ) ∧
      ran raw ⊆ insert r (ran σ) := by
  intro raw
  have _ := hσ_sub
  have _ := hrP
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hUm := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hUN)).1
  have hσm := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hσN)).1
  have hrm := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hrN)).1
  have hraw0_sub : ZFSet.sep (fun z ↦ ∃ u ∈ U, ∃ q ∈ P.P,
      z = ZFSet.pair u q ∧ ZFSet.pair (check P.one u) q ∈ σ) (ZFSet.prod U P.P) ⊆
      ZFSet.prod U (ran σ) := fun z hz ↦ by
    obtain ⟨_, u, hu, q, _, rfl, hm⟩ := ZFSet.mem_sep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hu, mem_ran.mpr ⟨_, hm⟩⟩
  have hraw0_m : ZFSet.sep (fun z ↦ ∃ u ∈ U, ∃ q ∈ P.P,
      z = ZFSet.pair u q ∧ ZFSet.pair (check P.one u) q ∈ σ) (ZFSet.prod U P.P) ∈ M.carrier := by
    have _ := hUm; have _ := P.P_mem; have _ := hσm
    have hck := definable2_check (M := M.carrier) P.one_mem
    have hd : Definable1 M.carrier fun z ↦ ∃ u ∈ U, ∃ q ∈ P.P,
        ∃ cu ∈ M.carrier, cu = check P.one u ∧
          z = ZFSet.pair u q ∧ ZFSet.pair cu q ∈ σ := by zfdef [hck]
    exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
      exists_congr fun u ↦ and_congr_right fun hu ↦
      exists_congr fun q ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, he, hp, hm⟩ ↦ ⟨hp, he ▸ hm⟩,
       fun ⟨hp, hm⟩ ↦ ⟨_, check_mem P.one_mem (TransitiveModel.trans hUm hu), rfl, hp, hm⟩⟩)
      (prod_mem hUm P.P_mem)
  have hraw_cnt : IsCountableIn M.carrier raw := by
    have hprod_cnt := isCountableIn_prod_bc hUm (ran_mem hσm) hUcnt hσ_rcnt
    have hsub_m : ZFSet.prod U (ran σ) ∈ M.carrier := prod_mem hUm (ran_mem hσm)
    have h0_cnt : IsCountableIn M.carrier
        (ZFSet.sep (fun z ↦ ∃ u ∈ U, ∃ q ∈ P.P,
          z = ZFSet.pair u q ∧ ZFSet.pair (check P.one u) q ∈ σ) (ZFSet.prod U P.P)) :=
      isCountableIn_of_subset hraw0_m hsub_m hraw0_sub hprod_cnt
    exact isCountableIn_insert_cd (pair_mem (empty_mem M.carrier) hrm) hraw0_m h0_cnt
  have hraw0_N : ZFSet.sep (fun z ↦ ∃ u ∈ U, ∃ q ∈ P.P,
      z = ZFSet.pair u q ∧ ZFSet.pair (check P.one u) q ∈ σ) (ZFSet.prod U P.P) ∈ N := by
    have hprodN : ZFSet.prod U P.P ∈ N := mem_elem_prod_N hθM hθReg hωθ hEl h0N hUN hPN
    have h0H : ZFSet.sep (fun z ↦ ∃ u ∈ U, ∃ q ∈ P.P,
        z = ZFSet.pair u q ∧ ZFSet.pair (check P.one u) q ∈ σ) (ZFSet.prod U P.P) ∈
        heredCardLtIn M.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hraw0_m (hEl.1 hprodN) ZFSet.sep_subset
    obtain ⟨φc, hφc⟩ := exists_formula_check_H (M := M.carrier)
    have hpr : HThetaFormula M.carrier θ fun ρ ↦ ρ 0 = ZFSet.pair (ρ 1) (ρ 2) := by htheta_auto
    have hpm : HThetaFormula M.carrier θ fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 := by htheta_auto
    obtain ⟨φpr, hφpr⟩ := hpr; obtain ⟨φpm, hφpm⟩ := hpm
    let φD : ZFFormula :=
      .ex (.and (.mem 0 2) (.ex (.and (.mem 0 4)
        (.ex (.and (φc.reindex fun | 0 => 6 | 1 => 2 | _ => 0)
          (.and (φpr.reindex fun | 0 => 3 | 1 => 2 | _ => 1)
                (φpm.reindex fun | 0 => 0 | 1 => 1 | _ => 7)))))))
    have hρN : ∀ i, envCons U (envCons P.P (envCons P.one (fun _ ↦ σ))) i ∈ N := fun i ↦ by
      rcases i with _ | _ | _ | _ <;> assumption
    exact elemSubmodel_sep_mem hEl hH (φ := φD) hρN hprodN h0H ZFSet.sep_subset fun z hz ↦ by
      have hzH := hH _ (hEl.1 hprodN) hz
      simp only [ZFSet.mem_sep, and_iff_right hz, φD, realize_ex, realize_and, realize_mem,
        realize_reindex, Set.mem_ofPred_eq, envCons_zero, envCons_succ]
      refine exists_congr fun u ↦ ?_
      constructor
      · rintro ⟨hu, q, hq, he, hm⟩
        have huH := hH _ (hEl.1 hUN) hu; have hqH := hH _ (hEl.1 hPN) hq
        have hcH := check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h1N) huH
        exact ⟨huH, hu, q, hqH, hq, check P.one u, hcH,
          (hφc hθM hθReg hωθ (hEl.1 h1N) huH hcH _ rfl rfl rfl (fun i ↦ by
            rcases i with _ | _ | _ <;> simp [envCons_zero, envCons_succ, hEl.1 h1N, huH, hcH])).mpr
            rfl,
          (hφpr _ (fun i ↦ by
            rcases i with _ | _ | _ <;> simp [envCons_zero, envCons_succ, hzH, huH, hqH])).mpr he,
          (hφpm _ (fun i ↦ by
            rcases i with _ | _ | _ <;>
              simp [envCons_zero, envCons_succ, hcH, hqH, hEl.1 hσN])).mpr hm⟩
      · rintro ⟨huH, hu, q, hqH, hq, cu, hcH, hfc, hfpr, hfpm⟩
        have hcue : cu = check P.one u := (hφc hθM hθReg hωθ (hEl.1 h1N) huH hcH _ rfl rfl rfl
          (fun i ↦ by
            rcases i with _ | _ | _ <;>
              simp [envCons_zero, envCons_succ, hEl.1 h1N, huH, hcH])).mp hfc
        exact ⟨hu, q, hq,
          (hφpr _ (fun i ↦ by
            rcases i with _ | _ | _ <;> simp [envCons_zero, envCons_succ, hzH, huH, hqH])).mp hfpr,
          hcue ▸ (hφpm _ (fun i ↦ by
            rcases i with _ | _ | _ <;>
              simp [envCons_zero, envCons_succ, hcH, hqH, hEl.1 hσN])).mp hfpm⟩
  have hraw_N : raw ∈ N :=
    elemSubmodel_insert_mem hθM hθReg hωθ hEl
      (elemSubmodel_pair_mem hθM hθReg hωθ hEl h0N hrN) hraw0_N
  refine ⟨hraw_N, hraw_cnt, fun u hu q hq ↦ ?_, fun z hz ↦ ?_, fun q hq ↦ ?_⟩
  · constructor
    · intro hz
      rcases ZFSet.mem_insert_iff.mp hz with he | hs
      · exact (h0U ((ZFSet.pair_inj.mp he).1 ▸ hu)).elim
      · obtain ⟨_, u', _, q', _, he, hm⟩ := ZFSet.mem_sep.mp hs
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hm
    · intro hm
      exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hq⟩, u, hu, q, hq, rfl, hm⟩)
  · rcases ZFSet.mem_insert_iff.mp hz with he | hs
    · exact .inl he
    · exact .inr (ZFSet.mem_sep.mp hs).2
  · obtain ⟨u, hu⟩ := mem_ran.mp hq
    rcases ZFSet.mem_insert_iff.mp hu with he | hs
    · rw [(ZFSet.pair_inj.mp he).2]; exact ZFSet.mem_insert _ _
    · obtain ⟨_, u', _, q', _, he, hm⟩ := ZFSet.mem_sep.mp hs
      rw [(ZFSet.pair_inj.mp he).2]; exact ZFSet.mem_insert_of_mem _ (mem_ran.mpr ⟨_, hm⟩)

/-! ### 2. `code_all_from_F` and its uniform formula -/

/-- `⋃_{j ∈ ω} (R_rk (0, e_α j) ∩ F (e_α j, 0))` as an `(l + m)`-code. -/
private def codeAllFromF (W : Set ZFSet.{u}) [TransitiveModel W] {l m : ℕ}
    (e_α R_rk F : ZFSet.{u}) : ZFSet.{u} :=
  unionCode (l + m) (ZFSet.pairSep (fun j D ↦
      D = pairInterCode W (l + m)
        (apply R_rk (ZFSet.pair (zfNat 0) (apply e_α j)))
        (apply F (ZFSet.pair (apply e_α j) (zfNat 0))))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat (l + m)))))

private theorem codeAllFromF_mem {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    {α e_α R_rk F : ZFSet.{u}}
    (heα_f : ZFSet.IsFunc ZFSet.omega.{u} α e_α)
    (hRrk_f : ZFSet.IsFunc (ZFSet.prod (finSeqs ZFSet.omega.{u}) α)
      (powersetIn W (codeBase (zfNat (l + m)))) R_rk)
    (hF_f : ZFSet.IsFunc (ZFSet.prod α (finSeqs ZFSet.omega.{u}))
      (powersetIn W (codeBase (zfNat (l + m)))) F)
    (heα_m : e_α ∈ W) (hRrk_m : R_rk ∈ W) (hF_m : F ∈ W) :
    codeAllFromF W (l := l) (m := m) e_α R_rk F ∈ W := by
  let n := l + m
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have _ : ZFSet.omega.{u} ∈ W := omega_mem
  have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have _ : powersetIn W (codeBase (zfNat n)) ∈ W := powersetIn_mem hcb_m
  have _ := heα_m; have _ := hRrk_m; have _ := hF_m
  have hdpi := def_pairInterCode_cr (W := W) n
  have hd : Definable2 W fun j D ↦ j ∈ ZFSet.omega.{u} ∧
      ∃ a ∈ W, ZFSet.pair j a ∈ e_α ∧
      ∃ r ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair (zfNat 0) a) r ∈ R_rk ∧
      ∃ f ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair a (zfNat 0)) f ∈ F ∧
      (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
        D = pairInterCode W n r f) := by zfdef [hdpi]
  have hg_m : ZFSet.pairSep (fun j D ↦
      D = pairInterCode W n
        (apply R_rk (ZFSet.pair (zfNat 0) (apply e_α j)))
        (apply F (ZFSet.pair (apply e_α j) (zfNat 0))))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) ∈ W := by
    have heq : ZFSet.pairSep (fun j D ↦
        D = pairInterCode W n
          (apply R_rk (ZFSet.pair (zfNat 0) (apply e_α j)))
          (apply F (ZFSet.pair (apply e_α j) (zfNat 0))))
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) =
      ZFSet.pairSep (fun j D ↦ j ∈ ZFSet.omega.{u} ∧
        ∃ a ∈ W, ZFSet.pair j a ∈ e_α ∧
        ∃ r ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair (zfNat 0) a) r ∈ R_rk ∧
        ∃ f ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair a (zfNat 0)) f ∈ F ∧
        (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
          D = pairInterCode W n r f))
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := ZFSet.ext fun z ↦ by
      simp only [ZFSet.mem_pairSep]
      refine exists_congr fun j ↦ and_congr_right fun hj ↦
        exists_congr fun D ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      have h0f : zfNat.{u} 0 ∈ finSeqs ZFSet.omega.{u} := empty_mem_finSeqs_cr_cr
      obtain ⟨a, ha_m, ha_u⟩ := heα_f.2 j hj
      have ha_e : apply e_α j = a := apply_eq_of_mem (isFunction_of_isFunc heα_f) ha_m
      have ha_α : a ∈ α := (ZFSet.pair_mem_prod.mp (heα_f.1 ha_m)).2
      have ha_W : a ∈ W := TransitiveModel.trans (TransitiveModel.trans
        (TransitiveModel.trans heα_m ha_m) (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      obtain ⟨r, hr_m, hr_u⟩ := hRrk_f.2 (ZFSet.pair (zfNat 0) a)
        (ZFSet.pair_mem_prod.mpr ⟨h0f, ha_α⟩)
      have hr_e : apply R_rk (ZFSet.pair (zfNat 0) a) = r :=
        apply_eq_of_mem (isFunction_of_isFunc hRrk_f) hr_m
      have hr_p := (ZFSet.pair_mem_prod.mp (hRrk_f.1 hr_m)).2
      obtain ⟨f, hf_m, hf_u⟩ := hF_f.2 (ZFSet.pair a (zfNat 0))
        (ZFSet.pair_mem_prod.mpr ⟨ha_α, h0f⟩)
      have hf_e : apply F (ZFSet.pair a (zfNat 0)) = f :=
        apply_eq_of_mem (isFunction_of_isFunc hF_f) hf_m
      have hf_p := (ZFSet.pair_mem_prod.mp (hF_f.1 hf_m)).2
      rw [ha_e, hr_e, hf_e]
      constructor
      · intro hD
        exact ⟨hj, a, ha_W, ha_m, r, hr_p, hr_m, f, hf_p, hf_m,
          ((mem_powersetIn hcb_m).mp hr_p).2, ((mem_powersetIn hcb_m).mp hf_p).2, hD⟩
      · rintro ⟨_, a', _, ha', r', _, hr', f', _, hf', _, _, hD⟩
        have e1 := ha_u a' ha'; subst e1
        have e2 := hr_u r' hr'; subst e2
        have e3 := hf_u f' hf'; subst e3
        exact hD
    rw [heq]; exact pairSep_mem hd omega_mem (powersetIn_mem hcb_m)
  exact unionCode_mem n hg_m

/-- Uniform formula for `ρ iout = codeAllFromF W (ρ ieα) (ρ iRrk) (ρ iF)`. -/
private theorem unif_isCodeAllFromF {l m : ℕ} (c : CodeHIdx)
    (iout ieα iRrk iF iα : ℕ) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ →
      ZFSet.IsFunc ZFSet.omega.{u} (ρ iα) (ρ ieα) →
      ZFSet.IsFunc (ZFSet.prod (finSeqs ZFSet.omega.{u}) (ρ iα))
        (powersetIn W (codeBase (zfNat (l + m)))) (ρ iRrk) →
      ZFSet.IsFunc (ZFSet.prod (ρ iα) (finSeqs ZFSet.omega.{u}))
        (powersetIn W (codeBase (zfNat (l + m)))) (ρ iF) →
      (Realize W φ ρ ↔
        ρ iout = codeAllFromF W (l := l) (m := m) (ρ ieα) (ρ iRrk) (ρ iF)) := by
  let n := l + m
  obtain ⟨φpi, hφpi⟩ := unif_isPairInterCode n 3 1 0
    (c.iω + 5) (c.i0 + 5) (c.i1 + 5) (c.ifsq + 5)
  have hP_un : Unif.{u} fun W _ τ ↦
      ∃ a ∈ W, ZFSet.pair (τ 1) a ∈ τ (ieα + 2) ∧
      ∃ r ∈ W, ZFSet.pair (ZFSet.pair (τ (c.i0 + 2)) a) r ∈ τ (iRrk + 2) ∧
      ∃ f ∈ W, ZFSet.pair (ZFSet.pair a (τ (c.i0 + 2))) f ∈ τ (iF + 2) ∧
        Realize W φpi (envCons f (envCons r (envCons a τ))) :=
    (Unif.ex ((Unif.pairMem 2 0 (ieα + 3)).and
      (Unif.ex ((Unif.pairPairMem (c.i0 + 4) 1 0 (iRrk + 4)).and
        (Unif.ex ((Unif.pairPairMem 2 (c.i0 + 5) 0 (iF + 5)).and (Unif.raw φpi))))))).of_iff
      fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨φP, hφP_raw⟩ := hP_un
  let G : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop := fun W _ ρ ↦
    ZFSet.IsFunc ZFSet.omega.{u} (ρ iα) (ρ ieα) ∧
    ZFSet.IsFunc (ZFSet.prod (finSeqs ZFSet.omega.{u}) (ρ iα))
      (powersetIn W (codeBase (zfNat n))) (ρ iRrk) ∧
    ZFSet.IsFunc (ZFSet.prod (ρ iα) (finSeqs ZFSet.omega.{u}))
      (powersetIn W (codeBase (zfNat n))) (ρ iF)
  let P : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} →
      Prop := fun W _ ρ j D ↦
    D = pairInterCode W n
      (apply (ρ iRrk) (ZFSet.pair (zfNat 0) (apply (ρ ieα) j)))
      (apply (ρ iF) (ZFSet.pair (apply (ρ ieα) j) (zfNat 0)))
  obtain ⟨φ, hφ⟩ := unif_isUnionOfPairSep (l := l) (m := m) c iout G P φP
    (fun W _ ρ hρ hc ⟨heα_f, hRrk_f, hF_f⟩ j hj D hDW _ ↦ by
    have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have h0f : zfNat.{u} 0 ∈ finSeqs ZFSet.omega.{u} := empty_mem_finSeqs_cr_cr
    obtain ⟨a, ha_m, ha_u⟩ := heα_f.2 j hj
    have ha_e : apply (ρ ieα) j = a := apply_eq_of_mem (isFunction_of_isFunc heα_f) ha_m
    have ha_α : a ∈ ρ iα := (ZFSet.pair_mem_prod.mp (heα_f.1 ha_m)).2
    have ha_W : a ∈ W := TransitiveModel.trans (hρ iα) ha_α
    obtain ⟨r, hr_m, hr_u⟩ := hRrk_f.2 (ZFSet.pair (zfNat 0) a)
      (ZFSet.pair_mem_prod.mpr ⟨h0f, ha_α⟩)
    have hr_e : apply (ρ iRrk) (ZFSet.pair (zfNat 0) a) = r :=
      apply_eq_of_mem (isFunction_of_isFunc hRrk_f) hr_m
    obtain ⟨hr_W, hr_s⟩ := (mem_powersetIn hcb_m).mp (ZFSet.pair_mem_prod.mp (hRrk_f.1 hr_m)).2
    obtain ⟨f, hf_m, hf_u⟩ := hF_f.2 (ZFSet.pair a (zfNat 0))
      (ZFSet.pair_mem_prod.mpr ⟨ha_α, h0f⟩)
    have hf_e : apply (ρ iF) (ZFSet.pair a (zfNat 0)) = f :=
      apply_eq_of_mem (isFunction_of_isFunc hF_f) hf_m
    obtain ⟨hf_W, hf_s⟩ := (mem_powersetIn hcb_m).mp (ZFSet.pair_mem_prod.mp (hF_f.1 hf_m)).2
    have hτW : ∀ i, envCons D (envCons j ρ) i ∈ W := fun i ↦ by
      rcases i with _ | _ | t <;> [exact hDW; exact TransitiveModel.trans omega_mem hj; exact hρ t]
    have hσW : ∀ i, envCons f (envCons r (envCons a (envCons D (envCons j ρ)))) i ∈ W :=
      fun i ↦ by
        rcases i with _ | _ | _ | t <;> [exact hf_W; exact hr_W; exact ha_W; exact hτW t]
    refine (hφP_raw W _ hτW).trans ?_
    simp only [P, ha_e, hr_e, hf_e, envCons_zero, envCons_succ, hc.h0]
    constructor
    · rintro ⟨a', _, ha', r', _, hr', f', _, hf', hpi⟩
      have e1 := ha_u a' ha'; subst e1
      have e2 := hr_u r' hr'; subst e2
      have e3 := hf_u f' hf'; subst e3
      exact (hφpi W _ hσW hc.hω hc.h0 hc.h1 hc.hfs hr_s hf_s).mp hpi
    · intro hD
      exact ⟨a, ha_W, ha_m, r, hr_W, hr_m, f, hf_W, hf_m,
        (hφpi W _ hσW hc.hω hc.h0 hc.h1 hc.hfs hr_s hf_s).mpr hD⟩)
    (fun W _ ρ _ _ ⟨heα_f, hRrk_f, hF_f⟩ j hj ↦ by
    have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have h0f : zfNat.{u} 0 ∈ finSeqs ZFSet.omega.{u} := empty_mem_finSeqs_cr_cr
    obtain ⟨a, ha_m, _⟩ := heα_f.2 j hj
    have ha_e : apply (ρ ieα) j = a := apply_eq_of_mem (isFunction_of_isFunc heα_f) ha_m
    have ha_α : a ∈ ρ iα := (ZFSet.pair_mem_prod.mp (heα_f.1 ha_m)).2
    obtain ⟨r, hr_m, _⟩ := hRrk_f.2 (ZFSet.pair (zfNat 0) a) (ZFSet.pair_mem_prod.mpr ⟨h0f, ha_α⟩)
    have hr_e : apply (ρ iRrk) (ZFSet.pair (zfNat 0) a) = r :=
      apply_eq_of_mem (isFunction_of_isFunc hRrk_f) hr_m
    have hr_W := ((mem_powersetIn hcb_m).mp (ZFSet.pair_mem_prod.mp (hRrk_f.1 hr_m)).2).1
    obtain ⟨f, hf_m, _⟩ := hF_f.2 (ZFSet.pair a (zfNat 0)) (ZFSet.pair_mem_prod.mpr ⟨ha_α, h0f⟩)
    have hf_e : apply (ρ iF) (ZFSet.pair a (zfNat 0)) = f :=
      apply_eq_of_mem (isFunction_of_isFunc hF_f) hf_m
    have hf_W := ((mem_powersetIn hcb_m).mp (ZFSet.pair_mem_prod.mp (hF_f.1 hf_m)).2).1
    exact ⟨_, by simpa [P, ha_e, hr_e, hf_e] using pairInterCode_mem (n := n) hr_W hf_W,
      pairInterCode_sub, rfl, fun _ _ h ↦ h⟩)
  exact ⟨φ, fun W _ ρ hρ hc h1 h2 h3 ↦ hφ W ρ hρ hc ⟨h1, h2, h3⟩⟩

private theorem codeAllFromF_hasEval_and_iff {W W' : Set ZFSet.{u}}
    [TransitiveModel W] [TransitiveModel W'] (hWW' : W ⊆ W') {l m : ℕ}
    {α e_α R_rk F : ZFSet.{u}}
    (heα_f : ZFSet.IsFunc ZFSet.omega.{u} α e_α)
    (hRrk_f : ZFSet.IsFunc (ZFSet.prod (finSeqs ZFSet.omega.{u}) α)
      (powersetIn W (codeBase (zfNat (l + m)))) R_rk)
    (hF_f : ZFSet.IsFunc (ZFSet.prod α (finSeqs ZFSet.omega.{u}))
      (powersetIn W (codeBase (zfNat (l + m)))) F)
    (heα_m : e_α ∈ W) (hRrk_m : R_rk ∈ W) (hF_m : F ∈ W)
    (hRrk_ev : ∀ j ∈ ZFSet.omega.{u},
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
        (apply R_rk (ZFSet.pair (zfNat 0) (apply e_α j))) A)
    (hF_ev : ∀ j ∈ ZFSet.omega.{u},
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
        (apply F (ZFSet.pair (apply e_α j) (zfNat 0))) A) :
    (∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
      (codeAllFromF W (l := l) (m := m) e_α R_rk F) A) ∧
    ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat (l + m)),
      evalCodeOn W' (l + m) (codeAllFromF W (l := l) (m := m) e_α R_rk F) z ↔
        ∃ j ∈ ZFSet.omega.{u},
          evalCodeOn W' (l + m) (apply R_rk (ZFSet.pair (zfNat 0) (apply e_α j))) z ∧
          evalCodeOn W' (l + m) (apply F (ZFSet.pair (apply e_α j) (zfNat 0))) z := by
  let n := l + m
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have h0f : zfNat.{u} 0 ∈ finSeqs ZFSet.omega.{u} := empty_mem_finSeqs_cr_cr
  let g := ZFSet.pairSep (fun j D ↦
      D = pairInterCode W n
        (apply R_rk (ZFSet.pair (zfNat 0) (apply e_α j)))
        (apply F (ZFSet.pair (apply e_α j) (zfNat 0))))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  have hgm : g ∈ W := by
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
    have _ : powersetIn W (codeBase (zfNat n)) ∈ W := powersetIn_mem hcb_m
    have _ := heα_m; have _ := hRrk_m; have _ := hF_m
    have hdpi := def_pairInterCode_cr (W := W) n
    have hd : Definable2 W fun j D ↦ j ∈ ZFSet.omega.{u} ∧
        ∃ a ∈ W, ZFSet.pair j a ∈ e_α ∧
        ∃ r ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair (zfNat 0) a) r ∈ R_rk ∧
        ∃ f ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair a (zfNat 0)) f ∈ F ∧
        (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
          D = pairInterCode W n r f) := by zfdef [hdpi]
    have heq : g = ZFSet.pairSep (fun j D ↦ j ∈ ZFSet.omega.{u} ∧
        ∃ a ∈ W, ZFSet.pair j a ∈ e_α ∧
        ∃ r ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair (zfNat 0) a) r ∈ R_rk ∧
        ∃ f ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair a (zfNat 0)) f ∈ F ∧
        (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
          D = pairInterCode W n r f))
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := ZFSet.ext fun z ↦ by
      simp only [g, ZFSet.mem_pairSep]
      refine exists_congr fun j ↦ and_congr_right fun hj ↦
        exists_congr fun D ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      obtain ⟨a, ha_m, ha_u⟩ := heα_f.2 j hj
      have ha_e := apply_eq_of_mem (isFunction_of_isFunc heα_f) ha_m
      have ha_α := (ZFSet.pair_mem_prod.mp (heα_f.1 ha_m)).2
      have ha_W : a ∈ W := TransitiveModel.trans (TransitiveModel.trans
        (TransitiveModel.trans heα_m ha_m) (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      obtain ⟨r, hr_m, hr_u⟩ := hRrk_f.2 (ZFSet.pair (zfNat 0) a)
        (ZFSet.pair_mem_prod.mpr ⟨h0f, ha_α⟩)
      have hr_e := apply_eq_of_mem (isFunction_of_isFunc hRrk_f) hr_m
      have hr_p := (ZFSet.pair_mem_prod.mp (hRrk_f.1 hr_m)).2
      obtain ⟨f, hf_m, hf_u⟩ := hF_f.2 (ZFSet.pair a (zfNat 0))
        (ZFSet.pair_mem_prod.mpr ⟨ha_α, h0f⟩)
      have hf_e := apply_eq_of_mem (isFunction_of_isFunc hF_f) hf_m
      have hf_p := (ZFSet.pair_mem_prod.mp (hF_f.1 hf_m)).2
      rw [ha_e, hr_e, hf_e]
      constructor
      · intro hD
        exact ⟨hj, a, ha_W, ha_m, r, hr_p, hr_m, f, hf_p, hf_m,
          ((mem_powersetIn hcb_m).mp hr_p).2, ((mem_powersetIn hcb_m).mp hf_p).2, hD⟩
      · rintro ⟨_, a', _, ha', r', _, hr', f', _, hf', _, _, hD⟩
        have e1 := ha_u a' ha'; subst e1
        have e2 := hr_u r' hr'; subst e2
        have e3 := hf_u f' hf'; subst e3
        exact hD
    rw [heq]; exact pairSep_mem hd omega_mem (powersetIn_mem hcb_m)
  have hgf : IsFunction g := ⟨fun z hz ↦ by
      obtain ⟨j, _, D, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨j, D, rfl⟩,
    fun j D1 D2 h1 h2 ↦ by
      obtain ⟨_, _, _, _, e1, hD1⟩ := ZFSet.mem_pairSep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨_, _, _, _, e2, hD2⟩ := ZFSet.mem_pairSep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
      exact hD1.trans hD2.symm⟩
  have hgapp : ∀ j ∈ ZFSet.omega.{u},
      apply g j = pairInterCode W n
        (apply R_rk (ZFSet.pair (zfNat 0) (apply e_α j)))
        (apply F (ZFSet.pair (apply e_α j) (zfNat 0))) := fun j hj ↦ by
    have ha_α := apply_mem_codomain heα_f hj
    have hr_W := ((mem_powersetIn hcb_m).mp
      (apply_mem_codomain hRrk_f (ZFSet.pair_mem_prod.mpr ⟨h0f, ha_α⟩))).1
    have hf_W := ((mem_powersetIn hcb_m).mp
      (apply_mem_codomain hF_f (ZFSet.pair_mem_prod.mpr ⟨ha_α, h0f⟩))).1
    exact apply_eq_of_mem hgf (Filling.pair_mem_pairSep.mpr
      ⟨hj, (mem_powersetIn hcb_m).mpr ⟨pairInterCode_mem hr_W hf_W, pairInterCode_sub⟩, rfl⟩)
  have hterm : ∀ j ∈ ZFSet.omega.{u},
      apply g j ⊆ codeBase (zfNat n) ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (apply g j) A := fun j hj ↦ by
    rw [hgapp j hj]
    have ha_α := apply_mem_codomain heα_f hj
    have hr_W := ((mem_powersetIn hcb_m).mp
      (apply_mem_codomain hRrk_f (ZFSet.pair_mem_prod.mpr ⟨h0f, ha_α⟩))).1
    have hf_W := ((mem_powersetIn hcb_m).mp
      (apply_mem_codomain hF_f (ZFSet.pair_mem_prod.mpr ⟨ha_α, h0f⟩))).1
    obtain ⟨Ar, hArm, hAr⟩ := hRrk_ev j hj
    obtain ⟨Af, hAfm, hAf⟩ := hF_ev j hj
    exact ⟨pairInterCode_sub, Ar ∩ Af, inter_mem hArm hAfm,
      hasEval_pairInterCode cantorRealsIn_mem hr_W hf_W hAr hAf⟩
  refine ⟨exists_hasEval_unionCode_cr hgm (fun j hj ↦ (hterm j hj).1) (fun j hj ↦ (hterm j hj).2),
    fun z hz ↦ ?_⟩
  classical
  let Afn : ZFSet.{u} → ZFSet.{u} := fun j ↦
    if hj : j ∈ ZFSet.omega.{u} then (hterm j hj).2.choose else ∅
  have hA_ev : ∀ j ∈ ZFSet.omega.{u}, HasEval W (cantorRealsIn W) (zfNat n) (apply g j) (Afn j) :=
    fun j hj ↦ by dsimp only [Afn]; rw [dite_eq_left hj]; exact (hterm j hj).2.choose_spec.2
  have hU_ev := hasEval_unionCode cantorRealsIn_mem hgm (fun j hj ↦ (hterm j hj).1) hA_ev
  obtain ⟨AU, -, hAU_ev⟩ := hasEval_cantor_lift hWW' (unionCode_mem n hgm) hU_ev
  have hA_ev' : ∀ j ∈ ZFSet.omega.{u},
      ∃ Aj ∈ W', HasEval W' (cantorRealsIn W') (zfNat n) (apply g j) Aj := fun j hj ↦
    let ⟨Aj, hAjm, hAj⟩ := hasEval_cantor_lift hWW'
      (apply_mem hgm (TransitiveModel.trans omega_mem hj)) (hA_ev j hj)
    ⟨Aj, hAjm, hAj⟩
  let Afn' : ZFSet.{u} → ZFSet.{u} := fun j ↦
    if hj : j ∈ ZFSet.omega.{u} then (hA_ev' j hj).choose else ∅
  have hA'_ev : ∀ j ∈ ZFSet.omega.{u},
      HasEval W' (cantorRealsIn W') (zfNat n) (apply g j) (Afn' j) :=
    fun j hj ↦ by dsimp only [Afn']; rw [dite_eq_left hj]; exact (hA_ev' j hj).choose_spec.2
  have hU'_ev := hasEval_unionCode cantorRealsIn_mem (hWW' hgm) (fun j hj ↦ (hterm j hj).1) hA'_ev
  have hpi_eq : ∀ {C₁ C₂ : ZFSet.{u}}, C₁ ∈ W → C₂ ∈ W →
      C₁ ⊆ codeBase (zfNat n) → C₂ ⊆ codeBase (zfNat n) →
      pairInterCode W n C₁ C₂ = pairInterCode W' n C₁ C₂ := by
    intro C₁ C₂ h1m h2m h1s h2s
    have hpu : ∀ {D₁ D₂ : ZFSet.{u}}, D₁ ∈ W → D₂ ∈ W →
        D₁ ⊆ codeBase (zfNat n) → D₂ ⊆ codeBase (zfNat n) →
        pairUnionCode W n D₁ D₂ = pairUnionCode W' n D₁ D₂ := fun h1 h2 hs1 hs2 ↦ by
      unfold pairUnionCode; congr 1
      refine ZFSet.ext fun x ↦ ?_
      simp only [ZFSet.mem_pairSep, mem_powersetIn hcb_m, mem_powersetIn (hWW' hcb_m)]
      constructor
      · rintro ⟨k, hk, C, ⟨hCW, hCs⟩, rfl, hd⟩
        exact ⟨k, hk, C, ⟨hWW' hCW, hCs⟩, rfl, hd⟩
      · rintro ⟨k, hk, C, ⟨_, hCs⟩, rfl, hd⟩
        exact ⟨k, hk, C, ⟨hd.elim (·.2 ▸ h1) (·.2 ▸ h2), hCs⟩, rfl, hd⟩
    unfold pairInterCode; congr 1
    exact hpu (negCode_mem h1m) (negCode_mem h2m) (negCode_sub_cd h1s) (negCode_sub_cd h2s)
  rw [show codeAllFromF W (l := l) (m := m) e_α R_rk F = unionCode n g from rfl,
      evalCodeOn_iff_of_hasEval hU'_ev, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, j, hj, hzj⟩
    have hgj := (evalCodeOn_iff_of_hasEval (hA'_ev j hj)).mpr hzj
    rw [hgapp j hj] at hgj
    have ha_α := apply_mem_codomain heα_f hj
    obtain ⟨hr_W, hr_s⟩ := (mem_powersetIn hcb_m).mp
      (apply_mem_codomain hRrk_f (ZFSet.pair_mem_prod.mpr ⟨h0f, ha_α⟩))
    obtain ⟨hf_W, hf_s⟩ := (mem_powersetIn hcb_m).mp
      (apply_mem_codomain hF_f (ZFSet.pair_mem_prod.mpr ⟨ha_α, h0f⟩))
    rw [hpi_eq hr_W hf_W hr_s hf_s] at hgj
    obtain ⟨Ar, -, hAr⟩ := hRrk_ev j hj
    obtain ⟨Af, -, hAf⟩ := hF_ev j hj
    obtain ⟨Ar', -, hAr'⟩ := hasEval_cantor_lift hWW' hr_W hAr
    obtain ⟨Af', -, hAf'⟩ := hasEval_cantor_lift hWW' hf_W hAf
    have hpi := hasEval_pairInterCode cantorRealsIn_mem (hWW' hr_W) (hWW' hf_W) hAr' hAf'
    have ⟨hzr, hzf⟩ := ZFSet.mem_inter.mp ((evalCodeOn_iff_of_hasEval hpi).mp hgj)
    exact ⟨j, hj, (evalCodeOn_iff_of_hasEval hAr').mpr hzr,
      (evalCodeOn_iff_of_hasEval hAf').mpr hzf⟩
  · rintro ⟨j, hj, hzr, hzf⟩
    refine ⟨hz, j, hj, (evalCodeOn_iff_of_hasEval (hA'_ev j hj)).mp ?_⟩
    rw [hgapp j hj]
    have ha_α := apply_mem_codomain heα_f hj
    obtain ⟨hr_W, hr_s⟩ := (mem_powersetIn hcb_m).mp
      (apply_mem_codomain hRrk_f (ZFSet.pair_mem_prod.mpr ⟨h0f, ha_α⟩))
    obtain ⟨hf_W, hf_s⟩ := (mem_powersetIn hcb_m).mp
      (apply_mem_codomain hF_f (ZFSet.pair_mem_prod.mpr ⟨ha_α, h0f⟩))
    rw [hpi_eq hr_W hf_W hr_s hf_s]
    obtain ⟨Ar, -, hAr⟩ := hRrk_ev j hj
    obtain ⟨Af, -, hAf⟩ := hF_ev j hj
    obtain ⟨Ar', -, hAr'⟩ := hasEval_cantor_lift hWW' hr_W hAr
    obtain ⟨Af', -, hAf'⟩ := hasEval_cantor_lift hWW' hf_W hAf
    have hpi := hasEval_pairInterCode cantorRealsIn_mem (hWW' hr_W) (hWW' hf_W) hAr' hAf'
    exact (evalCodeOn_iff_of_hasEval hpi).mpr
      (ZFSet.mem_inter.mpr ⟨(evalCodeOn_iff_of_hasEval hAr').mp hzr,
        (evalCodeOn_iff_of_hasEval hAf').mp hzf⟩)

/-! ### 3. `exists_single_cone_code_in_N0` -/

/-- Uniform formula for `R = { (u, if u ∈ S then negCode (emptyCode W n) else emptyCode W n) |
u ∈ U }`. -/
private theorem unif_isBoolMemTable {n : ℕ} (hn : 0 < n) (c : CodeHIdx) (iR iS iU : ℕ) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) →
      (ρ c.iω = ZFSet.omega.{u} ∧ ρ c.i0 = zfNat 0 ∧ ρ c.i1 = zfNat 1 ∧
        ρ c.i2 = zfNat 2 ∧ ρ c.ifsq = finSeqs ZFSet.omega.{u}) →
      (Realize W φ ρ ↔
        ρ iR = ZFSet.pairSep (fun u C ↦
            (u ∈ ρ iS ∧ C = negCode (emptyCode W n)) ∨ (u ∉ ρ iS ∧ C = emptyCode W n))
          (ρ iU) (powersetIn W (codeBase (zfNat n)))) := by
  obtain ⟨φe, hφe⟩ := unif_isEmptyCode hn 0 (c.iω + 2) (c.i0 + 2) (c.i1 + 2) (c.i2 + 2) (c.ifsq + 2)
  obtain ⟨φne, hφne⟩ := unif_isNegCode n 1 0 (c.iω + 2) (c.i0 + 2) (c.ifsq + 2)
  have h1 : Unif.{u} fun W _ σ ↦
      ∀ z ∈ σ iR, ∃ u ∈ σ iU, ∃ C ∈ W, z = ZFSet.pair u C ∧
        ∃ e ∈ W, Realize W φe (envCons e (envCons u σ)) ∧
          ((u ∈ σ iS ∧ Realize W φne (envCons e (envCons C σ))) ∨
           (u ∉ σ iS ∧ C = e)) := by
    have hf := Unif.ball iR (Unif.bex (iU + 1) (Unif.ex ((Unif.isPair 2 1 0).and
      (Unif.ex ((Unif.raw (φe.reindex fun | 0 => 0 | 1 => 2 | i + 2 => i + 4)).and
        (((Unif.mem 2 (iS + 4)).and
          (Unif.raw (φne.reindex fun | 0 => 0 | 1 => 1 | i + 2 => i + 4))).or
         ((Unif.mem 2 (iS + 4)).not.and (Unif.eq 1 0))))))))
    exact hf.of_iff fun W _ σ _ ↦ by
        simp only [envCons_zero, envCons_succ, realize_reindex]
        have hre1 : ∀ z u C e : ZFSet.{u},
            (envCons e (envCons C (envCons u (envCons z σ))) ∘
              fun x ↦ match x with | 0 => 0 | 1 => 2 | i + 2 => i + 4) =
            envCons e (envCons u σ) := fun _ _ _ _ ↦
          funext fun i ↦ by rcases i with _ | _ | j <;> simp [envCons_zero, envCons_succ]
        have hre2 : ∀ z u C e : ZFSet.{u},
            (envCons e (envCons C (envCons u (envCons z σ))) ∘
              fun x ↦ match x with | 0 => 0 | 1 => 1 | i + 2 => i + 4) =
            envCons e (envCons C σ) := fun _ _ _ _ ↦
          funext fun i ↦ by rcases i with _ | _ | j <;> simp [envCons_zero, envCons_succ]
        exact forall_congr' fun z ↦ imp_congr_right fun _ ↦
          exists_congr fun u ↦ and_congr_right fun _ ↦
          exists_congr fun C ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun e ↦ and_congr_right fun _ ↦ by rw [hre1, hre2]
  have h2 : Unif.{u} fun W _ σ ↦
      ∀ u ∈ σ iU, ∀ C ∈ W,
        ∃ e ∈ W, Realize W φe (envCons e (envCons u σ)) ∧
          (((u ∈ σ iS ∧ Realize W φne (envCons e (envCons C σ))) ∨
            (u ∉ σ iS ∧ C = e)) → ZFSet.pair u C ∈ σ iR) := by
    have hf := Unif.ball iU (Unif.all (Unif.ex
      ((Unif.raw (φe.reindex fun | 0 => 0 | 1 => 2 | i + 2 => i + 3)).and
      ((((Unif.mem 2 (iS + 3)).and
        (Unif.raw (φne.reindex fun | 0 => 0 | 1 => 1 | i + 2 => i + 3))).or
       ((Unif.mem 2 (iS + 3)).not.and (Unif.eq 1 0))).imp
       (Unif.pairMem 2 1 (iR + 3))))))
    exact hf.of_iff fun W _ σ _ ↦ by
        simp only [envCons_zero, envCons_succ, realize_reindex]
        have hre1 : ∀ u C e : ZFSet.{u},
            (envCons e (envCons C (envCons u σ)) ∘
              fun x ↦ match x with | 0 => 0 | 1 => 2 | i + 2 => i + 3) =
            envCons e (envCons u σ) := fun _ _ _ ↦
          funext fun i ↦ by rcases i with _ | _ | j <;> simp [envCons_zero, envCons_succ]
        have hre2 : ∀ u C e : ZFSet.{u},
            (envCons e (envCons C (envCons u σ)) ∘
              fun x ↦ match x with | 0 => 0 | 1 => 1 | i + 2 => i + 3) =
            envCons e (envCons C σ) := fun _ _ _ ↦
          funext fun i ↦ by rcases i with _ | _ | j <;> simp [envCons_zero, envCons_succ]
        exact forall_congr' fun u ↦ imp_congr_right fun _ ↦
          forall_congr' fun C ↦ imp_congr_right fun _ ↦
          exists_congr fun e ↦ and_congr_right fun _ ↦ by
            rw [hre1, hre2]
  obtain ⟨φ, hφ⟩ := h1.and h2
  refine ⟨φ, fun W _ ρ hρ ⟨hω, h0, h1, h2, hfs⟩ ↦ (hφ W ρ hρ).trans ?_⟩
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hem : emptyCode W n ∈ W := emptyCode_mem n
  have hnem : negCode (emptyCode W n) ∈ W := negCode_mem hem
  have hφe_iff : ∀ u ∈ W, ∀ e ∈ W, Realize W φe (envCons e (envCons u ρ)) ↔ e = emptyCode W n :=
    fun u hu e he ↦ hφe W _
      (fun i ↦ by rcases i with _ | _ | j <;> [exact he; exact hu; exact hρ j])
      hω h0 h1 h2 hfs
  have hφne_iff : ∀ C ∈ W, Realize W φne (envCons (emptyCode W n) (envCons C ρ)) ↔
      C = negCode (emptyCode W n) := fun C hC ↦
    hφne W _ (fun i ↦ by rcases i with _ | _ | j <;> [exact hem; exact hC; exact hρ j])
      hω h0 hfs emptyCode_sub
  let T0 := ZFSet.pairSep (fun u C ↦
      (u ∈ ρ iS ∧ C = negCode (emptyCode W n)) ∨ (u ∉ ρ iS ∧ C = emptyCode W n))
    (ρ iU) (powersetIn W (codeBase (zfNat n)))
  have hT0_m : T0 ∈ W := by
    have _ := hρ iS; have _ := hρ iU; have _ := hem; have _ := hnem
    have _ := powersetIn_mem hcb_m
    exact pairSep_mem (by zfdef) (hρ iU) (powersetIn_mem hcb_m)
  constructor
  · rintro ⟨ha, hb⟩; refine ZFSet.ext fun z ↦ ?_
    constructor
    · intro hz
      obtain ⟨u, hu, C, hCW, rfl, e, heW, hfe, hdis⟩ := ha z hz
      have huW := TransitiveModel.trans (hρ iU) hu
      have hee := (hφe_iff u huW e heW).mp hfe; subst hee
      have hdis' : (u ∈ ρ iS ∧ C = negCode (emptyCode W n)) ∨ (u ∉ ρ iS ∧ C = emptyCode W n) :=
        hdis.imp (fun ⟨hs, h⟩ ↦ ⟨hs, (hφne_iff C hCW).mp h⟩) id
      have hCs : C ⊆ codeBase (zfNat n) :=
        hdis'.elim (fun ⟨_, h⟩ ↦ h ▸ negCode_sub_cd emptyCode_sub) (fun ⟨_, h⟩ ↦ h ▸ emptyCode_sub)
      exact Filling.pair_mem_pairSep.mpr ⟨hu, (mem_powersetIn hcb_m).mpr ⟨hCW, hCs⟩, hdis'⟩
    · intro hz
      obtain ⟨u, hu, C, hCp, rfl, hdis⟩ := ZFSet.mem_pairSep.mp hz
      have huW := TransitiveModel.trans (hρ iU) hu
      have hCW := ((mem_powersetIn hcb_m).mp hCp).1
      obtain ⟨e, heW, hfe, himp⟩ := hb u hu C hCW
      have hee := (hφe_iff u huW e heW).mp hfe; subst hee
      exact himp (hdis.imp (fun ⟨hs, h⟩ ↦ ⟨hs, (hφne_iff C hCW).mpr h⟩) id)
  · intro he
    dsimp only
    rw [he]
    refine ⟨?_, ?_⟩
    · intro z hz
      obtain ⟨u, hu, C, hCp, rfl, hdis⟩ := ZFSet.mem_pairSep.mp hz
      have huW := TransitiveModel.trans (hρ iU) hu
      have hCW := ((mem_powersetIn hcb_m).mp hCp).1
      exact ⟨u, hu, C, hCW, rfl, emptyCode W n, hem, (hφe_iff u huW _ hem).mpr rfl,
        hdis.imp (fun ⟨hs, h⟩ ↦ ⟨hs, (hφne_iff C hCW).mpr h⟩) id⟩
    · intro u hu C hCW
      have huW := TransitiveModel.trans (hρ iU) hu
      refine ⟨emptyCode W n, hem, (hφe_iff u huW _ hem).mpr rfl, fun hdis ↦ ?_⟩
      have hdis' : (u ∈ ρ iS ∧ C = negCode (emptyCode W n)) ∨ (u ∉ ρ iS ∧ C = emptyCode W n) :=
        hdis.imp (fun ⟨hs, h⟩ ↦ ⟨hs, (hφne_iff C hCW).mp h⟩) id
      have hCs : C ⊆ codeBase (zfNat n) :=
        hdis'.elim (fun ⟨_, h⟩ ↦ h ▸ negCode_sub_cd emptyCode_sub) (fun ⟨_, h⟩ ↦ h ▸ emptyCode_sub)
      exact Filling.pair_mem_pairSep.mpr ⟨hu, (mem_powersetIn hcb_m).mpr ⟨hCW, hCs⟩, hdis'⟩

private theorem boolMemTable_mem_and_eval {W W' : Set ZFSet.{u}}
    [TransitiveModel W] [TransitiveModel W'] (hWW' : W ⊆ W') {n : ℕ} (hn : 0 < n)
    {S U : ZFSet.{u}} (hSm : S ∈ W) (hUm : U ∈ W) :
    let R := ZFSet.pairSep (fun u C ↦
        (u ∈ S ∧ C = negCode (emptyCode W n)) ∨ (u ∉ S ∧ C = emptyCode W n))
      U (powersetIn W (codeBase (zfNat n)))
    R ∈ W ∧ ZFSet.IsFunc U (powersetIn W (codeBase (zfNat n))) R ∧
    (∀ u ∈ U, apply R u ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (apply R u) A) ∧
    (∀ u ∈ U, ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat n),
      evalCodeOn W' n (apply R u) z ↔ u ∈ S) := by
  intro R
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hem : emptyCode W n ∈ W := emptyCode_mem n
  have hnem : negCode (emptyCode W n) ∈ W := negCode_mem hem
  have hRm : R ∈ W := by
    have _ := hSm; have _ := hUm; have _ := hem; have _ := hnem
    have _ := powersetIn_mem hcb_m
    exact pairSep_mem (by zfdef) hUm (powersetIn_mem hcb_m)
  have hRf : ZFSet.IsFunc U (powersetIn W (codeBase (zfNat n))) R := by
    classical
    exact ⟨Filling.pairSep_subset, fun u hu ↦ by
      by_cases h : u ∈ S
      · refine ⟨negCode (emptyCode W n), Filling.pair_mem_pairSep.mpr
          ⟨hu, (mem_powersetIn hcb_m).mpr ⟨hnem, negCode_sub_cd emptyCode_sub⟩, .inl ⟨h, rfl⟩⟩,
          fun y hy ↦ ?_⟩
        obtain ⟨_, _, _, _, he, hd⟩ := ZFSet.mem_pairSep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact hd.elim (·.2) fun ⟨hn', _⟩ ↦ (hn' h).elim
      · refine ⟨emptyCode W n, Filling.pair_mem_pairSep.mpr
          ⟨hu, (mem_powersetIn hcb_m).mpr ⟨hem, emptyCode_sub⟩, .inr ⟨h, rfl⟩⟩,
          fun y hy ↦ ?_⟩
        obtain ⟨_, _, _, _, he, hd⟩ := ZFSet.mem_pairSep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact hd.elim (fun ⟨hy', _⟩ ↦ (h hy').elim) (·.2)⟩
  classical
  have hRapp : ∀ u ∈ U, apply R u = if u ∈ S then negCode (emptyCode W n) else emptyCode W n :=
    fun u hu ↦ by
      by_cases h : u ∈ S
      · rw [ite_eq_left h]
        exact apply_eq_of_mem (isFunction_of_isFunc hRf) (Filling.pair_mem_pairSep.mpr
          ⟨hu, (mem_powersetIn hcb_m).mpr ⟨hnem, negCode_sub_cd emptyCode_sub⟩, .inl ⟨h, rfl⟩⟩)
      · rw [ite_eq_right h]
        exact apply_eq_of_mem (isFunction_of_isFunc hRf) (Filling.pair_mem_pairSep.mpr
          ⟨hu, (mem_powersetIn hcb_m).mpr ⟨hem, emptyCode_sub⟩, .inr ⟨h, rfl⟩⟩)
  have he_ev : HasEval W (cantorRealsIn W) (zfNat n) (emptyCode W n) ∅ :=
    hasEval_emptyCode cantorRealsIn_mem hn
  have hne_ev : HasEval W (cantorRealsIn W) (zfNat n) (negCode (emptyCode W n))
      (tuples W (cantorRealsIn W) (zfNat n)) := by
    have h1 := hasEval_negCode cantorRealsIn_mem he_ev
    have heq : tuples W (cantorRealsIn W) (zfNat n) \ ∅ =
        tuples W (cantorRealsIn W) (zfNat n) := ZFSet.ext fun x ↦ by simp
    rwa [heq] at h1
  refine ⟨hRm, hRf, fun u hu ↦ ?_, fun u hu z hz ↦ ?_⟩
  · rw [hRapp u hu]; by_cases h : u ∈ S
    · rw [ite_eq_left h]
      exact ⟨hnem, _, tuples_mem _ cantorRealsIn_mem _
        (TransitiveModel.trans omega_mem (zfNat_mem_omega n)), hne_ev⟩
    · rw [ite_eq_right h]
      exact ⟨hem, ∅, empty_mem W, he_ev⟩
  · rw [hRapp u hu]; by_cases h : u ∈ S
    · rw [ite_eq_left h]
      have hne' := hasEval_negCode cantorRealsIn_mem
        (hasEval_emptyCode cantorRealsIn_mem (V := W') (X := cantorRealsIn W') hn)
      have hne_eq : negCode (emptyCode W n) = negCode (emptyCode W' n) :=
        congrArg negCode (emptyCode_eq_of_sub_cd hWW' hn)
      rw [hne_eq, evalCodeOn_iff_of_hasEval hne']
      exact ⟨fun _ ↦ h, fun _ ↦ ZFSet.mem_sdiff.mpr ⟨hz, ZFSet.notMem_empty _⟩⟩
    · rw [ite_eq_right h]
      have he_eq : emptyCode W n = emptyCode W' n := emptyCode_eq_of_sub_cd hWW' hn
      rw [he_eq, evalCodeOn_iff_of_hasEval
        (hasEval_emptyCode cantorRealsIn_mem (V := W') (X := cantorRealsIn W') hn)]
      exact ⟨fun hm ↦ (ZFSet.notMem_empty _ hm).elim, fun hm ↦ (h hm).elim⟩

private theorem mem_elem_boolMemTable_N0 {W₀ : CTM.{u}} {θ N₀ : ZFSet.{u}}
    (hθW : θ ∈ W₀.carrier) (hθReg : IsRegularCardinalIn W₀.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn W₀.carrier θ) N₀)
    (h0N : (∅ : ZFSet.{u}) ∈ N₀) (hωN : ZFSet.omega.{u} ∈ N₀)
    {n : ℕ} (hn : 0 < n) {S U : ZFSet.{u}}
    (hSN : S ∈ N₀) (hUN : U ∈ N₀) (hUcnt : IsCountableIn W₀.carrier U) :
    ZFSet.pairSep (fun u C ↦
        (u ∈ S ∧ C = negCode (emptyCode W₀.carrier n)) ∨
        (u ∉ S ∧ C = emptyCode W₀.carrier n))
      U (powersetIn W₀.carrier (codeBase (zfNat n))) ∈ N₀ := by
  let W := W₀.carrier
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hSm := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hSN)).1
  have hUm := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hUN)).1
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  obtain ⟨hRm, hRf, hRev, _⟩ := boolMemTable_mem_and_eval (fun _ h ↦ h) hn hSm hUm
  let R := ZFSet.pairSep (fun u C ↦
      (u ∈ S ∧ C = negCode (emptyCode W n)) ∨ (u ∉ S ∧ C = emptyCode W n))
    U (powersetIn W (codeBase (zfNat n)))
  have hR_H : R ∈ heredCardLtIn W θ :=
    func_mem_heredCardLtIn_of_countable hθW hθReg hωθ (hEl.1 hUN) hUcnt hRm
      ⟨fun z hz ↦ by
          obtain ⟨u, hu, C, hCp, rfl⟩ := ZFSet.mem_prod.mp (hRf.1 hz)
          obtain ⟨hCW, hCs⟩ := (mem_powersetIn hcb_m).mp hCp
          exact ZFSet.pair_mem_prod.mpr ⟨hu, codeSub_mem_H hθW hθReg hωθ hCW hCs⟩,
       fun u hu ↦ let ⟨C, hCm, hCu⟩ := hRf.2 u hu; ⟨C, hCm, fun C' hC' ↦ hCu C' hC'⟩⟩
  obtain ⟨_, _, _, hfsN, _, _, _, _, _, hcbnN, _⟩ :=
    codeConsts_mem_N0 hθW hθReg hωθ hEl h0N hωN 0 n
  have h0N' := elemSubmodel_omega_subset hθW hθReg hωθ hEl ⟨∅, h0N⟩ (zfNat_mem_omega 0)
  have h1N' := elemSubmodel_omega_subset hθW hθReg hωθ hEl ⟨∅, h0N⟩ (zfNat_mem_omega 1)
  have h2N' := elemSubmodel_omega_subset hθW hθReg hωθ hEl ⟨∅, h0N⟩ (zfNat_mem_omega 2)
  have hne_H : negCode (emptyCode W n) ∈ heredCardLtIn W θ :=
    codeSub_mem_H hθW hθReg hωθ (negCode_mem (emptyCode_mem n)) (negCode_sub_cd emptyCode_sub)
  have he_H : emptyCode W n ∈ heredCardLtIn W θ :=
    codeSub_mem_H hθW hθReg hωθ (emptyCode_mem n) emptyCode_sub
  obtain ⟨φe, hφe⟩ := ht_isEmptyCode_iff hθW hθReg hωθ hn 0 2 3 4 5 6
  obtain ⟨φne, hφne⟩ := ht_isNegCode_iff hθW hθReg hωθ n 1 0 3 4 7
  let l_p : List ZFSet.{u} :=
    [ZFSet.omega.{u}, zfNat 0, zfNat 1, zfNat 2, finSeqs ZFSet.omega.{u}, S, U,
     codeBase (zfNat n)]
  have hlp_N : ∀ x ∈ l_p, x ∈ N₀ := fun x hx ↦ by
    simp only [l_p, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  have hR_ht : HThetaFormula W θ fun σ ↦
      (∀ z ∈ σ 0, ∃ u ∈ σ 7, ∃ C ∈ heredCardLtIn W θ, z = ZFSet.pair u C ∧
        ∃ e ∈ heredCardLtIn W θ, Realize { x | x ∈ heredCardLtIn W θ } φe (envCons e σ) ∧
          ((u ∈ σ 6 ∧ Realize { x | x ∈ heredCardLtIn W θ } φne (envCons e (envCons C σ))) ∨
           (u ∉ σ 6 ∧ C = e))) ∧
      (∀ u ∈ σ 7, ∃ C ∈ heredCardLtIn W θ, ZFSet.pair u C ∈ σ 0 ∧
        ∃ e ∈ heredCardLtIn W θ, Realize { x | x ∈ heredCardLtIn W θ } φe (envCons e σ) ∧
          ((u ∈ σ 6 ∧ Realize { x | x ∈ heredCardLtIn W θ } φne (envCons e (envCons C σ))) ∨
           (u ∉ σ 6 ∧ C = e))) := by
    let φe' : ZFFormula := φe.reindex fun | 0 => 0 | i + 1 => i + 4
    let φne' : ZFFormula := φne.reindex fun | 0 => 0 | 1 => 1 | i + 2 => i + 4
    have ha : HThetaFormula W θ fun σ ↦
        ∀ z ∈ σ 0, ∃ u ∈ σ 7, ∃ C ∈ heredCardLtIn W θ, z = ZFSet.pair u C ∧
          ∃ e ∈ heredCardLtIn W θ, Realize { x | x ∈ heredCardLtIn W θ } φe (envCons e σ) ∧
            ((u ∈ σ 6 ∧ Realize { x | x ∈ heredCardLtIn W θ } φne (envCons e (envCons C σ))) ∨
             (u ∉ σ 6 ∧ C = e)) :=
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 1)).imp
        (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 9)).and
          (HThetaFormula.ex ((HThetaFormula.eq (.var 2)
              (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0))).and
            (HThetaFormula.ex ((⟨φe', fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).and
              (((HThetaFormula.mem (.var 2) (.var 10)).and
                ⟨φne', fun _ _ ↦ Iff.rfl⟩).or
               ((HThetaFormula.not (HThetaFormula.mem (.var 2) (.var 10))).and
                (HThetaFormula.eq (.var 1) (.var 0)))))))))))).of_iff fun σ hσ ↦ by
        simp only [envCons_zero, envCons_succ, φe', φne', realize_reindex]
        have hr1 : ∀ z u C e : ZFSet.{u},
            (envCons e (envCons C (envCons u (envCons z σ))) ∘
              fun x ↦ match x with | 0 => 0 | i + 1 => i + 4) = envCons e σ := fun _ _ _ _ ↦
          funext fun i ↦ by rcases i with _ | j <;> simp [envCons_zero, envCons_succ]
        have hr2 : ∀ z u C e : ZFSet.{u},
            (envCons e (envCons C (envCons u (envCons z σ))) ∘
              fun x ↦ match x with | 0 => 0 | 1 => 1 | i + 2 => i + 4) =
            envCons e (envCons C σ) := fun _ _ _ _ ↦
          funext fun i ↦ by rcases i with _ | _ | j <;> simp [envCons_zero, envCons_succ]
        exact ⟨fun h z hz ↦ by
            obtain ⟨u, _, hu, C, hCH, he, e, heH, hfe, hd⟩ := h z (hH _ (hσ 0) hz) hz
            refine ⟨u, hu, C, hCH, he, e, heH, (hr1 z u C e) ▸ hfe, ?_⟩
            exact hd.imp (fun ⟨hs, hn'⟩ ↦ ⟨hs, (hr2 z u C e) ▸ hn'⟩) id,
          fun h z _ hz ↦ by
            obtain ⟨u, hu, C, hCH, he, e, heH, hfe, hd⟩ := h z hz
            refine ⟨u, hH _ (hσ 7) hu, hu, C, hCH, he, e, heH, ?_, ?_⟩
            · exact (hr1 z u C e).symm ▸ hfe
            · exact hd.imp (fun ⟨hs, hn'⟩ ↦ ⟨hs, (hr2 z u C e).symm ▸ hn'⟩) id⟩
    let φe2 : ZFFormula := φe.reindex fun | 0 => 0 | i + 1 => i + 3
    let φne2 : ZFFormula := φne.reindex fun | 0 => 0 | 1 => 1 | i + 2 => i + 3
    have hb : HThetaFormula W θ fun σ ↦
        ∀ u ∈ σ 7, ∃ C ∈ heredCardLtIn W θ, ZFSet.pair u C ∈ σ 0 ∧
          ∃ e ∈ heredCardLtIn W θ, Realize { x | x ∈ heredCardLtIn W θ } φe (envCons e σ) ∧
            ((u ∈ σ 6 ∧ Realize { x | x ∈ heredCardLtIn W θ } φne (envCons e (envCons C σ))) ∨
             (u ∉ σ 6 ∧ C = e)) :=
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 8)).imp
        (HThetaFormula.ex ((HThetaFormula.mem
            (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)) (.var 2)).and
          (HThetaFormula.ex ((⟨φe2, fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).and
            (((HThetaFormula.mem (.var 2) (.var 9)).and
              ⟨φne2, fun _ _ ↦ Iff.rfl⟩).or
             ((HThetaFormula.not (HThetaFormula.mem (.var 2) (.var 9))).and
              (HThetaFormula.eq (.var 1) (.var 0)))))))))).of_iff fun σ hσ ↦ by
        simp only [envCons_zero, envCons_succ, φe2, φne2, realize_reindex]
        have hr1 : ∀ u C e : ZFSet.{u},
            (envCons e (envCons C (envCons u σ)) ∘
              fun x ↦ match x with | 0 => 0 | i + 1 => i + 3) = envCons e σ := fun _ _ _ ↦
          funext fun i ↦ by rcases i with _ | j <;> simp [envCons_zero, envCons_succ]
        have hr2 : ∀ u C e : ZFSet.{u},
            (envCons e (envCons C (envCons u σ)) ∘
              fun x ↦ match x with | 0 => 0 | 1 => 1 | i + 2 => i + 3) =
            envCons e (envCons C σ) := fun _ _ _ ↦
          funext fun i ↦ by rcases i with _ | _ | j <;> simp [envCons_zero, envCons_succ]
        exact ⟨fun h u hu ↦ by
            obtain ⟨C, hCH, hpm, e, heH, hfe, hd⟩ := h u (hH _ (hσ 7) hu) hu
            refine ⟨C, hCH, hpm, e, heH, (hr1 u C e) ▸ hfe, ?_⟩
            exact hd.imp (fun ⟨hs, hn'⟩ ↦ ⟨hs, (hr2 u C e) ▸ hn'⟩) id,
          fun h u _ hu ↦ by
            obtain ⟨C, hCH, hpm, e, heH, hfe, hd⟩ := h u hu
            refine ⟨C, hCH, hpm, e, heH, ?_, ?_⟩
            · exact (hr1 u C e).symm ▸ hfe
            · exact hd.imp (fun ⟨hs, hn'⟩ ↦ ⟨hs, (hr2 u C e).symm ▸ hn'⟩) id⟩
    exact ha.and hb
  have hfe_iff : ∀ R' e : ZFSet.{u}, R' ∈ heredCardLtIn W θ → e ∈ heredCardLtIn W θ →
      (Realize { x | x ∈ heredCardLtIn W θ } φe (envCons e (envCons R' (envOfList l_p))) ↔
        e = emptyCode W n) := fun R' e hR' he ↦
    hφe _ (fun i ↦ by
      rcases i with _ | _ | j
      · exact he
      · exact hR'
      · exact hEl.1 (Tools.envOfList_mem_N h0N hlp_N j))
      rfl rfl rfl rfl rfl
  have hfne_iff : ∀ R' C : ZFSet.{u}, R' ∈ heredCardLtIn W θ → C ∈ heredCardLtIn W θ →
      (Realize { x | x ∈ heredCardLtIn W θ } φne
        (envCons (emptyCode W n) (envCons C (envCons R' (envOfList l_p)))) ↔
        C = negCode (emptyCode W n)) := fun R' C hR' hC ↦
    hφne _ (fun i ↦ by
      rcases i with _ | _ | _ | j
      · exact he_H
      · exact hC
      · exact hR'
      · exact hEl.1 (Tools.envOfList_mem_N h0N hlp_N j))
      rfl rfl rfl emptyCode_sub
  obtain ⟨R', hR'N, hR'a, hR'b⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hR_ht hlp_N
    ⟨∅, h0N⟩
    ⟨R, hR_H,
      fun z hz ↦ by
        obtain ⟨u, hu, C, hCp, rfl, hdis⟩ := ZFSet.mem_pairSep.mp hz
        obtain ⟨hCW, hCs⟩ := (mem_powersetIn hcb_m).mp hCp
        have hCH := codeSub_mem_H hθW hθReg hωθ hCW hCs
        exact ⟨u, hu, C, hCH, rfl, emptyCode W n, he_H, (hfe_iff R _ hR_H he_H).mpr rfl,
          hdis.imp (fun ⟨hs, h⟩ ↦ ⟨hs, (hfne_iff R C hR_H hCH).mpr h⟩) id⟩,
      fun u hu ↦ by
        by_cases h : u ∈ S
        · exact ⟨negCode (emptyCode W n), hne_H,
            Filling.pair_mem_pairSep.mpr
              ⟨hu, (mem_powersetIn hcb_m).mpr
                ⟨negCode_mem (emptyCode_mem n), negCode_sub_cd emptyCode_sub⟩, .inl ⟨h, rfl⟩⟩,
            emptyCode W n, he_H, (hfe_iff R _ hR_H he_H).mpr rfl,
            .inl ⟨h, (hfne_iff R _ hR_H hne_H).mpr rfl⟩⟩
        · exact ⟨emptyCode W n, he_H,
            Filling.pair_mem_pairSep.mpr
              ⟨hu, (mem_powersetIn hcb_m).mpr ⟨emptyCode_mem n, emptyCode_sub⟩, .inr ⟨h, rfl⟩⟩,
            emptyCode W n, he_H, (hfe_iff R _ hR_H he_H).mpr rfl, .inr ⟨h, rfl⟩⟩⟩
  have hR'_eq : R' = R := ZFSet.ext fun z ↦
    ⟨fun hz ↦ by
      obtain ⟨u, hu, C, hCH, rfl, e, heH, hfe, hdis⟩ := hR'a z hz
      have hee := (hfe_iff R' e (hEl.1 hR'N) heH).mp hfe; subst hee
      have hdis' : (u ∈ S ∧ C = negCode (emptyCode W n)) ∨ (u ∉ S ∧ C = emptyCode W n) :=
        hdis.imp (fun ⟨hs, h⟩ ↦ ⟨hs, (hfne_iff R' C (hEl.1 hR'N) hCH).mp h⟩) id
      have hCW := ((mem_heredCardLtIn hθW hθReg.1).mp hCH).1
      have hCs : C ⊆ codeBase (zfNat n) :=
        hdis'.elim (fun ⟨_, h⟩ ↦ h ▸ negCode_sub_cd emptyCode_sub) (fun ⟨_, h⟩ ↦ h ▸ emptyCode_sub)
      exact Filling.pair_mem_pairSep.mpr ⟨hu, (mem_powersetIn hcb_m).mpr ⟨hCW, hCs⟩, hdis'⟩,
     fun hz ↦ by
      obtain ⟨u, hu, C, hCp, rfl, hdis⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨C', hC'H, hC'm, e, heH, hfe, hdis'⟩ := hR'b u hu
      have hee := (hfe_iff R' e (hEl.1 hR'N) heH).mp hfe; subst hee
      have hdis'' : (u ∈ S ∧ C' = negCode (emptyCode W n)) ∨ (u ∉ S ∧ C' = emptyCode W n) :=
        hdis'.imp (fun ⟨hs, h⟩ ↦ ⟨hs, (hfne_iff R' C' (hEl.1 hR'N) hC'H).mp h⟩) id
      have hCe : C = C' := by
        rcases hdis with ⟨hs, h1⟩ | ⟨hn', h1⟩ <;> rcases hdis'' with ⟨hs', h2⟩ | ⟨hn'', h2⟩
        · exact h1.trans h2.symm
        · exact (hn'' hs).elim
        · exact (hn' hs').elim
        · exact h1.trans h2.symm
      exact hCe ▸ hC'm⟩
  exact (show R' = ZFSet.pairSep (fun u C ↦
      (u ∈ S ∧ C = negCode (emptyCode W₀.carrier n)) ∨ (u ∉ S ∧ C = emptyCode W₀.carrier n))
    U (powersetIn W₀.carrier (codeBase (zfNat n))) from hR'_eq) ▸ hR'N

private theorem mem_elem_codeAllFromF_N0 {W₀ : CTM.{u}} {θ N₀ : ZFSet.{u}}
    (hθW : θ ∈ W₀.carrier) (hθReg : IsRegularCardinalIn W₀.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn W₀.carrier θ) N₀)
    (h0N : (∅ : ZFSet.{u}) ∈ N₀) (hωN : ZFSet.omega.{u} ∈ N₀)
    {l m : ℕ} {α e_α R_rk F : ZFSet.{u}}
    (hαN : α ∈ N₀) (heαN : e_α ∈ N₀) (hRrkN : R_rk ∈ N₀) (hFN : F ∈ N₀)
    (heα_f : ZFSet.IsFunc ZFSet.omega.{u} α e_α)
    (hRrk_f : ZFSet.IsFunc (ZFSet.prod (finSeqs ZFSet.omega.{u}) α)
      (powersetIn W₀.carrier (codeBase (zfNat (l + m)))) R_rk)
    (hF_f : ZFSet.IsFunc (ZFSet.prod α (finSeqs ZFSet.omega.{u}))
      (powersetIn W₀.carrier (codeBase (zfNat (l + m)))) F) :
    codeAllFromF W₀.carrier (l := l) (m := m) e_α R_rk F ∈ N₀ := by
  let W := W₀.carrier
  let n := l + m
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have heα_m := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 heαN)).1
  have hRrk_m := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hRrkN)).1
  have hF_m := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hFN)).1
  obtain ⟨h0N', h1N', h2N', hfsN, hlN, hmN, hcllN, hclmN, hshN, hcbnN, hcbmN⟩ :=
    codeConsts_mem_N0 hθW hθReg hωθ hEl h0N hωN l m
  let c : CodeHIdx := ⟨0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11⟩
  let l_p : List ZFSet.{u} :=
    [ZFSet.omega.{u}, zfNat 0, zfNat 1, zfNat 2, finSeqs ZFSet.omega.{u},
     zfNat l, zfNat m, codeLabel (zfNat l), codeLabel (zfNat m),
     shiftIdxMap l m, codeBase (zfNat n), codeBase (zfNat m),
     e_α, R_rk, F, α]
  have hlp_N : ∀ x ∈ l_p, x ∈ N₀ := fun x hx ↦ by
    simp only [l_p, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
                   rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨φpi, hφpi⟩ := ht_isPairInterCode_iff hθW hθReg hωθ n 3 1 0
    (c.iω + 6) (c.i0 + 6) (c.i1 + 6) (c.ifsq + 6)
  have hP_ht : HThetaFormula W θ fun τ ↦
      ∃ a ∈ heredCardLtIn W θ, ZFSet.pair (τ 1) a ∈ τ (13 + 2) ∧
      ∃ r ∈ heredCardLtIn W θ, ZFSet.pair (ZFSet.pair (τ (c.i0 + 3)) a) r ∈ τ (14 + 2) ∧
      ∃ f ∈ heredCardLtIn W θ, ZFSet.pair (ZFSet.pair a (τ (c.i0 + 3))) f ∈ τ (15 + 2) ∧
        Realize { x | x ∈ heredCardLtIn W θ } φpi (envCons f (envCons r (envCons a τ))) := by
    have hf := HThetaFormula.ex
      ((HThetaFormula.mem (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 0))
          (.var (13 + 3))).and
       (HThetaFormula.ex
         ((HThetaFormula.mem
             (HThetaTerm.pair hθW hθReg hωθ
               (HThetaTerm.pair hθW hθReg hωθ (.var (c.i0 + 5)) (.var 1)) (.var 0))
             (.var (14 + 4))).and
          (HThetaFormula.ex
            ((HThetaFormula.mem
                (HThetaTerm.pair hθW hθReg hωθ
                  (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var (c.i0 + 6))) (.var 0))
                (.var (15 + 5))).and
             ⟨φpi, fun _ _ ↦ Iff.rfl⟩)))))
    exact hf.of_iff fun _ _ ↦ by
      have h13 : (13 : ℕ) + 3 = 15 + 1 := rfl
      have h14 : (14 : ℕ) + 4 = 16 + 2 := rfl
      have h15 : (15 : ℕ) + 5 = 17 + 3 := rfl
      have hc5 : c.i0 + 5 = c.i0 + 3 + 2 := by omega
      have hc6 : c.i0 + 6 = c.i0 + 3 + 3 := by omega
      simp only [envCons_zero, envCons_succ, hc5, hc6, h13, h14, h15]
      exact Iff.rfl
  obtain ⟨φP, hφP_raw⟩ := hP_ht
  let P : (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop := fun ρ j D ↦
    D = pairInterCode W n
      (apply (ρ 14) (ZFSet.pair (zfNat 0) (apply (ρ 13) j)))
      (apply (ρ 15) (ZFSet.pair (apply (ρ 13) j) (zfNat 0)))
  let G : (ℕ → ZFSet.{u}) → Prop := fun ρ ↦ ρ 13 = e_α ∧ ρ 14 = R_rk ∧ ρ 15 = F
  obtain ⟨φu, hφu⟩ := ht_isUnionOfPairSep_iff' hθW hθReg hωθ (l := l) (m := m) (c.shift 1) 0 G P φP
    (fun τ hτ hc ⟨heα_e, hRrk_e, hF_e⟩ j hj D hDH _ ↦ by
      have h0f : zfNat.{u} 0 ∈ finSeqs ZFSet.omega.{u} := empty_mem_finSeqs_cr_cr
      simp only [P, heα_e, hRrk_e, hF_e]
      obtain ⟨a, ha_m, ha_u⟩ := heα_f.2 j hj
      have ha_e := apply_eq_of_mem (isFunction_of_isFunc heα_f) ha_m
      have ha_α := (ZFSet.pair_mem_prod.mp (heα_f.1 ha_m)).2
      have haH := hH _ (hEl.1 hαN) ha_α
      obtain ⟨r, hr_m, hr_u⟩ := hRrk_f.2 (ZFSet.pair (zfNat 0) a)
        (ZFSet.pair_mem_prod.mpr ⟨h0f, ha_α⟩)
      have hr_e := apply_eq_of_mem (isFunction_of_isFunc hRrk_f) hr_m
      obtain ⟨hrW, hrs⟩ := (mem_powersetIn hcb_m).mp (ZFSet.pair_mem_prod.mp (hRrk_f.1 hr_m)).2
      have hrH := codeSub_mem_H hθW hθReg hωθ hrW hrs
      obtain ⟨f, hf_m, hf_u⟩ := hF_f.2 (ZFSet.pair a (zfNat 0))
        (ZFSet.pair_mem_prod.mpr ⟨ha_α, h0f⟩)
      have hf_e := apply_eq_of_mem (isFunction_of_isFunc hF_f) hf_m
      obtain ⟨hfW, hfs⟩ := (mem_powersetIn hcb_m).mp (ZFSet.pair_mem_prod.mp (hF_f.1 hf_m)).2
      have hfH := codeSub_mem_H hθW hθReg hωθ hfW hfs
      rw [ha_e, hr_e, hf_e]
      have hτH : ∀ i, envCons D (envCons j τ) i ∈ heredCardLtIn W θ := fun i ↦ by
        rcases i with _ | _ | t
        · exact hDH
        · exact hH _ (hc.hω ▸ hτ (c.shift 1).iω) hj
        · exact hτ t
      have hσH : ∀ i, envCons f (envCons r (envCons a (envCons D (envCons j τ)))) i ∈
          heredCardLtIn W θ := fun i ↦ by
        rcases i with _ | _ | _ | t <;> [exact hfH; exact hrH; exact haH; exact hτH t]
      refine (hφP_raw _ hτH).trans ?_
      simp only [envCons_zero, envCons_succ, heα_e, hRrk_e, hF_e]
      have h0e : τ (c.i0 + 1) = zfNat.{u} 0 := hc.h0
      rw [h0e]
      constructor
      · rintro ⟨a', _, ha', r', _, hr', f', _, hf', hpi⟩
        have e1 := ha_u a' ha'; subst e1
        have e2 := hr_u r' hr'; subst e2
        have e3 := hf_u f' hf'; subst e3
        exact (hφpi _ hσH hc.hω hc.h0 hc.h1 hc.hfs hrs hfs).mp hpi
      · intro hD
        exact ⟨a, haH, ha_m, r, hrH, hr_m, f, hfH, hf_m,
          (hφpi _ hσH hc.hω hc.h0 hc.h1 hc.hfs hrs hfs).mpr hD⟩)
    (fun τ _ _ ⟨heα_e, hRrk_e, hF_e⟩ j hj ↦ by
      have h0f : zfNat.{u} 0 ∈ finSeqs ZFSet.omega.{u} := empty_mem_finSeqs_cr_cr
      simp only [P, heα_e, hRrk_e, hF_e]
      have ha_α := apply_mem_codomain heα_f hj
      have hrW := ((mem_powersetIn hcb_m).mp
        (apply_mem_codomain hRrk_f (ZFSet.pair_mem_prod.mpr ⟨h0f, ha_α⟩))).1
      have hfW := ((mem_powersetIn hcb_m).mp
        (apply_mem_codomain hF_f (ZFSet.pair_mem_prod.mpr ⟨ha_α, h0f⟩))).1
      exact ⟨_, pairInterCode_mem hrW hfW, pairInterCode_sub, rfl, fun _ _ h ↦ h⟩)
  let caf := codeAllFromF W (l := l) (m := m) e_α R_rk F
  have hcaf_m := codeAllFromF_mem heα_f hRrk_f hF_f heα_m hRrk_m hF_m
  have hcaf_H : caf ∈ heredCardLtIn W θ :=
    codeSub_mem_H hθW hθReg hωθ hcaf_m unionCode_sub_cd
  have hR : HThetaFormula W θ fun σ ↦
      Realize { x | x ∈ heredCardLtIn W θ } φu σ := ⟨φu, fun _ _ ↦ Iff.rfl⟩
  have hφu_eq : ∀ w ∈ heredCardLtIn W θ,
      Realize { x | x ∈ heredCardLtIn W θ } φu (envCons w (envOfList l_p)) ↔ w = caf :=
    fun w hw ↦ by
    have hρH : ∀ i, envCons w (envOfList l_p) i ∈ heredCardLtIn W θ := fun i ↦ by
      cases i with
      | zero => exact hw
      | succ j => exact hEl.1 (Tools.envOfList_mem_N h0N hlp_N j)
    have hcv : (c.shift 1).Valid l m (envCons w (envOfList l_p)) :=
      ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    exact hφu _ hρH hcv ⟨rfl, rfl, rfl⟩
  obtain ⟨w, hwN, hwR⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hR hlp_N
    ⟨∅, h0N⟩ ⟨caf, hcaf_H, (hφu_eq caf hcaf_H).mpr rfl⟩
  have hweq : w = caf := (hφu_eq w (hEl.1 hwN)).mp hwR
  exact (show w = codeAllFromF W (l := l) (m := m) e_α R_rk F from hweq) ▸ hwN

set_option maxHeartbeats 1200000 in
-- Elaborating the uniform Borel-code formula and generic submodel casts for both
-- `m = 0` and `m = m' + 1` in one closure exceeds the default 200k heartbeat limit.
set_option linter.longDeclaration false in
/-- Single-condition Case 2 cone code reading into `N₀ = genericSubmodel P₀ N G₀_P`.
Given `r ∈ (S.iters m).poset.P ∩ N` with a Borel evaluation witness
`(α, σ_C, σ_D, σ_rk) ∈ N` for `apply (T m) e`, returns `p₀ ∈ (S.iters 0).poset.P` with
`roElem (S.iters 0).poset p₀ ∈ G₀` and a `P₀`-name `τ_p ∈ N` whose `roName` pushforward
`σ_p = roName (S.iters 0).poset τ_p` reads `roElem (S.iters m).poset r ∈ G_m` and
`evalCodeOn W_lm l (val G_m (apply C_map e)) (takeFirst l m z_lm)` uniformly below `p₀`. -/
theorem exists_single_cone_code_in_N0
    {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hpe : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      HasPosExt (s.middle.extend (S.iters 0).poset hG).carrier c.X)
    {l m : ℕ} (hl : 0 < l)
    {B T : ℕ → ZFSet.{u}}
    (_tbl : ∀ j, BorelTable (normPoset (S.iters j).poset) c.X (zfNat l) (B j) (T j))
    (h1_0N : (S.iters 0).poset.one ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    (hEmb0N : ∀ j, (S.emb 0 j).fn ∈ gm.middleSubmodel)
    {C_map : ZFSet.{u}}
    (hC_sp : ∀ e ∈ entries s.middle.carrier true,
      ∀ G, ∀ hG : IsGeneric (roPoset (S.iters m).poset) G,
        let W := (s.middle.extend (roPoset (S.iters m).poset) hG).carrier
        val G (apply C_map e) ∈ W ∧
        val G (apply C_map e) ⊆ codeBase (zfNat l) ∧
        ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat l) (val G (apply C_map e)) A ∧
          A ∩ tuples W c.X (zfNat l) =
            val (normFilter (S.iters m).poset (roPreFilter (S.iters m).poset G))
              (apply (T m) e))
    {e r τ_r α σ_C σ_D σ_rk : ZFSet.{u}}
    (he : e ∈ entries s.middle.carrier true)
    (hrP : r ∈ (S.iters m).poset.P) (hrN : r ∈ gm.middleSubmodel)
    (hτr_eq : ∀ G, ∀ _hG : IsGeneric (S.iters m).poset G,
      val G τ_r = val (normFilter (S.iters m).poset G) (apply (T m) e))
    (hαN : α ∈ gm.middleSubmodel) (hσCN : σ_C ∈ gm.middleSubmodel)
    (hσrkN : σ_rk ∈ gm.middleSubmodel)
    (hαo : α.IsOrdinal) (hα1 : α ∈ aleph1In s.middle.carrier)
    (hσC_is : IsName (S.iters m).poset.P σ_C) (hσD_is : IsName (S.iters m).poset.P σ_D)
    (hσrk_is : IsName (S.iters m).poset.P σ_rk)
    (hσC_sub : σ_C ⊆ ZFSet.prod (dom (check (S.iters m).poset.one (codeBase (zfNat l))))
      (S.iters m).poset.P)
    (hσrk_sub : σ_rk ⊆ ZFSet.prod (dom (check (S.iters m).poset.one
      (ZFSet.prod (finSeqs ZFSet.omega.{u}) α))) (S.iters m).poset.P)
    (hσC_rcnt : IsCountableIn s.middle.carrier (ran σ_C))
    (hσrk_rcnt : IsCountableIn s.middle.carrier (ran σ_rk))
    (hBE : ∀ G, ∀ hG : IsGeneric (S.iters m).poset G, r ∈ G →
      ∃ E ∈ (s.middle.extend (S.iters m).poset hG).carrier,
        IsBorelEvalData (W := (s.middle.extend (S.iters m).poset hG).carrier) l c.X
          (val G σ_C) (val G σ_D) (val G σ_rk) E (val G τ_r) α)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀) :
    let P₀ := (S.iters 0).poset
    let R₀ := roPoset P₀
    ∃ p₀ ∈ P₀.P, roElem P₀ p₀ ∈ G₀ ∧
      ∃ τ_p ∈ gm.middleSubmodel, IsName P₀.P τ_p ∧
        let σ_p := roName P₀ τ_p
        σ_p ∈ s.middle.carrier ∧ IsName R₀.P σ_p ∧
        ∀ G₀', ∀ hG₀' : IsGeneric R₀ G₀',
          roElem P₀ p₀ ∈ G₀' →
          val G₀' σ_p ⊆ codeBase (zfNat (l + m)) ∧
          (∃ A ∈ (s.middle.extend R₀ hG₀').carrier,
            HasEval (s.middle.extend R₀ hG₀').carrier
              (cantorRealsIn (s.middle.extend R₀ hG₀').carrier)
              (zfNat (l + m)) (val G₀' σ_p) A) ∧
          ∀ G_lm, ∀ hG_lm : IsGeneric (roPoset (S.iters (l + m)).poset) G_lm,
            projImage R₀ (roProjGraph (S.emb 0 (l + m))) G_lm = G₀' →
            ∀ G_m, ∀ hG_m : IsGeneric (roPoset (S.iters m).poset) G_m,
              projImage R₀ (roProjGraph (S.emb 0 m)) G_m = G₀' →
              val G_m (iterZName S m) = dropFirst l m (val G_lm (iterZName S (l + m))) →
              (s.middle.extend (roPoset (S.iters m).poset) hG_m).carrier ⊆
                (s.middle.extend (roPoset (S.iters (l + m)).poset) hG_lm).carrier →
              (evalCodeOn (s.middle.extend (roPoset (S.iters (l + m)).poset) hG_lm).carrier
                  (l + m) (val G₀' σ_p) (val G_lm (iterZName S (l + m))) →
                roElem (S.iters m).poset r ∈ G_m) ∧
              (roElem (S.iters m).poset r ∈ G_m →
                (evalCodeOn (s.middle.extend (roPoset (S.iters (l + m)).poset) hG_lm).carrier
                    (l + m) (val G₀' σ_p) (val G_lm (iterZName S (l + m))) ↔
                  evalCodeOn (s.middle.extend (roPoset (S.iters (l + m)).poset) hG_lm).carrier
                    l (val G_m (apply C_map e))
                    (takeFirst l m (val G_lm (iterZName S (l + m)))))) := by
  intro P₀ R₀
  let M := s.middle
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hlm : 0 < l + m := by omega
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hcllN : codeLabel (zfNat l) ∈ N :=
    (codeConsts_mem_N0 hθM hθReg hωθ hEl h0N hωN l m).2.2.2.2.2.2.1
  have hfsN : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_N_fa hθM hθReg hωθ hEl h0N hωN
  have hcb_lN : codeBase.{u} (zfNat l) ∈ N := codeBase_mem_N hθM hθReg hωθ hEl hωN l
  have hα_m : α ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hαN)).1
  have hα_cnt : IsCountableIn M.carrier α := isCountableIn_of_mem_aleph1In hα1
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    obtain ⟨Gm, hGm, hrGm⟩ := exists_generic M (S.iters m).poset hrP
    obtain ⟨E, -, hBD⟩ := hBE Gm hGm hrGm
    obtain ⟨γ, hγm, _⟩ := hBD.2.2.2.2.1.2 (zfNat 0) hBD.2.2.1
    have hγo : γ ∈ α := (ZFSet.pair_mem_prod.mp (hBD.2.2.2.2.1.1 hγm)).2
    by_contra h0
    have heq : α = ∅ := ZFSet.ext fun x ↦
      ⟨fun hx ↦ by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hx) ZFSet.isOrdinal_empty with h | rfl | h
        · exact (ZFSet.notMem_empty _ h).elim
        · exact (h0 hx).elim
        · exact (h0 (hαo.isTransitive _ hx h)).elim,
       fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
    exact ZFSet.notMem_empty _ (heq ▸ hγo)
  obtain ⟨e_α, heαN, heα_f, heα_surj⟩ :=
    exists_omega_surj_in_N_br hθM hθReg hωθ hEl h0N hαN hα_cnt ⟨∅, h0α⟩
  have h0cl : (zfNat.{u} 0) ∈ codeLabel (zfNat l) :=
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
  obtain ⟨e_lbl, helN, hel_f, hel_surj⟩ :=
    exists_omega_surj_in_N_br hθM hθReg hωθ hEl h0N hcllN (isCountableIn_codeLabel_cd l)
      ⟨zfNat 0, h0cl⟩
  have hUN : ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l)) ∈ N :=
    mem_elem_prod_N hθM hθReg hωθ hEl h0N hfsN hcllN
  have hVN : ZFSet.prod (finSeqs ZFSet.omega.{u}) α ∈ N :=
    mem_elem_prod_N hθM hθReg hωθ hEl h0N hfsN hαN
  have hdomN : ZFSet.prod α (finSeqs ZFSet.omega.{u}) ∈ N :=
    mem_elem_prod_N hθM hθReg hωθ hEl h0N hαN hfsN
  have hUcnt_M : IsCountableIn M.carrier
      (ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l))) :=
    isCountableIn_prod_bc (finSeqs_mem_of_mem omega_mem) (codeLabel_mem_as M.carrier l)
      isCountableIn_finSeqs_omega_cd (isCountableIn_codeLabel_cd l)
  have hVcnt_M : IsCountableIn M.carrier (ZFSet.prod (finSeqs ZFSet.omega.{u}) α) :=
    isCountableIn_prod_bc (finSeqs_mem_of_mem omega_mem) hα_m
      isCountableIn_finSeqs_omega_cd hα_cnt
  -- Common `G₀_P` and `N₀ ≺ H(θ)^{W₀}`.
  obtain ⟨hG₀_P, hG₀_eq⟩ := roPreFilter_generic hG₀
  let G₀_P := roPreFilter P₀ G₀
  let W₀_ctm : CTM.{u} := M.extend P₀ hG₀_P
  let W₀ := W₀_ctm.carrier
  let N₀ := genericSubmodel P₀ N G₀_P
  have hMW₀ : M.carrier ⊆ W₀ := subset_genericExtension P₀ hG₀_P.one_mem
  have hθW₀ : θ ∈ W₀ := hMW₀ hθM
  have hωθ₀ : ZFSet.omega.{u} ∈ θ := hωθ
  have hEl₀_full := elemSubmodel_W0 mp hpow_P0 hG₀_P
  have hEl₀ : IsElemSubmodel (heredCardLtIn W₀ θ) N₀ := hEl₀_full.2.2
  have hθReg₀ : IsRegularCardinalIn W₀ θ :=
    isRegularCardinalIn_of_ccc_cd hθM mp.theta_reg_M hωθ (S.cccs 0) hG₀_P
  have hsub_N_N0 : ∀ x ∈ N, x ∈ N₀ := fun x hx ↦
    (mem_genericSubmodel_iff P₀ hG₀_P.one_mem).mpr
      ⟨check P₀.one x, check_mem_N hθM hθReg hωθ hEl h1_0N hx,
       isName_check P₀.one_mem_P x, val_check hG₀_P.one_mem x⟩
  have h0N₀ : (∅ : ZFSet.{u}) ∈ N₀ := hsub_N_N0 ∅ h0N
  have hωN₀ : ZFSet.omega.{u} ∈ N₀ := hsub_N_N0 ZFSet.omega.{u} hωN
  have hαN₀ : α ∈ N₀ := hsub_N_N0 α hαN
  have heαN₀ : e_α ∈ N₀ := hsub_N_N0 e_α heαN
  have helN₀ : e_lbl ∈ N₀ := hsub_N_N0 e_lbl helN
  have hUN₀ : ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l)) ∈ N₀ :=
    hsub_N_N0 _ hUN
  have hVN₀ : ZFSet.prod (finSeqs ZFSet.omega.{u}) α ∈ N₀ := hsub_N_N0 _ hVN
  have hdomN₀ : ZFSet.prod α (finSeqs ZFSet.omega.{u}) ∈ N₀ := hsub_N_N0 _ hdomN
  have hUcnt_W₀ : IsCountableIn W₀ (ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l))) :=
    isCountableIn_mono_cd hMW₀ hUcnt_M
  have hVcnt_W₀ : IsCountableIn W₀ (ZFSet.prod (finSeqs ZFSet.omega.{u}) α) :=
    isCountableIn_mono_cd hMW₀ hVcnt_M
  have hαcnt_W₀ : IsCountableIn W₀ α := isCountableIn_mono_cd hMW₀ hα_cnt
  -- Case split on `m = 0` vs `m > 0`.
  cases m with
  | zero =>
    by_cases hrG₀ : roElem P₀ r ∈ G₀
    · -- `m = 0`, `r ∈ G₀`: build `R_C`, `R_rk`, `F`, `code_all` in `N₀` directly from `σ_C, σ_rk`.
      have hrG₀_P : r ∈ G₀_P := (roElem_mem_roFilter_iff P₀ hG₀_P hrP).mp
        (by rw [hG₀_eq.1]; exact hrG₀)
      have hSC_N₀ : val G₀_P σ_C ∈ N₀ :=
        (mem_genericSubmodel_iff P₀ hG₀_P.one_mem).mpr ⟨σ_C, hσCN, hσC_is, rfl⟩
      have hSrk_N₀ : val G₀_P σ_rk ∈ N₀ :=
        (mem_genericSubmodel_iff P₀ hG₀_P.one_mem).mpr ⟨σ_rk, hσrkN, hσrk_is, rfl⟩
      let R_C := ZFSet.pairSep (fun u C ↦
          (u ∈ val G₀_P σ_C ∧ C = negCode (emptyCode W₀ (l + 0))) ∨
          (u ∉ val G₀_P σ_C ∧ C = emptyCode W₀ (l + 0)))
        (ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l)))
        (powersetIn W₀ (codeBase (zfNat (l + 0))))
      let R_rk := ZFSet.pairSep (fun u C ↦
          (u ∈ val G₀_P σ_rk ∧ C = negCode (emptyCode W₀ (l + 0))) ∨
          (u ∉ val G₀_P σ_rk ∧ C = emptyCode W₀ (l + 0)))
        (ZFSet.prod (finSeqs ZFSet.omega.{u}) α)
        (powersetIn W₀ (codeBase (zfNat (l + 0))))
      have hRC_N₀ : R_C ∈ N₀ :=
        mem_elem_boolMemTable_N0 hθW₀ hθReg₀ hωθ₀ hEl₀ h0N₀ hωN₀ hlm hSC_N₀ hUN₀ hUcnt_W₀
      have hRrk_N₀ : R_rk ∈ N₀ :=
        mem_elem_boolMemTable_N0 hθW₀ hθReg₀ hωθ₀ hEl₀ h0N₀ hωN₀ hlm hSrk_N₀ hVN₀ hVcnt_W₀
      obtain ⟨hRC_m, hRC_f, hRC_ev0, _⟩ := boolMemTable_mem_and_eval (fun _ h ↦ h) hlm
        ((mem_heredCardLtIn hθW₀ hθReg₀.1).mp (hEl₀.1 hSC_N₀)).1
        ((mem_heredCardLtIn hθW₀ hθReg₀.1).mp (hEl₀.1 hUN₀)).1
      obtain ⟨hRrk_m, hRrk_f, hRrk_ev0, _⟩ := boolMemTable_mem_and_eval (fun _ h ↦ h) hlm
        ((mem_heredCardLtIn hθW₀ hθReg₀.1).mp (hEl₀.1 hSrk_N₀)).1
        ((mem_heredCardLtIn hθW₀ hθReg₀.1).mp (hEl₀.1 hVN₀)).1
      obtain ⟨F, hF_N₀, hF_tab, hF_ev0⟩ := borelRecTable_mem_N0 (W₀ := W₀_ctm)
        hθW₀ hθReg₀ hωθ₀ hEl₀ h0N₀ hωN₀ hlm hαN₀ heαN₀ helN₀ hRC_N₀ hRrk_N₀
        hαo hαcnt_W₀ heα_f hel_f hRC_f hRrk_f
        (fun s hs y hy ↦ hRC_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩))
        (fun s hs k hk ha ↦ hRrk_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, ha⟩))
      let code_all := codeAllFromF W₀ (l := l) (m := 0) e_α R_rk F
      have hca_N₀ : code_all ∈ N₀ :=
        mem_elem_codeAllFromF_N0 hθW₀ hθReg₀ hωθ₀ hEl₀ h0N₀ hωN₀ hαN₀ heαN₀ hRrk_N₀ hF_N₀
          heα_f hRrk_f hF_tab.1
      obtain ⟨τ_p, hτp_N, hτp_is, hτp_eq⟩ := (mem_genericSubmodel_iff P₀ hG₀_P.one_mem).mp hca_N₀
      -- Build the uniform `ZFFormula` asserting `∃ R_C, R_rk, F` realizing `code_all`.
      let c_u : CodeHIdx := ⟨0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11⟩
      -- Parameter env (after 3 binders `F=0, R_rk=1, R_C=2`):
      -- 0=F, 1=R_rk, 2=R_C, 3=ω, 4=0, 5=1, 6=2, 7=fs, 8=l, 9=0, 10=cll, 11=cll,
      -- 12=sh, 13=cbl, 14=cbl, 15=τ_p, 16=σ_C, 17=σ_rk, 18=α, 19=e_α, 20=e_lbl,
      -- 21=U, 22=V, 23=dom.
      let c3 := c_u.shift 3
      obtain ⟨φRC, hφRC⟩ := unif_isBoolMemTable hlm c3 2 16 21
      obtain ⟨φRrk, hφRrk⟩ := unif_isBoolMemTable hlm c3 1 17 22
      obtain ⟨φF, hφF⟩ := unif_isBorelRecTable hlm c3 0 18 19 20 2 1 23
      obtain ⟨φca, hφca⟩ := unif_isCodeAllFromF (l := l) (m := 0) c3 15 19 1 0 18
      let φ_all : ZFFormula := .ex (.ex (.ex (.and φRC (.and φRrk (.and φF φca)))))
      let ρ_n : ℕ → ZFSet.{u} := envOfList
        [check P₀.one ZFSet.omega.{u}, check P₀.one (zfNat 0), check P₀.one (zfNat 1),
         check P₀.one (zfNat 2), check P₀.one (finSeqs ZFSet.omega.{u}),
         check P₀.one (zfNat l), check P₀.one (zfNat 0),
         check P₀.one (codeLabel (zfNat l)), check P₀.one (codeLabel (zfNat 0)),
         check P₀.one (shiftIdxMap l 0), check P₀.one (codeBase (zfNat (l + 0))),
         check P₀.one (codeBase (zfNat 0)),
         τ_p, σ_C, σ_rk, check P₀.one α, check P₀.one e_α, check P₀.one e_lbl,
         check P₀.one (ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l))),
         check P₀.one (ZFSet.prod (finSeqs ZFSet.omega.{u}) α),
         check P₀.one (ZFSet.prod α (finSeqs ZFSet.omega.{u}))]
      have hρ_M : ∀ i, ρ_n i ∈ M.carrier := fun i ↦ by
        rcases i with _ | j
        · exact check_mem P₀.one_mem omega_mem
        · rcases j with _ | j
          · exact check_mem P₀.one_mem
              (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
          rcases j with _ | j
          · exact check_mem P₀.one_mem
              (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
          rcases j with _ | j
          · exact check_mem P₀.one_mem
              (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
          rcases j with _ | j; · exact check_mem P₀.one_mem (finSeqs_mem_of_mem omega_mem)
          rcases j with _ | j
          · exact check_mem P₀.one_mem
              (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
          rcases j with _ | j
          · exact check_mem P₀.one_mem
              (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
          rcases j with _ | j; · exact check_mem P₀.one_mem (codeLabel_mem_as M.carrier l)
          rcases j with _ | j; · exact check_mem P₀.one_mem (codeLabel_mem_as M.carrier 0)
          rcases j with _ | j; · exact check_mem P₀.one_mem (shiftIdxMap_mem (M := M) l 0)
          rcases j with _ | j
          · exact check_mem P₀.one_mem
              (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (l + 0))))
          rcases j with _ | j
          · exact check_mem P₀.one_mem
              (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0)))
          rcases j with _ | j; · exact ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτp_N)).1
          rcases j with _ | j; · exact ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hσCN)).1
          rcases j with _ | j; · exact ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hσrkN)).1
          rcases j with _ | j; · exact check_mem P₀.one_mem hα_m
          rcases j with _ | j
          · exact check_mem P₀.one_mem
              ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heαN)).1
          rcases j with _ | j
          · exact check_mem P₀.one_mem
              ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 helN)).1
          rcases j with _ | j
          · exact check_mem P₀.one_mem
              (prod_mem (finSeqs_mem_of_mem omega_mem) (codeLabel_mem_as M.carrier l))
          rcases j with _ | j
          · exact check_mem P₀.one_mem
              (prod_mem (finSeqs_mem_of_mem omega_mem) hα_m)
          rcases j with _ | j
          · exact check_mem P₀.one_mem
              (prod_mem hα_m (finSeqs_mem_of_mem omega_mem))
          exact empty_mem M.carrier
      have hρ_N : ∀ i, IsName P₀.P (ρ_n i) := fun i ↦ by
        rcases i with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact hτp_is
        rcases j with _ | j; · exact hσC_is
        rcases j with _ | j; · exact hσrk_is
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        rcases j with _ | j; · exact isName_check P₀.one_mem_P _
        exact isName_empty P₀.P
      have hρ_W : ∀ (G' : Set ZFSet.{u}) (hG' : IsGeneric P₀ G') i,
          (val G' ∘ ρ_n) i ∈ (M.extend P₀ hG').carrier := fun G' hG' i ↦
        (Name.mk (hρ_M i) (hρ_N i)).value hG'
      have hρ_val : ∀ (G' : Set ZFSet.{u}) (hG' : IsGeneric P₀ G') (F' Rrk' RC' : ZFSet.{u}),
          let σ := envCons F' (envCons Rrk' (envCons RC' (val G' ∘ ρ_n)))
          σ 0 = F' ∧ σ 1 = Rrk' ∧ σ 2 = RC' ∧
          σ 3 = ZFSet.omega.{u} ∧ σ 4 = zfNat 0 ∧ σ 5 = zfNat 1 ∧ σ 6 = zfNat 2 ∧
          σ 7 = finSeqs ZFSet.omega.{u} ∧ σ 8 = zfNat l ∧ σ 9 = zfNat 0 ∧
          σ 10 = codeLabel (zfNat l) ∧ σ 11 = codeLabel (zfNat 0) ∧
          σ 12 = shiftIdxMap l 0 ∧ σ 13 = codeBase (zfNat (l + 0)) ∧
          σ 14 = codeBase (zfNat 0) ∧
          σ 15 = val G' τ_p ∧ σ 16 = val G' σ_C ∧ σ 17 = val G' σ_rk ∧
          σ 18 = α ∧ σ 19 = e_α ∧ σ 20 = e_lbl ∧
          σ 21 = ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l)) ∧
          σ 22 = ZFSet.prod (finSeqs ZFSet.omega.{u}) α ∧
          σ 23 = ZFSet.prod α (finSeqs ZFSet.omega.{u}) := fun G' hG' _ _ _ ↦ by
        refine ⟨rfl, rfl, rfl, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
          rfl, rfl, rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
          exact val_check hG'.one_mem _
      have hc3_v : ∀ (G' : Set ZFSet.{u}) (hG' : IsGeneric P₀ G') (F' Rrk' RC' : ZFSet.{u}),
          c3.Valid l 0 (envCons F' (envCons Rrk' (envCons RC' (val G' ∘ ρ_n)))) :=
        fun G' hG' F' Rrk' RC' ↦ by
          obtain ⟨_, _, _, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, _⟩ :=
            hρ_val G' hG' F' Rrk' RC'
          exact ⟨h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩
      have hreal₀ : Realize W₀ φ_all (val G₀_P ∘ ρ_n) := by
        simp only [φ_all, realize_ex, realize_and]
        have hF_m := ((mem_heredCardLtIn hθW₀ hθReg₀.1).mp (hEl₀.1 hF_N₀)).1
        have hσW : ∀ i, envCons F (envCons R_rk (envCons R_C (val G₀_P ∘ ρ_n))) i ∈ W₀ := fun i ↦ by
          rcases i with _ | _ | _ | j
          · exact hF_m
          · exact hRrk_m
          · exact hRC_m
          · exact hρ_W G₀_P hG₀_P j
        have hcv := hc3_v G₀_P hG₀_P F R_rk R_C
        obtain ⟨h0e, h1e, h2e, h3e, h4e, h5e, h6e, h7e, _, _, _, _, _, _, _,
          h15e, h16e, h17e, h18e, h19e, h20e, h21e, h22e, h23e⟩ := hρ_val G₀_P hG₀_P F R_rk R_C
        have hbmv :
            envCons F (envCons R_rk (envCons R_C (val G₀_P ∘ ρ_n))) c3.iω = ZFSet.omega.{u} ∧
            envCons F (envCons R_rk (envCons R_C (val G₀_P ∘ ρ_n))) c3.i0 = zfNat 0 ∧
            envCons F (envCons R_rk (envCons R_C (val G₀_P ∘ ρ_n))) c3.i1 = zfNat 1 ∧
            envCons F (envCons R_rk (envCons R_C (val G₀_P ∘ ρ_n))) c3.i2 = zfNat 2 ∧
            envCons F (envCons R_rk (envCons R_C (val G₀_P ∘ ρ_n))) c3.ifsq =
              finSeqs ZFSet.omega.{u} := ⟨h3e, h4e, h5e, h6e, h7e⟩
        exact ⟨R_C, hRC_m, R_rk, hRrk_m, F, hF_m,
          (hφRC W₀ _ hσW hbmv).mpr (by rw [h2e, h16e, h21e]),
          (hφRrk W₀ _ hσW hbmv).mpr (by rw [h1e, h17e, h22e]),
          (hφF W₀ _ hσW hcv (h18e ▸ hαo) (by rw [h18e, h23e]) (by rw [h18e, h19e]; exact heα_f)
            (by rw [h20e]; exact hel_f) (by rw [h2e]; exact hRC_f)
            (by rw [h1e, h18e]; exact hRrk_f)).mpr
            (by
              rw [h0e, h1e, h2e, h18e, h19e, h20e]
              exact ⟨hF_tab, fun γ hγ s hs ↦ by
                have hy0 : zfNat.{u} 0 ∈ codeLabel (zfNat l) := h0cl
                have hy1 : zfNat.{u} 1 ∈ codeLabel (zfNat l) :=
                  ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _
                    (ZFSet.mem_singleton.mpr rfl)))
                have hsm : s ∈ W₀ := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs
                have hγm : γ ∈ W₀ := TransitiveModel.trans (hMW₀ hα_m) hγ
                refine ⟨(hasEval_leafStepCode hlm (hMW₀ ((mem_heredCardLtIn hθM hθReg.1).mp
                    (hEl.1 helN)).1) hRC_m hsm
                    (fun y hy ↦ hRC_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩))
                    (fun _ hk ↦ apply_mem_codomain hel_f hk)).1,
                  (hasEval_negStepCode hlm (hMW₀ ((mem_heredCardLtIn hθM hθReg.1).mp
                    (hEl.1 heαN)).1) hRC_m hRrk_m hF_m hγm hsm
                    (hRC_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy0⟩))
                    (fun k hk _ ↦ hRrk_ev0 _ (ZFSet.pair_mem_prod.mpr
                      ⟨snocSeq_mem_finSeqs hs (zfNat_mem_omega 0),
                       apply_mem_codomain heα_f hk⟩))
                    (fun _ _ haγ ↦ hF_ev0 _ (hαo.isTransitive _ hγ haγ) _
                      (snocSeq_mem_finSeqs hs (zfNat_mem_omega 0)))).1,
                  (hasEval_unStepCode hlm (hMW₀ ((mem_heredCardLtIn hθM hθReg.1).mp
                    (hEl.1 heαN)).1) hRC_m hRrk_m hF_m hγm hsm
                    (hRC_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy1⟩))
                    (fun k hk j hj _ ↦ hRrk_ev0 _ (ZFSet.pair_mem_prod.mpr
                      ⟨snocSeq_mem_finSeqs hs hk, apply_mem_codomain heα_f hj⟩))
                    (fun k hk _ _ haγ ↦ hF_ev0 _ (hαo.isTransitive _ hγ haγ) _
                      (snocSeq_mem_finSeqs hs hk))).1⟩⟩),
          (hφca W₀ _ hσW hcv (by rw [h18e, h19e]; exact heα_f)
            (by rw [h1e, h18e]; exact hRrk_f) (by rw [h0e, h18e]; exact hF_tab.1)).mpr
            (by rw [h0e, h1e, h15e, h19e]; exact hτp_eq)⟩
      obtain ⟨p₁, hp₁G, hf₁⟩ := (truth_lemma hG₀_P φ_all hρ_M hρ_N).mp hreal₀
      obtain ⟨p₀, hp₀G, hp₀1, hp₀r⟩ := hG₀_P.directed hp₁G hrG₀_P
      have hp₀P := hG₀_P.subset hp₀G
      have hσp_m : roName P₀ τ_p ∈ M.carrier :=
        roName_mem P₀ ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτp_N)).1
      have hσp_is : IsName R₀.P (roName P₀ τ_p) := isName_roName P₀ hτp_is
      refine ⟨p₀, hp₀P, by rw [← hG₀_eq.1]; exact (roElem_mem_roFilter_iff P₀ hG₀_P hp₀P).mpr hp₀G,
        τ_p, hτp_N, hτp_is, hσp_m, hσp_is, fun G₀' hG₀' hp₀G' ↦ ?_⟩
      obtain ⟨hGp', hEq'⟩ := roPreFilter_generic hG₀'
      let G₀_P' := roPreFilter P₀ G₀'
      let W₀' := (M.extend P₀ hGp').carrier
      have hMW₀' : M.carrier ⊆ W₀' := subset_genericExtension P₀ hGp'.one_mem
      have hp₀Gp' : p₀ ∈ G₀_P' := (roElem_mem_roFilter_iff P₀ hGp' hp₀P).mp
        (by rwa [hEq'.1])
      have hp₁Gp' : p₁ ∈ G₀_P' := hGp'.upward hp₀Gp' (hG₀_P.subset hp₁G) hp₀1
      have hrGp' : r ∈ G₀_P' := hGp'.upward hp₀Gp' hrP hp₀r
      have hreal' : Realize W₀' φ_all (val G₀_P' ∘ ρ_n) :=
        (truth_lemma hGp' φ_all hρ_M hρ_N).mpr ⟨p₁, hp₁Gp', hf₁⟩
      simp only [φ_all, realize_ex, realize_and] at hreal'
      obtain ⟨RC', hRC'm, Rrk', hRrk'm, F', hF'm, hRC'f, hRrk'f, hF'f, hcaf'⟩ := hreal'
      have hσW' : ∀ i, envCons F' (envCons Rrk' (envCons RC' (val G₀_P' ∘ ρ_n))) i ∈ W₀' :=
        fun i ↦ by
          rcases i with _ | _ | _ | j <;>
            [exact hF'm; exact hRrk'm; exact hRC'm; exact hρ_W G₀_P' hGp' j]
      have hcv' := hc3_v G₀_P' hGp' F' Rrk' RC'
      obtain ⟨h0e', h1e', h2e', h3e', h4e', h5e', h6e', h7e', _, _, _, _, _, _, _,
        h15e', h16e', h17e', h18e', h19e', h20e', h21e', h22e', h23e'⟩ :=
        hρ_val G₀_P' hGp' F' Rrk' RC'
      have hbmv' :
          envCons F' (envCons Rrk' (envCons RC' (val G₀_P' ∘ ρ_n))) c3.iω = ZFSet.omega.{u} ∧
          envCons F' (envCons Rrk' (envCons RC' (val G₀_P' ∘ ρ_n))) c3.i0 = zfNat 0 ∧
          envCons F' (envCons Rrk' (envCons RC' (val G₀_P' ∘ ρ_n))) c3.i1 = zfNat 1 ∧
          envCons F' (envCons Rrk' (envCons RC' (val G₀_P' ∘ ρ_n))) c3.i2 = zfNat 2 ∧
          envCons F' (envCons Rrk' (envCons RC' (val G₀_P' ∘ ρ_n))) c3.ifsq =
            finSeqs ZFSet.omega.{u} := ⟨h3e', h4e', h5e', h6e', h7e'⟩
      have hRC'_eq : RC' = ZFSet.pairSep (fun u C ↦
            (u ∈ val G₀_P' σ_C ∧ C = negCode (emptyCode W₀' (l + 0))) ∨
            (u ∉ val G₀_P' σ_C ∧ C = emptyCode W₀' (l + 0)))
          (ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l)))
          (powersetIn W₀' (codeBase (zfNat (l + 0)))) := by
        have := (hφRC W₀' _ hσW' hbmv').mp hRC'f
        rw [h2e', h16e', h21e'] at this; exact this
      have hRrk'_eq : Rrk' = ZFSet.pairSep (fun u C ↦
            (u ∈ val G₀_P' σ_rk ∧ C = negCode (emptyCode W₀' (l + 0))) ∨
            (u ∉ val G₀_P' σ_rk ∧ C = emptyCode W₀' (l + 0)))
          (ZFSet.prod (finSeqs ZFSet.omega.{u}) α)
          (powersetIn W₀' (codeBase (zfNat (l + 0)))) := by
        have := (hφRrk W₀' _ hσW' hbmv').mp hRrk'f
        rw [h1e', h17e', h22e'] at this; exact this
      have hSC'm : val G₀_P' σ_C ∈ W₀' :=
        (Name.mk ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hσCN)).1 hσC_is).value hGp'
      have hSrk'm : val G₀_P' σ_rk ∈ W₀' :=
        (Name.mk ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hσrkN)).1 hσrk_is).value hGp'
      obtain ⟨_, hRC'_fn, hRC'_ev, hRC'_snd⟩ := boolMemTable_mem_and_eval (fun _ h ↦ h) hlm hSC'm
        (hMW₀' (prod_mem (finSeqs_mem_of_mem omega_mem) (codeLabel_mem_as M.carrier l)))
      obtain ⟨_, hRrk'_fn, hRrk'_ev, hRrk'_snd⟩ :=
        boolMemTable_mem_and_eval (fun _ h ↦ h) hlm hSrk'm
        (hMW₀' (prod_mem (finSeqs_mem_of_mem omega_mem) hα_m))
      rw [← hRC'_eq] at hRC'_fn hRC'_ev hRC'_snd
      rw [← hRrk'_eq] at hRrk'_fn hRrk'_ev hRrk'_snd
      have hF'_tab : IsBorelRecTable W₀' l 0 α e_α e_lbl RC' Rrk' F' := by
        have := (hφF W₀' _ hσW' hcv' (h18e' ▸ hαo) (by rw [h18e', h23e'])
          (by rw [h18e', h19e']; exact heα_f) (by rw [h20e']; exact hel_f)
          (by rw [h2e']; exact hRC'_fn) (by rw [h1e', h18e']; exact hRrk'_fn)).mp hF'f
        rw [h0e', h1e', h2e', h18e', h19e', h20e'] at this
        exact this.1
      have hval_eq : val G₀_P' τ_p = codeAllFromF W₀' (l := l) (m := 0) e_α Rrk' F' := by
        have := (hφca W₀' _ hσW' hcv' (by rw [h18e', h19e']; exact heα_f)
          (by rw [h1e', h18e']; exact hRrk'_fn) (by rw [h0e', h18e']; exact hF'_tab.1)).mp hcaf'
        rw [h0e', h1e', h15e', h19e'] at this; exact this
      have hval_ro : val G₀' (roName P₀ τ_p) = codeAllFromF W₀' (l := l) (m := 0) e_α Rrk' F' :=
        (val_roName_eq_roPreFilter P₀ hτp_is hG₀').trans hval_eq
      have hF'_ev : ∀ γ ∈ α, ∀ s ∈ finSeqs ZFSet.omega.{u},
          apply F' (ZFSet.pair γ s) ∈ W₀' ∧
          ∃ A ∈ W₀', HasEval W₀' (cantorRealsIn W₀') (zfNat (l + 0))
            (apply F' (ZFSet.pair γ s)) A := by
        obtain ⟨F_ex, hFex_m, hFex_t, hFex_ev⟩ := exists_borelRecTable (W := W₀') hlm
          (hMW₀' hα_m) hαo (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heαN)).1)
          (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 helN)).1) hRC'm hRrk'm
          (fun _ hk ↦ apply_mem_codomain heα_f hk) (fun _ hk ↦ apply_mem_codomain hel_f hk)
          (fun s hs y hy ↦ hRC'_ev _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩))
          (fun s hs k hk ha ↦ hRrk'_ev _ (ZFSet.pair_mem_prod.mpr ⟨hs, ha⟩))
        exact fun γ hγ s hs ↦ by
          rw [borelRecTable_eq_of_sub hαo hαo hF'_tab hFex_t γ hγ hγ s hs]
          exact hFex_ev γ hγ s hs
      have hca_ev_W0' := codeAllFromF_hasEval_and_iff (fun _ h ↦ h)
        heα_f hRrk'_fn hF'_tab.1
        (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heαN)).1) hRrk'm hF'm
        (fun j hj ↦ (hRrk'_ev _ (ZFSet.pair_mem_prod.mpr
          ⟨empty_mem_finSeqs_cr_cr, apply_mem_codomain heα_f hj⟩)).2)
        (fun j hj ↦ (hF'_ev _ (apply_mem_codomain heα_f hj) _ empty_mem_finSeqs_cr_cr).2)
      have hW0'_eq : (M.extend R₀ hG₀').carrier = W₀' := hEq'.2.symm
      have hsub_cb : val G₀' (roName P₀ τ_p) ⊆ codeBase (zfNat (l + 0)) := by
        rw [hval_ro]; exact unionCode_sub_cd
      have hEv_G0' : ∃ A ∈ (M.extend R₀ hG₀').carrier,
          HasEval (M.extend R₀ hG₀').carrier (cantorRealsIn (M.extend R₀ hG₀').carrier)
            (zfNat (l + 0)) (val G₀' (roName P₀ τ_p)) A := by
        rw [hval_ro]
        exact (by intro V₁ V₂ _ _ h; subst h; exact id :
          ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
            (∃ A ∈ V₁, HasEval V₁ (cantorRealsIn V₁) (zfNat (l + 0)) _ A) →
            (∃ A ∈ V₂, HasEval V₂ (cantorRealsIn V₂) (zfNat (l + 0)) _ A))
          hW0'_eq.symm hca_ev_W0'.1
      refine ⟨hsub_cb, hEv_G0', fun G_lm hG_lm hpr_lm G_m hG_m hpr_m _ hWm_lm ↦ ?_⟩
      have hGe_m : G_m = G₀' := by
        ext q; constructor
        · intro hq
          have : q ∈ projImage R₀ (roProjGraph (S.emb 0 0)) G_m :=
            ⟨hG_m.subset hq, q, hq, by
              rw [S.apply_roProj_zero 0 (hG_m.subset hq)]; exact R₀.le_refl q (hG_m.subset hq)⟩
          rwa [hpr_m] at this
        · intro hq
          rw [← hpr_m] at hq
          obtain ⟨hqP, w, hw, hle⟩ := hq
          rw [S.apply_roProj_zero 0 (hG_m.subset hw)] at hle; exact hG_m.upward hw hqP hle
      have hrGm : roElem P₀ r ∈ G_m := by
        rw [hGe_m, ← hEq'.1]; exact (roElem_mem_roFilter_iff P₀ hGp' hrP).mpr hrGp'
      refine ⟨fun _ ↦ hrGm, fun _ ↦ ?_⟩
      obtain ⟨E, -, hBD⟩ := hBE G₀_P' hGp' hrGp'
      have hWm_eq : (M.extend R₀ hG_m).carrier = W₀' :=
        (by rintro _ _ rfl _ _; rfl :
          ∀ {F₁ F₂ : Set ZFSet.{u}} (_ : F₁ = F₂) (h1 : IsGeneric R₀ F₁) (h2 : IsGeneric R₀ F₂),
            (M.extend R₀ h1).carrier = (M.extend R₀ h2).carrier) hGe_m hG_m hG₀'
        |>.trans hW0'_eq
      obtain ⟨hCe_m0, _, A_e, hAe_m, hAe_ev, hAe_eq⟩ := hC_sp e he G_m hG_m
      obtain ⟨A_ca, hAca_m, hAca_ev⟩ := hca_ev_W0'.1
      have hca_m : codeAllFromF W₀' (l := l) (m := 0) e_α Rrk' F' ∈ W₀' :=
        codeAllFromF_mem heα_f hRrk'_fn hF'_tab.1
          (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heαN)).1) hRrk'm hF'm
      have hiff_tr : A_ca ∩ tuples W₀' c.X (zfNat l) =
          A_e ∩ tuples (M.extend R₀ hG_m).carrier c.X (zfNat l) := by
        have hAe_eq' : A_e ∩ tuples (M.extend R₀ hG_m).carrier c.X (zfNat l) = val G₀_P' τ_r := by
          rw [hAe_eq, hτr_eq G₀_P' hGp']
          have hpf : roPreFilter P₀ G_m = G₀_P' := by rw [hGe_m]
          rw [hpf]
        rw [hAe_eq']; ext u; constructor
        · intro hu
          obtain ⟨hu_ca, huX⟩ := ZFSet.mem_inter.mp hu
          have hu_cr : u ∈ tuples W₀' (cantorRealsIn W₀') (zfNat (l + 0)) :=
            tuples_sub_cantor (hMW₀' (s.ground_sub c.mem_X))
              ((baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀'))
              _ (zfNat_mem_omega l) huX
          have hev := (hca_ev_W0'.2 u hu_cr).mp ((evalCodeOn_iff_of_hasEval hAca_ev).mpr hu_ca)
          obtain ⟨j, hj, hzr, hzf⟩ := hev
          have hrk_m : ZFSet.pair (zfNat 0) (apply e_α j) ∈ val G₀_P' σ_rk :=
            (hRrk'_snd _ (ZFSet.pair_mem_prod.mpr
              ⟨empty_mem_finSeqs_cr_cr, apply_mem_codomain heα_f hj⟩) u hu_cr).mp hzr
          have hsnd := borelRecTable_sound (W := W₀') (W' := W₀') (fun _ h ↦ h) hlm
            (hMW₀' hα_m) hαo (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heαN)).1)
            (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 helN)).1) hRC'm hRrk'm hF'm
            heα_surj hel_surj (fun _ hk ↦ apply_mem_codomain hel_f hk)
            (fun s hs y hy ↦ hRC'_ev _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩))
            (fun s hs k hk ha ↦ hRrk'_ev _ (ZFSet.pair_mem_prod.mpr ⟨hs, ha⟩))
            hF'_tab hF'_ev
            ((baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀'))
            hu_cr (by rw [htake_zero_cd hu_cr]; exact huX)
            (fun i ↦ congrArg (fun t ↦ apply t (zfNat i.val)) (htake_zero_cd hu_cr))
            hBD
            (fun s hs y hy ↦ hRC'_snd _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩) u hu_cr)
            (fun s hs k hk ha ↦ hRrk'_snd _ (ZFSet.pair_mem_prod.mpr ⟨hs, ha⟩) u hu_cr)
            (apply e_α j) (apply_mem_codomain heα_f hj) (zfNat 0) hBD.2.2.1 hrk_m
          have h0u := hsnd.mp hzf; rw [htake_zero_cd hu_cr] at h0u
          exact hBD.2.2.2.2.2.2.2 u huX |>.mp h0u
        · intro hu_t
          have huX : u ∈ tuples W₀' c.X (zfNat l) := by
            have h1 : u ∈ A_e ∩ tuples (M.extend R₀ hG_m).carrier c.X (zfNat l) :=
              hAe_eq'.symm ▸ hu_t
            have htup_eq : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
                V₁ = V₂ → tuples V₁ c.X (zfNat l) = tuples V₂ c.X (zfNat l) := by
              intro V₁ V₂ _ _ h; subst h; congr
            exact (htup_eq hWm_eq) ▸ (ZFSet.mem_inter.mp h1).2
          have hu_cr : u ∈ tuples W₀' (cantorRealsIn W₀') (zfNat (l + 0)) :=
            tuples_sub_cantor (hMW₀' (s.ground_sub c.mem_X))
              ((baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀'))
              _ (zfNat_mem_omega l) huX
          obtain ⟨γ, hγm, _⟩ := hBD.2.2.2.2.1.2 (zfNat 0) hBD.2.2.1
          have hγα := (ZFSet.pair_mem_prod.mp (hBD.2.2.2.2.1.1 hγm)).2
          obtain ⟨j, hj, hje⟩ := heα_surj γ hγα
          have hrk_m : ZFSet.pair (zfNat 0) (apply e_α j) ∈ val G₀_P' σ_rk := hje.symm ▸ hγm
          have hzr := (hRrk'_snd _ (ZFSet.pair_mem_prod.mpr
            ⟨empty_mem_finSeqs_cr_cr, apply_mem_codomain heα_f hj⟩) u hu_cr).mpr hrk_m
          have hsnd := borelRecTable_sound (W := W₀') (W' := W₀') (fun _ h ↦ h) hlm
            (hMW₀' hα_m) hαo (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heαN)).1)
            (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 helN)).1) hRC'm hRrk'm hF'm
            heα_surj hel_surj (fun _ hk ↦ apply_mem_codomain hel_f hk)
            (fun s hs y hy ↦ hRC'_ev _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩))
            (fun s hs k hk ha ↦ hRrk'_ev _ (ZFSet.pair_mem_prod.mpr ⟨hs, ha⟩))
            hF'_tab hF'_ev
            ((baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀'))
            hu_cr (by rw [htake_zero_cd hu_cr]; exact huX)
            (fun i ↦ congrArg (fun t ↦ apply t (zfNat i.val)) (htake_zero_cd hu_cr))
            hBD
            (fun s hs y hy ↦ hRC'_snd _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩) u hu_cr)
            (fun s hs k hk ha ↦ hRrk'_snd _ (ZFSet.pair_mem_prod.mpr ⟨hs, ha⟩) u hu_cr)
            (apply e_α j) (apply_mem_codomain heα_f hj) (zfNat 0) hBD.2.2.1 hrk_m
          have hzf := hsnd.mpr
            (by rw [htake_zero_cd hu_cr]; exact (hBD.2.2.2.2.2.2.2 u huX).mpr hu_t)
          exact ZFSet.mem_inter.mpr
            ⟨(evalCodeOn_iff_of_hasEval hAca_ev).mp
              ((hca_ev_W0'.2 u hu_cr).mpr ⟨j, hj, hzr, hzf⟩), huX⟩
      have hCe_m : val G_m (apply C_map e) ∈ W₀' := hWm_eq ▸ hCe_m0
      have hAe_ev' : HasEval (M.extend R₀ hG₀').carrier (cantorRealsIn (M.extend R₀ hG₀').carrier)
          (zfNat l) (val G_m (apply C_map e)) A_e :=
        (by intro V₁ V₂ _ _ h; subst h; exact id :
          ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
            HasEval V₁ (cantorRealsIn V₁) (zfNat l) _ A_e →
            HasEval V₂ (cantorRealsIn V₂) (zfNat l) _ A_e) (hWm_eq.trans hW0'_eq.symm) hAe_ev
      have hAca_ev' : HasEval (M.extend R₀ hG₀').carrier (cantorRealsIn (M.extend R₀ hG₀').carrier)
          (zfNat l) (val G₀' (roName P₀ τ_p)) A_ca := by
        rw [hval_ro]
        exact (by intro V₁ V₂ _ _ h; subst h; exact id :
          ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
            HasEval V₁ (cantorRealsIn V₁) (zfNat l) _ A_ca →
            HasEval V₂ (cantorRealsIn V₂) (zfNat l) _ A_ca) hW0'_eq.symm hAca_ev
      have hca_m' : val G₀' (roName P₀ τ_p) ∈ (M.extend R₀ hG₀').carrier := by
        rw [hval_ro, hW0'_eq]; exact hca_m
      have hCe_m' : val G_m (apply C_map e) ∈ (M.extend R₀ hG₀').carrier := by
        rw [hW0'_eq]; exact hCe_m
      have hiff_tr' : A_ca ∩ tuples (M.extend R₀ hG₀').carrier c.X (zfNat l) =
          A_e ∩ tuples (M.extend R₀ hG₀').carrier c.X (zfNat l) := by
        have htup_eq : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
            V₁ = V₂ → tuples V₁ c.X (zfNat l) = tuples V₂ c.X (zfNat l) := by
          intro V₁ V₂ _ _ h; subst h; congr
        have h1 : tuples W₀' c.X (zfNat l) = tuples (M.extend R₀ hG₀').carrier c.X (zfNat l) :=
          htup_eq hW0'_eq.symm
        have h2 : tuples (M.extend R₀ hG_m).carrier c.X (zfNat l) =
            tuples (M.extend R₀ hG₀').carrier c.X (zfNat l) := htup_eq (hWm_eq.trans hW0'_eq.symm)
        rw [← h1, hiff_tr, h2, h1]
      exact ⟨fun h1 ↦ code_imp_of_sub_zero R hG₀' hG_lm hpr_lm hca_m' hCe_m' hAca_ev' hAe_ev'
          hiff_tr'.subset (by rwa [htake_zero_cd (iterZName_mem_tuples S (l + 0) hG_lm)]),
        fun h2 ↦ by
          have := code_imp_of_sub_zero R hG₀' hG_lm hpr_lm hCe_m' hca_m' hAe_ev' hAca_ev'
            hiff_tr'.symm.subset h2
          rwa [htake_zero_cd (iterZName_mem_tuples S (l + 0) hG_lm)] at this⟩
    · -- `m = 0`, `r ∉ G₀`: pick `p₀ ∈ G₀_P` incompatible with `r` and `τ_p` naming `emptyCode`.
      let D := ZFSet.sep (fun p ↦ P₀.Le p r ∨ ¬ P₀.Compat p r) P₀.P
      have hDm : D ∈ M.carrier := by
        have _ := P₀.P_mem; have _ := P₀.le_mem
        have _ := TransitiveModel.trans P₀.P_mem hrP
        exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P₀, compat_def P₀]) P₀.P_mem
      obtain ⟨p₀, hp₀G, hp₀D⟩ := hG₀_P.meets_dense D hDm fun q hq ↦ by
        by_cases hc' : P₀.Compat q r
        · obtain ⟨w, hw, hwq, hwr⟩ := hc'
          exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwr⟩, hwq⟩
        · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc'⟩, P₀.le_refl q hq⟩
      have hinc : ¬ P₀.Compat p₀ r := (ZFSet.mem_sep.mp hp₀D).2.resolve_left fun hle ↦
        hrG₀ <| by
          rw [← hG₀_eq.1]
          exact (roElem_mem_roFilter_iff P₀ hG₀_P hrP).mpr (hG₀_P.upward hp₀G hrP hle)
      have h0cl_H := hH _ (hEl.1 hcllN) h0cl
      let ec_m := emptyCode M.carrier (l + 0)
      have hec_N : ec_m ∈ N := by
        obtain ⟨_, _, _, hfsN', _, _, _, _, _, _, _⟩ :=
          codeConsts_mem_N0 hθM hθReg hωθ hEl h0N hωN 0 l
        have h0N' := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩ (zfNat_mem_omega 0)
        have h1N' := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩ (zfNat_mem_omega 1)
        have h2N' := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩ (zfNat_mem_omega 2)
        obtain ⟨φe, hφe⟩ := ht_isEmptyCode_iff hθM hθReg hωθ hlm 0 1 2 3 4 5
        have hR : HThetaFormula M.carrier θ fun ρ ↦
            Realize { x | x ∈ heredCardLtIn M.carrier θ } φe ρ :=
          ⟨φe, fun _ _ ↦ Iff.rfl⟩
        obtain ⟨w, hwN, hwR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hR
          (l := [ZFSet.omega.{u}, zfNat 0, zfNat 1, zfNat 2, finSeqs ZFSet.omega.{u}])
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
          ⟨∅, h0N⟩
          ⟨ec_m, codeSub_mem_H hθM hθReg hωθ (emptyCode_mem (l + 0)) emptyCode_sub,
            (hφe _ (fun i ↦ by
              rcases i with _ | _ | _ | _ | _ | _ | j
              · exact codeSub_mem_H hθM hθReg hωθ (emptyCode_mem (l + 0)) emptyCode_sub
              · exact hEl.1 hωN
              · exact hEl.1 h0N'
              · exact hEl.1 h1N'
              · exact hEl.1 h2N'
              · exact hEl.1 hfsN'
              · exact hEl.1 h0N)
              rfl rfl rfl rfl rfl).mpr rfl⟩
        have hweq : w = ec_m := (hφe _ (fun i ↦ by
          rcases i with _ | _ | _ | _ | _ | _ | j
          · exact hEl.1 hwN
          · exact hEl.1 hωN
          · exact hEl.1 h0N'
          · exact hEl.1 h1N'
          · exact hEl.1 h2N'
          · exact hEl.1 hfsN'
          · exact hEl.1 h0N)
          rfl rfl rfl rfl rfl).mp hwR
        exact hweq ▸ hwN
      let τ_p := check P₀.one ec_m
      have hτp_N : τ_p ∈ N := check_mem_N hθM hθReg hωθ hEl h1_0N hec_N
      have hτp_is : IsName P₀.P τ_p := isName_check P₀.one_mem_P ec_m
      have hp₀P := hG₀_P.subset hp₀G
      refine ⟨p₀, hp₀P, by rw [← hG₀_eq.1]; exact (roElem_mem_roFilter_iff P₀ hG₀_P hp₀P).mpr hp₀G,
        τ_p, hτp_N, hτp_is, roName_mem P₀ ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτp_N)).1,
        isName_roName P₀ hτp_is, fun G₀' hG₀' hp₀G' ↦ ?_⟩
      obtain ⟨hGp', hEq'⟩ := roPreFilter_generic hG₀'
      have hval_e : val G₀' (roName P₀ τ_p) = emptyCode (M.extend R₀ hG₀').carrier (l + 0) := by
        rw [val_roName_eq_roPreFilter P₀ hτp_is hG₀', val_check hGp'.one_mem]
        exact emptyCode_eq_of_sub_cd (W := M.carrier) (W' := (M.extend R₀ hG₀').carrier)
          (subset_genericExtension R₀ hG₀'.one_mem) hlm
      refine ⟨hval_e ▸ emptyCode_sub,
        ⟨∅, empty_mem _, hval_e ▸ hasEval_emptyCode cantorRealsIn_mem hlm⟩,
        fun G_lm hG_lm _ G_m hG_m hpr_m _ _ ↦ ?_⟩
      have hGe_m : G_m = G₀' := by
        ext q; constructor
        · intro hq
          have : q ∈ projImage R₀ (roProjGraph (S.emb 0 0)) G_m :=
            ⟨hG_m.subset hq, q, hq, by
              rw [S.apply_roProj_zero 0 (hG_m.subset hq)]; exact R₀.le_refl q (hG_m.subset hq)⟩
          rwa [hpr_m] at this
        · intro hq
          rw [← hpr_m] at hq
          obtain ⟨hqP, w, hw, hle⟩ := hq
          rw [S.apply_roProj_zero 0 (hG_m.subset hw)] at hle; exact hG_m.upward hw hqP hle
      have hnr : roElem P₀ r ∉ G_m := fun hrG ↦ by
        have hr' : r ∈ roPreFilter P₀ G₀' :=
          (roElem_mem_roFilter_iff P₀ hGp' hrP).mp (by rw [hEq'.1, ← hGe_m]; exact hrG)
        have hp₀' : p₀ ∈ roPreFilter P₀ G₀' :=
          (roElem_mem_roFilter_iff P₀ hGp' hp₀P).mp (by rw [hEq'.1]; exact hp₀G')
        obtain ⟨w, hw, hwp, hwr⟩ := hGp'.directed hp₀' hr'
        exact hinc ⟨w, hGp'.subset hw, hwp, hwr⟩
      have hne_ev : ¬ evalCodeOn (M.extend (roPoset (S.iters (l + 0)).poset) hG_lm).carrier
          (l + 0) (val G₀' (roName P₀ τ_p)) (val G_lm (iterZName S (l + 0))) := by
        let W_lm := (M.extend (roPoset (S.iters (l + 0)).poset) hG_lm).carrier
        rw [hval_e]
        have heq_e : emptyCode (M.extend R₀ hG₀').carrier (l + 0) = emptyCode W_lm (l + 0) :=
          (emptyCode_eq_of_sub_cd (W := M.carrier) (W' := (M.extend R₀ hG₀').carrier)
            (subset_genericExtension R₀ hG₀'.one_mem) hlm).symm.trans
            (emptyCode_eq_of_sub_cd (W := M.carrier) (W' := W_lm)
              (subset_genericExtension _ hG_lm.one_mem) hlm)
        rw [heq_e]
        exact fun hm ↦ ZFSet.notMem_empty _
          ((evalCodeOn_iff_of_hasEval (hasEval_emptyCode (V := W_lm) cantorRealsIn_mem hlm)).mp hm)
      exact ⟨fun h ↦ (hne_ev h).elim, fun h ↦ (hnr h).elim⟩
  | succ m' =>
    have hm_pos : 0 < m' + 1 := Nat.succ_pos m'
    have h1_mN : (S.iters (m' + 1)).poset.one ∈ N := iter_one_mem_elem mp (m' + 1)
    have hPmN : (S.iters (m' + 1)).poset.P ∈ N := mp.iterP_mem (m' + 1)
    have hUN_cb := hcb_lN
    have h0_cb : (∅ : ZFSet.{u}) ∉ codeBase (zfNat l) := empty_not_mem_prod_cd
    have h0_V : (∅ : ZFSet.{u}) ∉ ZFSet.prod (finSeqs ZFSet.omega.{u}) α := empty_not_mem_prod_cd
    -- Unpack countable raw tables `rawC`, `rawRk` and countable support `B_r ⊆ P_m.P` in `N`.
    obtain ⟨hrawC_N, hrawC_cnt, hrawC_iff, _, hrawC_ran⟩ :=
      rawTable_mem_N hθM hθReg h1θ hEl hPmN h1_mN h0N hcb_lN (isCountableIn_codeBase_cd l)
        h0_cb hσCN hσC_sub hσC_rcnt hrN hrP
    obtain ⟨hrawRk_N, hrawRk_cnt, hrawRk_iff, _, hrawRk_ran⟩ :=
      rawTable_mem_N hθM hθReg h1θ hEl hPmN h1_mN h0N hVN hVcnt_M
        h0_V hσrkN hσrk_sub hσrk_rcnt hrN hrP
    let rawC := insert (ZFSet.pair ∅ r)
      (ZFSet.sep (fun z ↦ ∃ u ∈ codeBase (zfNat l), ∃ q ∈ (S.iters (m' + 1)).poset.P,
        z = ZFSet.pair u q ∧ ZFSet.pair (check (S.iters (m' + 1)).poset.one u) q ∈ σ_C)
        (ZFSet.prod (codeBase (zfNat l)) (S.iters (m' + 1)).poset.P))
    let rawRk := insert (ZFSet.pair ∅ r)
      (ZFSet.sep (fun z ↦ ∃ u ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) α,
        ∃ q ∈ (S.iters (m' + 1)).poset.P,
        z = ZFSet.pair u q ∧ ZFSet.pair (check (S.iters (m' + 1)).poset.one u) q ∈ σ_rk)
        (ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega.{u}) α) (S.iters (m' + 1)).poset.P))
    let B_r := {r} ∪ (ran rawC ∪ ran rawRk)
    have hσC_m := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hσCN)).1
    have hσrk_m := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hσrkN)).1
    have hrawC_m := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hrawC_N)).1
    have hrawRk_m := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hrawRk_N)).1
    have hrm := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hrN)).1
    have hB_N : B_r ∈ N :=
      mem_elem_union_N hθM hθReg hωθ hEl h0N (mem_elem_singleton_N hθM hθReg hωθ hEl h0N hrN)
        (mem_elem_union_N hθM hθReg hωθ hEl h0N
          (mem_elem_ran_N hθM hθReg hωθ hEl h0N hrawC_N)
          (mem_elem_ran_N hθM hθReg hωθ hEl h0N hrawRk_N))
    have hB_sub : B_r ⊆ (S.iters (0 + (m' + 1))).poset.P := fun q hq ↦ by
      have hq' : q ∈ (S.iters (m' + 1)).poset.P := by
        rcases ZFSet.mem_union.mp hq with h1 | h2
        · exact (ZFSet.mem_singleton.mp h1) ▸ hrP
        · rcases ZFSet.mem_union.mp h2 with hC | hRk
          · rcases ZFSet.mem_insert_iff.mp (hrawC_ran hC) with rfl | hσ
            · exact hrP
            · obtain ⟨x, hx⟩ := mem_ran.mp hσ
              exact (ZFSet.pair_mem_prod.mp (hσC_sub hx)).2
          · rcases ZFSet.mem_insert_iff.mp (hrawRk_ran hRk) with rfl | hσ
            · exact hrP
            · obtain ⟨x, hx⟩ := mem_ran.mp hσ
              exact (ZFSet.pair_mem_prod.mp (hσrk_sub hx)).2
      simpa only [Nat.zero_add] using hq'
    have hB_cnt : IsCountableIn M.carrier B_r := by
      have hrC_c : IsCountableIn M.carrier (ran rawC) :=
        isCountableIn_of_subset (ran_mem hrawC_m) (insert_mem hrm (ran_mem hσC_m)) hrawC_ran
          (isCountableIn_insert_cd hrm (ran_mem hσC_m) hσC_rcnt)
      have hrRk_c : IsCountableIn M.carrier (ran rawRk) :=
        isCountableIn_of_subset (ran_mem hrawRk_m) (insert_mem hrm (ran_mem hσrk_m)) hrawRk_ran
          (isCountableIn_insert_cd hrm (ran_mem hσrk_m) hσrk_rcnt)
      exact isCountableIn_union (singleton_mem hrm)
        (union_mem (ran_mem hrawC_m) (ran_mem hrawRk_m))
        (isCountableIn_singleton hrm)
        (isCountableIn_union (ran_mem hrawC_m) (ran_mem hrawRk_m) hrC_c hrRk_c)
    have hr_in_B : r ∈ B_r := ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl))
    obtain ⟨e_rawC, heRC_N, heRC_f, heRC_surj⟩ :=
      exists_omega_surj_in_N_br hθM hθReg hωθ hEl h0N hrawC_N hrawC_cnt
        ⟨ZFSet.pair ∅ r, ZFSet.mem_insert _ _⟩
    obtain ⟨e_rawRk, heRrk_N, heRrk_f, heRrk_surj⟩ :=
      exists_omega_surj_in_N_br hθM hθReg hωθ hEl h0N hrawRk_N hrawRk_cnt
        ⟨ZFSet.pair ∅ r, ZFSet.mem_insert _ _⟩
    -- Read `B_r` uniformly over ALL `M`-generics `G₀'` on `P₀`!
    obtain ⟨G_name, hGn_N, hGn_is, hGn_all⟩ :=
      read_countable_set_name_all mp R h1_0N h0N hm_pos (hEmb0N (m' + 1)) hB_N hB_sub hB_cnt
    have hGn_m := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hGn_N)).1
    have hG_ev0 : ∀ q ∈ B_r,
        let Cq := ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ val G₀_P G_name) (codeBase (zfNat (m' + 1)))
        Cq ∈ W₀ ∧ ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (m' + 1)) Cq A :=
      fun q hq ↦ by
        obtain ⟨h1, h2, _⟩ := hGn_all G₀_P hG₀_P q hq
        exact ⟨by simpa only [Nat.zero_add] using h1, by simpa only [Nat.zero_add] using h2⟩
    -- Build `R_C`, `R_rk`, `F`, `code_all`, `C_r_cond`, `code_r` inside `N₀`.
    have hBN₀ : B_r ∈ N₀ := hsub_N_N0 _ hB_N
    have heRCN₀ : e_rawC ∈ N₀ := hsub_N_N0 _ heRC_N
    have heRrkN₀ : e_rawRk ∈ N₀ := hsub_N_N0 _ heRrk_N
    have hGv_N₀ : val G₀_P G_name ∈ N₀ :=
      (mem_genericSubmodel_iff P₀ hG₀_P.one_mem).mpr ⟨G_name, hGn_N, hGn_is, rfl⟩
    let R_C := readMemTable W₀ l (m' + 1) B_r (val G₀_P G_name) e_rawC
      (ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l)))
    let R_rk := readMemTable W₀ l (m' + 1) B_r (val G₀_P G_name) e_rawRk
      (ZFSet.prod (finSeqs ZFSet.omega.{u}) α)
    have hRC_N₀ : R_C ∈ N₀ :=
      readMemTable_mem_N0 (W₀ := W₀_ctm) hθW₀ hθReg₀ hωθ₀ hEl₀ h0N₀ hωN₀ hlm
        hBN₀ hGv_N₀ heRCN₀ hUN₀ hUcnt_W₀
        (fun k hk ↦ ⟨pair_apply_mem (isFunction_of_isFunc heRC_f)
            (mem_dom.mpr (let ⟨y, hy, _⟩ := heRC_f.2 k hk; ⟨y, hy⟩)),
          fun v hv ↦ apply_eq_of_mem (isFunction_of_isFunc heRC_f) hv |>.symm⟩)
        hG_ev0
    have hRrk_N₀ : R_rk ∈ N₀ :=
      readMemTable_mem_N0 (W₀ := W₀_ctm) hθW₀ hθReg₀ hωθ₀ hEl₀ h0N₀ hωN₀ hlm
        hBN₀ hGv_N₀ heRrkN₀ hVN₀ hVcnt_W₀
        (fun k hk ↦ ⟨pair_apply_mem (isFunction_of_isFunc heRrk_f)
            (mem_dom.mpr (let ⟨y, hy, _⟩ := heRrk_f.2 k hk; ⟨y, hy⟩)),
          fun v hv ↦ apply_eq_of_mem (isFunction_of_isFunc heRrk_f) hv |>.symm⟩)
        hG_ev0
    have hBm_W₀ := hMW₀ ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hB_N)).1
    have hGm_W₀ : val G₀_P G_name ∈ W₀ := (Name.mk hGn_m hGn_is).value hG₀_P
    have heRCm_W₀ := hMW₀ ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heRC_N)).1
    have heRrkm_W₀ := hMW₀ ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heRrk_N)).1
    obtain ⟨hRC_m, hRC_f, hRC_app, hRC_ev0, _⟩ := readMemTable_mem_and_eval hlm
      hBm_W₀ hGm_W₀ heRCm_W₀ ((mem_heredCardLtIn hθW₀ hθReg₀.1).mp (hEl₀.1 hUN₀)).1 hG_ev0
    obtain ⟨hRrk_m, hRrk_f, hRrk_app, hRrk_ev0, _⟩ := readMemTable_mem_and_eval hlm
      hBm_W₀ hGm_W₀ heRrkm_W₀ ((mem_heredCardLtIn hθW₀ hθReg₀.1).mp (hEl₀.1 hVN₀)).1 hG_ev0
    obtain ⟨F, hF_N₀, hF_tab, hF_ev0⟩ := borelRecTable_mem_N0 (W₀ := W₀_ctm)
      hθW₀ hθReg₀ hωθ₀ hEl₀ h0N₀ hωN₀ hlm hαN₀ heαN₀ helN₀ hRC_N₀ hRrk_N₀
      hαo hαcnt_W₀ heα_f hel_f hRC_f hRrk_f
      (fun s hs y hy ↦ hRC_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩))
      (fun s hs k hk ha ↦ hRrk_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, ha⟩))
    let caf := codeAllFromF W₀ (l := l) (m := m' + 1) e_α R_rk F
    have hcaf_N₀ : caf ∈ N₀ :=
      mem_elem_codeAllFromF_N0 hθW₀ hθReg₀ hωθ₀ hEl₀ h0N₀ hωN₀ hαN₀ heαN₀ hRrk_N₀ hF_N₀
        heα_f hRrk_f hF_tab.1
    let C_r0 := ZFSet.sep (fun w ↦ ZFSet.pair r w ∈ val G₀_P G_name) (codeBase (zfNat (m' + 1)))
    let C_rp := padLeftCode l (m' + 1) C_r0
    let code_r := pairInterCode W₀ (l + (m' + 1)) C_rp caf
    have hCr0_m : C_r0 ∈ W₀ := (hG_ev0 r hr_in_B).1
    have hCrp_m : C_rp ∈ W₀ := padLeftCode_mem hCr0_m
    have hcaf_m := codeAllFromF_mem heα_f hRrk_f hF_tab.1
      (hMW₀ ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heαN)).1) hRrk_m
      ((mem_heredCardLtIn hθW₀ hθReg₀.1).mp (hEl₀.1 hF_N₀)).1
    have hcr_m : code_r ∈ W₀ := pairInterCode_mem hCrp_m hcaf_m
    have hcr_N₀ : code_r ∈ N₀ := by
      have hcb_mN₀ : codeBase.{u} (zfNat (m' + 1)) ∈ N₀ :=
        (codeConsts_mem_N0 hθW₀ hθReg₀ hωθ₀ hEl₀ h0N₀ hωN₀ l (m' + 1)).2.2.2.2.2.2.2.2.2.2
      have hCr0_N₀ : C_r0 ∈ N₀ := by
        have hH₀ := heredCardLtIn_isTransitive hθW₀ hθReg₀.1
        have hrN₀ : r ∈ N₀ := hsub_N_N0 r hrN
        have hR : HThetaFormula W₀ θ fun ρ ↦
            ∀ w ∈ heredCardLtIn W₀ θ, w ∈ ρ 0 ↔ w ∈ ρ 1 ∧ ZFSet.pair (ρ 2) w ∈ ρ 3 := by
          htheta_auto
        have hCr0_H := codeSub_mem_H hθW₀ hθReg₀ hωθ₀ hCr0_m ZFSet.sep_subset
        obtain ⟨w, hwN, hw⟩ := elem_witness_of_HTheta hθW₀ hθReg₀ hωθ₀ hEl₀ hR
          (l := [codeBase (zfNat (m' + 1)), r, val G₀_P G_name])
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with rfl | rfl | rfl <;> assumption)
          ⟨∅, h0N₀⟩
          ⟨C_r0, hCr0_H, fun x _ ↦ by
            simp [envCons_zero, envCons_succ, C_r0, ZFSet.mem_sep]⟩
        exact (ZFSet.ext fun x ↦ by
          by_cases hx : x ∈ heredCardLtIn W₀ θ
          · simpa [envCons_zero, envCons_succ, envOfList, C_r0, ZFSet.mem_sep] using hw x hx
          · exact ⟨fun h' ↦ (hx (hH₀ _ (hEl₀.1 hwN) h')).elim,
              fun h' ↦ (hx (hH₀ _ hCr0_H h')).elim⟩ : w = C_r0) ▸ hwN
      obtain ⟨h0N', h1N', h2N', hfsN', hlN', hmN', hcllN', hclmN', hshN', hcbnN', hcbmN'⟩ :=
        codeConsts_mem_N0 hθW₀ hθReg₀ hωθ₀ hEl₀ h0N₀ hωN₀ l (m' + 1)
      have hCrp_N₀ : C_rp ∈ N₀ := by
        obtain ⟨φp, hφp⟩ := ht_isPadLeftCode_iff hθW₀ hθReg₀ hωθ₀ l (m' + 1)
          0 12 1 2 3 4 5 7 9 10
        let l_p : List ZFSet.{u} :=
          [ZFSet.omega.{u}, zfNat 0, zfNat 1, zfNat 2, finSeqs ZFSet.omega.{u},
           zfNat l, zfNat (m' + 1), codeLabel (zfNat l), codeLabel (zfNat (m' + 1)),
           shiftIdxMap l (m' + 1), codeBase (zfNat (l + (m' + 1))), C_r0]
        have hlp_N : ∀ x ∈ l_p, x ∈ N₀ := fun x hx ↦ by
          simp only [l_p, List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
            assumption
        have hR : HThetaFormula W₀ θ fun ρ ↦ Realize { x | x ∈ heredCardLtIn W₀ θ } φp ρ :=
          ⟨φp, fun _ _ ↦ Iff.rfl⟩
        have hCrp_H := codeSub_mem_H hθW₀ hθReg₀ hωθ₀ hCrp_m (fun _ hw ↦ (ZFSet.mem_sep.mp hw).1)
        obtain ⟨w, hwN, hwR⟩ := elem_witness_of_HTheta hθW₀ hθReg₀ hωθ₀ hEl₀ hR hlp_N
          ⟨∅, h0N₀⟩
          ⟨C_rp, hCrp_H, (hφp _ (fun i ↦ by
            cases i with
            | zero => exact hCrp_H
            | succ j => exact hEl₀.1 (Tools.envOfList_mem_N h0N₀ hlp_N j))
            rfl rfl rfl rfl rfl rfl rfl rfl
            (by simpa [envCons_zero, envCons_succ, envOfList, l_p]
              using ZFSet.sep_subset)).mpr rfl⟩
        have hweq : w = C_rp := (hφp _ (fun i ↦ by
          cases i with
          | zero => exact hEl₀.1 hwN
          | succ j => exact hEl₀.1 (Tools.envOfList_mem_N h0N₀ hlp_N j))
          rfl rfl rfl rfl rfl rfl rfl rfl
          (by simpa [envCons_zero, envCons_succ, envOfList, l_p]
            using ZFSet.sep_subset)).mp hwR
        exact by rw [← hweq]; exact hwN
      have hlp_N' : ∀ x ∈ ([ZFSet.omega.{u}, zfNat 0, zfNat 1, finSeqs ZFSet.omega.{u},
          C_rp, caf] : List ZFSet.{u}), x ∈ N₀ := fun x hx ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
      obtain ⟨φpi', hφpi'⟩ := ht_isPairInterCode_iff hθW₀ hθReg₀ hωθ₀ (l + (m' + 1)) 0 5 6 1 2 3 4
      have hR : HThetaFormula W₀ θ fun ρ ↦ Realize { x | x ∈ heredCardLtIn W₀ θ } φpi' ρ :=
        ⟨φpi', fun _ _ ↦ Iff.rfl⟩
      have hcr_H := codeSub_mem_H hθW₀ hθReg₀ hωθ₀ hcr_m pairInterCode_sub
      obtain ⟨w, hwN, hwR⟩ := elem_witness_of_HTheta hθW₀ hθReg₀ hωθ₀ hEl₀ hR
        (l := [ZFSet.omega.{u}, zfNat 0, zfNat 1, finSeqs ZFSet.omega.{u}, C_rp, caf])
        hlp_N' ⟨∅, h0N₀⟩
        ⟨code_r, hcr_H, (hφpi' _ (fun i ↦ by
          cases i with
          | zero => exact hcr_H
          | succ j => exact hEl₀.1 (Tools.envOfList_mem_N h0N₀ hlp_N' j))
          rfl rfl rfl rfl
          (by intro x hx
              have hx' : x ∈ C_rp := by simpa [envCons_zero, envCons_succ, envOfList] using hx
              exact (ZFSet.mem_sep.mp hx').1)
          (by intro x hx
              have hx' : x ∈ caf := by simpa [envCons_zero, envCons_succ, envOfList] using hx
              exact unionCode_sub_cd hx')).mpr rfl⟩
      have hweq : w = code_r := (hφpi' _ (fun i ↦ by
        cases i with
        | zero => exact hEl₀.1 hwN
        | succ j => exact hEl₀.1 (Tools.envOfList_mem_N h0N₀ hlp_N' j))
        rfl rfl rfl rfl
        (by intro x hx
            have hx' : x ∈ C_rp := by simpa [envCons_zero, envCons_succ, envOfList] using hx
            exact (ZFSet.mem_sep.mp hx').1)
        (by intro x hx
            have hx' : x ∈ caf := by simpa [envCons_zero, envCons_succ, envOfList] using hx
            exact unionCode_sub_cd hx')).mp hwR
      exact by rw [← hweq]; exact hwN
    obtain ⟨τ_p, hτp_N, hτp_is, hτp_eq⟩ := (mem_genericSubmodel_iff P₀ hG₀_P.one_mem).mp hcr_N₀
    -- Build the uniform `ZFFormula` asserting `∃ R_C, R_rk, F, caf, C_r0, C_rp` realizing `code_r`.
    let c_u : CodeHIdx := ⟨0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11⟩
    -- After 6 binders: 0=C_rp, 1=C_r0, 2=caf, 3=F, 4=R_rk, 5=R_C.
    -- Parameters (shifted +6):
    -- 6=ω, 7=0, 8=1, 9=2, 10=fs, 11=l, 12=m'+1, 13=cll, 14=clm, 15=sh, 16=cbn, 17=cbm,
    -- 18=τ_p, 19=B_r, 20=G_name, 21=e_rawC, 22=e_rawRk, 23=r, 24=α, 25=e_α, 26=e_lbl,
    -- 27=U, 28=V, 29=dom.
    let c6 := c_u.shift 6
    obtain ⟨φRC, hφRC⟩ := unif_isReadMemTable hlm c6 5 19 20 21 27
    obtain ⟨φRrk, hφRrk⟩ := unif_isReadMemTable hlm c6 4 19 20 22 28
    obtain ⟨φF, hφF⟩ := unif_isBorelRecTable hlm c6 3 24 25 26 5 4 29
    obtain ⟨φca, hφca⟩ := unif_isCodeAllFromF (l := l) (m := m' + 1) c6 2 25 4 3 24
    obtain ⟨φsep, hφsep⟩ := (Unif.all ((Unif.mem 0 2).iff
      ((Unif.mem 0 18).and (Unif.pairMem 24 0 21))))
    obtain ⟨φpad, hφpad⟩ := unif_isPadLeftCode l (m' + 1) 0 1 c6
    obtain ⟨φpi, hφpi⟩ := unif_isPairInterCode (l + (m' + 1)) 18 0 2 6 7 8 10
    let φ_all : ZFFormula :=
      .ex (.ex (.ex (.ex (.ex (.ex
        (.and φRC (.and φRrk (.and φF (.and φca (.and φsep (.and φpad φpi)))))))))))
    let ρ_n : ℕ → ZFSet.{u} := envOfList
      [check P₀.one ZFSet.omega.{u}, check P₀.one (zfNat 0), check P₀.one (zfNat 1),
       check P₀.one (zfNat 2), check P₀.one (finSeqs ZFSet.omega.{u}),
       check P₀.one (zfNat l), check P₀.one (zfNat (m' + 1)),
       check P₀.one (codeLabel (zfNat l)), check P₀.one (codeLabel (zfNat (m' + 1))),
       check P₀.one (shiftIdxMap l (m' + 1)), check P₀.one (codeBase (zfNat (l + (m' + 1)))),
       check P₀.one (codeBase (zfNat (m' + 1))),
       τ_p, check P₀.one B_r, G_name, check P₀.one e_rawC, check P₀.one e_rawRk,
       check P₀.one r, check P₀.one α, check P₀.one e_α, check P₀.one e_lbl,
       check P₀.one (ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l))),
       check P₀.one (ZFSet.prod (finSeqs ZFSet.omega.{u}) α),
       check P₀.one (ZFSet.prod α (finSeqs ZFSet.omega.{u}))]
    have hρ_M : ∀ i, ρ_n i ∈ M.carrier := fun i ↦ by
      rcases i with _ | j; · exact check_mem P₀.one_mem omega_mem
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
      rcases j with _ | j; · exact check_mem P₀.one_mem (finSeqs_mem_of_mem omega_mem)
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega (m' + 1)))
      rcases j with _ | j; · exact check_mem P₀.one_mem (codeLabel_mem_as M.carrier l)
      rcases j with _ | j; · exact check_mem P₀.one_mem (codeLabel_mem_as M.carrier (m' + 1))
      rcases j with _ | j; · exact check_mem P₀.one_mem (shiftIdxMap_mem (M := M) l (m' + 1))
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (l + (m' + 1)))))
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (m' + 1))))
      rcases j with _ | j; · exact ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτp_N)).1
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hB_N)).1
      rcases j with _ | j; · exact hGn_m
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heRC_N)).1
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heRrk_N)).1
      rcases j with _ | j; · exact check_mem P₀.one_mem hrm
      rcases j with _ | j; · exact check_mem P₀.one_mem hα_m
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heαN)).1
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 helN)).1
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          (prod_mem (finSeqs_mem_of_mem omega_mem) (codeLabel_mem_as M.carrier l))
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          (prod_mem (finSeqs_mem_of_mem omega_mem) hα_m)
      rcases j with _ | j
      · exact check_mem P₀.one_mem
          (prod_mem hα_m (finSeqs_mem_of_mem omega_mem))
      exact empty_mem M.carrier
    have hρ_N : ∀ i, IsName P₀.P (ρ_n i) := fun i ↦ by
      rcases i with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact hτp_is
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact hGn_is
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      rcases j with _ | j; · exact isName_check P₀.one_mem_P _
      exact isName_empty P₀.P
    have hρ_W : ∀ (G' : Set ZFSet.{u}) (hG' : IsGeneric P₀ G') i,
        (val G' ∘ ρ_n) i ∈ (M.extend P₀ hG').carrier := fun G' hG' i ↦
      (Name.mk (hρ_M i) (hρ_N i)).value hG'
    have hρ_val : ∀ (G' : Set ZFSet.{u}) (hG' : IsGeneric P₀ G')
        (x0 x1 x2 x3 x4 x5 : ZFSet.{u}),
        let σ := envCons x0 (envCons x1 (envCons x2 (envCons x3 (envCons x4 (envCons x5
          (val G' ∘ ρ_n))))))
        σ 0 = x0 ∧ σ 1 = x1 ∧ σ 2 = x2 ∧ σ 3 = x3 ∧ σ 4 = x4 ∧ σ 5 = x5 ∧
        σ 6 = ZFSet.omega.{u} ∧ σ 7 = zfNat 0 ∧ σ 8 = zfNat 1 ∧ σ 9 = zfNat 2 ∧
        σ 10 = finSeqs ZFSet.omega.{u} ∧ σ 11 = zfNat l ∧ σ 12 = zfNat (m' + 1) ∧
        σ 13 = codeLabel (zfNat l) ∧ σ 14 = codeLabel (zfNat (m' + 1)) ∧
        σ 15 = shiftIdxMap l (m' + 1) ∧ σ 16 = codeBase (zfNat (l + (m' + 1))) ∧
        σ 17 = codeBase (zfNat (m' + 1)) ∧
        σ 18 = val G' τ_p ∧ σ 19 = B_r ∧ σ 20 = val G' G_name ∧
        σ 21 = e_rawC ∧ σ 22 = e_rawRk ∧ σ 23 = r ∧ σ 24 = α ∧
        σ 25 = e_α ∧ σ 26 = e_lbl ∧
        σ 27 = ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l)) ∧
        σ 28 = ZFSet.prod (finSeqs ZFSet.omega.{u}) α ∧
        σ 29 = ZFSet.prod α (finSeqs ZFSet.omega.{u}) := fun G' hG' _ _ _ _ _ _ ↦ by
      refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        rfl, ?_, rfl, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
        exact val_check hG'.one_mem _
    have hc6_v : ∀ (G' : Set ZFSet.{u}) (hG' : IsGeneric P₀ G')
        (x0 x1 x2 x3 x4 x5 : ZFSet.{u}),
        c6.Valid l (m' + 1)
          (envCons x0 (envCons x1 (envCons x2 (envCons x3 (envCons x4 (envCons x5
            (val G' ∘ ρ_n))))))) := fun G' hG' x0 x1 x2 x3 x4 x5 ↦ by
      obtain ⟨_, _, _, _, _, _, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, _⟩ :=
        hρ_val G' hG' x0 x1 x2 x3 x4 x5
      exact ⟨h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17⟩
    have hreal₀ : Realize W₀ φ_all (val G₀_P ∘ ρ_n) := by
      simp only [φ_all, realize_ex, realize_and]
      have hF_m := ((mem_heredCardLtIn hθW₀ hθReg₀.1).mp (hEl₀.1 hF_N₀)).1
      have hσW : ∀ i, envCons C_rp (envCons C_r0 (envCons caf (envCons F
          (envCons R_rk (envCons R_C (val G₀_P ∘ ρ_n)))))) i ∈ W₀ := fun i ↦ by
        rcases i with _ | _ | _ | _ | _ | _ | j
        · exact hCrp_m
        · exact hCr0_m
        · exact hcaf_m
        · exact hF_m
        · exact hRrk_m
        · exact hRC_m
        · exact hρ_W G₀_P hG₀_P j
      have hcv := hc6_v G₀_P hG₀_P C_rp C_r0 caf F R_rk R_C
      obtain ⟨h0e, h1e, h2e, h3e, h4e, h5e, h6e, h7e, h8e, _, h10e, _, _, _, _, _, _, h17e,
        h18e, h19e, h20e, h21e, h22e, h23e, h24e, h25e, h26e, h27e, h28e, h29e⟩ :=
        hρ_val G₀_P hG₀_P C_rp C_r0 caf F R_rk R_C
      have hre_C : ∀ u ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l)),
          readMemEntry W₀ l (m' + 1) B_r (val G₀_P G_name) e_rawC u ∈ W₀ := fun u hu ↦ by
        rw [← hRC_app u hu]; exact (hRC_ev0 u hu).1
      have hre_Rk : ∀ u ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) α,
          readMemEntry W₀ l (m' + 1) B_r (val G₀_P G_name) e_rawRk u ∈ W₀ := fun u hu ↦ by
        rw [← hRrk_app u hu]; exact (hRrk_ev0 u hu).1
      exact ⟨R_C, hRC_m, R_rk, hRrk_m, F, hF_m, caf, hcaf_m, C_r0, hCr0_m, C_rp, hCrp_m,
        (hφRC W₀ _ hσW hcv
          (by rw [h21e]; exact fun k hk ↦
            ⟨pair_apply_mem (isFunction_of_isFunc heRC_f)
                (mem_dom.mpr (let ⟨y, hy, _⟩ := heRC_f.2 k hk; ⟨y, hy⟩)),
              fun v hv ↦ (apply_eq_of_mem (isFunction_of_isFunc heRC_f) hv).symm⟩)
          (by rw [h19e, h20e]; exact fun q hq ↦ (hG_ev0 q hq).1)
          (by rw [h19e, h20e, h21e, h27e]; exact hre_C)).mpr
          (by rw [h5e, h19e, h20e, h21e, h27e]),
        (hφRrk W₀ _ hσW hcv
          (by rw [h22e]; exact fun k hk ↦
            ⟨pair_apply_mem (isFunction_of_isFunc heRrk_f)
                (mem_dom.mpr (let ⟨y, hy, _⟩ := heRrk_f.2 k hk; ⟨y, hy⟩)),
              fun v hv ↦ (apply_eq_of_mem (isFunction_of_isFunc heRrk_f) hv).symm⟩)
          (by rw [h19e, h20e]; exact fun q hq ↦ (hG_ev0 q hq).1)
          (by rw [h19e, h20e, h22e, h28e]; exact hre_Rk)).mpr
          (by rw [h4e, h19e, h20e, h22e, h28e]),
        (hφF W₀ _ hσW hcv (h24e ▸ hαo) (by rw [h24e, h29e]) (by rw [h24e, h25e]; exact heα_f)
          (by rw [h26e]; exact hel_f) (by rw [h5e]; exact hRC_f)
          (by rw [h4e, h24e]; exact hRrk_f)).mpr
          (by
            rw [h3e, h4e, h5e, h24e, h25e, h26e]
            exact ⟨hF_tab, fun γ hγ s hs ↦ by
              have hy0 : zfNat.{u} 0 ∈ codeLabel (zfNat l) := h0cl
              have hy1 : zfNat.{u} 1 ∈ codeLabel (zfNat l) :=
                ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
              have hsm : s ∈ W₀ := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs
              have hγm : γ ∈ W₀ := TransitiveModel.trans (hMW₀ hα_m) hγ
              refine ⟨(hasEval_leafStepCode hlm (hMW₀ ((mem_heredCardLtIn hθM hθReg.1).mp
                  (hEl.1 helN)).1) hRC_m hsm
                  (fun y hy ↦ hRC_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩))
                  (fun _ hk ↦ apply_mem_codomain hel_f hk)).1,
                (hasEval_negStepCode hlm (hMW₀ ((mem_heredCardLtIn hθM hθReg.1).mp
                  (hEl.1 heαN)).1) hRC_m hRrk_m hF_m hγm hsm
                  (hRC_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy0⟩))
                  (fun k hk _ ↦ hRrk_ev0 _ (ZFSet.pair_mem_prod.mpr
                    ⟨snocSeq_mem_finSeqs hs (zfNat_mem_omega 0), apply_mem_codomain heα_f hk⟩))
                  (fun _ _ haγ ↦ hF_ev0 _ (hαo.isTransitive _ hγ haγ) _
                    (snocSeq_mem_finSeqs hs (zfNat_mem_omega 0)))).1,
                (hasEval_unStepCode hlm (hMW₀ ((mem_heredCardLtIn hθM hθReg.1).mp
                  (hEl.1 heαN)).1) hRC_m hRrk_m hF_m hγm hsm
                  (hRC_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy1⟩))
                  (fun k hk j hj _ ↦ hRrk_ev0 _ (ZFSet.pair_mem_prod.mpr
                    ⟨snocSeq_mem_finSeqs hs hk, apply_mem_codomain heα_f hj⟩))
                  (fun k hk _ _ haγ ↦ hF_ev0 _ (hαo.isTransitive _ hγ haγ) _
                    (snocSeq_mem_finSeqs hs hk))).1⟩⟩),
        (hφca W₀ _ hσW hcv (by rw [h24e, h25e]; exact heα_f)
          (by rw [h4e, h24e]; exact hRrk_f) (by rw [h3e, h24e]; exact hF_tab.1)).mpr
          (by rw [h2e, h3e, h4e, h25e]),
        (hφsep W₀ _ hσW).mpr (by
          intro w _
          have e1 : envCons w (envCons C_rp (envCons C_r0 (envCons caf (envCons F
              (envCons R_rk (envCons R_C (val G₀_P ∘ ρ_n))))))) 2 = C_r0 := h1e
          have e17 : envCons w (envCons C_rp (envCons C_r0 (envCons caf (envCons F
              (envCons R_rk (envCons R_C (val G₀_P ∘ ρ_n))))))) 18 =
                codeBase (zfNat (m' + 1)) := h17e
          have e20 : envCons w (envCons C_rp (envCons C_r0 (envCons caf (envCons F
              (envCons R_rk (envCons R_C (val G₀_P ∘ ρ_n))))))) 21 =
                val G₀_P G_name := h20e
          have e23 : envCons w (envCons C_rp (envCons C_r0 (envCons caf (envCons F
              (envCons R_rk (envCons R_C (val G₀_P ∘ ρ_n))))))) 24 = r := h23e
          rw [e1, e17, e20, e23, ZFSet.mem_sep]),
        (hφpad W₀ _ hσW hcv (by rw [h1e]; exact ZFSet.sep_subset)).mpr (by rw [h0e, h1e]),
        (hφpi W₀ _ hσW h6e h7e h8e h10e
          (by rw [h0e]; exact fun _ hw ↦ (ZFSet.mem_sep.mp hw).1)
          (by rw [h2e]; exact unionCode_sub_cd)).mpr
          (by rw [h0e, h2e, h18e]; exact hτp_eq)⟩
    obtain ⟨p₀, hp₀G, hf₀⟩ := (truth_lemma hG₀_P φ_all hρ_M hρ_N).mp hreal₀
    have hp₀P := hG₀_P.subset hp₀G
    have hσp_m : roName P₀ τ_p ∈ M.carrier :=
      roName_mem P₀ ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτp_N)).1
    have hσp_is : IsName R₀.P (roName P₀ τ_p) := isName_roName P₀ hτp_is
    refine ⟨p₀, hp₀P, by rw [← hG₀_eq.1]; exact (roElem_mem_roFilter_iff P₀ hG₀_P hp₀P).mpr hp₀G,
      τ_p, hτp_N, hτp_is, hσp_m, hσp_is, fun G₀' hG₀' hp₀G' ↦ ?_⟩
    obtain ⟨hGp', hEq'⟩ := roPreFilter_generic hG₀'
    let G₀_P' := roPreFilter P₀ G₀'
    let W₀' := (M.extend P₀ hGp').carrier
    have hMW₀' : M.carrier ⊆ W₀' := subset_genericExtension P₀ hGp'.one_mem
    have hp₀Gp' : p₀ ∈ G₀_P' := (roElem_mem_roFilter_iff P₀ hGp' hp₀P).mp (by rwa [hEq'.1])
    have hreal' : Realize W₀' φ_all (val G₀_P' ∘ ρ_n) :=
      (truth_lemma hGp' φ_all hρ_M hρ_N).mpr ⟨p₀, hp₀Gp', hf₀⟩
    simp only [φ_all, realize_ex, realize_and] at hreal'
    obtain ⟨RC', hRC'm, Rrk', hRrk'm, F', hF'm, caf', hcaf'm, Cr0', hCr0'm, Crp', hCrp'm,
      hRC'f, hRrk'f, hF'f, hcaf'f, hsep'f, hpad'f, hpi'f⟩ := hreal'
    have hσW' : ∀ i, envCons Crp' (envCons Cr0' (envCons caf' (envCons F'
        (envCons Rrk' (envCons RC' (val G₀_P' ∘ ρ_n)))))) i ∈ W₀' := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | j
      · exact hCrp'm
      · exact hCr0'm
      · exact hcaf'm
      · exact hF'm
      · exact hRrk'm
      · exact hRC'm
      · exact hρ_W G₀_P' hGp' j
    have hcv' := hc6_v G₀_P' hGp' Crp' Cr0' caf' F' Rrk' RC'
    have hG_ev' : ∀ q ∈ B_r,
        let Cq := ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ val G₀_P' G_name)
          (codeBase (zfNat (m' + 1)))
        Cq ∈ W₀' ∧ ∃ A ∈ W₀', HasEval W₀' (cantorRealsIn W₀') (zfNat (m' + 1)) Cq A :=
      fun q hq ↦ by
        obtain ⟨h1, h2, _⟩ := hGn_all G₀_P' hGp' q hq
        exact ⟨by simpa only [Nat.zero_add] using h1, by simpa only [Nat.zero_add] using h2⟩
    have hG_rd' : ∀ q ∈ B_r, ∀ G₁, ∀ hG₁ : IsGeneric (S.iters (0 + (m' + 1))).poset G₁,
        (S.emb 0 (m' + 1)).preimage G₁ = G₀_P' →
        (q ∈ G₁ ↔ evalCodeOn (s.middle.extend (S.iters (0 + (m' + 1))).poset hG₁).carrier (m' + 1)
          (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ val G₀_P' G_name) (codeBase (zfNat (m' + 1))))
          (val (roFilter (S.iters (0 + (m' + 1))).poset G₁) (iterZName S (m' + 1)))) :=
      fun q hq G₁ hG₁ hpr ↦ by
        obtain ⟨_, _, h3⟩ := hGn_all G₀_P' hGp' q hq
        simpa only [Nat.zero_add] using h3 G₁ hG₁ hpr
    have hBm' := hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hB_N)).1
    have hGm' : val G₀_P' G_name ∈ W₀' := (Name.mk hGn_m hGn_is).value hGp'
    have heRCm' := hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heRC_N)).1
    have heRrkm' := hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heRrk_N)).1
    have hUm' := hMW₀' (prod_mem (finSeqs_mem_of_mem omega_mem) (codeLabel_mem_as M.carrier l))
    have hVm' := hMW₀' (prod_mem (finSeqs_mem_of_mem omega_mem) hα_m)
    obtain ⟨_, hRC'_fn, hRC'_app, hRC'_ev0, hRC'_snd⟩ :=
      readMemTable_mem_and_eval hlm hBm' hGm' heRCm' hUm' hG_ev'
    obtain ⟨_, hRrk'_fn, hRrk'_app, hRrk'_ev0, hRrk'_snd⟩ :=
      readMemTable_mem_and_eval hlm hBm' hGm' heRrkm' hVm' hG_ev'
    obtain ⟨h0e', h1e', h2e', h3e', h4e', h5e', h6e', h7e', h8e', _, h10e', _, _, _, _, _, _, h17e',
      h18e', h19e', h20e', h21e', h22e', h23e', h24e', h25e', h26e', h27e', h28e', h29e'⟩ :=
      hρ_val G₀_P' hGp' Crp' Cr0' caf' F' Rrk' RC'
    have hRC'_eq : RC' = readMemTable W₀' l (m' + 1) B_r (val G₀_P' G_name) e_rawC
        (ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l))) := by
      have := (hφRC W₀' _ hσW' hcv'
        (by rw [h21e']; exact fun k hk ↦
          ⟨pair_apply_mem (isFunction_of_isFunc heRC_f)
              (mem_dom.mpr (let ⟨y, hy, _⟩ := heRC_f.2 k hk; ⟨y, hy⟩)),
            fun v hv ↦ (apply_eq_of_mem (isFunction_of_isFunc heRC_f) hv).symm⟩)
        (by rw [h19e', h20e']; exact fun q hq ↦ (hG_ev' q hq).1)
        (by rw [h19e', h20e', h21e', h27e']
            intro u hu
            rw [← hRC'_app u hu]
            exact (hRC'_ev0 u hu).1)).mp hRC'f
      rw [h5e', h19e', h20e', h21e', h27e'] at this; exact this
    have hRrk'_eq : Rrk' = readMemTable W₀' l (m' + 1) B_r (val G₀_P' G_name) e_rawRk
        (ZFSet.prod (finSeqs ZFSet.omega.{u}) α) := by
      have := (hφRrk W₀' _ hσW' hcv'
        (by rw [h22e']; exact fun k hk ↦
          ⟨pair_apply_mem (isFunction_of_isFunc heRrk_f)
              (mem_dom.mpr (let ⟨y, hy, _⟩ := heRrk_f.2 k hk; ⟨y, hy⟩)),
            fun v hv ↦ (apply_eq_of_mem (isFunction_of_isFunc heRrk_f) hv).symm⟩)
        (by rw [h19e', h20e']; exact fun q hq ↦ (hG_ev' q hq).1)
        (by rw [h19e', h20e', h22e', h28e']
            intro u hu
            rw [← hRrk'_app u hu]
            exact (hRrk'_ev0 u hu).1)).mp hRrk'f
      rw [h4e', h19e', h20e', h22e', h28e'] at this; exact this
    rw [← hRC'_eq] at hRC'_fn hRC'_app hRC'_ev0 hRC'_snd
    rw [← hRrk'_eq] at hRrk'_fn hRrk'_app hRrk'_ev0 hRrk'_snd
    have hF'_tab : IsBorelRecTable W₀' l (m' + 1) α e_α e_lbl RC' Rrk' F' := by
      have := (hφF W₀' _ hσW' hcv' (h24e' ▸ hαo) (by rw [h24e', h29e'])
        (by rw [h24e', h25e']; exact heα_f) (by rw [h26e']; exact hel_f)
        (by rw [h5e']; exact hRC'_fn) (by rw [h4e', h24e']; exact hRrk'_fn)).mp hF'f
      rw [h3e', h4e', h5e', h24e', h25e', h26e'] at this; exact this.1
    have hcaf'_eq : caf' = codeAllFromF W₀' (l := l) (m := m' + 1) e_α Rrk' F' := by
      have := (hφca W₀' _ hσW' hcv' (by rw [h24e', h25e']; exact heα_f)
        (by rw [h4e', h24e']; exact hRrk'_fn) (by rw [h3e', h24e']; exact hF'_tab.1)).mp hcaf'f
      rw [h2e', h3e', h4e', h25e'] at this; exact this
    have hCr0'_eq : Cr0' = ZFSet.sep (fun w ↦ ZFSet.pair r w ∈ val G₀_P' G_name)
        (codeBase (zfNat (m' + 1))) := ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ W₀'
      · have := (hφsep W₀' _ hσW').mp hsep'f w hw
        have e1 : envCons w (envCons Crp' (envCons Cr0' (envCons caf' (envCons F'
            (envCons Rrk' (envCons RC' (val G₀_P' ∘ ρ_n))))))) 2 = Cr0' := h1e'
        have e17 : envCons w (envCons Crp' (envCons Cr0' (envCons caf' (envCons F'
            (envCons Rrk' (envCons RC' (val G₀_P' ∘ ρ_n))))))) 18 =
              codeBase (zfNat (m' + 1)) := h17e'
        have e20 : envCons w (envCons Crp' (envCons Cr0' (envCons caf' (envCons F'
            (envCons Rrk' (envCons RC' (val G₀_P' ∘ ρ_n))))))) 21 =
              val G₀_P' G_name := h20e'
        have e23 : envCons w (envCons Crp' (envCons Cr0' (envCons caf' (envCons F'
            (envCons Rrk' (envCons RC' (val G₀_P' ∘ ρ_n))))))) 24 = r := h23e'
        rw [e1, e17, e20, e23] at this
        have e0 : envCons w (envCons Crp' (envCons Cr0' (envCons caf' (envCons F'
            (envCons Rrk' (envCons RC' (val G₀_P' ∘ ρ_n))))))) 0 = w := rfl
        rw [e0] at this
        rw [ZFSet.mem_sep]; exact this
      · exact ⟨fun h' ↦ (hw (TransitiveModel.trans hCr0'm h')).elim,
          fun h' ↦ (hw (TransitiveModel.trans (codeBase_mem
            (TransitiveModel.trans omega_mem (zfNat_mem_omega (m' + 1))))
            (ZFSet.mem_sep.mp h').1)).elim⟩
    have hCrp'_eq : Crp' = padLeftCode l (m' + 1) Cr0' := by
      have := (hφpad W₀' _ hσW' hcv' (by rw [h1e', hCr0'_eq]; exact ZFSet.sep_subset)).mp hpad'f
      rw [h0e', h1e'] at this; exact this
    have hval_eq : val G₀_P' τ_p = pairInterCode W₀' (l + (m' + 1)) Crp' caf' := by
      have := (hφpi W₀' _ hσW' h6e' h7e' h8e' h10e'
        (by rw [h0e', hCrp'_eq]; exact fun _ hw ↦ (ZFSet.mem_sep.mp hw).1)
        (by rw [h2e', hcaf'_eq]; exact unionCode_sub_cd)).mp hpi'f
      rw [h0e', h2e', h18e'] at this; exact this
    have hval_ro : val G₀' (roName P₀ τ_p) = pairInterCode W₀' (l + (m' + 1)) Crp' caf' :=
      (val_roName_eq_roPreFilter P₀ hτp_is hG₀').trans hval_eq
    have hF'_ev : ∀ γ ∈ α, ∀ s ∈ finSeqs ZFSet.omega.{u},
        apply F' (ZFSet.pair γ s) ∈ W₀' ∧
        ∃ A ∈ W₀', HasEval W₀' (cantorRealsIn W₀') (zfNat (l + (m' + 1)))
          (apply F' (ZFSet.pair γ s)) A := by
      obtain ⟨F_ex, -, hFex_t, hFex_ev⟩ := exists_borelRecTable (W := W₀') hlm
        (hMW₀' hα_m) hαo (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heαN)).1)
        (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 helN)).1) hRC'm hRrk'm
        (fun _ hk ↦ apply_mem_codomain heα_f hk) (fun _ hk ↦ apply_mem_codomain hel_f hk)
        (fun s hs y hy ↦ hRC'_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩))
        (fun s hs k hk ha ↦ hRrk'_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, ha⟩))
      exact fun γ hγ s hs ↦ by
        rw [borelRecTable_eq_of_sub hαo hαo hF'_tab hFex_t γ hγ hγ s hs]
        exact hFex_ev γ hγ s hs
    have hca_ev_W0' := codeAllFromF_hasEval_and_iff (fun _ h ↦ h)
      heα_f hRrk'_fn hF'_tab.1
      (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heαN)).1) hRrk'm hF'm
      (fun j hj ↦ (hRrk'_ev0 _ (ZFSet.pair_mem_prod.mpr
        ⟨empty_mem_finSeqs_cr_cr, apply_mem_codomain heα_f hj⟩)).2)
      (fun j hj ↦ (hF'_ev _ (apply_mem_codomain heα_f hj) _ empty_mem_finSeqs_cr_cr).2)
    obtain ⟨A_r0, hAr0_m, hAr0_ev⟩ := (hG_ev' r hr_in_B).2
    obtain ⟨A_rp, hArp_m, hArp_ev, hArp_iff⟩ :=
      hasEval_padLeftCode (hCr0'_eq ▸ (hG_ev' r hr_in_B).1) (hCr0'_eq ▸ hAr0_ev)
    obtain ⟨A_ca, hAca_m, hAca_ev⟩ := hca_ev_W0'.1
    have hcode_ev : HasEval W₀' (cantorRealsIn W₀') (zfNat (l + (m' + 1)))
        (pairInterCode W₀' (l + (m' + 1)) Crp' caf') (A_rp ∩ A_ca) :=
      hasEval_pairInterCode cantorRealsIn_mem hCrp'm hcaf'm
        (hCrp'_eq ▸ hArp_ev) (hcaf'_eq ▸ hAca_ev)
    have hW0'_eq : (M.extend R₀ hG₀').carrier = W₀' := hEq'.2.symm
    refine ⟨hval_ro ▸ pairInterCode_sub,
      ⟨A_rp ∩ A_ca, hW0'_eq.symm ▸ inter_mem hArp_m hAca_m,
        hval_ro ▸ (by intro V₁ V₂ _ _ h; subst h; exact id :
          ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
            HasEval V₁ (cantorRealsIn V₁) (zfNat (l + (m' + 1))) _ (A_rp ∩ A_ca) →
            HasEval V₂ (cantorRealsIn V₂) (zfNat (l + (m' + 1))) _ (A_rp ∩ A_ca))
          hW0'_eq.symm hcode_ev⟩,
      fun G_lm hG_lm hpr_lm G_m hG_m hpr_m hz_m hWm_lm ↦ ?_⟩
    obtain ⟨hGm_P, hGm_eq⟩ := roPreFilter_generic hG_m
    let W_m := (M.extend (roPoset (S.iters (m' + 1)).poset) hG_m).carrier
    let W_lm := (M.extend (roPoset (S.iters (l + (m' + 1))).poset) hG_lm).carrier
    have hW0'_Wm : W₀' ⊆ W_m := hW0'_eq ▸ ext_sub_of_proj0 R hG₀' hG_m hpr_m
    have hW0'_Wlm : W₀' ⊆ W_lm := hW0'_Wm.trans hWm_lm
    have hpr_pre : (S.emb 0 (m' + 1)).preimage (roPreFilter (S.iters (0 + (m' + 1))).poset G_m) =
        G₀_P' := by
      have h1 := projImage_roProj_eq_roFilter (S.emb 0 (m' + 1))
        (by simpa only [Nat.zero_add] using hG_m)
      have h2 : roFilter P₀ ((S.emb 0 (m' + 1)).preimage
          (roPreFilter (S.iters (0 + (m' + 1))).poset G_m)) = roFilter P₀ G₀_P' := by
        rw [← h1, hpr_m, hEq'.1]
      have hpre_g : IsGeneric P₀ ((S.emb 0 (m' + 1)).preimage
          (roPreFilter (S.iters (0 + (m' + 1))).poset G_m)) :=
        (S.emb 0 (m' + 1)).preimage_isGeneric (by simpa only [Nat.zero_add] using hGm_P)
      have h3 : roPreFilter P₀ (roFilter P₀ ((S.emb 0 (m' + 1)).preimage
          (roPreFilter (S.iters (0 + (m' + 1))).poset G_m))) =
          (S.emb 0 (m' + 1)).preimage (roPreFilter (S.iters (0 + (m' + 1))).poset G_m) :=
        roPreFilter_roFilter_eq hpre_g
      have h4 : roPreFilter P₀ (roFilter P₀ G₀_P') = G₀_P' := roPreFilter_roFilter_eq hGp'
      rw [← h3, h2, h4]
    have hz_lm_t := iterZName_mem_tuples S (l + (m' + 1)) hG_lm
    have hz_m_t := iterZName_mem_tuples S (m' + 1) hG_m
    have htf_t := htake_mem_cd hz_lm_t
    have hct_lm : concatTuple l (m' + 1)
        (takeFirst l (m' + 1) (val G_lm (iterZName S (l + (m' + 1)))))
        (val G_m (iterZName S (m' + 1))) = val G_lm (iterZName S (l + (m' + 1))) := by
      rw [hz_m]
      exact func_ext
        ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + (m' + 1)))).mp
          (concatTuple_mem_tuples cantorRealsIn_mem htf_t
            (dropFirst_mem_tuples cantorRealsIn_mem hz_lm_t)))
        ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + (m' + 1)))).mp hz_lm_t)
        fun idx hi ↦ by
          obtain ⟨j, rfl⟩ := index_cases hi
          by_cases hj : j.val < l
          · rw [apply_concatTuple_lt' hj]; exact tuple_apply _ ⟨j.val, hj⟩
          · have hja : j.val - l < m' + 1 := by omega
            have h' := apply_concatTuple_add' (l := l) (n := m' + 1)
              (z_l := takeFirst l (m' + 1) (val G_lm (iterZName S (l + (m' + 1)))))
              (v := dropFirst l (m' + 1) (val G_lm (iterZName S (l + (m' + 1))))) hja
            rw [show l + (j.val - l) = j.val by omega] at h'
            rw [h', apply_dropFirst (i := ⟨j.val - l, hja⟩)]
            exact congrArg (apply (val G_lm (iterZName S (l + (m' + 1)))))
              (congrArg zfNat (Nat.add_sub_of_le (Nat.le_of_not_lt hj)))
    have hCrp_eval : ∀ W' [TransitiveModel W'], W₀' ⊆ W' →
        ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat l),
        ∀ x ∈ tuples W' (cantorRealsIn W') (zfNat (m' + 1)),
        evalCodeOn W' (l + (m' + 1)) Crp' (concatTuple l (m' + 1) z x) ↔
          evalCodeOn W' (m' + 1) Cr0' x := fun W' _ hW' z hz x hx ↦ by
      rw [hCrp'_eq]
      exact evalCodeOn_padLeftCode hW' (hCr0'_eq ▸ (hG_ev' r hr_in_B).1) (hCr0'_eq ▸ hAr0_ev) hz hx
    have hsplit_ev : ∀ W' [TransitiveModel W'], W₀' ⊆ W' →
        ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat (l + (m' + 1))),
        evalCodeOn W' (l + (m' + 1)) (val G₀' (roName P₀ τ_p)) z ↔
          evalCodeOn W' (l + (m' + 1)) Crp' z ∧ evalCodeOn W' (l + (m' + 1)) caf' z :=
      fun W' _ hW' z _ ↦ by
        obtain ⟨Ap, -, hAp⟩ := hasEval_cantor_lift hW' hCrp'm (hCrp'_eq ▸ hArp_ev)
        obtain ⟨Ac, -, hAc⟩ := hasEval_cantor_lift hW' hcaf'm (hcaf'_eq ▸ hAca_ev)
        rw [hval_ro, pairInterCode_eq_of_sub_cd hW' hCrp'm hcaf'm
          (hCrp'_eq ▸ fun _ hw ↦ (ZFSet.mem_sep.mp hw).1) (hcaf'_eq ▸ unionCode_sub_cd),
          evalCodeOn_iff_of_hasEval
            (hasEval_pairInterCode cantorRealsIn_mem (hW' hCrp'm) (hW' hcaf'm) hAp hAc),
          ZFSet.mem_inter, evalCodeOn_iff_of_hasEval hAp, evalCodeOn_iff_of_hasEval hAc]
    have hG_rd_m : ∀ q ∈ B_r, q ∈ roPreFilter (S.iters (m' + 1)).poset G_m ↔
        evalCodeOn W_m (m' + 1)
          (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ val G₀_P' G_name) (codeBase (zfNat (m' + 1))))
          (val G_m (iterZName S (m' + 1))) := fun q hq ↦ by
      have hGm_P0 : IsGeneric (S.iters (0 + (m' + 1))).poset
          (roPreFilter (S.iters (0 + (m' + 1))).poset G_m) := by
        simpa only [Nat.zero_add] using hGm_P
      have h0 := hG_rd' q hq _ hGm_P0 hpr_pre
      have hval_z : val (roFilter (S.iters (0 + (m' + 1))).poset
          (roPreFilter (S.iters (0 + (m' + 1))).poset G_m)) (iterZName S (m' + 1)) =
          val G_m (iterZName S (m' + 1)) := by
        simpa only [Nat.zero_add] using congrArg (fun F ↦ val F (iterZName S (m' + 1))) hGm_eq.1
      have hW_eq0 : (s.middle.extend (S.iters (0 + (m' + 1))).poset hGm_P0).carrier = W_m := by
        simpa only [Nat.zero_add] using hGm_eq.2
      rw [hval_z] at h0
      have hcast : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
          (C z : ZFSet.{u}), V₁ = V₂ →
          (evalCodeOn V₁ (m' + 1) C z ↔ evalCodeOn V₂ (m' + 1) C z) := by
        intro V₁ V₂ _ _ _ _ h; subst h; exact Iff.rfl
      have hres := h0.trans (hcast _ _ hW_eq0)
      have hfil_eq : roPreFilter (S.iters (0 + (m' + 1))).poset G_m =
          roPreFilter (S.iters (m' + 1)).poset G_m := by
        simp only [Nat.zero_add]
      rwa [hfil_eq] at hres
    have himp_r : evalCodeOn W_lm (l + (m' + 1)) (val G₀' (roName P₀ τ_p))
        (val G_lm (iterZName S (l + (m' + 1)))) → roElem (S.iters (m' + 1)).poset r ∈ G_m := by
      intro hev
      have h1 := ((hsplit_ev W_lm hW0'_Wlm _ hz_lm_t).mp hev).1
      have hz_m_lm : val G_m (iterZName S (m' + 1)) ∈
          tuples W_lm (cantorRealsIn W_lm) (zfNat (m' + 1)) := by
        have hf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (m' + 1))).mp hz_m_t
        exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (m' + 1))).mpr
          ⟨fun z hz ↦ by
            obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hi, cantorRealsIn_sub_of_subset hWm_lm hx⟩, hf.2⟩
      rw [← hct_lm, hCrp_eval W_lm hW0'_Wlm _ htf_t _ hz_m_lm] at h1
      obtain ⟨Am, hAmm, hAm⟩ := hasEval_cantor_lift hW0'_Wm hCr0'm (hCr0'_eq ▸ hAr0_ev)
      obtain ⟨Al, hAlm, hAl⟩ := hasEval_cantor_lift hW0'_Wlm hCr0'm (hCr0'_eq ▸ hAr0_ev)
      have h2 := (evalCodeOn_abs hWm_lm hz_m_t ⟨Am, hAmm, hAm⟩ ⟨Al, hAlm, hAl⟩).mpr h1
      have hr_in : r ∈ roPreFilter (S.iters (m' + 1)).poset G_m :=
        (hG_rd_m r hr_in_B).mpr (by rw [← hCr0'_eq]; exact h2)
      rw [← hGm_eq.1]; exact (roElem_mem_roFilter_iff _ hGm_P hrP).mpr hr_in
    refine ⟨himp_r, fun hrGm ↦ ?_⟩
    have hr_in : r ∈ roPreFilter (S.iters (m' + 1)).poset G_m :=
      (roElem_mem_roFilter_iff _ hGm_P hrP).mp (by rwa [hGm_eq.1])
    -- Build fiber code `C_fib ∈ W_m` of `val G₀' σ_p` at `z_m`.
    obtain ⟨_, _, hcode_ev_m⟩ := hasEval_cantor_lift hW0'_Wm
      (hval_ro ▸ pairInterCode_mem hCrp'm hcaf'm)
      (hval_ro ▸ hcode_ev)
    obtain ⟨C_fib, hCfib_m, _, ⟨A_fib, hAf_m, hAf_ev⟩, hfib_iff⟩ :=
      exists_substConstTailCode hl (hW0'_Wm (hval_ro ▸ pairInterCode_mem hCrp'm hcaf'm))
        hcode_ev_m hz_m_t
    obtain ⟨hCe_m, _, A_e, hAe_m, hAe_ev, hAe_eq⟩ := hC_sp e he G_m hG_m
    obtain ⟨E, -, hBD⟩ := hBE (roPreFilter (S.iters (m' + 1)).poset G_m) hGm_P hr_in
    have hEqW_m : (M.extend (S.iters (m' + 1)).poset hGm_P).carrier = W_m := hGm_eq.2
    have hXsub_m : c.X ⊆ cantorRealsIn W_m :=
      (baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset (hW0'_Wm.trans' hMW₀'))
    have hBD_m : IsBorelEvalData (W := W_m) l c.X
        (val (roPreFilter (S.iters (m' + 1)).poset G_m) σ_C)
        (val (roPreFilter (S.iters (m' + 1)).poset G_m) σ_D)
        (val (roPreFilter (S.iters (m' + 1)).poset G_m) σ_rk) E
        (val (roPreFilter (S.iters (m' + 1)).poset G_m) τ_r) α :=
      (by intro V₁ V₂ _ _ h; subst h; exact id :
        ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
          IsBorelEvalData (W := V₁) l c.X _ _ _ E _ α →
          IsBorelEvalData (W := V₂) l c.X _ _ _ E _ α) hEqW_m hBD
    -- `evalCodeOn W_m (l + m' + 1) (apply R_C (s, y)) (concatTuple u z_m) ↔ (s, y) ∈ val G_m σ_C`
    have hRC_m_snd : ∀ u ∈ tuples W_m (cantorRealsIn W_m) (zfNat l),
        ∀ s' ∈ finSeqs ZFSet.omega.{u}, ∀ y ∈ codeLabel (zfNat l),
        evalCodeOn W_m (l + (m' + 1)) (apply RC' (ZFSet.pair s' y))
          (concatTuple l (m' + 1) u (val G_m (iterZName S (m' + 1)))) ↔
          ZFSet.pair s' y ∈ val (roPreFilter (S.iters (m' + 1)).poset G_m) σ_C := by
      intro u hu s' hs' y hy
      rw [hRC'_snd W_m hW0'_Wm _ (ZFSet.pair_mem_prod.mpr ⟨hs', hy⟩) u hu _ hz_m_t]
      constructor
      · rintro ⟨k, hk, q, hqB, he, hev⟩
        have hq_raw : ZFSet.pair (ZFSet.pair s' y) q ∈ rawC :=
          he ▸ apply_mem_codomain heRC_f hk
        have hqP : q ∈ (S.iters (m' + 1)).poset.P := by simpa only [Nat.zero_add] using hB_sub hqB
        have hq_in : q ∈ roPreFilter (S.iters (m' + 1)).poset G_m := (hG_rd_m q hqB).mpr hev
        have hsy_cb : ZFSet.pair s' y ∈ codeBase (zfNat l) := ZFSet.pair_mem_prod.mpr ⟨hs', hy⟩
        have hmem_σ := (hrawC_iff _ hsy_cb q hqP).mp hq_raw
        exact Forcing.mem_val.mpr ⟨check (S.iters (m' + 1)).poset.one (ZFSet.pair s' y), q,
          hmem_σ, hq_in, val_check hGm_P.one_mem _⟩
      · intro hmem
        obtain ⟨ck, q, hckq, hq_in, hval⟩ := Forcing.mem_val.mp hmem
        have hqP := hGm_P.subset hq_in
        have hsy_cb : ZFSet.pair s' y ∈ codeBase (zfNat l) := ZFSet.pair_mem_prod.mpr ⟨hs', hy⟩
        obtain ⟨hc_d, _⟩ := ZFSet.pair_mem_prod.mp (hσC_sub hckq)
        obtain ⟨_, hx⟩ := mem_dom.mp hc_d; obtain ⟨u', _, he'⟩ := mem_check.mp hx
        have hck_e : ck = check (S.iters (m' + 1)).poset.one u' := (ZFSet.pair_inj.mp he').1
        rw [hck_e, val_check hGm_P.one_mem] at hval; subst hval
        rw [hck_e] at hckq
        have hraw_m := (hrawC_iff _ hsy_cb q hqP).mpr hckq
        obtain ⟨k, hk, hke⟩ := heRC_surj _ hraw_m
        have hqB : q ∈ B_r := ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr
          (.inl (mem_ran.mpr ⟨_, hraw_m⟩))))
        exact ⟨k, hk, q, hqB, hke, (hG_rd_m q hqB).mp hq_in⟩
    have hRrk_m_snd : ∀ u ∈ tuples W_m (cantorRealsIn W_m) (zfNat l),
        ∀ s' ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, apply e_α k ∈ α →
        (evalCodeOn W_m (l + (m' + 1)) (apply Rrk' (ZFSet.pair s' (apply e_α k)))
          (concatTuple l (m' + 1) u (val G_m (iterZName S (m' + 1)))) ↔
          ZFSet.pair s' (apply e_α k) ∈ val (roPreFilter (S.iters (m' + 1)).poset G_m) σ_rk) := by
      intro u hu s' hs' k hk ha
      rw [hRrk'_snd W_m hW0'_Wm _ (ZFSet.pair_mem_prod.mpr ⟨hs', ha⟩) u hu _ hz_m_t]
      constructor
      · rintro ⟨j, hj, q, hqB, he, hev⟩
        have hq_raw : ZFSet.pair (ZFSet.pair s' (apply e_α k)) q ∈ rawRk :=
          he ▸ apply_mem_codomain heRrk_f hj
        have hqP : q ∈ (S.iters (m' + 1)).poset.P := by simpa only [Nat.zero_add] using hB_sub hqB
        have hq_in : q ∈ roPreFilter (S.iters (m' + 1)).poset G_m := (hG_rd_m q hqB).mpr hev
        have hmem_σ := (hrawRk_iff _ (ZFSet.pair_mem_prod.mpr ⟨hs', ha⟩) q hqP).mp hq_raw
        exact Forcing.mem_val.mpr ⟨check (S.iters (m' + 1)).poset.one
          (ZFSet.pair s' (apply e_α k)), q, hmem_σ, hq_in, val_check hGm_P.one_mem _⟩
      · intro hmem
        obtain ⟨ck, q, hckq, hq_in, hval⟩ := Forcing.mem_val.mp hmem
        have hqP := hGm_P.subset hq_in
        obtain ⟨hc_d, _⟩ := ZFSet.pair_mem_prod.mp (hσrk_sub hckq)
        obtain ⟨_, hx⟩ := mem_dom.mp hc_d; obtain ⟨u', _, he'⟩ := mem_check.mp hx
        have hck_e : ck = check (S.iters (m' + 1)).poset.one u' := (ZFSet.pair_inj.mp he').1
        rw [hck_e, val_check hGm_P.one_mem] at hval; subst hval
        rw [hck_e] at hckq
        have hraw_m := (hrawRk_iff _ (ZFSet.pair_mem_prod.mpr ⟨hs', ha⟩) q hqP).mpr hckq
        obtain ⟨j, hj, hje⟩ := heRrk_surj _ hraw_m
        have hqB : q ∈ B_r := ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr
          (.inr (mem_ran.mpr ⟨_, hraw_m⟩))))
        exact ⟨j, hj, q, hqB, hje, (hG_rd_m q hqB).mp hq_in⟩
    -- Prove `A_fib ∩ c.X^l = A_e ∩ c.X^l` in `W_m`.
    have hca_ev_Wm := codeAllFromF_hasEval_and_iff hW0'_Wm
      heα_f hRrk'_fn hF'_tab.1
      (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heαN)).1) hRrk'm hF'm
      (fun j hj ↦ (hRrk'_ev0 _ (ZFSet.pair_mem_prod.mpr
        ⟨empty_mem_finSeqs_cr_cr, apply_mem_codomain heα_f hj⟩)).2)
      (fun j hj ↦ (hF'_ev _ (apply_mem_codomain heα_f hj) _ empty_mem_finSeqs_cr_cr).2)
    have hiff_tr : A_fib ∩ tuples W_m c.X (zfNat l) = A_e ∩ tuples W_m c.X (zfNat l) := by
      have hAe_eq' : A_e ∩ tuples W_m c.X (zfNat l) =
          val (roPreFilter (S.iters (m' + 1)).poset G_m) τ_r := by
        rw [hAe_eq, hτr_eq _ hGm_P]
      rw [hAe_eq']; ext u; constructor
      · intro hu
        obtain ⟨hu_f, huX⟩ := ZFSet.mem_inter.mp hu
        have hu_cr : u ∈ tuples W_m (cantorRealsIn W_m) (zfNat l) :=
          tuples_sub_cantor (hW0'_Wm (hMW₀' (s.ground_sub c.mem_X))) hXsub_m
            _ (zfNat_mem_omega l) huX
        have hct_cr := concatTuple_mem_tuples cantorRealsIn_mem hu_cr hz_m_t
        have htk : takeFirst l (m' + 1)
            (concatTuple l (m' + 1) u (val G_m (iterZName S (m' + 1)))) = u :=
          func_ext ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp (htake_mem_cd hct_cr))
            ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hu_cr)
            fun idx hi ↦ by
              obtain ⟨i, rfl⟩ := index_cases hi
              exact (tuple_apply _ i).trans (apply_concatTuple_lt' i.isLt)
        have hsp := (hsplit_ev W_m hW0'_Wm _ hct_cr).mp
          ((hfib_iff W_m (fun _ h ↦ h) u hu_cr).mp ((evalCodeOn_iff_of_hasEval hAf_ev).mpr hu_f))
        obtain ⟨j, hj, hzr, hzf⟩ := (hca_ev_Wm.2 _ hct_cr).mp (hcaf'_eq ▸ hsp.2)
        have hrk_m := (hRrk_m_snd u hu_cr (zfNat 0) empty_mem_finSeqs_cr_cr j hj
          (apply_mem_codomain heα_f hj)).mp hzr
        have hsnd := borelRecTable_sound (W := W₀') (W' := W_m) hW0'_Wm hlm
          (hMW₀' hα_m) hαo (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heαN)).1)
          (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 helN)).1) hRC'm hRrk'm hF'm
          heα_surj hel_surj (fun _ hk ↦ apply_mem_codomain hel_f hk)
          (fun s hs y hy ↦ hRC'_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩))
          (fun s hs k hk ha ↦ hRrk'_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, ha⟩))
          hF'_tab hF'_ev hXsub_m hct_cr (by rw [htk]; exact huX)
          (fun i ↦ by rw [htk]; exact (apply_concatTuple_lt' i.isLt).symm)
          hBD_m (hRC_m_snd u hu_cr) (hRrk_m_snd u hu_cr)
          (apply e_α j) (apply_mem_codomain heα_f hj) (zfNat 0) hBD_m.2.2.1 hrk_m
        have h0u := hsnd.mp hzf; rw [htk] at h0u
        exact (hBD_m.2.2.2.2.2.2.2 u huX).mp h0u
      · intro hu_t
        have huX : u ∈ tuples W_m c.X (zfNat l) := (ZFSet.mem_inter.mp (hAe_eq'.symm ▸ hu_t)).2
        have hu_cr : u ∈ tuples W_m (cantorRealsIn W_m) (zfNat l) :=
          tuples_sub_cantor (hW0'_Wm (hMW₀' (s.ground_sub c.mem_X))) hXsub_m
            _ (zfNat_mem_omega l) huX
        have hct_cr := concatTuple_mem_tuples cantorRealsIn_mem hu_cr hz_m_t
        have htk : takeFirst l (m' + 1)
            (concatTuple l (m' + 1) u (val G_m (iterZName S (m' + 1)))) = u :=
          func_ext ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp (htake_mem_cd hct_cr))
            ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hu_cr)
            fun idx hi ↦ by
              obtain ⟨i, rfl⟩ := index_cases hi
              exact (tuple_apply _ i).trans (apply_concatTuple_lt' i.isLt)
        have hcrp_ok : evalCodeOn W_m (l + (m' + 1)) Crp'
            (concatTuple l (m' + 1) u (val G_m (iterZName S (m' + 1)))) := by
          rw [hCrp_eval W_m hW0'_Wm u hu_cr _ hz_m_t, hCr0'_eq]
          exact (hG_rd_m r hr_in_B).mp hr_in
        obtain ⟨γ, hγm, _⟩ := hBD_m.2.2.2.2.1.2 (zfNat 0) hBD_m.2.2.1
        have hγα := (ZFSet.pair_mem_prod.mp (hBD_m.2.2.2.2.1.1 hγm)).2
        obtain ⟨j, hj, hje⟩ := heα_surj γ hγα
        have hrk_m : ZFSet.pair (zfNat 0) (apply e_α j) ∈
            val (roPreFilter (S.iters (m' + 1)).poset G_m) σ_rk := hje.symm ▸ hγm
        have hzr := (hRrk_m_snd u hu_cr (zfNat 0) empty_mem_finSeqs_cr_cr j hj
          (apply_mem_codomain heα_f hj)).mpr hrk_m
        have hsnd := borelRecTable_sound (W := W₀') (W' := W_m) hW0'_Wm hlm
          (hMW₀' hα_m) hαo (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 heαN)).1)
          (hMW₀' ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 helN)).1) hRC'm hRrk'm hF'm
          heα_surj hel_surj (fun _ hk ↦ apply_mem_codomain hel_f hk)
          (fun s hs y hy ↦ hRC'_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩))
          (fun s hs k hk ha ↦ hRrk'_ev0 _ (ZFSet.pair_mem_prod.mpr ⟨hs, ha⟩))
          hF'_tab hF'_ev hXsub_m hct_cr (by rw [htk]; exact huX)
          (fun i ↦ by rw [htk]; exact (apply_concatTuple_lt' i.isLt).symm)
          hBD_m (hRC_m_snd u hu_cr) (hRrk_m_snd u hu_cr)
          (apply e_α j) (apply_mem_codomain heα_f hj) (zfNat 0) hBD_m.2.2.1 hrk_m
        have hzf := hsnd.mpr (by rw [htk]; exact (hBD_m.2.2.2.2.2.2.2 u huX).mpr hu_t)
        have hca_ok : evalCodeOn W_m (l + (m' + 1)) caf'
            (concatTuple l (m' + 1) u (val G_m (iterZName S (m' + 1)))) :=
          hcaf'_eq ▸ (hca_ev_Wm.2 _ hct_cr).mpr ⟨j, hj, hzr, hzf⟩
        exact ZFSet.mem_inter.mpr
          ⟨(evalCodeOn_iff_of_hasEval hAf_ev).mp
            ((hfib_iff W_m (fun _ h ↦ h) u hu_cr).mpr
              ((hsplit_ev W_m hW0'_Wm _ hct_cr).mpr ⟨hcrp_ok, hca_ok⟩)),
           huX⟩
    -- Apply `code_imp_of_sub_padLeft` in BOTH directions!
    have hpe₀' : HasPosExt (M.extend R₀ hG₀').carrier c.X :=
      (by intro V₁ V₂ _ _ h; subst h; exact id :
        ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
          HasPosExt V₁ c.X → HasPosExt V₂ c.X) hEq'.2 (hpe _ hGp')
    obtain ⟨σ_rm, hσrm_m, hσrm_n, hσrm_sp⟩ := exists_read_tab_name R hm_pos
    obtain ⟨f_rm, hfrm_m, hfrm_f, _, hfrm_ev, hfrm_rd⟩ :=
      readFn_of_sigma R hm_pos hσrm_m hσrm_n hσrm_sp hG₀'
    have hfib_lnk : evalCodeOn W_lm l C_fib
        (takeFirst l (m' + 1) (val G_lm (iterZName S (l + (m' + 1))))) ↔
        evalCodeOn W_lm (l + (m' + 1)) (val G₀' (roName P₀ τ_p))
          (val G_lm (iterZName S (l + (m' + 1)))) := by
      rw [hfib_iff W_lm hWm_lm _ htf_t, hct_lm]
    have hrd_ln : ∀ q ∈ (roPoset (S.iters (m' + 1)).poset).P, q ∈ G_m ↔
        evalCodeOn W_lm (m' + 1) (apply f_rm q)
          (dropFirst l (m' + 1) (val G_lm (iterZName S (l + (m' + 1))))) :=
      fun q hq ↦ by
        rw [← hz_m]
        obtain ⟨Aq, -, hAq⟩ := hfrm_ev q hq
        obtain ⟨Aq_m, hAqm_m, hAq_m⟩ := hasEval_cantor_lift (ext_sub_of_proj0 R hG₀' hG_m hpr_m)
          (apply_mem hfrm_m
            (subset_genericExtension _ hG₀'.one_mem
              (TransitiveModel.trans (roPoset (S.iters (m' + 1)).poset).P_mem hq))) hAq
        obtain ⟨Aq_lm, hAqlm_m, hAq_lm⟩ := hasEval_cantor_lift
          ((ext_sub_of_proj0 R hG₀' hG_m hpr_m).trans hWm_lm)
          (apply_mem hfrm_m
            (subset_genericExtension _ hG₀'.one_mem
              (TransitiveModel.trans (roPoset (S.iters (m' + 1)).poset).P_mem hq))) hAq
        exact (hfrm_rd G_m hG_m hpr_m q hq).trans
          (evalCodeOn_abs hWm_lm hz_m_t ⟨Aq_m, hAqm_m, hAq_m⟩ ⟨Aq_lm, hAqlm_m, hAq_lm⟩)
    exact ⟨fun h1 ↦ code_imp_of_sub_padLeft R hl hG₀' hG_lm hpr_lm hpe₀'
        hfrm_m hfrm_f hfrm_ev hfrm_rd
        hG_m hpr_m hz_m hrd_ln hCfib_m hCe_m hAf_ev hAe_ev hiff_tr.subset hWm_lm (hfib_lnk.mpr h1),
      fun h2 ↦ hfib_lnk.mp (code_imp_of_sub_padLeft R hl hG₀' hG_lm hpr_lm hpe₀'
        hfrm_m hfrm_f hfrm_ev hfrm_rd
        hG_m hpr_m hz_m hrd_ln hCe_m hCfib_m hAe_ev hAf_ev hiff_tr.symm.subset hWm_lm h2)⟩

end TopologyByExample.Forcing.CaptureWideModels
