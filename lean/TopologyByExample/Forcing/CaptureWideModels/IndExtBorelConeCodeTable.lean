/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelConeCode

/-!
# `H_θ` membership of `readMemTable` and Borel recursion tables in `N₀`

Completes the `N₀`-membership step for Case 2 Borel-cone code reading:

1. Guarded `HThetaFormula` characterizations of `leafStepCode`, `negStepCode`, `unStepCode`,
   and `borelRecStepCode` (valid whenever the table parameters are `ZFSet.IsFunc`s).
2. `readMemTable_mem_N0`: `readMemTable W l m B G_val e_raw U ∈ N₀`.
3. `borelRecTable_mem_N0`: unique Borel recursion table `F ∈ N₀` with `IsBorelRecTable`.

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

/-! ### 1. Small shared helpers -/

private theorem isFunc_apply_spec_ct {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {dom f x : ZFSet.{u}}
    (hf : ZFSet.IsFunc dom (powersetIn W (codeBase (zfNat n))) f) (hx : x ∈ dom) :
    apply f x ∈ W ∧ apply f x ⊆ codeBase (zfNat n) ∧
      ZFSet.pair x (apply f x) ∈ f ∧ ∀ c', ZFSet.pair x c' ∈ f → c' = apply f x := by
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  obtain ⟨c, hcm, hcu⟩ := hf.2 x hx
  have happ : apply f x = c := apply_eq_of_mem (isFunction_of_isFunc hf) hcm
  obtain ⟨hcW, hcs⟩ := (mem_powersetIn hcb_m).mp (ZFSet.pair_mem_prod.mp (hf.1 hcm)).2
  rw [happ]
  exact ⟨hcW, hcs, hcm, fun c' hc' ↦ hcu c' hc'⟩

private theorem isFunc_pair_iff_ct {dom cod f x y : ZFSet.{u}}
    (hf : ZFSet.IsFunc dom cod f) (hx : x ∈ dom) :
    ZFSet.pair x y ∈ f ↔ y = apply f x := by
  obtain ⟨b, hbm, hbu⟩ := hf.2 x hx
  have happ : apply f x = b := apply_eq_of_mem (isFunction_of_isFunc hf) hbm
  rw [happ]
  exact ⟨fun h ↦ hbu y h, fun h ↦ h ▸ hbm⟩

private theorem negCode_sub_ct {n : ℕ} {C : ZFSet.{u}} (hC : C ⊆ codeBase (zfNat n)) :
    negCode C ⊆ codeBase (zfNat n) := fun _ hw ↦ by
  unfold negCode at hw
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
  · obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hsh
    exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0),
      (ZFSet.pair_mem_prod.mp (hC hsy)).2⟩

private theorem unionCode_sub_ct {n : ℕ} {F : ZFSet.{u}} :
    unionCode n F ⊆ codeBase (zfNat n) := fun _ hw ↦ by
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
  · exact (ZFSet.mem_sep.mp hsh).1

private theorem pairSep_mem_dom_ct {W : Set ZFSet.{u}} [TransitiveModel W]
    {P : ZFSet.{u} → ZFSet.{u} → Prop} {A B : ZFSet.{u}}
    (hdef : Definable2 W fun a b ↦ a ∈ A ∧ P a b) (hA : A ∈ W) (hB : B ∈ W) :
    ZFSet.pairSep P A B ∈ W := by
  have heq : ZFSet.pairSep P A B = ZFSet.pairSep (fun a b ↦ a ∈ A ∧ P a b) A B := by
    ext z; simp only [ZFSet.mem_pairSep]
    exact exists_congr fun a ↦ and_congr_right fun ha ↦
      exists_congr fun b ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ ⟨fun h ↦ ⟨ha, h⟩, (·.2)⟩
  rw [heq]; exact pairSep_mem hdef hA hB

private theorem codeHIdx_valid_shift {c : CodeHIdx} {l m d : ℕ} {ρ : ℕ → ZFSet.{u}}
    {xs : List ZFSet.{u}} (_hxs : xs.length = d) (hc : c.Valid l m ρ) :
    (c.shift d).Valid l m (fun i ↦ if i < d then xs.getD i ∅ else ρ (i - d)) := by
  have hget : ∀ k, (if k + d < d then xs.getD (k + d) ∅ else ρ (k + d - d)) = ρ k := fun k ↦ by
    simp [Nat.not_lt.mpr (Nat.le_add_left d k)]
  exact ⟨(hget c.iω).trans hc.hω, (hget c.i0).trans hc.h0, (hget c.i1).trans hc.h1,
    (hget c.i2).trans hc.h2, (hget c.ifsq).trans hc.hfs, (hget c.izl).trans hc.hl,
    (hget c.izm).trans hc.hm, (hget c.icll).trans hc.hcll, (hget c.iclm).trans hc.hclm,
    (hget c.ish).trans hc.hsh, (hget c.icbn).trans hc.hcbn, (hget c.icbm).trans hc.hcbm⟩

private theorem codeHIdx_valid_cons {c : CodeHIdx} {l m d : ℕ} {x : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} (hc : (c.shift d).Valid l m ρ) :
    (c.shift (d + 1)).Valid l m (envCons x ρ) := by
  have h : ∀ k, envCons x ρ (k + (d + 1)) = ρ (k + d) := fun k ↦ by
    rw [show k + (d + 1) = (k + d) + 1 by omega]; exact envCons_succ _ _ _
  exact ⟨(h c.iω).trans hc.hω, (h c.i0).trans hc.h0, (h c.i1).trans hc.h1,
    (h c.i2).trans hc.h2, (h c.ifsq).trans hc.hfs, (h c.izl).trans hc.hl,
    (h c.izm).trans hc.hm, (h c.icll).trans hc.hcll, (h c.iclm).trans hc.hclm,
    (h c.ish).trans hc.hsh, (h c.icbn).trans hc.hcbn, (h c.icbm).trans hc.hcbm⟩

/-! ### 2. `ht_isLeafStepCode_iff'`, `ht_isNegStepCode_iff'`, `ht_isUnStepCode_iff'` -/

set_option linter.longDeclaration false in
/-- Guarded version of `ht_isLeafStepCode_iff`. -/
theorem ht_isLeafStepCode_iff' {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {l m : ℕ} (hlm : 0 < l + m) (c : CodeHIdx)
    (G : (ℕ → ZFSet.{u}) → Prop)
    (iout iel iRC is : ℕ)
    (hel_cod : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ → G ρ →
      ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (apply (ρ iel) k) ∈ ρ iel ∧
        ∀ y, ZFSet.pair k y ∈ ρ iel → y = apply (ρ iel) k)
    (hRC_sub : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ → G ρ →
      ∀ y ∈ codeLabel (zfNat l), apply (ρ iRC) (ZFSet.pair (ρ is) y) ∈ W ∧
        apply (ρ iRC) (ZFSet.pair (ρ is) y) ⊆ codeBase (zfNat (l + m)) ∧
        ZFSet.pair (ZFSet.pair (ρ is) y) (apply (ρ iRC) (ZFSet.pair (ρ is) y)) ∈ ρ iRC ∧
        ∀ c', ZFSet.pair (ZFSet.pair (ρ is) y) c' ∈ ρ iRC →
          c' = apply (ρ iRC) (ZFSet.pair (ρ is) y)) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ → G ρ →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔
        ρ iout = leafStepCode W l m (ρ iel) (ρ iRC) (ρ is)) := by
  let n := l + m
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  obtain ⟨φcy, hφcy⟩ := ht_isCylCodeSet_iff hθW hθReg hωθ 0 5 4 3 (c.i0 + 8) (c.i2 + 8)
  obtain ⟨φpi, hφpi⟩ := ht_isPairInterCode_iff hθW hθReg hωθ n 6 1 0
    (c.iω + 8) (c.i0 + 8) (c.i1 + 8) (c.ifsq + 8)
  obtain ⟨φe, hφe⟩ := ht_isEmptyCode_iff hθW hθReg hωθ hlm 0
    (c.iω + 2) (c.i0 + 2) (c.i1 + 2) (c.i2 + 2) (c.ifsq + 2)
  have h_pos : HThetaFormula W θ fun τ ↦
      ∃ i ∈ τ (c.izl + 2), ∃ j ∈ τ (c.iω + 2), ∃ b ∈ τ (c.iω + 2),
      ∃ y ∈ heredCardLtIn W θ, ZFSet.pair (τ 1) y ∈ τ (iel + 2) ∧
        y = ZFSet.pair (τ (c.i2 + 2)) (ZFSet.pair i (ZFSet.pair j b)) ∧
        ∃ c1 ∈ heredCardLtIn W θ, ZFSet.pair (ZFSet.pair (τ (is + 2)) y) c1 ∈ τ (iRC + 2) ∧
        ∃ c2 ∈ heredCardLtIn W θ,
          Realize { z | z ∈ heredCardLtIn W θ } φcy
            (envCons c2 (envCons c1 (envCons y (envCons b (envCons j (envCons i τ)))))) ∧
          Realize { z | z ∈ heredCardLtIn W θ } φpi
            (envCons c2 (envCons c1 (envCons y (envCons b (envCons j (envCons i τ)))))) := by
    have hf := HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (c.izl + 3))).and
      (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (c.iω + 4))).and
        (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (c.iω + 5))).and
          (HThetaFormula.ex ((HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ (.var 5) (.var 0)) (.var (iel + 6))).and
            ((HThetaFormula.eq (.var 0)
                (HThetaTerm.pair hθW hθReg hωθ (.var (c.i2 + 6))
                  (HThetaTerm.pair hθW hθReg hωθ (.var 3)
                    (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 1))))).and
             (HThetaFormula.ex ((HThetaFormula.mem
                 (HThetaTerm.pair hθW hθReg hωθ
                   (HThetaTerm.pair hθW hθReg hωθ (.var (is + 7)) (.var 1)) (.var 0))
                 (.var (iRC + 7))).and
               (HThetaFormula.ex
                 ((⟨φcy, fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).and
                  ⟨φpi, fun _ _ ↦ Iff.rfl⟩))))))))))))
    exact hf.of_iff fun τ hτ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact exists_congr fun i ↦
        ⟨fun ⟨_, hi, j, _, hj, b, _, hb, h⟩ ↦ ⟨hi, j, hj, b, hb, h⟩,
         fun ⟨hi, j, hj, b, hb, h⟩ ↦
          ⟨hH _ (hτ (c.izl + 2)) hi, hi, j, hH _ (hτ (c.iω + 2)) hj, hj,
           b, hH _ (hτ (c.iω + 2)) hb, hb, h⟩⟩
  have h_neg : HThetaFormula W θ fun τ ↦
      (∀ i ∈ τ (c.izl + 2), ∀ j ∈ τ (c.iω + 2), ∀ b ∈ τ (c.iω + 2),
        ∀ y ∈ heredCardLtIn W θ, ZFSet.pair (τ 1) y ∈ τ (iel + 2) →
          y ≠ ZFSet.pair (τ (c.i2 + 2)) (ZFSet.pair i (ZFSet.pair j b))) ∧
      Realize { z | z ∈ heredCardLtIn W θ } φe τ :=
    ((HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (c.izl + 3))).imp
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (c.iω + 4))).imp
        (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (c.iω + 5))).imp
          (HThetaFormula.all ((HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ (.var 5) (.var 0)) (.var (iel + 6))).imp
            (HThetaFormula.not (HThetaFormula.eq (.var 0)
              (HThetaTerm.pair hθW hθReg hωθ (.var (c.i2 + 6))
                (HThetaTerm.pair hθW hθReg hωθ (.var 3)
                  (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 1)))))))))))))).and
    ⟨φe, fun _ _ ↦ Iff.rfl⟩).of_iff fun τ hτ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact and_congr_left fun _ ↦
        ⟨fun h i hi j hj b hb ↦
          h i (hH _ (hτ (c.izl + 2)) hi) hi j (hH _ (hτ (c.iω + 2)) hj) hj
            b (hH _ (hτ (c.iω + 2)) hb) hb,
         fun h i _ hi j _ hj b _ hb ↦ h i hi j hj b hb⟩
  obtain ⟨φP, hφP_raw⟩ := h_pos.or h_neg
  let P : (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop := fun ρ k D ↦
    (∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      apply (ρ iel) k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
      D = pairInterCode W n (apply (ρ iRC) (ZFSet.pair (ρ is) (apply (ρ iel) k)))
        (cylCodeSet i j b)) ∨
    ((∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
      apply (ρ iel) k ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∧
      D = emptyCode W n)
  refine ht_isUnionOfPairSep_iff' hθW hθReg hωθ c iout G P φP ?_ ?_
  · intro ρ hρ hc hG k hk D hDH _
    have hτH : ∀ i, envCons D (envCons k ρ) i ∈ heredCardLtIn W θ := fun i ↦ by
      rcases i with _ | _ | j
      · exact hDH
      · exact hH _ (hc.hω ▸ hρ c.iω) hk
      · exact hρ j
    obtain ⟨hel_m, hel_u⟩ := hel_cod ρ hρ hc hG k hk
    have hyH : apply (ρ iel) k ∈ heredCardLtIn W θ :=
      hH _ (hH _ (hH _ (hρ iel) hel_m) (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    refine (hφP_raw _ hτH).trans (or_congr ?_ ?_)
    · simp only [envCons_succ, hc.hl, hc.hω, hc.h2]
      refine exists_congr fun i ↦ and_congr_right fun hi ↦
        exists_congr fun j ↦ and_congr_right fun hj ↦
        exists_congr fun b ↦ and_congr_right fun hb ↦ ?_
      have hiH := hH _ (hc.hl ▸ hρ c.izl) hi
      have hjH := hH _ (hc.hω ▸ hρ c.iω) hj
      have hbH := hH _ (hc.hω ▸ hρ c.iω) hb
      obtain ⟨i', hi'_eq⟩ := index_cases hi
      have hin : i ∈ zfNat n := hi'_eq ▸ zfNat_mem_iff.mpr (by omega)
      have hyl : ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∈ codeLabel (zfNat l) :=
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega 2, ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
          i, hi, j, hj, b, hb, rfl⟩))
      constructor
      · rintro ⟨y, _, hye, hyl', c1, _, hc1m, c2, hc2H, hcy, hpi⟩
        have hy_eq : y = apply (ρ iel) k := hel_u y hye; subst hy_eq
        obtain ⟨hc1_m, hc1_s, _, hc1_u⟩ := hRC_sub ρ hρ hc hG _ (hyl'.symm ▸ hyl)
        have hc1_eq : c1 = apply (ρ iRC) (ZFSet.pair (ρ is) (apply (ρ iel) k)) := hc1_u c1 hc1m
        subst hc1_eq
        have hσH : ∀ idx, envCons c2
            (envCons (apply (ρ iRC) (ZFSet.pair (ρ is) (apply (ρ iel) k)))
              (envCons (apply (ρ iel) k) (envCons b (envCons j
                (envCons i (envCons D (envCons k ρ))))))) idx ∈ heredCardLtIn W θ := fun idx ↦ by
          rcases idx with _ | _ | _ | _ | _ | _ | idx
          · exact hc2H
          · exact codeSub_mem_H hθW hθReg hωθ hc1_m hc1_s
          · exact hyH
          · exact hbH
          · exact hjH
          · exact hiH
          · exact hτH idx
        have hc2_eq : c2 = cylCodeSet i j b := (hφcy _ hσH hc.h0 hc.h2).mp hcy
        subst hc2_eq
        exact ⟨hyl', (hφpi _ hσH hc.hω hc.h0 hc.h1 hc.hfs hc1_s
          (cylCodeSet_sub hin hj hb)).mp hpi⟩
      · rintro ⟨hy_eq, hD⟩
        obtain ⟨hc1_m, hc1_s, hc1_mem, _⟩ := hRC_sub ρ hρ hc hG _ (hy_eq.symm ▸ hyl)
        have hc1_H := codeSub_mem_H hθW hθReg hωθ hc1_m hc1_s
        have hc2_m : cylCodeSet i j b ∈ W := singleton_mem (pair_mem (empty_mem W)
          (pair_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 2))
            (pair_mem (TransitiveModel.trans (M := W) omega_mem
                (hi'_eq ▸ zfNat_mem_omega i'.val))
              (pair_mem (TransitiveModel.trans (M := W) omega_mem hj)
                (TransitiveModel.trans (M := W) omega_mem hb)))))
        have hc2_H := codeSub_mem_H hθW hθReg hωθ hc2_m (cylCodeSet_sub hin hj hb)
        have hσH : ∀ idx, envCons (cylCodeSet i j b)
            (envCons (apply (ρ iRC) (ZFSet.pair (ρ is) (apply (ρ iel) k)))
              (envCons (apply (ρ iel) k) (envCons b (envCons j
                (envCons i (envCons D (envCons k ρ))))))) idx ∈ heredCardLtIn W θ := fun idx ↦ by
          rcases idx with _ | _ | _ | _ | _ | _ | idx
          · exact hc2_H
          · exact hc1_H
          · exact hyH
          · exact hbH
          · exact hjH
          · exact hiH
          · exact hτH idx
        exact ⟨_, hyH, hel_m, hy_eq, _, hc1_H, hc1_mem, _, hc2_H,
          (hφcy _ hσH hc.h0 hc.h2).mpr rfl,
          (hφpi _ hσH hc.hω hc.h0 hc.h1 hc.hfs hc1_s
            (cylCodeSet_sub hin hj hb)).mpr hD⟩
    · simp only [envCons_succ, hc.hl, hc.hω, hc.h2]
      exact and_congr
        ⟨fun h i hi j hj b hb ↦ h i hi j hj b hb _ hyH hel_m,
         fun h i hi j hj b hb y _ hye ↦ by rw [hel_u y hye]; exact h i hi j hj b hb⟩
        (hφe _ hτH hc.hω hc.h0 hc.h1 hc.h2 hc.hfs)
  · intro ρ hρ hc hG k hk
    by_cases hex : ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        apply (ρ iel) k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))
    · obtain ⟨i, hi, j, hj, b, hb, hy⟩ := hex
      obtain ⟨i', hi'_eq⟩ := index_cases hi
      have hyl : ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∈ codeLabel (zfNat l) :=
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega 2, ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
          i, hi, j, hj, b, hb, rfl⟩))
      obtain ⟨hc1_m, _, _, _⟩ := hRC_sub ρ hρ hc hG _ (hy.symm ▸ hyl)
      have hc2_m : cylCodeSet i j b ∈ W := singleton_mem (pair_mem (empty_mem W)
        (pair_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 2))
          (pair_mem (TransitiveModel.trans (M := W) omega_mem
              (hi'_eq ▸ zfNat_mem_omega i'.val))
            (pair_mem (TransitiveModel.trans (M := W) omega_mem hj)
              (TransitiveModel.trans (M := W) omega_mem hb)))))
      refine ⟨_, pairInterCode_mem hc1_m hc2_m, pairInterCode_sub,
        .inl ⟨i, hi, j, hj, b, hb, hy, rfl⟩, fun D' _ hP' ↦ ?_⟩
      rcases hP' with ⟨i', _, j', _, b', _, hy', hD'⟩ | ⟨hn, _⟩
      · obtain ⟨_, hp1⟩ := ZFSet.pair_inj.mp (hy.symm.trans hy')
        obtain ⟨rfl, hp2⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        exact hD'
      · exact (hn i hi j hj b hb hy).elim
    · push Not at hex
      refine ⟨emptyCode W n, emptyCode_mem n, emptyCode_sub, .inr ⟨hex, rfl⟩, fun D' _ hP' ↦ ?_⟩
      rcases hP' with ⟨i, hi, j, hj, b, hb, hy, _⟩ | ⟨_, hD'⟩
      · exact (hex i hi j hj b hb hy).elim
      · exact hD'

set_option linter.longDeclaration false in
/-- Guarded version of `ht_isNegStepCode_iff`. -/
theorem ht_isNegStepCode_iff' {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {l m : ℕ} (hlm : 0 < l + m) (c : CodeHIdx)
    (G : (ℕ → ZFSet.{u}) → Prop)
    (iout ieα iRC iRrk iF iγ is : ℕ)
    (hdom : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ → G ρ →
      ρ is ∈ finSeqs ZFSet.omega.{u} ∧
      (∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (apply (ρ ieα) k) ∈ ρ ieα ∧
        ∀ a, ZFSet.pair k a ∈ ρ ieα → a = apply (ρ ieα) k) ∧
      (∀ k ∈ ZFSet.omega.{u}, ∀ a, ZFSet.pair k a ∈ ρ ieα → a ∈ ρ iγ →
        (apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) (zfNat 0)) a) ∈ W ∧
          apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) (zfNat 0)) a) ⊆ codeBase (zfNat (l + m)) ∧
          (∀ r, ZFSet.pair (ZFSet.pair (snocSeq (ρ is) (zfNat 0)) a) r ∈ ρ iRrk ↔
            r = apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) (zfNat 0)) a))) ∧
        (apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) (zfNat 0))) ∈ W ∧
          apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) (zfNat 0))) ⊆ codeBase (zfNat (l + m)) ∧
          (∀ f, ZFSet.pair (ZFSet.pair a (snocSeq (ρ is) (zfNat 0))) f ∈ ρ iF ↔
            f = apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) (zfNat 0)))))) ∧
      (apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 0)) ∈ W ∧
        apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 0)) ⊆ codeBase (zfNat (l + m)) ∧
        (∀ c1, ZFSet.pair (ZFSet.pair (ρ is) (zfNat 0)) c1 ∈ ρ iRC ↔
          c1 = apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 0))))) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ → G ρ →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔
        ρ iout = negStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) (ρ iγ) (ρ is)) := by
  let n := l + m
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  let c3 := c.shift 3
  obtain ⟨φsn, hφsn⟩ := ht_isSnocSeq_iff hθW hθReg hωθ 2 (is + 3) (c.i0 + 3) (c.iω + 3)
  obtain ⟨φpi_out, hφpi_out⟩ := ht_isPairInterCode_iff hθW hθReg hωθ n
    (iout + 3) 1 0 (c.iω + 3) (c.i0 + 3) (c.i1 + 3) (c.ifsq + 3)
  obtain ⟨φneg, hφneg⟩ := ht_isNegCode_iff hθW hθReg hωθ n 0 1
    (c.iω + 9) (c.i0 + 9) (c.ifsq + 9)
  obtain ⟨φpi_in, hφpi_in⟩ := ht_isPairInterCode_iff hθW hθReg hωθ n 4 2 0
    (c.iω + 9) (c.i0 + 9) (c.i1 + 9) (c.ifsq + 9)
  obtain ⟨φe, hφe⟩ := ht_isEmptyCode_iff hθW hθReg hωθ hlm 1
    (c.iω + 6) (c.i0 + 6) (c.i1 + 6) (c.i2 + 6) (c.ifsq + 6)
  have h_pos : HThetaFormula W θ fun σ ↦
      ∃ a ∈ heredCardLtIn W θ, ZFSet.pair (σ 1) a ∈ σ (ieα + 5) ∧ a ∈ σ (iγ + 5) ∧
      ∃ r ∈ heredCardLtIn W θ, ZFSet.pair (ZFSet.pair (σ 4) a) r ∈ σ (iRrk + 5) ∧
      ∃ f ∈ heredCardLtIn W θ, ZFSet.pair (ZFSet.pair a (σ 4)) f ∈ σ (iF + 5) ∧
      ∃ nf ∈ heredCardLtIn W θ,
        Realize { z | z ∈ heredCardLtIn W θ } φneg
          (envCons nf (envCons f (envCons r (envCons a σ)))) ∧
        Realize { z | z ∈ heredCardLtIn W θ } φpi_in
          (envCons nf (envCons f (envCons r (envCons a σ)))) := by
    have hf := HThetaFormula.ex
      ((HThetaFormula.mem (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 0))
          (.var (ieα + 6))).and
       ((HThetaFormula.mem (.var 0) (.var (iγ + 6))).and
        (HThetaFormula.ex
          ((HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ
                (HThetaTerm.pair hθW hθReg hωθ (.var 6) (.var 1)) (.var 0))
              (.var (iRrk + 7))).and
           (HThetaFormula.ex
             ((HThetaFormula.mem
                 (HThetaTerm.pair hθW hθReg hωθ
                   (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 7)) (.var 0))
                 (.var (iF + 8))).and
              (HThetaFormula.ex
                ((⟨φneg, fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).and
                 ⟨φpi_in, fun _ _ ↦ Iff.rfl⟩))))))))
    exact hf.of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  have h_neg : HThetaFormula W θ fun σ ↦
      ∃ a ∈ heredCardLtIn W θ, ZFSet.pair (σ 1) a ∈ σ (ieα + 5) ∧ a ∉ σ (iγ + 5) ∧
        Realize { z | z ∈ heredCardLtIn W θ } φe (envCons a σ) := by
    have hf := HThetaFormula.ex
      ((HThetaFormula.mem (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 0))
          (.var (ieα + 6))).and
       ((HThetaFormula.not (HThetaFormula.mem (.var 0) (.var (iγ + 6)))).and
        ⟨φe, fun _ _ ↦ Iff.rfl⟩))
    exact hf.of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨φP, hφP_raw⟩ := h_pos.or h_neg
  let P : (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop := fun τ k D ↦
    (apply (τ (ieα + 3)) k ∈ τ (iγ + 3) ∧
      D = pairInterCode W n
        (apply (τ (iRrk + 3)) (ZFSet.pair (τ 2) (apply (τ (ieα + 3)) k)))
        (negCode (apply (τ (iF + 3)) (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2))))) ∨
    (apply (τ (ieα + 3)) k ∉ τ (iγ + 3) ∧ D = emptyCode W n)
  let Gτ : (ℕ → ZFSet.{u}) → Prop := fun τ ↦
    G (fun i ↦ τ (i + 3)) ∧ τ 2 = snocSeq (τ (is + 3)) (zfNat 0)
  obtain ⟨φu, hφu⟩ := ht_isUnionOfPairSep_iff' hθW hθReg hωθ (l := l) (m := m) c3 0 Gτ P φP
    (fun τ hτ hc3 ⟨hG, hs0⟩ k hk D hDH _ ↦ by
      have hρH : ∀ i, τ (i + 3) ∈ heredCardLtIn W θ := fun i ↦ hτ (i + 3)
      have hρc : c.Valid l m (fun i ↦ τ (i + 3)) :=
        ⟨hc3.hω, hc3.h0, hc3.h1, hc3.h2, hc3.hfs, hc3.hl, hc3.hm,
         hc3.hcll, hc3.hclm, hc3.hsh, hc3.hcbn, hc3.hcbm⟩
      obtain ⟨_, heα, hrf, _⟩ := hdom _ hρH hρc hG
      have hσH : ∀ i, envCons D (envCons k τ) i ∈ heredCardLtIn W θ := fun i ↦ by
        rcases i with _ | _ | j
        · exact hDH
        · exact hH _ (hc3.hω ▸ hτ c3.iω) hk
        · exact hτ j
      obtain ⟨ha_m, ha_u⟩ := heα k hk
      have haH : apply (τ (ieα + 3)) k ∈ heredCardLtIn W θ :=
        hH _ (hH _ (hH _ (hτ (ieα + 3)) ha_m) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      refine (hφP_raw _ hσH).trans (or_congr ?_ ?_)
      · constructor
        · rintro ⟨a, _, ha_mem, ha_γ, r, _, hr_mem, f, _, hf_mem, nf, hnfH, hnf, hpi⟩
          have ha_eq := ha_u a ha_mem; subst ha_eq
          obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf k hk _ ha_mem ha_γ
          have hr_eq := (hru r).mp (hs0 ▸ hr_mem); subst hr_eq
          have hf_eq := (hfu f).mp (hs0 ▸ hf_mem); subst hf_eq
          have henvH : ∀ i, envCons nf
              (envCons (apply (τ (iF + 3)) (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2)))
              (envCons (apply (τ (iRrk + 3)) (ZFSet.pair (τ 2) (apply (τ (ieα + 3)) k)))
              (envCons (apply (τ (ieα + 3)) k) (envCons D (envCons k τ))))) i ∈
              heredCardLtIn W θ := fun i ↦ by
            rcases i with _ | _ | _ | _ | j
            · exact hnfH
            · exact hs0.symm ▸ codeSub_mem_H hθW hθReg hωθ hfW hfs
            · exact hs0.symm ▸ codeSub_mem_H hθW hθReg hωθ hrW hrs
            · exact haH
            · exact hσH j
          have hnf_eq := (hφneg _ henvH hc3.hω hc3.h0 hc3.hfs (hs0.symm ▸ hfs)).mp (hs0 ▸ hnf)
          have hnf_eq' : nf = negCode (apply (τ (iF + 3))
              (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2))) := by
            simpa [envCons_zero, envCons_succ] using hnf_eq
          subst hnf_eq'
          exact ⟨ha_γ, (hφpi_in _ henvH hc3.hω hc3.h0 hc3.h1 hc3.hfs (hs0.symm ▸ hrs)
            (negCode_sub_ct (hs0.symm ▸ hfs))).mp (hs0 ▸ hpi)⟩
        · rintro ⟨ha_γ, hD⟩
          obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf k hk _ ha_m ha_γ
          have hnfW := negCode_mem hfW
          have hnfH := codeSub_mem_H hθW hθReg hωθ hnfW (negCode_sub_ct hfs)
          have henvH : ∀ i, envCons (negCode (apply (τ (iF + 3))
              (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2))))
              (envCons (apply (τ (iF + 3)) (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2)))
              (envCons (apply (τ (iRrk + 3)) (ZFSet.pair (τ 2) (apply (τ (ieα + 3)) k)))
              (envCons (apply (τ (ieα + 3)) k) (envCons D (envCons k τ))))) i ∈
              heredCardLtIn W θ := fun i ↦ by
            rcases i with _ | _ | _ | _ | j
            · exact hs0.symm ▸ hnfH
            · exact hs0.symm ▸ codeSub_mem_H hθW hθReg hωθ hfW hfs
            · exact hs0.symm ▸ codeSub_mem_H hθW hθReg hωθ hrW hrs
            · exact haH
            · exact hσH j
          exact ⟨_, haH, ha_m, ha_γ,
            _, hs0.symm ▸ codeSub_mem_H hθW hθReg hωθ hrW hrs,
            by simp only [envCons_succ]; rw [hs0]; exact (hru _).mpr rfl,
            _, hs0.symm ▸ codeSub_mem_H hθW hθReg hωθ hfW hfs,
            by simp only [envCons_succ]; rw [hs0]; exact (hfu _).mpr rfl,
            _, hs0.symm ▸ hnfH,
            (hφneg _ henvH hc3.hω hc3.h0 hc3.hfs (hs0.symm ▸ hfs)).mpr rfl,
            (hφpi_in _ henvH hc3.hω hc3.h0 hc3.h1 hc3.hfs (hs0.symm ▸ hrs)
              (negCode_sub_ct (hs0.symm ▸ hfs))).mpr hD⟩
      · constructor
        · rintro ⟨a, _, ha_mem, ha_ng, hDe⟩
          have ha_eq := ha_u a ha_mem; subst ha_eq
          exact ⟨ha_ng, (hφe (envCons _ (envCons D (envCons k τ)))
            (fun i ↦ by cases i with | zero => exact haH | succ j => exact hσH j)
            hc3.hω hc3.h0 hc3.h1 hc3.h2 hc3.hfs).mp hDe⟩
        · rintro ⟨ha_ng, hD⟩
          exact ⟨_, haH, ha_m, ha_ng,
            (hφe (envCons _ (envCons D (envCons k τ)))
              (fun i ↦ by cases i with | zero => exact haH | succ j => exact hσH j)
              hc3.hω hc3.h0 hc3.h1 hc3.h2 hc3.hfs).mpr hD⟩)
    (fun τ hτ hc3 ⟨hG, hs0⟩ k hk ↦ by
      have hρH : ∀ i, τ (i + 3) ∈ heredCardLtIn W θ := fun i ↦ hτ (i + 3)
      have hρc : c.Valid l m (fun i ↦ τ (i + 3)) :=
        ⟨hc3.hω, hc3.h0, hc3.h1, hc3.h2, hc3.hfs, hc3.hl, hc3.hm,
         hc3.hcll, hc3.hclm, hc3.hsh, hc3.hcbn, hc3.hcbm⟩
      obtain ⟨_, heα, hrf, _⟩ := hdom _ hρH hρc hG
      by_cases ha_γ : apply (τ (ieα + 3)) k ∈ τ (iγ + 3)
      · obtain ⟨⟨hrW, _, _⟩, ⟨hfW, _, _⟩⟩ := hrf k hk _ (heα k hk).1 ha_γ
        refine ⟨_, pairInterCode_mem (hs0.symm ▸ hrW) (negCode_mem (hs0.symm ▸ hfW)),
          pairInterCode_sub, .inl ⟨ha_γ, rfl⟩, fun D' _ hP' ↦
            hP'.elim (·.2) fun ⟨hn, _⟩ ↦ (hn ha_γ).elim⟩
      · refine ⟨emptyCode W n, emptyCode_mem n, emptyCode_sub, .inr ⟨ha_γ, rfl⟩,
          fun D' _ hP' ↦ hP'.elim (fun ⟨hy, _⟩ ↦ (ha_γ hy).elim) (·.2)⟩)
  obtain ⟨φrc, hφrc⟩ := HThetaFormula.mem
    (HThetaTerm.pair hθW hθReg hωθ
      (HThetaTerm.pair hθW hθReg hωθ (.var (is + 3)) (.var (c.i0 + 3))) (.var 1))
    (.var (iRC + 3))
  refine ⟨.ex (.ex (.ex (.and φsn (.and φrc (.and φu φpi_out))))), fun ρ hρ hc hG ↦ ?_⟩
  obtain ⟨hs_fs, heα, hrf, hc1W, hc1s, hc1u⟩ := hdom ρ hρ hc hG
  let s0 := snocSeq (ρ is) (zfNat 0)
  let c1 := apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 0))
  let g0 := ZFSet.pairSep (fun k D ↦
      (apply (ρ ieα) k ∈ ρ iγ ∧
        D = pairInterCode W n (apply (ρ iRrk) (ZFSet.pair s0 (apply (ρ ieα) k)))
          (negCode (apply (ρ iF) (ZFSet.pair (apply (ρ ieα) k) s0)))) ∨
      (apply (ρ ieα) k ∉ ρ iγ ∧ D = emptyCode W n))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  let u0 := unionCode n g0
  have hs0_fs : s0 ∈ finSeqs ZFSet.omega.{u} := snocSeq_mem_finSeqs hs_fs (zfNat_mem_omega 0)
  have hs0_H : s0 ∈ heredCardLtIn W θ := hH _ (hc.hfs ▸ hρ c.ifsq) hs0_fs
  have hc1_H : c1 ∈ heredCardLtIn W θ := codeSub_mem_H hθW hθReg hωθ hc1W hc1s
  have hg0_m : g0 ∈ W := by
    have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
      codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
    have _ : ρ ieα ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ ieα)).1
    have _ : ρ iγ ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ iγ)).1
    have _ : ρ iRrk ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ iRrk)).1
    have _ : ρ iF ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ iF)).1
    have _ : s0 ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp hs0_H).1
    have _ : emptyCode W n ∈ W := emptyCode_mem n
    have _ : powersetIn W (codeBase (zfNat n)) ∈ W := powersetIn_mem hcb_m
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have hdn := def_negCode_cr (W := W) n
    have hdpi := def_pairInterCode_cr (W := W) n
    have h1d : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
        ∃ a ∈ ρ iγ, ZFSet.pair k a ∈ ρ ieα ∧
        ∃ r ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair s0 a) r ∈ ρ iRrk ∧
        ∃ f ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair a s0) f ∈ ρ iF ∧
        ∃ nf ∈ powersetIn W (codeBase (zfNat n)),
          (f ⊆ codeBase (zfNat n) ∧ nf = negCode f) ∧
          (r ⊆ codeBase (zfNat n) ∧ nf ⊆ codeBase (zfNat n) ∧
            D = pairInterCode W n r nf) := by zfdef [hdn, hdpi]
    have h2d : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
        (∃ a ∈ W, ZFSet.pair k a ∈ ρ ieα ∧ a ∉ ρ iγ) ∧ D = emptyCode W n := by zfdef
    refine pairSep_mem_dom_ct ((h1d.or h2d).of_iff fun σ _ ↦ ?_) omega_mem (powersetIn_mem hcb_m)
    constructor
    · rintro (⟨hk, a, haγ, ham, r, _, hrm, f, _, hfm, nf, _, ⟨hfs, rfl⟩, ⟨_, _, hD⟩⟩ |
        ⟨hk, ⟨a, _, ham, hang⟩, hD⟩)
      · have ha_eq := (heα (σ 0) hk).2 a ham; subst ha_eq
        obtain ⟨⟨_, _, hru⟩, ⟨_, _, hfu⟩⟩ := hrf (σ 0) hk _ ham haγ
        exact ⟨hk, .inl ⟨haγ, by rw [← (hru r).mp hrm, ← (hfu f).mp hfm]; exact hD⟩⟩
      · have ha_eq := (heα (σ 0) hk).2 a ham; subst ha_eq
        exact ⟨hk, .inr ⟨hang, hD⟩⟩
    · rintro ⟨hk, ⟨haγ, hD⟩ | ⟨hang, hD⟩⟩
      · obtain ⟨ha_m, _⟩ := heα (σ 0) hk
        obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf (σ 0) hk _ ha_m haγ
        exact .inl ⟨hk, _, haγ, ha_m,
          _, (mem_powersetIn hcb_m).mpr ⟨hrW, hrs⟩, (hru _).mpr rfl,
          _, (mem_powersetIn hcb_m).mpr ⟨hfW, hfs⟩, (hfu _).mpr rfl,
          _, (mem_powersetIn hcb_m).mpr ⟨negCode_mem hfW, negCode_sub_ct hfs⟩,
          ⟨hfs, rfl⟩, ⟨hrs, negCode_sub_ct hfs, hD⟩⟩
      · obtain ⟨ha_m, _⟩ := heα (σ 0) hk
        have haW : apply (ρ ieα) (σ 0) ∈ W :=
          ((mem_heredCardLtIn hθW hθReg.1).mp
            (hH _ (hH _ (hH _ (hρ ieα) ha_m) (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))).1
        exact .inr ⟨hk, ⟨_, haW, ha_m, hang⟩, hD⟩
  have hu0_sub : u0 ⊆ codeBase (zfNat n) := unionCode_sub_ct
  have hu0_H : u0 ∈ heredCardLtIn W θ := codeSub_mem_H hθW hθReg hωθ (unionCode_mem n hg0_m) hu0_sub
  simp only [realize_ex, realize_and, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨s0', hs0'H, c1', hc1'H, u0', hu0'H, hsn, hrc, hu, hpi⟩
    have hτH : ∀ i, envCons u0' (envCons c1' (envCons s0' ρ)) i ∈ heredCardLtIn W θ := fun i ↦ by
      rcases i with _ | _ | _ | j
      · exact hu0'H
      · exact hc1'H
      · exact hs0'H
      · exact hρ j
    have hs0'_eq : s0' = s0 := by
      have := (hφsn _ hτH hc.hω hs_fs (by simp [envCons_succ, hc.h0, zfNat_mem_omega])).mp hsn
      simpa [envCons_zero, envCons_succ, hc.h0] using this
    subst hs0'_eq
    have hc1'_eq : c1' = c1 := by
      have := (hφrc _ hτH).mp hrc
      simp only [envCons_zero, envCons_succ, hc.h0] at this
      exact (hc1u c1').mp this
    subst hc1'_eq
    have hc3τ : c3.Valid l m (envCons u0' (envCons c1 (envCons s0 ρ))) :=
      ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
       hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
    have hu0'_eq : u0' = u0 := (hφu _ hτH hc3τ ⟨hG, rfl⟩).mp hu
    subst hu0'_eq
    exact (hφpi_out _ hτH hc.hω hc.h0 hc.h1 hc.hfs hc1s hu0_sub).mp hpi
  · intro hout
    have hτH : ∀ i, envCons u0 (envCons c1 (envCons s0 ρ)) i ∈ heredCardLtIn W θ := fun i ↦ by
      rcases i with _ | _ | _ | j
      · exact hu0_H
      · exact hc1_H
      · exact hs0_H
      · exact hρ j
    have hc3τ : c3.Valid l m (envCons u0 (envCons c1 (envCons s0 ρ))) :=
      ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
       hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
    refine ⟨s0, hs0_H, c1, hc1_H, u0, hu0_H,
      (hφsn _ hτH hc.hω hs_fs (by simp [envCons_succ, hc.h0, zfNat_mem_omega])).mpr
        (by simp [envCons_zero, envCons_succ, hc.h0, s0]),
      (hφrc _ hτH).mpr (by simp only [envCons_succ, envCons_zero, hc.h0]; exact (hc1u c1).mpr rfl),
      (hφu _ hτH hc3τ ⟨hG, rfl⟩).mpr rfl,
      (hφpi_out _ hτH hc.hω hc.h0 hc.h1 hc.hfs hc1s hu0_sub).mpr hout⟩

set_option linter.longDeclaration false in
/-- Guarded `HThetaFormula` asserting
`ρ iout = unStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) (ρ iγ) (ρ is)`. -/
theorem ht_isUnStepCode_iff' {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {l m : ℕ} (hlm : 0 < l + m) (c : CodeHIdx)
    (G : (ℕ → ZFSet.{u}) → Prop)
    (iout ieα iRC iRrk iF iγ is : ℕ)
    (hdom : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ → G ρ →
      ρ is ∈ finSeqs ZFSet.omega.{u} ∧
      (∀ j ∈ ZFSet.omega.{u}, ZFSet.pair j (apply (ρ ieα) j) ∈ ρ ieα ∧
        ∀ a, ZFSet.pair j a ∈ ρ ieα → a = apply (ρ ieα) j) ∧
      (∀ k ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ∀ a, ZFSet.pair j a ∈ ρ ieα → a ∈ ρ iγ →
        (apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) k) a) ∈ W ∧
          apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) k) a) ⊆ codeBase (zfNat (l + m)) ∧
          (∀ r, ZFSet.pair (ZFSet.pair (snocSeq (ρ is) k) a) r ∈ ρ iRrk ↔
            r = apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) k) a))) ∧
        (apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) k)) ∈ W ∧
          apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) k)) ⊆ codeBase (zfNat (l + m)) ∧
          (∀ f, ZFSet.pair (ZFSet.pair a (snocSeq (ρ is) k)) f ∈ ρ iF ↔
            f = apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) k))))) ∧
      (apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 1)) ∈ W ∧
        apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 1)) ⊆ codeBase (zfNat (l + m)) ∧
        (∀ c1, ZFSet.pair (ZFSet.pair (ρ is) (zfNat 1)) c1 ∈ ρ iRC ↔
          c1 = apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 1))))) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ → G ρ →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔
        ρ iout = unStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) (ρ iγ) (ρ is)) := by
  let n := l + m
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  let c2 := c.shift 2
  let c5 := c.shift 5
  obtain ⟨φpi_out, hφpi_out⟩ := ht_isPairInterCode_iff hθW hθReg hωθ n
    (iout + 2) 1 0 (c.iω + 2) (c.i0 + 2) (c.i1 + 2) (c.ifsq + 2)
  obtain ⟨φsn, hφsn⟩ := ht_isSnocSeq_iff hθW hθReg hωθ 0 (is + 5) 2 (c.iω + 5)
  obtain ⟨φpi_in, hφpi_in⟩ := ht_isPairInterCode_iff hθW hθReg hωθ n 3 1 0
    (c.iω + 10) (c.i0 + 10) (c.i1 + 10) (c.ifsq + 10)
  obtain ⟨φe, hφe⟩ := ht_isEmptyCode_iff hθW hθReg hωθ hlm 1
    (c.iω + 8) (c.i0 + 8) (c.i1 + 8) (c.i2 + 8) (c.ifsq + 8)
  -- Inner `φP_in` on `envCons D (envCons j (envCons sk (envCons C (envCons k ...))))`.
  -- Indices: D=0, j=1, sk=2, C=3, k=4, u=5, c1=6, ρ=(·+7).
  have h_pos_in : HThetaFormula W θ fun σ ↦
      ∃ a ∈ heredCardLtIn W θ, ZFSet.pair (σ 1) a ∈ σ (ieα + 7) ∧ a ∈ σ (iγ + 7) ∧
      ∃ r ∈ heredCardLtIn W θ, ZFSet.pair (ZFSet.pair (σ 2) a) r ∈ σ (iRrk + 7) ∧
      ∃ f ∈ heredCardLtIn W θ, ZFSet.pair (ZFSet.pair a (σ 2)) f ∈ σ (iF + 7) ∧
        Realize { z | z ∈ heredCardLtIn W θ } φpi_in (envCons f (envCons r (envCons a σ))) := by
    have hf := HThetaFormula.ex
      ((HThetaFormula.mem (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 0))
          (.var (ieα + 8))).and
       ((HThetaFormula.mem (.var 0) (.var (iγ + 8))).and
        (HThetaFormula.ex
          ((HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ
                (HThetaTerm.pair hθW hθReg hωθ (.var 4) (.var 1)) (.var 0))
              (.var (iRrk + 9))).and
           (HThetaFormula.ex
             ((HThetaFormula.mem
                 (HThetaTerm.pair hθW hθReg hωθ
                   (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 5)) (.var 0))
                 (.var (iF + 10))).and
              ⟨φpi_in, fun _ _ ↦ Iff.rfl⟩))))))
    exact hf.of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  have h_neg_in : HThetaFormula W θ fun σ ↦
      ∃ a ∈ heredCardLtIn W θ, ZFSet.pair (σ 1) a ∈ σ (ieα + 7) ∧ a ∉ σ (iγ + 7) ∧
        Realize { z | z ∈ heredCardLtIn W θ } φe (envCons a σ) := by
    have hf := HThetaFormula.ex
      ((HThetaFormula.mem (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 0))
          (.var (ieα + 8))).and
       ((HThetaFormula.not (HThetaFormula.mem (.var 0) (.var (iγ + 8)))).and
        ⟨φe, fun _ _ ↦ Iff.rfl⟩))
    exact hf.of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨φP_in, hφP_in_raw⟩ := h_pos_in.or h_neg_in
  let P_in : (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop := fun σ j D ↦
    (apply (σ (ieα + 5)) j ∈ σ (iγ + 5) ∧
      D = pairInterCode W n
        (apply (σ (iRrk + 5)) (ZFSet.pair (σ 0) (apply (σ (ieα + 5)) j)))
        (apply (σ (iF + 5)) (ZFSet.pair (apply (σ (ieα + 5)) j) (σ 0)))) ∨
    (apply (σ (ieα + 5)) j ∉ σ (iγ + 5) ∧ D = emptyCode W n)
  let G_in : (ℕ → ZFSet.{u}) → Prop := fun σ ↦
    G (fun i ↦ σ (i + 5)) ∧ σ 2 ∈ ZFSet.omega.{u} ∧ σ 0 = snocSeq (σ (is + 5)) (σ 2)
  obtain ⟨φu_in, hφu_in⟩ := ht_isUnionOfPairSep_iff' hθW hθReg hωθ (l := l) (m := m) c5 1 G_in P_in
    φP_in
    (fun σ hσ hc5 ⟨hG, hk, hsk⟩ j hj D hDH _ ↦ by
      have hρc : c.Valid l m (fun i ↦ σ (i + 5)) :=
        ⟨hc5.hω, hc5.h0, hc5.h1, hc5.h2, hc5.hfs, hc5.hl, hc5.hm,
         hc5.hcll, hc5.hclm, hc5.hsh, hc5.hcbn, hc5.hcbm⟩
      obtain ⟨_, heα, hrf, _⟩ := hdom _ (fun i ↦ hσ (i + 5)) hρc hG
      have hτH : ∀ i, envCons D (envCons j σ) i ∈ heredCardLtIn W θ := fun i ↦ by
        rcases i with _ | _ | t
        · exact hDH
        · exact hH _ (hc5.hω ▸ hσ c5.iω) hj
        · exact hσ t
      obtain ⟨ha_m, ha_u⟩ := heα j hj
      have haH : apply (σ (ieα + 5)) j ∈ heredCardLtIn W θ :=
        hH _ (hH _ (hH _ (hσ (ieα + 5)) ha_m) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      refine (hφP_in_raw _ hτH).trans (or_congr ?_ ?_)
      · constructor
        · rintro ⟨a, _, ha_mem, ha_γ, r, _, hr_mem, f, _, hf_mem, hpi⟩
          have ha_eq := ha_u a ha_mem; subst ha_eq
          obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf (σ 2) hk j hj _ ha_mem ha_γ
          have hr_eq := (hru r).mp (hsk ▸ hr_mem); subst hr_eq
          have hf_eq := (hfu f).mp (hsk ▸ hf_mem); subst hf_eq
          have henvH : ∀ i, envCons (apply (σ (iF + 5)) (ZFSet.pair (apply (σ (ieα + 5)) j) (σ 0)))
              (envCons (apply (σ (iRrk + 5)) (ZFSet.pair (σ 0) (apply (σ (ieα + 5)) j)))
              (envCons (apply (σ (ieα + 5)) j) (envCons D (envCons j σ)))) i ∈
              heredCardLtIn W θ := fun i ↦ by
            rcases i with _ | _ | _ | t
            · exact hsk.symm ▸ codeSub_mem_H hθW hθReg hωθ hfW hfs
            · exact hsk.symm ▸ codeSub_mem_H hθW hθReg hωθ hrW hrs
            · exact haH
            · exact hτH t
          exact ⟨ha_γ, by
            simpa [envCons_zero, envCons_succ] using
              (hφpi_in _ henvH hc5.hω hc5.h0 hc5.h1 hc5.hfs
                (hsk.symm ▸ hrs) (hsk.symm ▸ hfs)).mp (hsk ▸ hpi)⟩
        · rintro ⟨ha_γ, hD⟩
          obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf (σ 2) hk j hj _ ha_m ha_γ
          have henvH : ∀ i, envCons (apply (σ (iF + 5)) (ZFSet.pair (apply (σ (ieα + 5)) j) (σ 0)))
              (envCons (apply (σ (iRrk + 5)) (ZFSet.pair (σ 0) (apply (σ (ieα + 5)) j)))
              (envCons (apply (σ (ieα + 5)) j) (envCons D (envCons j σ)))) i ∈
              heredCardLtIn W θ := fun i ↦ by
            rcases i with _ | _ | _ | t
            · exact hsk.symm ▸ codeSub_mem_H hθW hθReg hωθ hfW hfs
            · exact hsk.symm ▸ codeSub_mem_H hθW hθReg hωθ hrW hrs
            · exact haH
            · exact hτH t
          exact ⟨_, haH, ha_m, ha_γ,
            _, hsk.symm ▸ codeSub_mem_H hθW hθReg hωθ hrW hrs,
            by simp only [envCons_succ]; rw [hsk]; exact (hru _).mpr rfl,
            _, hsk.symm ▸ codeSub_mem_H hθW hθReg hωθ hfW hfs,
            by simp only [envCons_succ]; rw [hsk]; exact (hfu _).mpr rfl,
            (hφpi_in _ henvH hc5.hω hc5.h0 hc5.h1 hc5.hfs
              (hsk.symm ▸ hrs) (hsk.symm ▸ hfs)).mpr
              (by simpa [envCons_zero, envCons_succ] using hD)⟩
      · constructor
        · rintro ⟨a, _, ha_mem, ha_ng, hDe⟩
          have ha_eq := ha_u a ha_mem; subst ha_eq
          exact ⟨ha_ng, (hφe (envCons _ (envCons D (envCons j σ)))
            (fun i ↦ by cases i with | zero => exact haH | succ t => exact hτH t)
            hc5.hω hc5.h0 hc5.h1 hc5.h2 hc5.hfs).mp hDe⟩
        · rintro ⟨ha_ng, hD⟩
          exact ⟨_, haH, ha_m, ha_ng,
            (hφe (envCons _ (envCons D (envCons j σ)))
              (fun i ↦ by cases i with | zero => exact haH | succ t => exact hτH t)
              hc5.hω hc5.h0 hc5.h1 hc5.h2 hc5.hfs).mpr hD⟩)
    (fun σ hσ hc5 ⟨hG, hk, hsk⟩ j hj ↦ by
      have hρc : c.Valid l m (fun i ↦ σ (i + 5)) :=
        ⟨hc5.hω, hc5.h0, hc5.h1, hc5.h2, hc5.hfs, hc5.hl, hc5.hm,
         hc5.hcll, hc5.hclm, hc5.hsh, hc5.hcbn, hc5.hcbm⟩
      obtain ⟨_, heα, hrf, _⟩ := hdom _ (fun i ↦ hσ (i + 5)) hρc hG
      by_cases ha_γ : apply (σ (ieα + 5)) j ∈ σ (iγ + 5)
      · obtain ⟨⟨hrW, _, _⟩, ⟨hfW, _, _⟩⟩ := hrf (σ 2) hk j hj _ (heα j hj).1 ha_γ
        refine ⟨_, pairInterCode_mem (hsk.symm ▸ hrW) (hsk.symm ▸ hfW),
          pairInterCode_sub, .inl ⟨ha_γ, rfl⟩, fun D' _ hP' ↦
            hP'.elim (·.2) fun ⟨hn, _⟩ ↦ (hn ha_γ).elim⟩
      · refine ⟨emptyCode W n, emptyCode_mem n, emptyCode_sub, .inr ⟨ha_γ, rfl⟩,
          fun D' _ hP' ↦ hP'.elim (fun ⟨hy, _⟩ ↦ (ha_γ hy).elim) (·.2)⟩)
  -- Outer `φP_out := .ex (.and φsn φu_in)` on `envCons C (envCons k τ)`.
  let φP_out : ZFFormula := .ex (.and φsn φu_in)
  let P_out : (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop := fun τ k C ↦
    C = unionCode n (ZFSet.pairSep (fun j D ↦
      (apply (τ (ieα + 2)) j ∈ τ (iγ + 2) ∧
        D = pairInterCode W n
          (apply (τ (iRrk + 2)) (ZFSet.pair (snocSeq (τ (is + 2)) k) (apply (τ (ieα + 2)) j)))
          (apply (τ (iF + 2)) (ZFSet.pair (apply (τ (ieα + 2)) j) (snocSeq (τ (is + 2)) k)))) ∨
      (apply (τ (ieα + 2)) j ∉ τ (iγ + 2) ∧ D = emptyCode W n))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))))
  let G_out : (ℕ → ZFSet.{u}) → Prop := fun τ ↦ G (fun i ↦ τ (i + 2))
  obtain ⟨φu_out, hφu_out⟩ := ht_isUnionOfPairSep_iff' hθW hθReg hωθ (l := l) (m := m) c2 0
    G_out P_out φP_out
    (fun τ hτ hc2 hG k hk C hCH _ ↦ by
      have hρc : c.Valid l m (fun i ↦ τ (i + 2)) :=
        ⟨hc2.hω, hc2.h0, hc2.h1, hc2.h2, hc2.hfs, hc2.hl, hc2.hm,
         hc2.hcll, hc2.hclm, hc2.hsh, hc2.hcbn, hc2.hcbm⟩
      obtain ⟨hs_fs, _, _, _⟩ := hdom _ (fun i ↦ hτ (i + 2)) hρc hG
      have hsk_fs : snocSeq (τ (is + 2)) k ∈ finSeqs ZFSet.omega.{u} :=
        snocSeq_mem_finSeqs hs_fs hk
      have hsk_H : snocSeq (τ (is + 2)) k ∈ heredCardLtIn W θ :=
        hH _ (hc2.hfs ▸ hτ c2.ifsq) hsk_fs
      have hσH : ∀ i, envCons (snocSeq (τ (is + 2)) k) (envCons C (envCons k τ)) i ∈
          heredCardLtIn W θ := fun i ↦ by
        rcases i with _ | _ | _ | t
        · exact hsk_H
        · exact hCH
        · exact hH _ (hc2.hω ▸ hτ c2.iω) hk
        · exact hτ t
      have hc5σ : c5.Valid l m (envCons (snocSeq (τ (is + 2)) k) (envCons C (envCons k τ))) :=
        ⟨hc2.hω, hc2.h0, hc2.h1, hc2.h2, hc2.hfs, hc2.hl, hc2.hm,
         hc2.hcll, hc2.hclm, hc2.hsh, hc2.hcbn, hc2.hcbm⟩
      simp only [φP_out, realize_ex, realize_and, Set.mem_ofPred_eq]
      constructor
      · rintro ⟨sk, hskH', hsn, hu⟩
        have hσ'H : ∀ i, envCons sk (envCons C (envCons k τ)) i ∈ heredCardLtIn W θ := fun i ↦ by
          rcases i with _ | _ | _ | t
          · exact hskH'
          · exact hCH
          · exact hH _ (hc2.hω ▸ hτ c2.iω) hk
          · exact hτ t
        have hske : sk = snocSeq (τ (is + 2)) k := by
          have := (hφsn _ hσ'H hc2.hω hs_fs hk).mp hsn
          simpa [envCons_zero, envCons_succ] using this
        subst hske
        exact (hφu_in _ hσH hc5σ ⟨hG, hk, rfl⟩).mp hu
      · intro hC
        exact ⟨_, hsk_H, (hφsn _ hσH hc2.hω hs_fs hk).mpr rfl,
          (hφu_in _ hσH hc5σ ⟨hG, hk, rfl⟩).mpr hC⟩)
    (fun τ hτ hc2 hG k hk ↦ by
      have hρc : c.Valid l m (fun i ↦ τ (i + 2)) :=
        ⟨hc2.hω, hc2.h0, hc2.h1, hc2.h2, hc2.hfs, hc2.hl, hc2.hm,
         hc2.hcll, hc2.hclm, hc2.hsh, hc2.hcbn, hc2.hcbm⟩
      obtain ⟨hs_fs, heα, hrf, _⟩ := hdom _ (fun i ↦ hτ (i + 2)) hρc hG
      let sk := snocSeq (τ (is + 2)) k
      have hsk_m : sk ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp
        (hH _ (hc2.hfs ▸ hτ c2.ifsq) (snocSeq_mem_finSeqs hs_fs hk))).1
      have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
        codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
      have _ : τ (ieα + 2) ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hτ (ieα + 2))).1
      have _ : τ (iγ + 2) ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hτ (iγ + 2))).1
      have _ : τ (iRrk + 2) ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hτ (iRrk + 2))).1
      have _ : τ (iF + 2) ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hτ (iF + 2))).1
      have _ : emptyCode W n ∈ W := emptyCode_mem n
      have _ : powersetIn W (codeBase (zfNat n)) ∈ W := powersetIn_mem hcb_m
      have _ : ZFSet.omega.{u} ∈ W := omega_mem
      have hdpi := def_pairInterCode_cr (W := W) n
      have h1d : Definable2 W fun j D ↦ j ∈ ZFSet.omega.{u} ∧
          ∃ a ∈ τ (iγ + 2), ZFSet.pair j a ∈ τ (ieα + 2) ∧
          ∃ r ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair sk a) r ∈ τ (iRrk + 2) ∧
          ∃ f ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair a sk) f ∈ τ (iF + 2) ∧
          (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
            D = pairInterCode W n r f) := by zfdef [hdpi]
      have h2d : Definable2 W fun j D ↦ j ∈ ZFSet.omega.{u} ∧
          (∃ a ∈ W, ZFSet.pair j a ∈ τ (ieα + 2) ∧ a ∉ τ (iγ + 2)) ∧ D = emptyCode W n := by zfdef
      have hh_m : ZFSet.pairSep (fun j D ↦
          (apply (τ (ieα + 2)) j ∈ τ (iγ + 2) ∧
            D = pairInterCode W n
              (apply (τ (iRrk + 2)) (ZFSet.pair sk (apply (τ (ieα + 2)) j)))
              (apply (τ (iF + 2)) (ZFSet.pair (apply (τ (ieα + 2)) j) sk))) ∨
          (apply (τ (ieα + 2)) j ∉ τ (iγ + 2) ∧ D = emptyCode W n))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) ∈ W := by
        refine pairSep_mem_dom_ct ((h1d.or h2d).of_iff fun σ _ ↦ ?_)
          omega_mem (powersetIn_mem hcb_m)
        constructor
        · rintro (⟨hj, a, haγ, ham, r, _, hrm, f, _, hfm, _, _, hD⟩ |
            ⟨hj, ⟨a, _, ham, hang⟩, hD⟩)
          · have ha_eq := (heα (σ 0) hj).2 a ham; subst ha_eq
            obtain ⟨⟨_, _, hru⟩, ⟨_, _, hfu⟩⟩ := hrf k hk (σ 0) hj _ ham haγ
            exact ⟨hj, .inl ⟨haγ, by rw [← (hru r).mp hrm, ← (hfu f).mp hfm]; exact hD⟩⟩
          · have ha_eq := (heα (σ 0) hj).2 a ham; subst ha_eq
            exact ⟨hj, .inr ⟨hang, hD⟩⟩
        · rintro ⟨hj, ⟨haγ, hD⟩ | ⟨hang, hD⟩⟩
          · obtain ⟨ha_m, _⟩ := heα (σ 0) hj
            obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf k hk (σ 0) hj _ ha_m haγ
            exact .inl ⟨hj, _, haγ, ha_m,
              _, (mem_powersetIn hcb_m).mpr ⟨hrW, hrs⟩, (hru _).mpr rfl,
              _, (mem_powersetIn hcb_m).mpr ⟨hfW, hfs⟩, (hfu _).mpr rfl,
              ⟨hrs, hfs, hD⟩⟩
          · obtain ⟨ha_m, _⟩ := heα (σ 0) hj
            have haW : apply (τ (ieα + 2)) (σ 0) ∈ W :=
              ((mem_heredCardLtIn hθW hθReg.1).mp
                (hH _ (hH _ (hH _ (hτ (ieα + 2)) ha_m) (ZFSet.mem_pair.mpr (.inr rfl)))
                  (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))).1
            exact .inr ⟨hj, ⟨_, haW, ha_m, hang⟩, hD⟩
      exact ⟨_, unionCode_mem n hh_m, unionCode_sub_ct, rfl, fun _ _ h ↦ h⟩)
  obtain ⟨φrc, hφrc⟩ := HThetaFormula.mem
    (HThetaTerm.pair hθW hθReg hωθ
      (HThetaTerm.pair hθW hθReg hωθ (.var (is + 2)) (.var (c.i1 + 2))) (.var 1))
    (.var (iRC + 2))
  refine ⟨.ex (.ex (.and φrc (.and φu_out φpi_out))), fun ρ hρ hc hG ↦ ?_⟩
  obtain ⟨hs_fs, heα, hrf, hc1W, hc1s, hc1u⟩ := hdom ρ hρ hc hG
  let c1 := apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 1))
  let g0 := ZFSet.pairSep (fun k C ↦
      C = unionCode n (ZFSet.pairSep (fun j D ↦
        (apply (ρ ieα) j ∈ ρ iγ ∧
          D = pairInterCode W n
            (apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) k) (apply (ρ ieα) j)))
            (apply (ρ iF) (ZFSet.pair (apply (ρ ieα) j) (snocSeq (ρ is) k)))) ∨
        (apply (ρ ieα) j ∉ ρ iγ ∧ D = emptyCode W n))
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  let u0 := unionCode n g0
  have hc1_H : c1 ∈ heredCardLtIn W θ := codeSub_mem_H hθW hθReg hωθ hc1W hc1s
  have hg0_m : g0 ∈ W := by
    have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
      codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
    have _ : ρ ieα ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ ieα)).1
    have _ : ρ iγ ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ iγ)).1
    have _ : ρ iRrk ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ iRrk)).1
    have _ : ρ iF ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ iF)).1
    have _ : ρ is ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ is)).1
    have _ : emptyCode W n ∈ W := emptyCode_mem n
    have _ : powersetIn W (codeBase (zfNat n)) ∈ W := powersetIn_mem hcb_m
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
    have hdpi := def_pairInterCode_cr (W := W) n
    have hdu := def_unionCode_cr (W := W) n
    have hdsn := CaptureBorelStep.def_snocSeq (V := W)
    have hd_all : Definable2 W fun k C ↦ k ∈ ZFSet.omega.{u} ∧
        ∃ sk ∈ finSeqs ZFSet.omega.{u}, (ρ is ∈ finSeqs ZFSet.omega.{u} ∧ k ∈ ZFSet.omega.{u} ∧
          sk = snocSeq (ρ is) k) ∧
        ∃ h ∈ W,
          (∀ z ∈ h, ∃ j ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn W (codeBase (zfNat n)),
            z = ZFSet.pair j D ∧
            ((∃ a ∈ ρ iγ, ZFSet.pair j a ∈ ρ ieα ∧
                ∃ r ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair sk a) r ∈ ρ iRrk ∧
                ∃ f ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair a sk) f ∈ ρ iF ∧
                (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
                  D = pairInterCode W n r f)) ∨
             ((∃ a ∈ W, ZFSet.pair j a ∈ ρ ieα ∧ a ∉ ρ iγ) ∧ D = emptyCode W n))) ∧
          (∀ j ∈ ZFSet.omega.{u}, ∀ D ∈ powersetIn W (codeBase (zfNat n)),
            ((∃ a ∈ ρ iγ, ZFSet.pair j a ∈ ρ ieα ∧
                ∃ r ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair sk a) r ∈ ρ iRrk ∧
                ∃ f ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair a sk) f ∈ ρ iF ∧
                (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
                  D = pairInterCode W n r f)) ∨
             ((∃ a ∈ W, ZFSet.pair j a ∈ ρ ieα ∧ a ∉ ρ iγ) ∧ D = emptyCode W n)) →
            ZFSet.pair j D ∈ h) ∧
          C = unionCode n h := by zfdef [hdpi, hdu, hdsn]
    refine pairSep_mem_dom_ct (hd_all.of_iff fun σ _ ↦ ?_) omega_mem (powersetIn_mem hcb_m)
    have hbody_iff : ∀ k ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ∀ D : ZFSet.{u},
        ((∃ a ∈ ρ iγ, ZFSet.pair j a ∈ ρ ieα ∧
            ∃ r ∈ powersetIn W (codeBase (zfNat n)),
              ZFSet.pair (ZFSet.pair (snocSeq (ρ is) k) a) r ∈ ρ iRrk ∧
            ∃ f ∈ powersetIn W (codeBase (zfNat n)),
              ZFSet.pair (ZFSet.pair a (snocSeq (ρ is) k)) f ∈ ρ iF ∧
            (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
              D = pairInterCode W n r f)) ∨
         ((∃ a ∈ W, ZFSet.pair j a ∈ ρ ieα ∧ a ∉ ρ iγ) ∧ D = emptyCode W n)) ↔
        ((apply (ρ ieα) j ∈ ρ iγ ∧
            D = pairInterCode W n
              (apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) k) (apply (ρ ieα) j)))
              (apply (ρ iF) (ZFSet.pair (apply (ρ ieα) j) (snocSeq (ρ is) k)))) ∨
         (apply (ρ ieα) j ∉ ρ iγ ∧ D = emptyCode W n)) := fun k hk j hj D ↦ by
      constructor
      · rintro (⟨a, haγ, ham, r, _, hrm, f, _, hfm, _, _, hD⟩ | ⟨⟨a, _, ham, hang⟩, hD⟩)
        · have ha_eq := (heα j hj).2 a ham; subst ha_eq
          obtain ⟨⟨_, _, hru⟩, ⟨_, _, hfu⟩⟩ := hrf k hk j hj _ ham haγ
          exact .inl ⟨haγ, by rw [← (hru r).mp hrm, ← (hfu f).mp hfm]; exact hD⟩
        · have ha_eq := (heα j hj).2 a ham; subst ha_eq
          exact .inr ⟨hang, hD⟩
      · rintro (⟨haγ, hD⟩ | ⟨hang, hD⟩)
        · obtain ⟨ha_m, _⟩ := heα j hj
          obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf k hk j hj _ ha_m haγ
          exact .inl ⟨_, haγ, ha_m,
            _, (mem_powersetIn hcb_m).mpr ⟨hrW, hrs⟩, (hru _).mpr rfl,
            _, (mem_powersetIn hcb_m).mpr ⟨hfW, hfs⟩, (hfu _).mpr rfl,
            ⟨hrs, hfs, hD⟩⟩
        · obtain ⟨ha_m, _⟩ := heα j hj
          have haW : apply (ρ ieα) j ∈ W :=
            ((mem_heredCardLtIn hθW hθReg.1).mp
              (hH _ (hH _ (hH _ (hρ ieα) ha_m) (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))).1
          exact .inr ⟨⟨_, haW, ha_m, hang⟩, hD⟩
    constructor
    · rintro ⟨hk, sk, _, ⟨_, _, rfl⟩, h, _, h1, h2, hC⟩
      refine ⟨hk, ?_⟩
      have he : h = ZFSet.pairSep (fun j D ↦
          (apply (ρ ieα) j ∈ ρ iγ ∧
            D = pairInterCode W n
              (apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) (σ 0)) (apply (ρ ieα) j)))
              (apply (ρ iF) (ZFSet.pair (apply (ρ ieα) j) (snocSeq (ρ is) (σ 0))))) ∨
          (apply (ρ ieα) j ∉ ρ iγ ∧ D = emptyCode W n))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
          obtain ⟨j, hj, D, hDp, rfl, hb⟩ := h1 z hz
          exact Filling.pair_mem_pairSep.mpr ⟨hj, hDp, (hbody_iff (σ 0) hk j hj D).mp hb⟩,
         fun hz ↦ by
          obtain ⟨j, hj, D, hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
          exact h2 j hj D hDp ((hbody_iff (σ 0) hk j hj D).mpr hb)⟩
      exact hC.trans (congrArg (unionCode n) he)
    · rintro ⟨hk, hC⟩
      let h0 := ZFSet.pairSep (fun j D ↦
          (apply (ρ ieα) j ∈ ρ iγ ∧
            D = pairInterCode W n
              (apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) (σ 0)) (apply (ρ ieα) j)))
              (apply (ρ iF) (ZFSet.pair (apply (ρ ieα) j) (snocSeq (ρ is) (σ 0))))) ∨
          (apply (ρ ieα) j ∉ ρ iγ ∧ D = emptyCode W n))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
      have hh0_m : h0 ∈ W := by
        let sk := snocSeq (ρ is) (σ 0)
        have _ : sk ∈ W := snocSeq_mem_finSeqs hs_fs hk |>
          TransitiveModel.trans (finSeqs_mem_of_mem omega_mem)
        have h1d : Definable2 W fun j D ↦ j ∈ ZFSet.omega.{u} ∧
            ∃ a ∈ ρ iγ, ZFSet.pair j a ∈ ρ ieα ∧
            ∃ r ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair sk a) r ∈ ρ iRrk ∧
            ∃ f ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair a sk) f ∈ ρ iF ∧
            (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
              D = pairInterCode W n r f) := by zfdef [hdpi]
        have h2d : Definable2 W fun j D ↦ j ∈ ZFSet.omega.{u} ∧
            (∃ a ∈ W, ZFSet.pair j a ∈ ρ ieα ∧ a ∉ ρ iγ) ∧ D = emptyCode W n := by zfdef
        refine pairSep_mem_dom_ct ((h1d.or h2d).of_iff fun τ _ ↦ ?_)
          omega_mem (powersetIn_mem hcb_m)
        constructor
        · rintro (⟨hj, h⟩ | ⟨hj, h⟩)
          · exact ⟨hj, (hbody_iff (σ 0) hk (τ 0) hj (τ 1)).mp (.inl h)⟩
          · exact ⟨hj, (hbody_iff (σ 0) hk (τ 0) hj (τ 1)).mp (.inr h)⟩
        · rintro ⟨hj, h⟩
          exact ((hbody_iff (σ 0) hk (τ 0) hj (τ 1)).mpr h).elim
            (fun h1 ↦ .inl ⟨hj, h1⟩) (fun h2 ↦ .inr ⟨hj, h2⟩)
      exact ⟨hk, _, snocSeq_mem_finSeqs hs_fs hk, ⟨hs_fs, hk, rfl⟩, h0, hh0_m,
        fun z hz ↦ by
          obtain ⟨j, hj, D, hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
          exact ⟨j, hj, D, hDp, rfl, (hbody_iff (σ 0) hk j hj D).mpr hb⟩,
        fun j hj D hDp hb ↦
          Filling.pair_mem_pairSep.mpr ⟨hj, hDp, (hbody_iff (σ 0) hk j hj D).mp hb⟩,
        hC⟩
  have hu0_sub : u0 ⊆ codeBase (zfNat n) := unionCode_sub_ct
  have hu0_H : u0 ∈ heredCardLtIn W θ := codeSub_mem_H hθW hθReg hωθ (unionCode_mem n hg0_m) hu0_sub
  simp only [realize_ex, realize_and, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨c1', hc1'H, u0', hu0'H, hrc, hu, hpi⟩
    have hτH : ∀ i, envCons u0' (envCons c1' ρ) i ∈ heredCardLtIn W θ := fun i ↦ by
      rcases i with _ | _ | j
      · exact hu0'H
      · exact hc1'H
      · exact hρ j
    have hc1'_eq : c1' = c1 := by
      have := (hφrc _ hτH).mp hrc
      simp only [envCons_zero, envCons_succ, hc.h1] at this
      exact (hc1u c1').mp this
    subst hc1'_eq
    have hc2τ : c2.Valid l m (envCons u0' (envCons c1 ρ)) :=
      ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
       hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
    have hu0'_eq : u0' = u0 := (hφu_out _ hτH hc2τ hG).mp hu
    subst hu0'_eq
    exact (hφpi_out _ hτH hc.hω hc.h0 hc.h1 hc.hfs hc1s hu0_sub).mp hpi
  · intro hout
    have hτH : ∀ i, envCons u0 (envCons c1 ρ) i ∈ heredCardLtIn W θ := fun i ↦ by
      rcases i with _ | _ | j
      · exact hu0_H
      · exact hc1_H
      · exact hρ j
    have hc2τ : c2.Valid l m (envCons u0 (envCons c1 ρ)) :=
      ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
       hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
    refine ⟨c1, hc1_H, u0, hu0_H,
      (hφrc _ hτH).mpr (by simp only [envCons_succ, envCons_zero, hc.h1]; exact (hc1u c1).mpr rfl),
      (hφu_out _ hτH hc2τ hG).mpr rfl,
      (hφpi_out _ hτH hc.hω hc.h0 hc.h1 hc.hfs hc1s hu0_sub).mpr hout⟩

/-! ### 3. `readMemTable_mem_N0` and `borelRecTable_mem_N0` -/

/-- `codeConsts` (`ω, 0, 1, 2, finSeqs ω, zfNat l, zfNat m, codeLabel l, codeLabel m,
shiftIdxMap l m, codeBase (l+m), codeBase m`) all belong to `N₀`. -/
theorem codeConsts_mem_N0 {W : CTM.{u}} {θ N₀ : ZFSet.{u}}
    (hθW : θ ∈ W.carrier) (hθReg : IsRegularCardinalIn W.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn W.carrier θ) N₀)
    (h0N : (∅ : ZFSet.{u}) ∈ N₀) (hωN : ZFSet.omega.{u} ∈ N₀) (l m : ℕ) :
    zfNat.{u} 0 ∈ N₀ ∧ zfNat.{u} 1 ∈ N₀ ∧ zfNat.{u} 2 ∈ N₀ ∧
    finSeqs ZFSet.omega.{u} ∈ N₀ ∧ zfNat.{u} l ∈ N₀ ∧ zfNat.{u} m ∈ N₀ ∧
    codeLabel (zfNat.{u} l) ∈ N₀ ∧ codeLabel (zfNat.{u} m) ∈ N₀ ∧
    shiftIdxMap l m ∈ N₀ ∧
    codeBase.{u} (zfNat (l + m)) ∈ N₀ ∧ codeBase.{u} (zfNat m) ∈ N₀ := by
  have hnat : ∀ k : ℕ, zfNat.{u} k ∈ N₀ := fun k ↦
    elemSubmodel_omega_subset hθW hθReg hωθ hEl ⟨∅, h0N⟩ (zfNat_mem_omega k)
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hfsN : finSeqs ZFSet.omega.{u} ∈ N₀ := finSeqs_mem_N_fa hθW hθReg hωθ hEl h0N hωN
  have hcl : ∀ k : ℕ, codeLabel (zfNat.{u} k) ∈ N₀ := fun k ↦ by
    have hR : HThetaFormula W.carrier θ fun ρ ↦
        ∀ z ∈ heredCardLtIn W.carrier θ, z ∈ ρ 0 ↔
          z = ρ 1 ∨ z = ρ 2 ∨
          ∃ i ∈ ρ 3, ∃ j ∈ ρ 4, ∃ b ∈ ρ 4,
            z = ZFSet.pair (ρ 5) (ZFSet.pair i (ZFSet.pair j b)) := by
      have hf := HThetaFormula.all (HThetaFormula.iff
        (HThetaFormula.mem (.var 0) (.var 1))
        ((HThetaFormula.eq (.var 0) (.var 2)).or
         ((HThetaFormula.eq (.var 0) (.var 3)).or
          (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 5)).and
            (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 7)).and
              (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 8)).and
                (HThetaFormula.eq (.var 3)
                  (HThetaTerm.pair hθW hθReg hωθ (.var 9)
                    (HThetaTerm.pair hθW hθReg hωθ (.var 2)
                      (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0))))))))))))))
      exact hf.of_iff fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact forall_congr' fun z ↦ imp_congr_right fun _ ↦ iff_congr Iff.rfl
          (or_congr_right (or_congr_right
            (exists_congr fun i ↦
              ⟨fun ⟨_, hi, j, _, hj, b, _, hb, he⟩ ↦ ⟨hi, j, hj, b, hb, he⟩,
               fun ⟨hi, j, hj, b, hb, he⟩ ↦
                ⟨hH _ (hρ 3) hi, hi, j, hH _ (hρ 4) hj, hj, b, hH _ (hρ 4) hb, hb, he⟩⟩)))
    have hclH : codeLabel (zfNat.{u} k) ∈ heredCardLtIn W.carrier θ := by
      have hωH := omega_mem_heredCardLtIn hθW hθReg.1 hωθ
      have h0H := hH _ hωH (zfNat_mem_omega 0)
      have h1H := hH _ hωH (zfNat_mem_omega 1)
      have hp := prod_mem_heredCardLtIn hθW hθReg hωθ hωH
        (prod_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 (hnat k))
          (prod_mem_heredCardLtIn hθW hθReg hωθ hωH hωH))
      have hsepH : ZFSet.sep (fun y ↦
          ∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))
          (ZFSet.prod ZFSet.omega.{u}
            (ZFSet.prod (zfNat k) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))) ∈
          heredCardLtIn W.carrier θ :=
        subset_mem_heredCardLtIn_of_mem hθW hθReg.1
          (sep_mem_of_definable (by
            have _ : zfNat.{u} 2 ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
            have _ : zfNat.{u} k ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
            have _ : ZFSet.omega.{u} ∈ W.carrier := omega_mem
            zfdef) ((mem_heredCardLtIn hθW hθReg.1).mp hp).1) hp ZFSet.sep_subset
      exact union_mem_heredCardLtIn hθW hθReg hωθ
        (insert_mem_heredCardLtIn hθW hθReg hωθ h0H (singleton_mem_heredCardLtIn hθW hθReg hωθ h1H))
        hsepH
    obtain ⟨w, hwN, hw⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hR
      (l := [zfNat 0, zfNat 1, zfNat k, ZFSet.omega.{u}, zfNat 2])
      (by intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl | rfl | rfl | rfl
          · exact hnat 0
          · exact hnat 1
          · exact hnat k
          · exact hωN
          · exact hnat 2)
      ⟨∅, h0N⟩
      ⟨codeLabel (zfNat k), hclH, fun z _ ↦ by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, codeLabel, ZFSet.mem_union,
          ZFSet.mem_insert_iff, ZFSet.mem_singleton, ZFSet.mem_sep]
        exact ⟨fun h ↦ h.elim (fun h' ↦ h'.imp id Or.inl) fun ⟨_, i, hi, j, hj, b, hb, he⟩ ↦
            Or.inr (Or.inr ⟨i, hi, j, hj, b, hb, he⟩),
          fun h ↦ h.elim (fun h' ↦ Or.inl (Or.inl h')) fun h' ↦ h'.elim
            (fun h'' ↦ Or.inl (Or.inr h''))
            fun ⟨i, hi, j, hj, b, hb, he⟩ ↦
              Or.inr ⟨he ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
                i, hi, j, hj, b, hb, he⟩⟩⟩
    have heq : w = codeLabel (zfNat k) := ZFSet.ext fun z ↦ by
      by_cases hz : z ∈ heredCardLtIn W.carrier θ
      · have := hw z hz
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ] at this
        rw [this, codeLabel, ZFSet.mem_union, ZFSet.mem_insert_iff, ZFSet.mem_singleton,
          ZFSet.mem_sep]
        exact ⟨fun h ↦ h.elim (fun h' ↦ Or.inl (Or.inl h')) fun h' ↦ h'.elim
            (fun h'' ↦ Or.inl (Or.inr h''))
            fun ⟨i, hi, j, hj, b, hb, he⟩ ↦
              Or.inr ⟨he ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
                i, hi, j, hj, b, hb, he⟩,
          fun h ↦ h.elim (fun h' ↦ h'.imp id Or.inl) fun ⟨_, i, hi, j, hj, b, hb, he⟩ ↦
            Or.inr (Or.inr ⟨i, hi, j, hj, b, hb, he⟩)⟩
      · exact ⟨fun h' ↦ (hz (hH _ (hEl.1 hwN) h')).elim,
          fun h' ↦ (hz (hH _ hclH h')).elim⟩
    exact heq ▸ hwN
  have hshN : shiftIdxMap l m ∈ N₀ := by
    have hsm := shiftIdxMap_mem (M := W) l m
    have hpairN : ∀ a b : ZFSet.{u}, a ∈ N₀ → b ∈ N₀ → ZFSet.pair a b ∈ N₀ := fun a b ha hb ↦ by
      have hRp : HThetaFormula W.carrier θ fun ρ ↦ ρ 0 = ZFSet.pair (ρ 1) (ρ 2) := by htheta_auto
      obtain ⟨w, hwN, hw⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hRp (l := [a, b])
        (by intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
            rcases hx with rfl | rfl <;> assumption)
        ⟨∅, h0N⟩
        ⟨ZFSet.pair a b, pair_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 ha) (hEl.1 hb), rfl⟩
      exact (by simpa [envCons_zero, envCons_succ, envOfList] using hw : w = ZFSet.pair a b) ▸ hwN
    have hinsN : ∀ a b : ZFSet.{u}, a ∈ N₀ → b ∈ N₀ → insert a b ∈ N₀ := fun a b ha hb ↦ by
      have hRi : HThetaFormula W.carrier θ fun ρ ↦
          ∀ z ∈ heredCardLtIn W.carrier θ, z ∈ ρ 0 ↔ z = ρ 1 ∨ z ∈ ρ 2 := by htheta_auto
      have hH_ins : insert a b ∈ heredCardLtIn W.carrier θ := by
        have hBm : b ∈ W.carrier := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hb)).1
        have hAm : a ∈ W.carrier := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 ha)).1
        exact subset_mem_heredCardLtIn_of_mem hθW hθReg.1 (insert_mem hAm hBm)
          (union_mem_heredCardLtIn hθW hθReg hωθ
            (singleton_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 ha)) (hEl.1 hb))
          (fun z hz ↦ by
            rcases ZFSet.mem_insert_iff.mp hz with rfl | hb'
            · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl))
            · exact ZFSet.mem_union.mpr (.inr hb'))
      obtain ⟨w, hwN, hw⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hRi (l := [a, b])
        (by intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
            rcases hx with rfl | rfl <;> assumption)
        ⟨∅, h0N⟩ ⟨insert a b, hH_ins, fun z _ ↦ by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ, ZFSet.mem_insert_iff]⟩
      have heq : w = insert a b := ZFSet.ext fun z ↦ by
        by_cases hz : z ∈ heredCardLtIn W.carrier θ
        · have := hw z hz
          simpa [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ, ZFSet.mem_insert_iff] using this
        · exact ⟨fun h' ↦ (hz (hH _ (hEl.1 hwN) h')).elim,
            fun h' ↦ (hz (hH _ hH_ins h')).elim⟩
      exact heq ▸ hwN
    have _ := hsm
    have hfin : ∀ k : ℕ, k ≤ m →
        ZFSet.sep (fun p ↦ ∃ i : Fin m, i.val < k ∧
          p = ZFSet.pair (zfNat i.val) (zfNat (l + i.val)))
          (ZFSet.prod (zfNat m) (zfNat (l + m))) ∈ N₀ := by
      intro k hk
      induction k with
      | zero =>
        have he : ZFSet.sep (fun p ↦ ∃ i : Fin m, i.val < 0 ∧
            p = ZFSet.pair (zfNat i.val) (zfNat (l + i.val)))
            (ZFSet.prod (zfNat m) (zfNat (l + m))) = ∅ :=
          ZFSet.ext fun z ↦ by simp [ZFSet.mem_sep]
        exact he ▸ h0N
      | succ k ih =>
        have he : ZFSet.sep (fun p ↦ ∃ i : Fin m, i.val < k + 1 ∧
            p = ZFSet.pair (zfNat i.val) (zfNat (l + i.val)))
            (ZFSet.prod (zfNat m) (zfNat (l + m))) =
          insert (ZFSet.pair (zfNat k) (zfNat (l + k)))
            (ZFSet.sep (fun p ↦ ∃ i : Fin m, i.val < k ∧
              p = ZFSet.pair (zfNat i.val) (zfNat (l + i.val)))
              (ZFSet.prod (zfNat m) (zfNat (l + m)))) := by
          ext z; rw [ZFSet.mem_sep, ZFSet.mem_insert_iff, ZFSet.mem_sep]
          constructor
          · rintro ⟨hp, i, hilt, rfl⟩
            by_cases hke : i.val = k
            · left; rw [hke]
            · right; exact ⟨hp, i, by omega, rfl⟩
          · rintro (rfl | ⟨hp, i, hilt, rfl⟩)
            · exact ⟨ZFSet.pair_mem_prod.mpr
                ⟨zfNat_mem_iff.mpr (by omega), zfNat_mem_iff.mpr (by omega)⟩,
                ⟨k, by omega⟩, by exact Nat.lt_succ_self k, rfl⟩
            · exact ⟨hp, i, by omega, rfl⟩
        rw [he]
        exact hinsN _ _ (hpairN _ _ (hnat k) (hnat (l + k))) (ih (by omega))
    have hsh_eq : shiftIdxMap l m =
        ZFSet.sep (fun p ↦ ∃ i : Fin m, i.val < m ∧
          p = ZFSet.pair (zfNat i.val) (zfNat (l + i.val)))
          (ZFSet.prod (zfNat m) (zfNat (l + m))) := by
      ext p; simp only [shiftIdxMap, mem_zfFinSeq_iff, ZFSet.mem_sep]
      constructor
      · rintro ⟨i, rfl⟩
        exact ⟨ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_iff.mpr i.isLt, zfNat_mem_iff.mpr (by omega)⟩, i, i.isLt, rfl⟩
      · rintro ⟨_, i, _, rfl⟩
        exact ⟨i, rfl⟩
    exact hsh_eq ▸ hfin m le_rfl
  exact ⟨hnat 0, hnat 1, hnat 2, hfsN, hnat l, hnat m, hcl l, hcl m, hshN,
    codeBase_mem_N (M := W) hθW hθReg hωθ hEl hωN (l + m),
    codeBase_mem_N (M := W) hθW hθReg hωθ hEl hωN m⟩

set_option linter.longDeclaration false in
/-- Guarded version of `ht_isReadMemEntry_iff`. -/
theorem ht_isReadMemEntry_iff' {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {l m : ℕ} (hlm : 0 < l + m) (c : CodeHIdx)
    (G : (ℕ → ZFSet.{u}) → Prop)
    (iout iB iG ier iu : ℕ)
    (hGq_m : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ → G ρ →
      ∀ q ∈ ρ iB, ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)) ∈ W)
    (hpair_eq : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ → G ρ →
      ∀ k ∈ ZFSet.omega.{u}, ∀ q ∈ ρ iB,
        apply (ρ ier) k = ZFSet.pair (ρ iu) q ↔
          ZFSet.pair k (ZFSet.pair (ρ iu) q) ∈ ρ ier) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ → G ρ →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔
        ρ iout = readMemEntry W l m (ρ iB) (ρ iG) (ρ ier) (ρ iu)) := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hcbm_H : codeBase.{u} (zfNat m) ∈ heredCardLtIn W θ := codeBase_mem_H_cr hθW hθReg hωθ m
  obtain ⟨φp, hφp⟩ := ht_isPadLeftCode_iff hθW hθReg hωθ l m 2 0
    (c.iω + 4) (c.i0 + 4) (c.i1 + 4) (c.i2 + 4) (c.ifsq + 4) (c.izm + 4) (c.iclm + 4) (c.ish + 4)
  obtain ⟨φe, hφe⟩ := ht_isEmptyCode_iff hθW hθReg hωθ hlm 0
    (c.iω + 2) (c.i0 + 2) (c.i1 + 2) (c.i2 + 2) (c.ifsq + 2)
  have h_pos : HThetaFormula W θ fun τ ↦
      ∃ q ∈ τ (iB + 2),
        ZFSet.pair (τ 1) (ZFSet.pair (τ (iu + 2)) q) ∈ τ (ier + 2) ∧
        ∃ Cq ∈ heredCardLtIn W θ,
          (∀ w ∈ heredCardLtIn W θ, w ∈ Cq ↔
            w ∈ τ (c.icbm + 2) ∧ ZFSet.pair q w ∈ τ (iG + 2)) ∧
          Realize { z | z ∈ heredCardLtIn W θ } φp (envCons Cq (envCons q τ)) := by
    have hf := HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iB + 3))).and
      ((HThetaFormula.mem
          (HThetaTerm.pair hθW hθReg hωθ (.var 2)
            (HThetaTerm.pair hθW hθReg hωθ (.var (iu + 3)) (.var 0)))
          (.var (ier + 3))).and
       (HThetaFormula.ex
         ((HThetaFormula.all (HThetaFormula.iff
            (HThetaFormula.mem (.var 0) (.var 1))
            ((HThetaFormula.mem (.var 0) (.var (c.icbm + 5))).and
             (HThetaFormula.mem
               (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 0)) (.var (iG + 5)))))).and
          ⟨φp, fun _ _ ↦ Iff.rfl⟩))))
    exact hf.of_iff fun τ hτ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact exists_congr fun q ↦
        ⟨fun ⟨_, hq, hp, h⟩ ↦ ⟨hq, hp, h⟩,
         fun ⟨hq, hp, h⟩ ↦ ⟨hH _ (hτ (iB + 2)) hq, hq, hp, h⟩⟩
  have h_neg : HThetaFormula W θ fun τ ↦
      (∀ q ∈ τ (iB + 2),
        ZFSet.pair (τ 1) (ZFSet.pair (τ (iu + 2)) q) ∉ τ (ier + 2)) ∧
      Realize { z | z ∈ heredCardLtIn W θ } φe τ := by
    have hf := (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (iB + 3))).imp
      (HThetaFormula.not (HThetaFormula.mem
        (HThetaTerm.pair hθW hθReg hωθ (.var 2)
          (HThetaTerm.pair hθW hθReg hωθ (.var (iu + 3)) (.var 0)))
        (.var (ier + 3)))))).and
      ⟨φe, fun _ _ ↦ Iff.rfl⟩
    exact hf.of_iff fun τ hτ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact and_congr_left fun _ ↦
        ⟨fun h q hq ↦ h q (hH _ (hτ (iB + 2)) hq) hq,
         fun h q _ hq ↦ h q hq⟩
  obtain ⟨φP, hφP_raw⟩ := h_pos.or h_neg
  let P : (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop := fun ρ k D ↦
    (∃ q ∈ ρ iB, apply (ρ ier) k = ZFSet.pair (ρ iu) q ∧
      D = padLeftCode l m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)))) ∨
    ((∀ q ∈ ρ iB, apply (ρ ier) k ≠ ZFSet.pair (ρ iu) q) ∧ D = emptyCode W (l + m))
  refine ht_isUnionOfPairSep_iff' hθW hθReg hωθ c iout G P φP ?_ ?_
  · intro ρ hρ hc hG k hk D hDH _
    have hτH : ∀ i, envCons D (envCons k ρ) i ∈ heredCardLtIn W θ := fun i ↦ by
      rcases i with _ | _ | j
      · exact hDH
      · exact hH _ (hc.hω ▸ hρ c.iω) hk
      · exact hρ j
    refine (hφP_raw _ hτH).trans (or_congr ?_ ?_)
    · refine exists_congr fun q ↦ and_congr_right fun hq ↦ ?_
      have hqH := hH _ (hρ iB) hq
      have hCq_m := hGq_m ρ hρ hc hG q hq
      have hCq_s : ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)) ⊆
          codeBase (zfNat m) := fun _ hw ↦ (ZFSet.mem_sep.mp hw).1
      have hCq_H := codeSub_mem_H hθW hθReg hωθ hCq_m hCq_s
      refine and_congr (hpair_eq ρ hρ hc hG k hk q hq).symm ?_
      constructor
      · rintro ⟨Cq, hCq'H, hiff, hpad⟩
        have hCq_eq : Cq = ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)) :=
          ZFSet.ext fun w ↦ by
            by_cases hw : w ∈ heredCardLtIn W θ
            · exact (hiff w hw).trans (by
                have := hc.hcbm; simp only [envCons_succ] at *; rw [this]
                exact (ZFSet.mem_sep (p := fun w ↦ ZFSet.pair q w ∈ ρ iG)).symm)
            · exact ⟨fun h' ↦ (hw (hH _ hCq'H h')).elim,
                fun h' ↦ (hw (hH _ hcbm_H (ZFSet.mem_sep.mp h').1)).elim⟩
        have hpad' := (hφp (envCons Cq (envCons q (envCons D (envCons k ρ))))
          (fun i ↦ by rcases i with _ | _ | i <;> [exact hCq'H; exact hqH; exact hτH i])
          hc.hω hc.h0 hc.h1 hc.h2 hc.hfs hc.hm hc.hclm hc.hsh
          (by simpa [envCons_zero, envCons_succ, hCq_eq] using hCq_s)).mp hpad
        exact hpad'.trans (congrArg (padLeftCode l m) hCq_eq)
      · intro hD
        refine ⟨_, hCq_H, fun w _ ↦ by
          simp only [envCons_succ, hc.hcbm]; exact ZFSet.mem_sep,
          (hφp (envCons _ (envCons q (envCons D (envCons k ρ))))
            (fun i ↦ by rcases i with _ | _ | i <;> [exact hCq_H; exact hqH; exact hτH i])
            hc.hω hc.h0 hc.h1 hc.h2 hc.hfs hc.hm hc.hclm hc.hsh hCq_s).mpr hD⟩
    · refine and_congr
        (forall₂_congr fun q hq ↦ not_congr (hpair_eq ρ hρ hc hG k hk q hq).symm)
        (hφe _ hτH hc.hω hc.h0 hc.h1 hc.h2 hc.hfs)
  · intro ρ hρ hc hG k hk
    by_cases hex : ∃ q ∈ ρ iB, apply (ρ ier) k = ZFSet.pair (ρ iu) q
    · obtain ⟨q, hq, he⟩ := hex
      have _ := hGq_m ρ hρ hc hG q hq
      have hpad_sub : padLeftCode l m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG)
          (codeBase (zfNat m))) ⊆ codeBase (zfNat (l + m)) :=
        fun _ hw ↦ (ZFSet.mem_sep.mp hw).1
      refine ⟨_, padLeftCode_mem (hGq_m ρ hρ hc hG q hq), hpad_sub,
        .inl ⟨q, hq, he, rfl⟩, fun D' _ hP' ↦ ?_⟩
      rcases hP' with ⟨q', _, he', hD'⟩ | ⟨hn, _⟩
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans he'); exact hD'
      · exact (hn q hq he).elim
    · push Not at hex
      refine ⟨emptyCode W (l + m), emptyCode_mem (l + m), emptyCode_sub,
        .inr ⟨hex, rfl⟩, fun D' _ hP' ↦ ?_⟩
      rcases hP' with ⟨q, hq, he, _⟩ | ⟨_, hD'⟩
      · exact (hex q hq he).elim
      · exact hD'

set_option linter.longDeclaration false in
/-- `readMemTable W l m B G_val e_raw U ∈ N₀` when `B, G_val, e_raw, U ∈ N₀` and `U` is
countable in `W`. -/
theorem readMemTable_mem_N0 {W₀ : CTM.{u}} {θ N₀ : ZFSet.{u}}
    (hθW : θ ∈ W₀.carrier) (hθReg : IsRegularCardinalIn W₀.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn W₀.carrier θ) N₀)
    (h0N : (∅ : ZFSet.{u}) ∈ N₀) (hωN : ZFSet.omega.{u} ∈ N₀)
    {l m : ℕ} (hlm : 0 < l + m) {B G_val e_raw U : ZFSet.{u}}
    (hBN : B ∈ N₀) (hGN : G_val ∈ N₀) (herN : e_raw ∈ N₀) (hUN : U ∈ N₀)
    (hUcnt : IsCountableIn W₀.carrier U)
    (her_fn : ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (apply e_raw k) ∈ e_raw ∧
      ∀ v, ZFSet.pair k v ∈ e_raw → v = apply e_raw k)
    (hGq_ev : ∀ q ∈ B,
      let Cq := ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val) (codeBase (zfNat m))
      Cq ∈ W₀.carrier ∧ ∃ A ∈ W₀.carrier,
        HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat m) Cq A) :
    readMemTable W₀.carrier l m B G_val e_raw U ∈ N₀ := by
  let W := W₀.carrier
  let n := l + m
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hBm : B ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hBN)).1
  have hGm : G_val ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hGN)).1
  have her_m : e_raw ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 herN)).1
  have hUm : U ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hUN)).1
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  obtain ⟨hRm, hRf, hRapp, _, _⟩ := readMemTable_mem_and_eval hlm hBm hGm her_m hUm hGq_ev
  obtain ⟨h0N', h1N', h2N', hfsN, hlN, hmN, hcllN, hclmN, hshN, hcbnN, hcbmN⟩ :=
    codeConsts_mem_N0 hθW hθReg hωθ hEl h0N hωN l m
  let R := readMemTable W l m B G_val e_raw U
  have hR_H : R ∈ heredCardLtIn W θ :=
    func_mem_heredCardLtIn_of_countable hθW hθReg hωθ (hEl.1 hUN) hUcnt hRm
      ⟨fun z hz ↦ by
          obtain ⟨u, hu, C, hCp, rfl⟩ := ZFSet.mem_prod.mp (hRf.1 hz)
          obtain ⟨hCW, hCs⟩ := (mem_powersetIn hcb_m).mp hCp
          exact ZFSet.pair_mem_prod.mpr ⟨hu, codeSub_mem_H hθW hθReg hωθ hCW hCs⟩,
       fun u hu ↦ let ⟨C, hCm, hCu⟩ := hRf.2 u hu; ⟨C, hCm, fun C' hC' ↦ hCu C' hC'⟩⟩
  -- Env `envCons R (envOfList l_p)`:
  -- 0=R, 1=ω, 2=0, 3=1, 4=2, 5=fs, 6=l, 7=m, 8=cll, 9=clm, 10=sh, 11=cbn, 12=cbm,
  -- 13=B, 14=G_val, 15=e_raw, 16=U.
  let c : CodeHIdx := ⟨1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12⟩
  let l_p : List ZFSet.{u} :=
    [ZFSet.omega.{u}, zfNat 0, zfNat 1, zfNat 2, finSeqs ZFSet.omega.{u},
     zfNat l, zfNat m, codeLabel (zfNat l), codeLabel (zfNat m),
     shiftIdxMap l m, codeBase (zfNat n), codeBase (zfNat m),
     B, G_val, e_raw, U]
  have hlp_N : ∀ x ∈ l_p, x ∈ N₀ := by
    intro x hx
    simp only [l_p, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
                   rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  let G_rm : (ℕ → ZFSet.{u}) → Prop := fun ρ ↦
    ρ (13 + 2) = B ∧ ρ (14 + 2) = G_val ∧ ρ (15 + 2) = e_raw
  obtain ⟨φe, hφe⟩ := ht_isReadMemEntry_iff' hθW hθReg hωθ hlm (c.shift 2) G_rm 0
    (13 + 2) (14 + 2) (15 + 2) 1
    (fun ρ _ _ ⟨hB, hG, _⟩ q hq ↦ by rw [hB] at hq; rw [hG]; exact (hGq_ev q hq).1)
    (fun ρ _ _ ⟨_, _, he⟩ k hk q _ ↦ by
      rw [he]
      exact ⟨fun h ↦ h ▸ (her_fn k hk).1, fun h ↦ ((her_fn k hk).2 _ h).symm⟩)
  -- `φR` asserts: `R` is a function `U → {C ∈ H | C ⊆ codeBase n}` mapping each `u ∈ U`
  -- to `readMemEntry W l m B G_val e_raw u`.
  have hR_ht : HThetaFormula W θ fun σ ↦
      (∀ z ∈ σ 0, ∃ u ∈ σ 16, ∃ C ∈ heredCardLtIn W θ, z = ZFSet.pair u C ∧ C ⊆ σ 11) ∧
      (∀ u ∈ σ 16, ∃ C ∈ heredCardLtIn W θ, ZFSet.pair u C ∈ σ 0 ∧
        ∀ C' ∈ heredCardLtIn W θ, ZFSet.pair u C' ∈ σ 0 → C' = C) ∧
      (∀ u ∈ σ 16, ∃ C ∈ heredCardLtIn W θ, ZFSet.pair u C ∈ σ 0 ∧
        Realize { z | z ∈ heredCardLtIn W θ } φe (envCons C (envCons u σ))) := by
    let hsub : ∀ i j, HThetaFormula W θ fun τ ↦ τ i ⊆ τ j := fun i j ↦
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (i + 1))).imp
        (HThetaFormula.mem (.var 0) (.var (j + 1))))).of_iff fun τ hτ ↦
        ⟨fun h x hx ↦ h x (hH _ (hτ i) hx) hx, fun h x _ hx ↦ h hx⟩
    have ha : HThetaFormula W θ fun σ ↦
        ∀ z ∈ σ 0, ∃ u ∈ σ 16, ∃ C ∈ heredCardLtIn W θ, z = ZFSet.pair u C ∧ C ⊆ σ 11 :=
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 1)).imp
        (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 18)).and
          (HThetaFormula.ex ((HThetaFormula.eq (.var 2)
              (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0))).and
            (hsub 0 14))))))).of_iff fun σ hσ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h z hz ↦ let ⟨u, _, hu, C, hCH, he, hs⟩ := h z (hH _ (hσ 0) hz) hz
            ⟨u, hu, C, hCH, he, hs⟩,
          fun h z _ hz ↦ let ⟨u, hu, C, hCH, he, hs⟩ := h z hz
            ⟨u, hH _ (hσ 16) hu, hu, C, hCH, he, hs⟩⟩
    have hb : HThetaFormula W θ fun σ ↦
        ∀ u ∈ σ 16, ∃ C ∈ heredCardLtIn W θ, ZFSet.pair u C ∈ σ 0 ∧
          ∀ C' ∈ heredCardLtIn W θ, ZFSet.pair u C' ∈ σ 0 → C' = C :=
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 17)).imp
        (HThetaFormula.ex ((HThetaFormula.mem
            (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)) (.var 2)).and
          (HThetaFormula.all ((HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 0)) (.var 3)).imp
            (HThetaFormula.eq (.var 0) (.var 1)))))))).of_iff fun σ hσ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h u hu ↦ h u (hH _ (hσ 16) hu) hu, fun h u _ hu ↦ h u hu⟩
    have hc_f : HThetaFormula W θ fun σ ↦
        ∀ u ∈ σ 16, ∃ C ∈ heredCardLtIn W θ, ZFSet.pair u C ∈ σ 0 ∧
          Realize { z | z ∈ heredCardLtIn W θ } φe (envCons C (envCons u σ)) :=
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 17)).imp
        (HThetaFormula.ex ((HThetaFormula.mem
            (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)) (.var 2)).and
          ⟨φe, fun _ _ ↦ Iff.rfl⟩)))).of_iff fun σ hσ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h u hu ↦ h u (hH _ (hσ 16) hu) hu, fun h u _ hu ↦ h u hu⟩
    exact (ha.and hb).and hc_f |>.of_iff fun _ _ ↦ and_assoc
  have hc_valid : ∀ R' u C : ZFSet.{u},
      (c.shift 2).Valid l m (envCons C (envCons u (envCons R' (envOfList l_p)))) := fun _ _ _ ↦
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  obtain ⟨R', hR'N, hR'a, hR'b, hR'c⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hR_ht hlp_N
    ⟨∅, h0N⟩
    ⟨R, hR_H,
      fun z hz ↦ by
        obtain ⟨u, hu, C, hCp, rfl⟩ := ZFSet.mem_prod.mp (hRf.1 hz)
        obtain ⟨hCW, hCs⟩ := (mem_powersetIn hcb_m).mp hCp
        exact ⟨u, hu, C, codeSub_mem_H hθW hθReg hωθ hCW hCs, rfl, hCs⟩,
      fun u hu ↦ by
        obtain ⟨C, hCm, hCu⟩ := hRf.2 u hu
        have hCp := (ZFSet.pair_mem_prod.mp (hRf.1 hCm)).2
        obtain ⟨hCW, hCs⟩ := (mem_powersetIn hcb_m).mp hCp
        exact ⟨C, codeSub_mem_H hθW hθReg hωθ hCW hCs, hCm, fun C' _ hC' ↦ hCu C' hC'⟩,
      fun u hu ↦ by
        have hme := hasEval_readMemEntry hlm hBm hGm her_m (TransitiveModel.trans hUm hu) hGq_ev
        have hCH := codeSub_mem_H hθW hθReg hωθ hme.1 readMemEntry_sub
        have hρH : ∀ i, envCons (readMemEntry W l m B G_val e_raw u)
            (envCons u (envCons R (envOfList l_p))) i ∈ heredCardLtIn W θ := fun i ↦ by
          rcases i with _ | _ | _ | j
          · exact hCH
          · exact hH _ (hEl.1 hUN) hu
          · exact hR_H
          · exact hEl.1 (Tools.envOfList_mem_N h0N hlp_N j)
        exact ⟨_, hCH,
          Filling.pair_mem_pairSep.mpr
            ⟨hu, (mem_powersetIn hcb_m).mpr ⟨hme.1, readMemEntry_sub⟩, rfl⟩,
          (hφe _ hρH (hc_valid R u _) ⟨rfl, rfl, rfl⟩).mpr rfl⟩⟩
  have hR'_eq : R' = R := ZFSet.ext fun z ↦ by
    have hR'm : R' ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hR'N)).1
    have hR'f : ZFSet.IsFunc U (powersetIn W (codeBase (zfNat n))) R' :=
      ⟨fun p hp ↦ by
        obtain ⟨u, hu, C, hCH, rfl, hCs⟩ := hR'a p hp
        exact ZFSet.pair_mem_prod.mpr ⟨hu, (mem_powersetIn hcb_m).mpr
          ⟨((mem_heredCardLtIn hθW hθReg.1).mp hCH).1, hCs⟩⟩,
       fun u hu ↦ by
        obtain ⟨C, hCH, hCm, hCu⟩ := hR'b u hu
        refine ⟨C, hCm, fun C' hC' ↦ ?_⟩
        obtain ⟨u', _, C'', hC''H, he, _⟩ := hR'a _ hC'
        exact hCu C' ((ZFSet.pair_inj.mp he).2 ▸ hC''H) hC'⟩
    have hR'app : ∀ u ∈ U, apply R' u = readMemEntry W l m B G_val e_raw u := fun u hu ↦ by
      obtain ⟨C, hCH, hCm, hfe⟩ := hR'c u hu
      have hρH : ∀ i, envCons C (envCons u (envCons R' (envOfList l_p))) i ∈
          heredCardLtIn W θ := fun i ↦ by
        rcases i with _ | _ | _ | j
        · exact hCH
        · exact hH _ (hEl.1 hUN) hu
        · exact hEl.1 hR'N
        · exact hEl.1 (Tools.envOfList_mem_N h0N hlp_N j)
      have hCeq : C = readMemEntry W l m B G_val e_raw u :=
        (hφe _ hρH (hc_valid R' u C) ⟨rfl, rfl, rfl⟩).mp hfe
      exact (apply_eq_of_mem (isFunction_of_isFunc hR'f) hCm).trans hCeq
    exact ⟨fun hz ↦ by
      obtain ⟨u, hu, C, _, rfl⟩ := ZFSet.mem_prod.mp (hR'f.1 hz)
      have hCe := apply_eq_of_mem (isFunction_of_isFunc hR'f) hz
      rw [← hCe, hR'app u hu, ← hRapp u hu]
      exact (isFunc_pair_iff_ct hRf hu).mpr rfl,
     fun hz ↦ by
      obtain ⟨u, hu, C, _, rfl⟩ := ZFSet.mem_prod.mp (hRf.1 hz)
      have hCe := apply_eq_of_mem (isFunction_of_isFunc hRf) hz
      rw [← hCe, hRapp u hu, ← hR'app u hu]
      exact (isFunc_pair_iff_ct hR'f hu).mpr rfl⟩
  change R ∈ N₀; rw [← hR'_eq]; exact hR'N

set_option linter.longDeclaration false in
/-- `borelRecTable_mem_N0`: the unique Borel recursion table `F` on `α × finSeqs ω` belongs to
`N₀` when all parameters belong to `N₀` and `α` is countable in `W`. -/
theorem borelRecTable_mem_N0 {W₀ : CTM.{u}} {θ N₀ : ZFSet.{u}}
    (hθW : θ ∈ W₀.carrier) (hθReg : IsRegularCardinalIn W₀.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn W₀.carrier θ) N₀)
    (h0N : (∅ : ZFSet.{u}) ∈ N₀) (hωN : ZFSet.omega.{u} ∈ N₀)
    {l m : ℕ} (hlm : 0 < l + m) {α e_α e_lbl R_C R_rk : ZFSet.{u}}
    (hαN : α ∈ N₀) (heαN : e_α ∈ N₀) (helN : e_lbl ∈ N₀) (hRCN : R_C ∈ N₀) (hRrkN : R_rk ∈ N₀)
    (hα_o : α.IsOrdinal) (hα_cnt : IsCountableIn W₀.carrier α)
    (heα_f : ZFSet.IsFunc ZFSet.omega.{u} α e_α)
    (hel_f : ZFSet.IsFunc ZFSet.omega.{u} (codeLabel (zfNat l)) e_lbl)
    (hRC_f : ZFSet.IsFunc (ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l)))
      (powersetIn W₀.carrier (codeBase (zfNat (l + m)))) R_C)
    (hRrk_f : ZFSet.IsFunc (ZFSet.prod (finSeqs ZFSet.omega.{u}) α)
      (powersetIn W₀.carrier (codeBase (zfNat (l + m)))) R_rk)
    (hRC_ev : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ y ∈ codeLabel (zfNat l),
      apply R_C (ZFSet.pair s y) ∈ W₀.carrier ∧
      ∃ A ∈ W₀.carrier, HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat (l + m))
        (apply R_C (ZFSet.pair s y)) A)
    (hRrk_ev : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, apply e_α k ∈ α →
      apply R_rk (ZFSet.pair s (apply e_α k)) ∈ W₀.carrier ∧
      ∃ A ∈ W₀.carrier, HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat (l + m))
        (apply R_rk (ZFSet.pair s (apply e_α k))) A) :
    ∃ F ∈ N₀, IsBorelRecTable W₀.carrier l m α e_α e_lbl R_C R_rk F ∧
      ∀ γ ∈ α, ∀ s ∈ finSeqs ZFSet.omega.{u},
        apply F (ZFSet.pair γ s) ∈ W₀.carrier ∧
        ∃ A ∈ W₀.carrier, HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat (l + m))
          (apply F (ZFSet.pair γ s)) A := by
  let W := W₀.carrier
  let n := l + m
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hα_m : α ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hαN)).1
  have heα_m : e_α ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 heαN)).1
  have hel_m : e_lbl ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 helN)).1
  have hRC_m : R_C ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hRCN)).1
  have hRrk_m : R_rk ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hRrkN)).1
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  have heα_cod : ∀ k ∈ ZFSet.omega.{u}, apply e_α k ∈ α :=
    fun _ hk ↦ apply_mem_codomain heα_f hk
  have hel_cod : ∀ k ∈ ZFSet.omega.{u}, apply e_lbl k ∈ codeLabel (zfNat l) :=
    fun _ hk ↦ apply_mem_codomain hel_f hk
  obtain ⟨F, hFm, hFt, hFev⟩ := exists_borelRecTable hlm hα_m hα_o heα_m hel_m hRC_m hRrk_m
    heα_cod hel_cod hRC_ev hRrk_ev
  obtain ⟨h0N', h1N', h2N', hfsN, hlN, hmN, hcllN, hclmN, hshN, hcbnN, hcbmN⟩ :=
    codeConsts_mem_N0 hθW hθReg hωθ hEl h0N hωN l m
  -- Build `dom_F := α × finSeqs ω` in `N₀` and verify it is countable in `W`.
  let dom_F := ZFSet.prod α (finSeqs ZFSet.omega.{u})
  have hdom_m : dom_F ∈ W := prod_mem hα_m (finSeqs_mem_of_mem omega_mem)
  have hdom_N : dom_F ∈ N₀ := by
    have hRp : HThetaFormula W θ fun ρ ↦
        (∀ z ∈ ρ 0, ∃ a ∈ ρ 1, ∃ b ∈ ρ 2, z = ZFSet.pair a b) ∧
        (∀ a ∈ ρ 1, ∀ b ∈ ρ 2, ZFSet.pair a b ∈ ρ 0) := by htheta_auto
    obtain ⟨w, hwN, ha, hb⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hRp
      (l := [α, finSeqs ZFSet.omega.{u}])
      (by intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl <;> assumption)
      ⟨∅, h0N⟩
      ⟨dom_F, prod_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 hαN) (hEl.1 hfsN),
        fun z hz ↦ ZFSet.mem_prod.mp hz, fun _ ha _ hb ↦ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩
    exact (ZFSet.ext fun z ↦
      ⟨fun hz ↦ let ⟨a, ha, b, hb', he⟩ := ha z hz; he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb'⟩,
       fun hz ↦ let ⟨a, ha, b, hb', he⟩ := ZFSet.mem_prod.mp hz; he ▸ hb a ha b hb'⟩ :
      w = dom_F) ▸ hwN
  have hfs_cnt : IsCountableIn W (finSeqs ZFSet.omega.{u}) := by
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
  have hdom_cnt : IsCountableIn W dom_F :=
    isCountableIn_prod_bc hα_m (finSeqs_mem_of_mem omega_mem) hα_cnt hfs_cnt
  have hF_H : F ∈ heredCardLtIn W θ :=
    func_mem_heredCardLtIn_of_countable hθW hθReg hωθ (hEl.1 hdom_N) hdom_cnt hFm
      ⟨fun z hz ↦ by
          obtain ⟨p, hp, C, hCp, rfl⟩ := ZFSet.mem_prod.mp (hFt.1.1 hz)
          obtain ⟨hCW, hCs⟩ := (mem_powersetIn hcb_m).mp hCp
          exact ZFSet.pair_mem_prod.mpr ⟨hp, codeSub_mem_H hθW hθReg hωθ hCW hCs⟩,
       fun p hp ↦ let ⟨C, hCm, hCu⟩ := hFt.1.2 p hp; ⟨C, hCm, fun C' hC' ↦ hCu C' hC'⟩⟩
  -- Env `envCons F (envOfList l_p)`:
  -- 0=F, 1=ω, 2=0, 3=1, 4=2, 5=fs, 6=l, 7=m, 8=cll, 9=clm, 10=sh, 11=cbn, 12=cbm,
  -- 13=α, 14=e_α, 15=e_lbl, 16=R_C, 17=R_rk, 18=dom_F.
  let c : CodeHIdx := ⟨1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12⟩
  let l_p : List ZFSet.{u} :=
    [ZFSet.omega.{u}, zfNat 0, zfNat 1, zfNat 2, finSeqs ZFSet.omega.{u},
     zfNat l, zfNat m, codeLabel (zfNat l), codeLabel (zfNat m),
     shiftIdxMap l m, codeBase (zfNat n), codeBase (zfNat m),
     α, e_α, e_lbl, R_C, R_rk, dom_F]
  have hlp_N : ∀ x ∈ l_p, x ∈ N₀ := by
    intro x hx
    simp only [l_p, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
                   rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  -- Under `envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f (envCons s ...)))))`:
  -- 0=cu2, 1=cu, 2=cn, 3=cl, 4=f, 5=s, 6=γ, 7=F, (·+7) shifts into `envCons F (envOfList l_p)`.
  let c7 := c.shift 7
  let G_st : (ℕ → ZFSet.{u}) → Prop := fun τ ↦
    τ 6 ∈ α ∧ τ 5 ∈ finSeqs ZFSet.omega.{u} ∧
    ZFSet.IsFunc dom_F (powersetIn W (codeBase (zfNat n))) (τ 7) ∧
    τ (14 + 7) = e_α ∧ τ (15 + 7) = e_lbl ∧ τ (16 + 7) = R_C ∧ τ (17 + 7) = R_rk
  obtain ⟨φl, hφl⟩ := ht_isLeafStepCode_iff' hθW hθReg hωθ hlm c7 G_st 3 (15 + 7) (16 + 7) 5
    (fun τ _ _ ⟨_, _, _, _, hel_e, _, _⟩ k hk ↦ by
      rw [hel_e]
      exact ⟨(isFunc_pair_iff_ct hel_f hk).mpr rfl,
        fun y hy ↦ (isFunc_pair_iff_ct hel_f hk).mp hy⟩)
    (fun τ _ _ ⟨_, hs, _, _, _, hRC_e, _⟩ y hy ↦ by
      rw [hRC_e]; exact isFunc_apply_spec_ct hRC_f (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩))
  obtain ⟨φn, hφn⟩ := ht_isNegStepCode_iff' hθW hθReg hωθ hlm c7 G_st 2
    (14 + 7) (16 + 7) (17 + 7) 7 6 5
    (fun τ _ _ ⟨hγ, hs, hFf, heα_e, _, hRC_e, hRrk_e⟩ ↦ by
      rw [heα_e, hRC_e, hRrk_e]
      have hs0 := snocSeq_mem_finSeqs hs (zfNat_mem_omega 0)
      refine ⟨hs,
        fun k hk ↦ ⟨(isFunc_pair_iff_ct heα_f hk).mpr rfl,
          fun a ha ↦ (isFunc_pair_iff_ct heα_f hk).mp ha⟩,
        fun k _ a _ haγ ↦ by
          have haα : a ∈ α := hα_o.isTransitive _ hγ haγ
          obtain ⟨hrW, hrs, _, hru⟩ := isFunc_apply_spec_ct hRrk_f
            (ZFSet.pair_mem_prod.mpr ⟨hs0, haα⟩)
          obtain ⟨hfW, hfs, _, hfu⟩ := isFunc_apply_spec_ct hFf
            (ZFSet.pair_mem_prod.mpr ⟨haα, hs0⟩)
          exact ⟨⟨hrW, hrs, fun r ↦ isFunc_pair_iff_ct hRrk_f (ZFSet.pair_mem_prod.mpr ⟨hs0, haα⟩)⟩,
            ⟨hfW, hfs, fun f ↦ isFunc_pair_iff_ct hFf (ZFSet.pair_mem_prod.mpr ⟨haα, hs0⟩)⟩⟩,
        by
          have hy0 : zfNat.{u} 0 ∈ codeLabel (zfNat l) :=
            ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
          obtain ⟨hcW, hcs, _, _⟩ := isFunc_apply_spec_ct hRC_f
            (ZFSet.pair_mem_prod.mpr ⟨hs, hy0⟩)
          exact ⟨hcW, hcs, fun c1 ↦ isFunc_pair_iff_ct hRC_f (ZFSet.pair_mem_prod.mpr ⟨hs, hy0⟩)⟩⟩)
  obtain ⟨φu, hφu⟩ := ht_isUnStepCode_iff' hθW hθReg hωθ hlm c7 G_st 1
    (14 + 7) (16 + 7) (17 + 7) 7 6 5
    (fun τ _ _ ⟨hγ, hs, hFf, heα_e, _, hRC_e, hRrk_e⟩ ↦ by
      rw [heα_e, hRC_e, hRrk_e]
      refine ⟨hs,
        fun j hj ↦ ⟨(isFunc_pair_iff_ct heα_f hj).mpr rfl,
          fun a ha ↦ (isFunc_pair_iff_ct heα_f hj).mp ha⟩,
        fun k hk j _ a _ haγ ↦ by
          have hsk := snocSeq_mem_finSeqs hs hk
          have haα : a ∈ α := hα_o.isTransitive _ hγ haγ
          obtain ⟨hrW, hrs, _, _⟩ := isFunc_apply_spec_ct hRrk_f
            (ZFSet.pair_mem_prod.mpr ⟨hsk, haα⟩)
          obtain ⟨hfW, hfs, _, _⟩ := isFunc_apply_spec_ct hFf
            (ZFSet.pair_mem_prod.mpr ⟨haα, hsk⟩)
          exact ⟨⟨hrW, hrs, fun r ↦ isFunc_pair_iff_ct hRrk_f (ZFSet.pair_mem_prod.mpr ⟨hsk, haα⟩)⟩,
            ⟨hfW, hfs, fun f ↦ isFunc_pair_iff_ct hFf (ZFSet.pair_mem_prod.mpr ⟨haα, hsk⟩)⟩⟩,
        by
          have hy1 : zfNat.{u} 1 ∈ codeLabel (zfNat l) :=
            ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
          obtain ⟨hcW, hcs, _, _⟩ := isFunc_apply_spec_ct hRC_f
            (ZFSet.pair_mem_prod.mpr ⟨hs, hy1⟩)
          exact ⟨hcW, hcs, fun c1 ↦ isFunc_pair_iff_ct hRC_f (ZFSet.pair_mem_prod.mpr ⟨hs, hy1⟩)⟩⟩)
  obtain ⟨φpu1, hφpu1⟩ := ht_isPairUnionCode_iff hθW hθReg hωθ n 0 2 1
    (c.iω + 7) (c.i0 + 7) (c.i1 + 7) (c.ifsq + 7)
  obtain ⟨φpu2, hφpu2⟩ := ht_isPairUnionCode_iff hθW hθReg hωθ n 4 3 0
    (c.iω + 7) (c.i0 + 7) (c.i1 + 7) (c.ifsq + 7)
  have hF_ht : HThetaFormula W θ fun σ ↦
      (∀ z ∈ σ 0, ∃ p ∈ σ 18, ∃ C ∈ heredCardLtIn W θ, z = ZFSet.pair p C ∧ C ⊆ σ 11) ∧
      (∀ p ∈ σ 18, ∃ C ∈ heredCardLtIn W θ, ZFSet.pair p C ∈ σ 0 ∧
        ∀ C' ∈ heredCardLtIn W θ, ZFSet.pair p C' ∈ σ 0 → C' = C) ∧
      (∀ γ ∈ σ 13, ∀ s ∈ σ 5, ∃ f ∈ heredCardLtIn W θ, ZFSet.pair (ZFSet.pair γ s) f ∈ σ 0 ∧
        ∃ cl ∈ heredCardLtIn W θ, ∃ cn ∈ heredCardLtIn W θ,
        ∃ cu ∈ heredCardLtIn W θ, ∃ cu2 ∈ heredCardLtIn W θ,
          Realize { z | z ∈ heredCardLtIn W θ } φl
            (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
              (envCons s (envCons γ σ))))))) ∧
          Realize { z | z ∈ heredCardLtIn W θ } φn
            (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
              (envCons s (envCons γ σ))))))) ∧
          Realize { z | z ∈ heredCardLtIn W θ } φu
            (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
              (envCons s (envCons γ σ))))))) ∧
          Realize { z | z ∈ heredCardLtIn W θ } φpu1
            (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
              (envCons s (envCons γ σ))))))) ∧
          Realize { z | z ∈ heredCardLtIn W θ } φpu2
            (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
              (envCons s (envCons γ σ)))))))) := by
    let hsub : ∀ i j, HThetaFormula W θ fun τ ↦ τ i ⊆ τ j := fun i j ↦
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (i + 1))).imp
        (HThetaFormula.mem (.var 0) (.var (j + 1))))).of_iff fun τ hτ ↦
        ⟨fun h x hx ↦ h x (hH _ (hτ i) hx) hx, fun h x _ hx ↦ h hx⟩
    have ha : HThetaFormula W θ fun σ ↦
        ∀ z ∈ σ 0, ∃ p ∈ σ 18, ∃ C ∈ heredCardLtIn W θ, z = ZFSet.pair p C ∧ C ⊆ σ 11 :=
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 1)).imp
        (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 20)).and
          (HThetaFormula.ex ((HThetaFormula.eq (.var 2)
              (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0))).and
            (hsub 0 14))))))).of_iff fun σ hσ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h z hz ↦ let ⟨p, _, hp, C, hCH, he, hs⟩ := h z (hH _ (hσ 0) hz) hz
            ⟨p, hp, C, hCH, he, hs⟩,
          fun h z _ hz ↦ let ⟨p, hp, C, hCH, he, hs⟩ := h z hz
            ⟨p, hH _ (hσ 18) hp, hp, C, hCH, he, hs⟩⟩
    have hb : HThetaFormula W θ fun σ ↦
        ∀ p ∈ σ 18, ∃ C ∈ heredCardLtIn W θ, ZFSet.pair p C ∈ σ 0 ∧
          ∀ C' ∈ heredCardLtIn W θ, ZFSet.pair p C' ∈ σ 0 → C' = C :=
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 19)).imp
        (HThetaFormula.ex ((HThetaFormula.mem
            (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)) (.var 2)).and
          (HThetaFormula.all ((HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 0)) (.var 3)).imp
            (HThetaFormula.eq (.var 0) (.var 1)))))))).of_iff fun σ hσ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h p hp ↦ h p (hH _ (hσ 18) hp) hp, fun h p _ hp ↦ h p hp⟩
    have hc_f : HThetaFormula W θ fun σ ↦
        ∀ γ ∈ σ 13, ∀ s ∈ σ 5, ∃ f ∈ heredCardLtIn W θ, ZFSet.pair (ZFSet.pair γ s) f ∈ σ 0 ∧
          ∃ cl ∈ heredCardLtIn W θ, ∃ cn ∈ heredCardLtIn W θ,
          ∃ cu ∈ heredCardLtIn W θ, ∃ cu2 ∈ heredCardLtIn W θ,
            Realize { z | z ∈ heredCardLtIn W θ } φl
              (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
                (envCons s (envCons γ σ))))))) ∧
            Realize { z | z ∈ heredCardLtIn W θ } φn
              (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
                (envCons s (envCons γ σ))))))) ∧
            Realize { z | z ∈ heredCardLtIn W θ } φu
              (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
                (envCons s (envCons γ σ))))))) ∧
            Realize { z | z ∈ heredCardLtIn W θ } φpu1
              (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
                (envCons s (envCons γ σ))))))) ∧
            Realize { z | z ∈ heredCardLtIn W θ } φpu2
              (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
                (envCons s (envCons γ σ))))))) :=
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 14)).imp
        (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 7)).imp
          (HThetaFormula.ex ((HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ
                (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 1)) (.var 0)) (.var 3)).and
            (HThetaFormula.ex (HThetaFormula.ex (HThetaFormula.ex (HThetaFormula.ex
              ((⟨φl, fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).and
               ((⟨φn, fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).and
                ((⟨φu, fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).and
                 ((⟨φpu1, fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).and
                  ⟨φpu2, fun _ _ ↦ Iff.rfl⟩)))))))))))))).of_iff fun σ hσ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h γ hγ s hs ↦ h γ (hH _ (hσ 13) hγ) hγ s (hH _ (hσ 5) hs) hs,
          fun h γ _ hγ s _ hs ↦ h γ hγ s hs⟩
    exact ((ha.and hb).and hc_f).of_iff fun _ _ ↦ and_assoc
  have hstep_mem : ∀ γ ∈ α, ∀ s ∈ finSeqs ZFSet.omega.{u},
      leafStepCode W l m e_lbl R_C s ∈ W ∧
      negStepCode W l m e_α R_C R_rk F γ s ∈ W ∧
      unStepCode W l m e_α R_C R_rk F γ s ∈ W := fun γ hγ s hs ↦ by
    have hsm : s ∈ W := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs
    have hγm : γ ∈ W := TransitiveModel.trans hα_m hγ
    have hcl_m := (hasEval_leafStepCode hlm hel_m hRC_m hsm (hRC_ev s hs) hel_cod).1
    have hy0 : zfNat.{u} 0 ∈ codeLabel (zfNat l) :=
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
    have hy1 : zfNat.{u} 1 ∈ codeLabel (zfNat l) :=
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
    have hcn_m := (hasEval_negStepCode hlm heα_m hRC_m hRrk_m hFm hγm hsm
      (hRC_ev s hs (zfNat 0) hy0)
      (fun k hk _ ↦ hRrk_ev (snocSeq s (zfNat 0))
        (snocSeq_mem_finSeqs hs (zfNat_mem_omega 0)) k hk (heα_cod k hk))
      (fun k hk haγ ↦ hFev _ (hα_o.isTransitive _ hγ haγ) _
        (snocSeq_mem_finSeqs hs (zfNat_mem_omega 0)))).1
    have hcu_m := (hasEval_unStepCode hlm heα_m hRC_m hRrk_m hFm hγm hsm
      (hRC_ev s hs (zfNat 1) hy1)
      (fun k hk j hj _ ↦ hRrk_ev (snocSeq s k)
        (snocSeq_mem_finSeqs hs hk) j hj (heα_cod j hj))
      (fun k hk j _ haγ ↦ hFev _ (hα_o.isTransitive _ hγ haγ) _
        (snocSeq_mem_finSeqs hs hk))).1
    exact ⟨hcl_m, hcn_m, hcu_m⟩
  have _ := hstep_mem
  have hc7_valid : ∀ F' γ s f cl cn cu cu2 : ZFSet.{u},
      c7.Valid l m (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
        (envCons s (envCons γ (envCons F' (envOfList l_p))))))))) := fun _ _ _ _ _ _ _ _ ↦
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  obtain ⟨F', hF'N, hF'a, hF'b, hF'c⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hF_ht hlp_N
    ⟨∅, h0N⟩
    ⟨F, hF_H,
      fun z hz ↦ by
        obtain ⟨p, hp, C, hCp, rfl⟩ := ZFSet.mem_prod.mp (hFt.1.1 hz)
        obtain ⟨hCW, hCs⟩ := (mem_powersetIn hcb_m).mp hCp
        exact ⟨p, hp, C, codeSub_mem_H hθW hθReg hωθ hCW hCs, rfl, hCs⟩,
      fun p hp ↦ by
        obtain ⟨C, hCm, hCu⟩ := hFt.1.2 p hp
        obtain ⟨hCW, hCs⟩ := (mem_powersetIn hcb_m).mp (ZFSet.pair_mem_prod.mp (hFt.1.1 hCm)).2
        exact ⟨C, codeSub_mem_H hθW hθReg hωθ hCW hCs, hCm, fun C' _ hC' ↦ hCu C' hC'⟩,
      fun γ hγ s hs ↦ by
        obtain ⟨hcl_m, hcn_m, hcu_m⟩ := hstep_mem γ hγ s hs
        have hcl_s : leafStepCode W l m e_lbl R_C s ⊆ codeBase (zfNat n) := unionCode_sub_ct
        have hcn_s : negStepCode W l m e_α R_C R_rk F γ s ⊆ codeBase (zfNat n) :=
          pairInterCode_sub
        have hcu_s : unStepCode W l m e_α R_C R_rk F γ s ⊆ codeBase (zfNat n) :=
          pairInterCode_sub
        let cu2 := pairUnionCode W n (negStepCode W l m e_α R_C R_rk F γ s)
          (unStepCode W l m e_α R_C R_rk F γ s)
        have hcu2_m : cu2 ∈ W := pairUnionCode_mem hcn_m hcu_m
        have hcu2_s : cu2 ⊆ codeBase (zfNat n) := unionCode_sub_ct
        have hfeq := hFt.2 γ hγ s hs
        have hfp : ZFSet.pair γ s ∈ dom_F := ZFSet.pair_mem_prod.mpr ⟨hγ, hs⟩
        obtain ⟨hfW, hfs, hfm, _⟩ := isFunc_apply_spec_ct hFt.1 hfp
        have hρH : ∀ i, envCons cu2 (envCons (unStepCode W l m e_α R_C R_rk F γ s)
            (envCons (negStepCode W l m e_α R_C R_rk F γ s)
            (envCons (leafStepCode W l m e_lbl R_C s)
            (envCons (apply F (ZFSet.pair γ s))
            (envCons s (envCons γ (envCons F (envOfList l_p)))))))) i ∈
            heredCardLtIn W θ := fun i ↦ by
          rcases i with _ | _ | _ | _ | _ | _ | _ | _ | j
          · exact codeSub_mem_H hθW hθReg hωθ hcu2_m hcu2_s
          · exact codeSub_mem_H hθW hθReg hωθ hcu_m hcu_s
          · exact codeSub_mem_H hθW hθReg hωθ hcn_m hcn_s
          · exact codeSub_mem_H hθW hθReg hωθ hcl_m hcl_s
          · exact codeSub_mem_H hθW hθReg hωθ hfW hfs
          · exact hH _ (hEl.1 hfsN) hs
          · exact hH _ (hEl.1 hαN) hγ
          · exact hF_H
          · exact hEl.1 (Tools.envOfList_mem_N h0N hlp_N j)
        have hG : G_st (envCons cu2 (envCons (unStepCode W l m e_α R_C R_rk F γ s)
            (envCons (negStepCode W l m e_α R_C R_rk F γ s)
            (envCons (leafStepCode W l m e_lbl R_C s)
            (envCons (apply F (ZFSet.pair γ s))
            (envCons s (envCons γ (envCons F (envOfList l_p))))))))) :=
          ⟨hγ, hs, hFt.1, rfl, rfl, rfl, rfl⟩
        exact ⟨_, codeSub_mem_H hθW hθReg hωθ hfW hfs, hfm,
          _, codeSub_mem_H hθW hθReg hωθ hcl_m hcl_s,
          _, codeSub_mem_H hθW hθReg hωθ hcn_m hcn_s,
          _, codeSub_mem_H hθW hθReg hωθ hcu_m hcu_s,
          _, codeSub_mem_H hθW hθReg hωθ hcu2_m hcu2_s,
          (hφl _ hρH (hc7_valid F γ s _ _ _ _ _) hG).mpr rfl,
          (hφn _ hρH (hc7_valid F γ s _ _ _ _ _) hG).mpr rfl,
          (hφu _ hρH (hc7_valid F γ s _ _ _ _ _) hG).mpr rfl,
          (hφpu1 _ hρH rfl rfl rfl rfl hcn_s hcu_s).mpr rfl,
          (hφpu2 _ hρH rfl rfl rfl rfl hcl_s hcu2_s).mpr hfeq⟩⟩
  have hF'f : ZFSet.IsFunc dom_F (powersetIn W (codeBase (zfNat n))) F' :=
    ⟨fun p hp ↦ by
      obtain ⟨x, hx, C, hCH, rfl, hCs⟩ := hF'a p hp
      exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_powersetIn hcb_m).mpr
        ⟨((mem_heredCardLtIn hθW hθReg.1).mp hCH).1, hCs⟩⟩,
     fun x hx ↦ by
      obtain ⟨C, hCH, hCm, hCu⟩ := hF'b x hx
      refine ⟨C, hCm, fun C' hC' ↦ ?_⟩
      obtain ⟨_, _, C'', hC''H, he, _⟩ := hF'a _ hC'
      exact hCu C' ((ZFSet.pair_inj.mp he).2 ▸ hC''H) hC'⟩
  have hF't : IsBorelRecTable W l m α e_α e_lbl R_C R_rk F' :=
    ⟨hF'f, fun γ hγ s hs ↦ by
      obtain ⟨f, hfH, hfm, cl, hclH, cn, hcnH, cu, hcuH, cu2, hcu2H, hl, hn, hu, hpu1, hpu2⟩ :=
        hF'c γ hγ s hs
      have hρH : ∀ i, envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
          (envCons s (envCons γ (envCons F' (envOfList l_p)))))))) i ∈
          heredCardLtIn W θ := fun i ↦ by
        rcases i with _ | _ | _ | _ | _ | _ | _ | _ | j
        · exact hcu2H
        · exact hcuH
        · exact hcnH
        · exact hclH
        · exact hfH
        · exact hH _ (hEl.1 hfsN) hs
        · exact hH _ (hEl.1 hαN) hγ
        · exact hEl.1 hF'N
        · exact hEl.1 (Tools.envOfList_mem_N h0N hlp_N j)
      have hG : G_st (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
          (envCons s (envCons γ (envCons F' (envOfList l_p))))))))) :=
        ⟨hγ, hs, hF'f, rfl, rfl, rfl, rfl⟩
      have hcle := (hφl _ hρH (hc7_valid F' γ s f cl cn cu cu2) hG).mp hl
      have hcne := (hφn _ hρH (hc7_valid F' γ s f cl cn cu cu2) hG).mp hn
      have hcue := (hφu _ hρH (hc7_valid F' γ s f cl cn cu cu2) hG).mp hu
      have hcu2e := (hφpu1 _ hρH rfl rfl rfl rfl
        (hcne ▸ pairInterCode_sub) (hcue ▸ pairInterCode_sub)).mp hpu1
      have hfe := (hφpu2 _ hρH rfl rfl rfl rfl
        (hcle ▸ unionCode_sub_ct) (hcu2e ▸ unionCode_sub_ct)).mp hpu2
      exact (apply_eq_of_mem (isFunction_of_isFunc hF'f) hfm).trans (by
        simp only [borelRecStepCode, envCons_zero, envCons_succ] at hcle hcne hcue hcu2e hfe ⊢
        rw [hfe, hcu2e, hcle, hcne, hcue]; rfl)⟩
  have hF'_eq : F' = F := ZFSet.ext fun z ↦
    ⟨fun hz ↦ by
      obtain ⟨p, hp, C, _, rfl⟩ := ZFSet.mem_prod.mp (hF'f.1 hz)
      obtain ⟨γ, hγ, s, hs, rfl⟩ := ZFSet.mem_prod.mp hp
      have he := apply_eq_of_mem (isFunction_of_isFunc hF'f) hz
      rw [← he, borelRecTable_eq_of_sub hα_o hα_o hF't hFt γ hγ hγ s hs]
      exact (isFunc_pair_iff_ct hFt.1 hp).mpr rfl,
     fun hz ↦ by
      obtain ⟨p, hp, C, _, rfl⟩ := ZFSet.mem_prod.mp (hFt.1.1 hz)
      obtain ⟨γ, hγ, s, hs, rfl⟩ := ZFSet.mem_prod.mp hp
      have he := apply_eq_of_mem (isFunction_of_isFunc hFt.1) hz
      rw [← he, borelRecTable_eq_of_sub hα_o hα_o hFt hF't γ hγ hγ s hs]
      exact (isFunc_pair_iff_ct hF'f hp).mpr rfl⟩
  exact ⟨F, hF'_eq ▸ hF'N, hFt, hFev⟩

end TopologyByExample.Forcing.CaptureWideModels
