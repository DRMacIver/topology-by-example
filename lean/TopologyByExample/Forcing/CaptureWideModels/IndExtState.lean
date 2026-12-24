/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtThreads
public import TopologyByExample.Forcing.CaptureWideModels.LimitReadAssembly
public import TopologyByExample.Forcing.CaptureWideModels.PosExtStage
public import TopologyByExample.Forcing.CaptureWideModels.TowerIso
public import TopologyByExample.Forcing.CaptureTheta.FanUltraProps

/-!
# `IndExtState` invariant and code-law bridges for `2 Q S`

Bundles the exact `notes/forcing/eight-models/extensions.md` inductive state
on top of `RemapStageData` and `ReadTableTower`, together with the three
core ccc/quotient bridges needed at `cf(δ) = ω` limits:

1. `hasCCC_cover_countable_subset`: in any ccc generic extension `M[G]` of
   `M`, every countable subset `E₀ ⊆ X` (for `X ∈ M`) is covered by a
   countable subset `E₁ ⊆ X` lying in `M`.
2. `hquot_of_read_tab_and_laws`: derives `StrongThetaTower.quotient` on
   `roPoset (S.iters n).poset → roPoset (S.iters (n + k)).poset` from
   `ReadTableTower.read_tab`, `code_nonpos_false`, and
   `code_pos_mem_quotient` via `exists_cantor_code_of_borel` and
   `quotient_of_evalRO`.
3. `IndExtState`: packages `RemapStageData`, `ReadTableTower`, `HasPosExt`,
   `Sections`, `LocalizesIn`, and the `GoodCutModel` Statement 2 (`ind_gen`)
   and Statement 3 (`elem_ext`) fields at a cut `δ ⊆ s.base.κ`.
4. `code_pos_mem_quotient_of_witness` and `code_nonpos_false_of_witness`:
   clean semantic reductions of `ReadTableTower`'s two tuple-code laws to
   Statement 2 and Statement 3 witnesses.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep

/-! ### 1. Covering countable subsets of ground sets under ccc -/

/-- Under a ccc forcing `P`, every countable subset `E₀ ⊆ X` (with `X ∈ M.carrier`)
in the generic extension `M[G]` is covered by a countable subset `E₁ ⊆ X` in
`M.carrier`. -/
theorem hasCCC_cover_countable_subset {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hccc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {X E₀ : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hE₀M : E₀ ∈ (M.extend P hG).carrier) (hE₀X : E₀ ⊆ X)
    (hE₀c : IsCountableIn (M.extend P hG).carrier E₀) :
    ∃ E₁ ∈ M.carrier, E₀ ⊆ E₁ ∧ E₁ ⊆ X ∧ IsCountableIn M.carrier E₁ := by
  let W := (M.extend P hG).carrier
  have hMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hωM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωW : ZFSet.omega.{u} ∈ W := omega_mem
  rcases ZFSet.eq_empty_or_nonempty E₀ with rfl | ⟨x₀, hx₀⟩
  · exact ⟨∅, empty_mem M.carrier, ZFSet.empty_subset _, ZFSet.empty_subset _, isCountableIn_empty⟩
  · obtain ⟨inj, hinjM, hinj⟩ := hE₀c
    have hinv_def : Definable2 W fun n x ↦
        (ZFSet.pair x n ∈ inj ∧ x ∈ E₀) ∨
        ((¬ ∃ x' ∈ E₀, ZFSet.pair x' n ∈ inj) ∧ x = x₀) := by
      have _ : x₀ ∈ W := TransitiveModel.trans hE₀M hx₀
      zfdef
    obtain ⟨f, hfm, hff, hfs⟩ := exists_selector_of_definable hωW hE₀M hinv_def fun n _ ↦ by
      by_cases h : ∃ x' ∈ E₀, ZFSet.pair x' n ∈ inj
      · obtain ⟨x', hx', hp⟩ := h; exact ⟨x', hx', .inl ⟨hp, hx'⟩⟩
      · exact ⟨x₀, hx₀, .inr ⟨h, rfl⟩⟩
    have hfX : ZFSet.IsFunc ZFSet.omega.{u} X f :=
      ⟨fun z hz ↦ by
          obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hn, hE₀X hx⟩, hff.2⟩
    have hsurj : ∀ x ∈ E₀, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ f := by
      intro x hx
      obtain ⟨n, hn, -⟩ := hinj.1.2 x hx
      have hnw : n ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hinj.1.1 hn)).2
      have hfeq : apply f n = x := by
        rcases hfs n hnw with ⟨hp, hx'⟩ | ⟨hno, -⟩
        · exact hinj.2 _ hx' _ hx n hnw hp hn
        · exact (hno ⟨x, hx, hn⟩).elim
      exact ⟨n, hnw, hfeq ▸ CaptureVertices.graph hff hnw⟩
    obtain ⟨τ, hτM, hτN, hτval⟩ := hfm
    have hPm : P.P ∈ M.carrier := P.P_mem
    have hLm : P.le ∈ M.carrier := P.le_mem
    have h1m : P.one ∈ M.carrier := P.one_mem
    have hleP : Definable2 M.carrier P.Le := CapturePatterns.le_def P
    let F (n x : ZFSet.{u}) : ZFSet.{u} → Prop :=
      fun p ↦ p ∈ P.P ∧ ForcesMem P p (check P.one (ZFSet.pair n x)) τ
    have hF_def : Definable3 M.carrier F := by
      have _ := hτM; have _ := hPm; have _ := h1m
      have hf2 := forces_check_def P hτM
      exact (by zfdef [hf2] : Definable3 M.carrier fun n x p ↦
        p ∈ P.P ∧ ∃ z ∈ M.carrier, z = ZFSet.pair n x ∧ ForcesMem P p (check P.one z) τ).of_iff
        fun ρ hρ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf, fun hf ↦ ⟨_, pair_mem (hρ 0) (hρ 1), rfl, hf⟩⟩
    -- Pick `q₀ ∈ G` forcing `τ` to be single-valued on `ω × X`.
    obtain ⟨q₀, hq₀G, hq₀fn⟩ : ∃ q₀ ∈ G, ∀ n ∈ ZFSet.omega.{u},
        ∀ x₁ ∈ X, ∀ x₂ ∈ X, x₁ ≠ x₂ →
        ∀ r ∈ P.P, P.Le r q₀ → ¬ (F n x₁ r ∧ F n x₂ r) := by
      let Bad (q : ZFSet.{u}) : Prop :=
        ∃ n ∈ ZFSet.omega.{u}, ∃ x₁ ∈ X, ∃ x₂ ∈ X, x₁ ≠ x₂ ∧ F n x₁ q ∧ F n x₂ q
      have hBad_def : Definable1 M.carrier Bad := by
        unfold Bad; zfdef [hF_def]
      let D := ZFSet.sep (fun q ↦ (∀ r ∈ P.P, P.Le r q → ¬ Bad r) ∨ Bad q) P.P
      have hDM : D ∈ M.carrier :=
        sep_mem_of_definable (by zfdef [hBad_def, hleP]) hPm
      obtain ⟨q₀, hq₀G, hq₀D⟩ := hG.meets_dense D hDM fun p hp ↦ by
        by_cases h : ∃ r ∈ P.P, P.Le r p ∧ Bad r
        · obtain ⟨r, hrP, hrp, hbr⟩ := h
          exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, .inr hbr⟩, hrp⟩
        · push Not at h
          exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inl h⟩, P.le_refl p hp⟩
      rcases (ZFSet.mem_sep.mp hq₀D).2 with hgood | ⟨n, hn, x₁, hx₁, x₂, hx₂, hne, h1, h2⟩
      · exact ⟨q₀, hq₀G, fun n hn x₁ hx₁ x₂ hx₂ hne r hr hrq ⟨h1, h2⟩ ↦
          hgood r hr hrq ⟨n, hn, x₁, hx₁, x₂, hx₂, hne, h1, h2⟩⟩
      · exfalso
        have hnM : n ∈ M.carrier := TransitiveModel.trans hωM hn
        have hx₁M : x₁ ∈ M.carrier := TransitiveModel.trans hXM hx₁
        have hx₂M : x₂ ∈ M.carrier := TransitiveModel.trans hXM hx₂
        have h1G : ZFSet.pair n x₁ ∈ f := by
          have htr := truth_mem hG (check_mem P.one_mem (pair_mem hnM hx₁M)) hτM
            (isName_check P.one_mem_P (ZFSet.pair n x₁)) hτN
          rw [val_check hG.one_mem, hτval] at htr
          exact htr.mpr ⟨q₀, hq₀G, h1.2⟩
        have h2G : ZFSet.pair n x₂ ∈ f := by
          have htr := truth_mem hG (check_mem P.one_mem (pair_mem hnM hx₂M)) hτM
            (isName_check P.one_mem_P (ZFSet.pair n x₂)) hτN
          rw [val_check hG.one_mem, hτval] at htr
          exact htr.mpr ⟨q₀, hq₀G, h2.2⟩
        exact hne ((hfX.2 n hn).unique h1G h2G)
    -- Refine `E₁` to witnesses compatible with `q₀`.
    let E₁' := ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ P.P, P.Le p q₀ ∧ F n x p) X
    have hE₁'M : E₁' ∈ M.carrier := by
      have _ : q₀ ∈ M.carrier := TransitiveModel.trans P.P_mem (hG.subset hq₀G)
      exact sep_mem_of_definable (by zfdef [hF_def, CapturePatterns.le_def P]) hXM
    have hE₀E₁' : E₀ ⊆ E₁' := by
      intro x hx
      obtain ⟨n, hn, hnx⟩ := hsurj x hx
      have hnM : n ∈ M.carrier := TransitiveModel.trans hωM hn
      have hxM : x ∈ M.carrier := TransitiveModel.trans hXM (hE₀X hx)
      have htr := truth_mem hG (check_mem P.one_mem (pair_mem hnM hxM)) hτM
        (isName_check P.one_mem_P (ZFSet.pair n x)) hτN
      rw [val_check hG.one_mem, hτval] at htr
      obtain ⟨p, hpG, hfp⟩ := htr.mp hnx
      obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hq₀G
      exact ZFSet.mem_sep.mpr
        ⟨hE₀X hx, n, hn, r, hG.subset hrG, hrq, hG.subset hrG, ForcesMem.mono hfp hrp⟩
    let S (n : ZFSet.{u}) := ZFSet.sep (fun x ↦ ∃ p ∈ P.P, P.Le p q₀ ∧ F n x p) X
    have hq₀M : q₀ ∈ M.carrier := TransitiveModel.trans P.P_mem (hG.subset hq₀G)
    have hSM : ∀ n ∈ ZFSet.omega.{u}, S n ∈ M.carrier := fun n hn ↦ by
      have _ : n ∈ M.carrier := TransitiveModel.trans hωM hn
      exact sep_mem_of_definable (by zfdef [hF_def, CapturePatterns.le_def P]) hXM
    have hScnt : ∀ n ∈ ZFSet.omega.{u}, IsCountableIn M.carrier (S n) := fun n hn ↦ by
      have _ : n ∈ M.carrier := TransitiveModel.trans hωM hn
      obtain ⟨sf, hsfM, hsfF, hsfS⟩ := exists_selector_of_definable (hSM n hn) P.P_mem
        (P := fun x p ↦ P.Le p q₀ ∧ F n x p)
        (by zfdef [hF_def, CapturePatterns.le_def P]) fun x hx ↦ by
          obtain ⟨_, p, hpP, hpq, hfp⟩ := ZFSet.mem_sep.mp hx
          exact ⟨p, hpP, hpq, hfp⟩
      have hinj_sf : IsInjection (S n) (ran sf) sf :=
        ⟨⟨fun z hz ↦ by
            obtain ⟨x, hx, p, _, rfl⟩ := ZFSet.mem_prod.mp (hsfF.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩,
          hsfF.2⟩,
         fun x₁ hx₁ x₂ hx₂ p _ h1 h2 ↦ by
           by_contra hne
           have e1 := (apply_eq_of_mem (isFunction_of_isFunc hsfF) h1).symm
           have e2 := (apply_eq_of_mem (isFunction_of_isFunc hsfF) h2).symm
           have s1 := hsfS x₁ hx₁; have s2 := hsfS x₂ hx₂
           rw [← e1] at s1; rw [← e2] at s2
           exact hq₀fn n hn x₁ (ZFSet.sep_subset hx₁) x₂ (ZFSet.sep_subset hx₂) hne
             p (ZFSet.pair_mem_prod.mp (hsfF.1 h1)).2 s1.1 ⟨s1.2, s2.2⟩⟩
      have hanti : P.IsAntichain (ran sf) :=
        ⟨fun p hp ↦ by
            obtain ⟨x, hx⟩ := mem_ran.mp hp
            exact (ZFSet.pair_mem_prod.mp (hsfF.1 hx)).2,
         fun p₁ hp₁ p₂ hp₂ hne ⟨r, hrP, hr1, hr2⟩ ↦ by
           obtain ⟨x₁, hx₁⟩ := mem_ran.mp hp₁
           obtain ⟨x₂, hx₂⟩ := mem_ran.mp hp₂
           have hx₁S := (ZFSet.pair_mem_prod.mp (hsfF.1 hx₁)).1
           have hx₂S := (ZFSet.pair_mem_prod.mp (hsfF.1 hx₂)).1
           have hxe : x₁ ≠ x₂ := fun he ↦ hne (by
             subst he; exact (isFunction_of_isFunc hsfF).2 x₁ p₁ p₂ hx₁ hx₂)
           have s1 := hsfS x₁ hx₁S; have s2 := hsfS x₂ hx₂S
           rw [← apply_eq_of_mem (isFunction_of_isFunc hsfF) hx₁] at hr1
           rw [← apply_eq_of_mem (isFunction_of_isFunc hsfF) hx₂] at hr2
           exact hq₀fn n hn x₁ (ZFSet.sep_subset hx₁S) x₂ (ZFSet.sep_subset hx₂S) hxe
             r hrP (hr1.trans s1.1)
             ⟨⟨hrP, ForcesMem.mono s1.2.2 hr1⟩, ⟨hrP, ForcesMem.mono s2.2.2 hr2⟩⟩⟩
      exact isCountableIn_of_hasInjectionIn (hSM n hn) (ran_mem hsfM) ⟨sf, hsfM, hinj_sf⟩
        (hccc (ran sf) (ran_mem hsfM) hanti)
    -- `E₁'` is a countable union of `S n` (`n ∈ ω`).
    have hdef_S : Definable2 M.carrier fun n y ↦ y = S n := by
      have h1 : Definable2 M.carrier fun n y ↦
          ∀ x ∈ M.carrier, x ∈ y ↔ x ∈ X ∧ ∃ p ∈ P.P, P.Le p q₀ ∧ F n x p := by
        zfdef [hF_def, CapturePatterns.le_def P]
      exact h1.of_iff fun ρ hρ ↦ by
        have hsm : S (ρ 0) ∈ M.carrier := sep_mem_of_definable
          (by have _ := hρ 0; zfdef [hF_def, CapturePatterns.le_def P]) hXM
        constructor
        · intro hall; refine ZFSet.ext fun x ↦ ?_
          by_cases hx : x ∈ M.carrier
          · exact (hall x hx).trans
              (ZFSet.mem_sep (p := fun x ↦ ∃ p ∈ P.P, P.Le p q₀ ∧ F (ρ 0) x p)).symm
          · exact ⟨fun h ↦ (hx (TransitiveModel.trans (hρ 1) h)).elim,
              fun h ↦ (hx (TransitiveModel.trans hsm h)).elim⟩
        · intro he x _; rw [he]
          exact ZFSet.mem_sep (p := fun x ↦ ∃ p ∈ P.P, P.Le p q₀ ∧ F (ρ 0) x p)
    obtain ⟨g, hgm, hgf, hgs⟩ := exists_selector_of_definable hωM (powersetIn_mem hXM) hdef_S
      fun n hn ↦ ⟨S n, (mem_powersetIn hXM).mpr ⟨hSM n hn, ZFSet.sep_subset⟩, rfl⟩
    have hE₁'_eq : E₁' = ZFSet.sUnion (ran g) := by
      ext x; simp only [E₁', ZFSet.mem_sep, ZFSet.mem_sUnion, mem_ran]
      constructor
      · rintro ⟨hxX, n, hn, hp⟩
        refine ⟨S n, ⟨n, (hgs n hn) ▸ CaptureVertices.graph hgf hn⟩,
          ZFSet.mem_sep.mpr ⟨hxX, hp⟩⟩
      · rintro ⟨y, ⟨n, hny⟩, hxy⟩
        have hnw := (ZFSet.pair_mem_prod.mp (hgf.1 hny)).1
        have hye : y = S n :=
          (apply_eq_of_mem (isFunction_of_isFunc hgf) hny).symm.trans (hgs n hnw)
        rw [hye, ZFSet.mem_sep] at hxy
        exact ⟨hxy.1, n, hnw, hxy.2⟩
    refine ⟨E₁', hE₁'M, hE₀E₁', ZFSet.sep_subset, hE₁'_eq ▸
      isCountableIn_sUnion_of_isCountableIn (ran_mem hgm)
        (countable_range hωM isCountableIn_omega hgm hgf) fun y hy ↦ by
          obtain ⟨n, hny⟩ := mem_ran.mp hy
          have hnw := (ZFSet.pair_mem_prod.mp (hgf.1 hny)).1
          have hye : y = S n :=
            (apply_eq_of_mem (isFunction_of_isFunc hgf) hny).symm.trans (hgs n hnw)
          rw [hye]; exact hScnt n hnw⟩

/-! ### 2. Code-law and quotient bridges -/

/-- Check that `code_nonpos_false` follows immediately whenever every
non-positive Cantor code `C ∈ W₀` admitting `evalCodeOn W_k k C z_k` yields
a distinct tuple `y ∈ tuples W₀ X k` avoiding its countable cover `E₀` with
`evalCodeOn W₀ k C y`. -/
theorem code_nonpos_false_of_witness {W₀ W_k : Set ZFSet.{u}}
    [TransitiveModel W₀] [TransitiveModel W_k]
    {X C A z : ZFSet.{u}} {k : ℕ}
    (_hX₀ : X ∈ W₀)
    (hEA : HasEval W₀ (cantorRealsIn W₀) (zfNat k) C A)
    (hnp : ¬ Positive W₀ X (zfNat k) (A ∩ tuples W₀ X (zfNat k)))
    (hwit : evalCodeOn W_k k C z →
      ∀ E₀ ∈ W₀, E₀ ⊆ X → IsCountableIn W₀ E₀ →
        ∃ y ∈ tuples W₀ X (zfNat k), Distinct (zfNat k) y ∧
          CaptureVertices.Avoids (zfNat k) y E₀ ∧ evalCodeOn W₀ k C y) :
    ¬ evalCodeOn W_k k C z := by
  intro hev
  obtain ⟨E₀, hE₀m, hE₀X, hE₀c, hmiss⟩ :
      ∃ E₀ ∈ W₀, E₀ ⊆ X ∧ IsCountableIn W₀ E₀ ∧
        ∀ y ∈ tuples W₀ X (zfNat k), Distinct (zfNat k) y →
          CaptureVertices.Avoids (zfNat k) y E₀ → y ∉ A := by
    by_contra hno; push Not at hno
    exact hnp fun E₀ hE₀m hE₀X hE₀c ↦ by
      obtain ⟨y, hy, hd, ha, hyA⟩ := hno E₀ hE₀m hE₀X hE₀c
      exact ⟨y, hy, hd, ha, ZFSet.mem_inter.mpr ⟨hyA, hy⟩⟩
  obtain ⟨y, hy, hd, ha, hyC⟩ := hwit hev E₀ hE₀m hE₀X hE₀c
  have hAm : A ∈ W₀ := by
    obtain ⟨_, _, E, hEm, _, _, _, _, hce, hroot, hval⟩ := hEA
    rw [← hval]; exact apply_mem hEm (TransitiveModel.trans (dom_mem hEm) hroot)
  have hyA : y ∈ A := by
    obtain ⟨A', hA'm, hEA', hyA'⟩ := hyC
    have heq : A' = A := HasEval.unique hEA' hEA
    rwa [heq] at hyA'
  exact hmiss y hy hd ha hyA

end TopologyByExample.Forcing.CaptureWideModels
